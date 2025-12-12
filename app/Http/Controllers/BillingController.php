<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\User;
use App\Setting;
use App\Billing;
use App\Billing_item;
use Redirect;

class BillingController extends Controller
{

	public function __construct(){
        $this->middleware('auth');
    }

    
    public function create(){
    	$patients = User::where('role','patient')->get();
    	return view('billing.create',['patients' => $patients]);
    }


    public function store(Request $request){

	    	 $validatedData = $request->validate([
	        	'patient_id' => ['required','exists:users,id'],
	        	'payment_mode' => 'required',
	        	'payment_status' => 'required',
	        	'invoice_title.*' => 'required',
	        	'invoice_amount.*' => ['required','numeric'],
	    	]);

        if($request->payment_status == 'Paid'){
          $request->due_amount = 0;
          $request->deposited_amount = Collect($request->invoice_amount)->sum()+(Collect($request->invoice_amount)->sum()*Setting::get_option('vat')/100);
        }

            

    	$billing = new Billing;

        $billing->user_id = $request->patient_id;
        $billing->payment_mode = $request->payment_mode;
        $billing->payment_status = $request->payment_status;
        $billing->reference = 'b'.rand(10000,99999);
        $billing->due_amount = $request->due_amount;
        $billing->deposited_amount = $request->deposited_amount;
        $billing->vat = Setting::get_option('vat');
        $billing->total_without_tax = Collect($request->invoice_amount)->sum();
        $billing->total_with_tax = Collect($request->invoice_amount)->sum()+(Collect($request->invoice_amount)->sum()*Setting::get_option('vat')/100);

        //==================payment code start==============//
        if($billing->payment_mode == 'Online'){
          /* PHP */
          $post_data = array();
          $post_data['store_id'] = "citit681344d964274";
          $post_data['store_passwd'] = "citit681344d964274@ssl";
          $post_data['total_amount'] = $billing->total_with_tax;
          $post_data['currency'] = "BDT";
          $post_data['tran_id'] = "SSLCZ_TEST_".uniqid();
          $post_data['success_url'] = route('billing.success');
          $post_data['fail_url']    = route('billing.fail');
          $post_data['cancel_url']  = route('billing.cancel');
          # $post_data['multi_card_name'] = "mastercard,visacard,amexcard";  # DISABLE TO DISPLAY ALL AVAILABLE

          # EMI INFO
          $post_data['emi_option'] = "1";
          $post_data['emi_max_inst_option'] = "9";
          $post_data['emi_selected_inst'] = "9";

          # CUSTOMER INFORMATION
          $cus_name = User::find($request->patient_id);
          $post_data['cus_name'] = $cus_name->name;

          $post_data['cus_email'] = $cus_name->email;
          $post_data['cus_add1'] = "Dhaka";
          $post_data['cus_add2'] = "Dhaka";
          $post_data['cus_city'] = "Dhaka";
          $post_data['cus_state'] = "Dhaka";
          $post_data['cus_postcode'] = "1000";
          $post_data['cus_country'] = "Bangladesh";
          $post_data['cus_phone'] = "01711111111";
          $post_data['cus_fax'] = "01711111111";

          # SHIPMENT INFORMATION
          $post_data['ship_name'] = "testcitits2g5";
          $post_data['ship_add1 '] = "Dhaka";
          $post_data['ship_add2'] = "Dhaka";
          $post_data['ship_city'] = "Dhaka";
          $post_data['ship_state'] = "Dhaka";
          $post_data['ship_postcode'] = "1000";
          $post_data['ship_country'] = "Bangladesh";

          # OPTIONAL PARAMETERS
          $post_data['value_a'] = "ref001";
          $post_data['value_b '] = "ref002";
          $post_data['value_c'] = "ref003";
          $post_data['value_d'] = "ref004";

          # CART PARAMETERS
          $post_data['cart'] = json_encode(array(
              array("product"=>"DHK TO BRS AC A1","amount"=>"200.00"),
              array("product"=>"DHK TO BRS AC A2","amount"=>"200.00"),
              array("product"=>"DHK TO BRS AC A3","amount"=>"200.00"),
              array("product"=>"DHK TO BRS AC A4","amount"=>"200.00")
          ));
          $post_data['product_amount'] = "100";
          $post_data['vat'] = "5";
          $post_data['discount_amount'] = "5";
          $post_data['convenience_fee'] = "3";

          # REQUEST SEND TO SSLCOMMERZ
          $direct_api_url = "https://sandbox.sslcommerz.com/gwprocess/v3/api.php";

          $handle = curl_init();
          curl_setopt($handle, CURLOPT_URL, $direct_api_url );
          curl_setopt($handle, CURLOPT_TIMEOUT, 30);
          curl_setopt($handle, CURLOPT_CONNECTTIMEOUT, 30);
          curl_setopt($handle, CURLOPT_POST, 1 );
          curl_setopt($handle, CURLOPT_POSTFIELDS, $post_data);
          curl_setopt($handle, CURLOPT_RETURNTRANSFER, true);
          curl_setopt($handle, CURLOPT_SSL_VERIFYPEER, FALSE); # KEEP IT FALSE IF YOU RUN FROM LOCAL PC


          $content = curl_exec($handle );

          $code = curl_getinfo($handle, CURLINFO_HTTP_CODE);

          if($code == 200 && !( curl_errno($handle))) {
            curl_close( $handle);
            $sslcommerzResponse = $content;
          } else {
            curl_close( $handle);
            echo "FAILED TO CONNECT WITH SSLCOMMERZ API";
            exit;
          }

          # PARSE THE JSON RESPONSE
          $sslcz = json_decode($sslcommerzResponse, true );
          if(isset($sslcz['GatewayPageURL']) && $sslcz['GatewayPageURL']!="" ) {
            
            $billing->online_payment_link = $sslcz['GatewayPageURL'];
            $billing->tran_id = $post_data['tran_id'];
          } else {
            echo "JSON Data parsing error!";
          }

        }
        //==================payment code end==============//


        $billing->save();


        if(empty($request->invoice_title)){
          return Redirect::back()->with('danger','Empty Invoice Details!');
        }

  	   	$i = count($request->invoice_title);


  	   	for ($x = 0; $x < $i; $x++) {
		  
		  echo $request->invoice_title[$x];

		  

            $invoice_item = new Billing_item;

            $invoice_item->invoice_title = $request->invoice_title[$x];
            $invoice_item->invoice_amount = $request->invoice_amount[$x];
            $invoice_item->billing_id = $billing->id;

            $invoice_item->save();
        }

		  return Redirect::route('billing.all')->with('success', 'Invoice Created Successfully!');;

    }

