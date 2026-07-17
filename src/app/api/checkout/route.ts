import { NextResponse } from 'next/server';
import { getServiceSupabase } from '../../../lib/supabaseClient';

export async function POST(request: Request) {
  try {
    const body = await request.json();
    const { customerId, vendorId, total, deliveryAddress, items } = body;

    if (!customerId || !vendorId || !total || !deliveryAddress || !items || !Array.isArray(items)) {
      return NextResponse.json(
        { error: 'Missing required checkout properties.' },
        { status: 400 }
      );
    }

    const supabaseAdmin = getServiceSupabase();

    // Call the database function process_checkout
    const { data: orderId, error } = await supabaseAdmin.rpc('process_checkout', {
      p_customer_id: customerId,
      p_vendor_id: vendorId,
      p_total: total,
      p_delivery_address: deliveryAddress,
      p_items: items, // Passing array of { product_id: string, quantity: number }
    });

    if (error) {
      console.error('Checkout RPC transaction error:', error);
      // Return clear error message naming which item failed
      return NextResponse.json(
        { error: error.message || 'Transaction failed due to inventory check error.' },
        { status: 400 }
      );
    }

    return NextResponse.json({ orderId });
  } catch (err: any) {
    console.error('Checkout API error:', err);
    return NextResponse.json(
      { error: err.message || 'Internal server error during transactional checkout.' },
      { status: 500 }
    );
  }
}
