Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798764427;
	b=kh6CsQG0gsBx5ytsDGhqv64DE2s6mQmVAa+4y6urRuPciAIo3fxnSTU8rBoncluVSc90
	 iNdgh07zJ+vWR1Is3HugMT+PQqJ4ur/VOtw8aG0o03McuOu75OdKMpKhad1R/+Q5deTGX
	 L86g78O5cQYqyuCa83wRhYoeZEMD45FWPZkL+cQgScBysjOVkSvo8D7wXcJ9zmPeaAJdV
	 Xa7NF4VKoQUiiHGai4QLYVj5s8DK96Mk5NUr3nD/gZChXE2+cbnDXLU+s4OO/ZtAgxaFK
	 Y7nii9LO/Q7KdLBet8dll3wvyQwXWIIjjYHLueN+JSqBR9cZVih3yLqcIDklQSejzSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798764427;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=lb1MD+TntxfZaUSLFfCQ5HE79c/z9I3jl1KYUPEOApM=;
	b=rVg142lY8tnUQIAtgFhx0uMZdNcLPqPjOTAii9/c4PnhP7+Sm/mYEprCIuutu3ShPK1J
	 6hAJfNVyYU8LrJrrbpQrYBJ+4rpgWlMCLXjzjug267KoA5XCw4kU547/bl4MBVxgZdfQO
	 MDhzj/utb/thB2D2rkOSxcL1NRDPuu7YDcmjka30OJnme1OT7DAVZFHYyzw0P08B/sUQd
	 jx9V5xbr3POuoN3L6KDG2KCeehuPUgrru50qPnT/rEkj2AvswKdVoc5p3SqLU+POaWY6q
	 ApMjZWv3nNqUtVjkW/tBVp+ccQL+W3BwxnoCY1KwwVCCk147PFyYT5rUhB+0z8rj9Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QR5L1sAk;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4ADD606A68F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 00:47:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4ADD606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QR5L1sAk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798764426;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lb1MD+TntxfZaUSLFfCQ5HE79c/z9I3jl1KYUPEOApM=;
	b=QR5L1sAk+1+6WQN95oJmcWiCeeBTU+2LBrhXjkuRaTujw/vlTbKVngd0C0frW4snX86B3r
	ZmIsJBIfimmVhUPDtn3hzxQqEmtYvI41x0PShQ2C1NF47fh5txzM10U80MFCb8OQzs9eR2
	cFe2UvFLZ2JB5EcE2y3kQQCp6h43bkI=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-643-5wCi1QeDO-q0aGxpQOQAKA-1; Fri,
 1 Jan 2027 00:47:00 +0000
X-MC-Unique: 5wCi1QeDO-q0aGxpQOQAKA-1
X-Mimecast-MFC-AGG-ID: 5wCi1QeDO-q0aGxpQOQAKA_1798764419
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 38FCE19560A2;
	Fri,  1 Jan 2027 00:46:59 +0000 (UTC)
Received: from dhowells-thinkpadp1gen8.rmtgb.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 346FE3753F;
	Fri,  1 Jan 2027 00:46:56 +0000 (UTC)
From: David Howells <dhowells@redhat.com>
To: netdev@vger.kernel.org
Cc: David Howells <dhowells@redhat.com>,
	Marc Dionne <marc.dionne@auristor.com>,
	Jeffrey Altman <jaltman@auristor.com>,
	Jakub Kicinski <kuba@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	linux-afs@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net 6/7] rxrpc: Fix detection of TLP probe response
Date: Fri,  1 Jan 2027 00:46:16 +0000
Message-ID: <20270101004623.2197878-7-dhowells@redhat.com>
In-Reply-To: <20270101004623.2197878-1-dhowells@redhat.com>
References: <20270101004623.2197878-1-dhowells@redhat.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

The AF_RXRPC TLP probe detection implementation is not quite consistent
with RFC8985 sec 7.4.  The pseudocode outlined in 7.4.2 only operates once
the probe packet is hard-ACK'd, but AF_RXRPC is setting ->tlp_probe_acked
for the case where the packet is soft-ACK'd (which may be coincidence
rather than anything to do with the actual probe).