    public function all(){
    	$invoices = Billing::orderby('id','DESC')->paginate(10);
    	return view('billing.all',['invoices' => $invoices]);
    }


    public function view($id){

        $billing = Billing::findOrfail($id);

        $billing_items = Billing_item::where('billing_id' ,$id)->get();
        
        return view('billing.view',['billing' => $billing, 'billing_items' => $billing_items]);
    }

      public function pdf($id){
        
        $billing = Billing::findOrfail($id);
        $billing_items = Billing_item::where('billing_id' ,$id)->get();
        
         view()->share(['billing' => $billing, 'billing_items' => $billing_items]);
      $pdf = PDF::loadView('billing.pdf_view', ['billing' => $billing, 'billing_items' => $billing_items]);

      // download PDF file with download method
      return $pdf->download($billing->User->name.'_invoice.pdf');
    }


    public function edit($id){
        
        $billing = Billing::findOrfail($id);
        $billing_items = Billing_item::where('billing_id' ,$id)->get();

        return view('billing.edit',['billing' => $billing, 'billing_items' => $billing_items]);

    }

    public function update(Request $request){

       // return $request;

        if(empty($request->invoice_title)){
          return Redirect::back()->with('danger','Empty Invoice Details!');
        }

        $billing = Billing::findOrfail($request->billing_id);
        $billing_items = Billing_item::where('billing_id' ,$request->billing_id)->pluck('id')->toArray();




        if($request->has('billing_item_id')){
            $filtered = $request->billing_item_id;
        }else{
            $filtered = [];
        }

        foreach($billing_items as $key => $dz){
            $filtered[] = "$dz";            
        }


        $filtered_unique = array_unique($filtered);


        $deleted_items = array_count_values($filtered);

        foreach($deleted_items as $key => $value)
            if($value < 2){
                $new_array[] = $key;

                Billing_item::destroy($key);

            }


        if(isset($request->invoice_title)):

            $i = count($request->invoice_title);


            for ($x = 0; $x < $i; $x++) {
              

               
               if(isset($request->billing_item_id[$x])){

                  Billing_item::where('id', $request->billing_item_id[$x])
                            ->update(['invoice_title' => $request->invoice_title[$x],
                                      'invoice_amount' => $request->invoice_amount[$x]
                                    ]); 



               }else{


                    $add_item_to_invoice = new Billing_item;

                    $add_item_to_invoice->invoice_title = $request->invoice_title[$x];
                    $add_item_to_invoice->invoice_amount = $request->invoice_amount[$x];
                    $add_item_to_invoice->billing_id = $request->billing_id;

                    $add_item_to_invoice->save();
               }


            }

              if($request->payment_status == 'Paid'){
                $request->due_amount = 0;
                $request->deposited_amount = Collect($request->invoice_amount)->sum()+(Collect($request->invoice_amount)->sum()*Setting::get_option('vat')/100);
              }
              
              $billing = Billing::find($request->billing_id);

                $billing->user_id = $request->patient_id;
                $billing->payment_mode = $request->payment_mode;
                $billing->payment_status = $request->payment_status;
                $billing->reference = 'b'.rand(10000,99999);
                $billing->due_amount = $request->due_amount;
                $billing->deposited_amount = $request->deposited_amount;
                $billing->vat = Setting::get_option('vat');
                $billing->total_without_tax = Collect($request->invoice_amount)->sum();
                $billing->total_with_tax = Collect($request->invoice_amount)->sum()+(Collect($request->invoice_amount)->sum()*Setting::get_option('vat')/100);
                $billing->save();

        endif;


        return Redirect::route('billing.all')->with('success', 'Invoice Edited Successfully!');;
        
    }

    public function destroy($id){
        Billing::destroy($id);
        return Redirect::route('billing.all')->with('success', 'Invoice Deleted Successfully!');

    }

}
