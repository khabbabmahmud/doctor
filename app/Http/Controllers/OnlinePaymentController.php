<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Billing;
class OnlinePaymentController extends Controller
{
    public function success(Request $request){
        $billing = Billing::where('tran_id', $request->tran_id)->first();
        if($billing){
            $billing->payment_status = 'Paid';
            $billing->save();
        }
        return view('online-payment.success');
    }
    public function fail(Request $request){
        $billing = Billing::where('tran_id', $request->tran_id)->first();
        if($billing){
            $billing->payment_status = 'Fail';
            $billing->save();
        }
        return view('online-payment.fail');
    }
    public function cancel(Request $request){
        $billing = Billing::where('tran_id', $request->tran_id)->first();
        if($billing){
            $billing->payment_status = 'Cancelled';
            $billing->save();
        }
        return view('online-payment.cancel');
    }
}