Fix it by making the following changes to bring it in line with the RFC:

 (1) Fix the check to see whether an ACK is a TLP probe response to also
     check ACKs that would otherwise be discarded as being out of order.

 (2) Don't try and set summary.tlp_probe_acked from soft ACKs or during Tx
     window rotation on a hard ACK.  summary.tlp_probe_acked is removed.

 (3) The 7.4.2 pseudocode only examines the ACK that results in the TLP
     probe packet being hard-ACK'd, so do that here too.  Change the code
     to determine if the ACK is a probe response by cross-referencing the
     serial number.  This is stored in summary.tlp_probe_ack and thence
     used by rxrpc_tlp_process_ack().

 (4) A new field, call->tlp_probing, is added to keep track of whether
     we're actually in the process of doing TLP probing.  This is separate
     to call->tlp_serial as the process of probing may conclude before we
     get a probe response ACK from the peer.

 (5) Initialise the TLP state before sending a probe.  The current probe is
     abandoned, even if the ACK is not yet received.  Rx ACKs are a bit
     more capable than TCP ACKs and can refer directly to the DATA packet
     that triggered them.

 (6) Fix clearing the probe serial if the highest ACK'ed serial reported by
     the peer exceeds call->tlp_serial rather than comparing against
     summary.acked_serial which might be 0 (invalid).

 (7) Set call->tlp_rtt_taken when a probe is sent so that probing is
     skipped if no new RTT sample has been collected.

A couple of other changes are also made:

 (8) Add a function rxrpc_end_loss_probe() to abstract out the cleaning up
     of the in-progress probing state.

 (9) Add a comment to note that the 7.4.2 pseudocode leaves the default
     case undefined.

(10) Switch the after(x,y) check at the top of rxrpc_tlp_process_ack() to
     !after_eq(y,x) to better match the RFC.

Note that the changes in items 4 & 5 will also be used to help keep count
of in-flight packets in a future patch.

Fixes: 7c482665931b ("rxrpc: Implement RACK/TLP to deal with transmission stalls [RFC8985]")
Signed-off-by: David Howells <dhowells@redhat.com>
cc: Marc Dionne <marc.dionne@auristor.com>
cc: Jeffrey Altman <jaltman@auristor.com>
cc: Eric Dumazet <edumazet@google.com>
cc: "David S. Miller" <davem@davemloft.net>
cc: Jakub Kicinski <kuba@kernel.org>
cc: Paolo Abeni <pabeni@redhat.com>
cc: Simon Horman <horms@kernel.org>
cc: linux-afs@lists.infradead.org
cc: stable@vger.kernel.org
---
 net/rxrpc/ar-internal.h |  9 ++++++++-
 net/rxrpc/input.c       | 29 ++++++++++++++++++-----------
 net/rxrpc/input_rack.c  | 35 ++++++++++++++++++++++++++---------
 net/rxrpc/output.c      |  1 +
 4 files changed, 53 insertions(+), 21 deletions(-)

