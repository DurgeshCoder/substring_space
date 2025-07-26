from django.shortcuts import render, get_object_or_404

from batches.models import FeePayment


# Create your views here.

def print_fee_receipt(request, pk):
    payment = get_object_or_404(FeePayment, pk=pk)
    return render(request, 'admin/batches/print_fee_receipt_with_gst.html',
                  {
                      'payment': payment
                  })