diff --git a/net/rxrpc/ar-internal.h b/net/rxrpc/ar-internal.h
index 20dd6bb86b63..1921b84f14b5 100644
--- a/net/rxrpc/ar-internal.h
+++ b/net/rxrpc/ar-internal.h
@@ -832,6 +832,7 @@ struct rxrpc_call {
 	bool			rack_dsack_round_none; /* T if dsack_round is "None" */
 	bool			rack_reordering_seen; /* T if detected reordering event */
 	enum rxrpc_rack_timer_mode rack_timer_mode; /* Current mode of RACK timer */
+	bool			tlp_probing;	/* T if TLP is probing */
 	bool			tlp_is_retrans;	/* T if unacked TLP retransmission */
 	rxrpc_serial_t		tlp_serial;	/* Serial of TLP probe (or 0 if none in progress) */
 	rxrpc_seq_t		tlp_seq;	/* Sequence of TLP probe */
@@ -898,7 +899,7 @@ struct rxrpc_ack_summary {
 	bool		rtt_sample_avail:1;	/* T if RTT sample available */
 	bool		in_fast_or_rto_recovery:1;
 	bool		exiting_fast_or_rto_recovery:1;
-	bool		tlp_probe_acked:1;	/* T if the TLP probe seq was acked */
+	bool		tlp_probe_ack:1;	/* T if this ACK explicitly refs the probe */
 	u8 /*enum rxrpc_congest_change*/ change;
 };
 
@@ -1268,9 +1269,15 @@ void rxrpc_tlp_send_probe(struct rxrpc_call *call);
 void rxrpc_tlp_process_ack(struct rxrpc_call *call, struct rxrpc_ack_summary *summary);
 void rxrpc_rack_timer_expired(struct rxrpc_call *call, ktime_t overran_by);
 
+static inline void rxrpc_end_loss_probe(struct rxrpc_call *call)
+{
+	call->tlp_probing = false;
+}
+
 /* Initialise TLP state [RFC8985 7.1]. */
 static inline void rxrpc_tlp_init(struct rxrpc_call *call)
 {
+	rxrpc_end_loss_probe(call);
 	call->tlp_serial = 0;
 	call->tlp_seq = call->acks_hard_ack;
 	call->tlp_is_retrans = false;
diff --git a/net/rxrpc/input.c b/net/rxrpc/input.c
index cd931c0a6678..0774780df8c9 100644
--- a/net/rxrpc/input.c
+++ b/net/rxrpc/input.c
@@ -268,8 +268,6 @@ static bool rxrpc_rotate_tx_window(struct rxrpc_call *call, rxrpc_seq_t to,
 			/* Packet directly hard ACK'd. */
 			tq->nr_reported_acks++;
 			rxrpc_input_rack_one(call, summary, tq, ix);
-			if (seq == call->tlp_seq)
-				summary->tlp_probe_acked = true;
 			summary->nr_new_hacks++;
 			__set_bit(ix, &tq->segment_acked);
 			trace_rxrpc_rotate(call, tq, summary, seq, rxrpc_rotate_trace_hack);
@@ -281,8 +279,6 @@ static bool rxrpc_rotate_tx_window(struct rxrpc_call *call, rxrpc_seq_t to,
 			/* Soft NAK -> hard ACK. */
 			call->acks_nr_snacks--;
 			rxrpc_input_rack_one(call, summary, tq, ix);
-			if (seq == call->tlp_seq)
-				summary->tlp_probe_acked = true;
 			summary->nr_new_hacks++;
 			__set_bit(ix, &tq->segment_acked);
 			trace_rxrpc_rotate(call, tq, summary, seq, rxrpc_rotate_trace_snak);
@@ -962,11 +958,6 @@ static void rxrpc_input_soft_ack_tq(struct rxrpc_call *call,
 	new_acks |= n_to_a;
 	if (new_acks)
 		rxrpc_input_rack(call, summary, tq, new_acks);
-
-	if (call->tlp_serial &&
-	    rxrpc_seq_in_txq(tq, call->tlp_seq) &&
-	    test_bit(call->tlp_seq - tq->qbase, &new_acks))
-		summary->tlp_probe_acked = true;
 }
 
 /*
@@ -1141,7 +1132,7 @@ static void rxrpc_input_ack(struct rxrpc_call *call, struct sk_buff *skb)
 	/* Discard any out-of-order or duplicate ACKs (outside lock). */
 	if (!rxrpc_is_ack_valid(call, hard_ack, prev_pkt)) {
 		trace_rxrpc_rx_discard_ack(call, summary.ack_serial, hard_ack, prev_pkt);
-		goto send_response; /* Still respond if requested. */
+		goto check_for_tlp_probe; /* Still respond if requested. */
 	}
 
 	trailer.maxMTU = 0;
@@ -1219,8 +1210,24 @@ static void rxrpc_input_ack(struct rxrpc_call *call, struct sk_buff *skb)
 	 */
 	rxrpc_congestion_management(call, &summary);
 	rxrpc_rack_detect_loss_and_arm_timer(call, &summary);
+
+check_for_tlp_probe:
+	/* Check to see if the ACK is a TLP probe response, even if the ACKs
+	 * may have come out of order.  A TLP response ACK could be of one of a
+	 * number of types, but we can detect it purely by checking the serial
+	 * number it references.
+	 */
+	if (call->tlp_serial && summary.acked_serial == call->tlp_serial)
+		summary.tlp_probe_ack = true;
+
 	rxrpc_tlp_process_ack(call, &summary);
-	if (call->tlp_serial && after_eq(summary.acked_serial, call->tlp_serial))
+
+	/* Once we're no longer probing, forget about the probe if the peer
+	 * reports having seen it or packets beyond it.
+	 */
+	if (call->tlp_serial &&
+	    !call->tlp_probing &&
+	    after_eq(call->acks_highest_serial, call->tlp_serial))
 		call->tlp_serial = 0;
 
 send_response:
diff --git a/net/rxrpc/input_rack.c b/net/rxrpc/input_rack.c
index 22c063e294da..c8d70e13d588 100644
--- a/net/rxrpc/input_rack.c
+++ b/net/rxrpc/input_rack.c
@@ -339,9 +339,11 @@ void rxrpc_tlp_send_probe(struct rxrpc_call *call)
 	 * have taken a new RTT sample since last probe or the start of
 	 * connection.
 	 */
-	if (!call->tlp_serial &&
+	if (!call->tlp_probing &&
 	    call->tlp_rtt_taken != call->rtt_taken) {
-		call->tlp_is_retrans = false;
+		rxrpc_tlp_init(call);
+		call->tlp_rtt_taken = call->rtt_taken;
+
 		if (after(call->send_top, call->tx_transmitted) &&
 		    rxrpc_tx_window_space(call) > 0) {
 			/* Transmit the lowest-sequence unsent DATA */
@@ -349,6 +351,7 @@ void rxrpc_tlp_send_probe(struct rxrpc_call *call)
 			rxrpc_transmit_some_data(call, 1, rxrpc_txdata_tlp_new_data);
 			call->tlp_serial = call->tx_last_serial;
 			call->tlp_seq = call->tx_transmitted;
+			call->tlp_probing = true;
 			trace_rxrpc_tlp_probe(call, rxrpc_tlp_probe_trace_transmit_new);
 			in_flight = rxrpc_tx_in_flight(call);
 		} else {
@@ -356,6 +359,7 @@ void rxrpc_tlp_send_probe(struct rxrpc_call *call)
 			call->tx_last_serial = 0;
 			rxrpc_resend_tlp(call);
 			call->tlp_is_retrans = true;
+			call->tlp_probing = true;
 			trace_rxrpc_tlp_probe(call, rxrpc_tlp_probe_trace_retransmit);
 		}
 	} else {
@@ -374,34 +378,47 @@ void rxrpc_tlp_send_probe(struct rxrpc_call *call)
 
 /*
  * Detect losses using the ACK of a TLP loss probe [RFC8985 7.4].
+ *
+ * This checks for a repair directly effected by the loss probe itself or a
+ * detection of duplicate data with no hole left behind.
  */
 void rxrpc_tlp_process_ack(struct rxrpc_call *call, struct rxrpc_ack_summary *summary)
 {
-	if (!call->tlp_serial || after(call->tlp_seq, call->acks_hard_ack))
+	if (!call->tlp_probing || !after_eq(call->acks_hard_ack, call->tlp_seq))
 		return;
 
+	/* There is a probe in progress and the hard-ACK point has moved such
+	 * that the packet used as the probe has been hard-ACK'd.  Note that
+	 * this does not necessarily mean that the peer has seen the probe yet
+	 * or that we've received an ACK for it.
+	 */
+
 	if (!call->tlp_is_retrans) {
 		/* TLP of new data delivered */
 		trace_rxrpc_tlp_ack(call, summary, rxrpc_tlp_ack_trace_new_data);
-		call->tlp_serial = 0;
+		rxrpc_end_loss_probe(call);
+
 	} else if (summary->ack_reason == RXRPC_ACK_DUPLICATE &&
-		   summary->acked_serial == call->tlp_serial) {
+		   summary->tlp_probe_ack) {
 		/* General Case: Detected packet losses using RACK [7.4.1] */
 		trace_rxrpc_tlp_ack(call, summary, rxrpc_tlp_ack_trace_dup_acked);
-		call->tlp_serial = 0;
+		rxrpc_end_loss_probe(call);
+
 	} else if (after(call->acks_hard_ack, call->tlp_seq)) {
 		/* Repaired the single loss */
 		trace_rxrpc_tlp_ack(call, summary, rxrpc_tlp_ack_trace_hard_beyond);
-		call->tlp_serial = 0;
+		rxrpc_end_loss_probe(call);
 		// TODO: Invoke congestion control to react to the loss
 		// event the probe has repaired
-	} else if (summary->tlp_probe_acked) {
+
+	} else if (summary->tlp_probe_ack) {
 		trace_rxrpc_tlp_ack(call, summary, rxrpc_tlp_ack_trace_acked);
 		/* Special Case: Detected a single loss repaired by the loss
 		 * probe [7.4.2]
 		 */
-		call->tlp_serial = 0;
+		rxrpc_end_loss_probe(call);
 	} else {
+		/* The RFC leaves the default case undefined. */
 		trace_rxrpc_tlp_ack(call, summary, rxrpc_tlp_ack_trace_incomplete);
 	}
 }
diff --git a/net/rxrpc/output.c b/net/rxrpc/output.c
index 57fae49e9ce8..1ffafac880f9 100644
--- a/net/rxrpc/output.c
+++ b/net/rxrpc/output.c
@@ -609,6 +609,7 @@ static size_t rxrpc_prepare_data_packet(struct rxrpc_call *call,
 		/* Sending TLP loss probe [RFC8985 7.3]. */
 		call->tlp_serial = serial - 1;
 		call->tlp_seq = seq - 1;
+		call->tlp_probing = true;
 	} else if (start_tlp) {
 		/* Schedule TLP loss probe [RFC8985 7.2]. */
 		ktime_t pto;

