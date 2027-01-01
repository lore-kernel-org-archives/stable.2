Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798764410;
	b=M1ExwlGofoWqGtbcCUBkXUmUIYQTWbAWUWmFbjYKtPYpZVNopIIumAoK/jU2eEQgmgDE
	 Ii8mvs+zp2qD1K1SVk4sUlQVNp+g4Smq2Sokkw6X4ujzaSlGGEbBAtxXjvxB/NquiaHWt
	 MPThTtQDOqf2e5c35+kUsWBr8/ijCMSWcJwKr60lD3nqB1ncuqQESB6zWFiK4BD5p+mD4
	 5JzTbxot5G6SfsNE08hSwfsmEDh7nitILTbieO/QeIhVPmpMFD5mOELrk/tw/ZZe38bmr
	 iM13va/uFsOAy5/Jv15yABRdp9XaljpI/NVTl1MrdNUve9uZR0RNmpsly9UPjkdMCuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798764410;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=0ZyXVaG+4Y5AzWxQiQZSNmHpVTRuaJE3Afe7sYii2ZI=;
	b=C17Po5jktxL6jvpEkFCnkv2IeVq49TDOG0zO74Y85b4lLLS8dJ+VDUqEZINXI0EcfgdJ
	 TRcD2vyLOdYrrUjmxyhySFxFf4xVFBJV1c05MIxECMNzcAT3cWBpU5SJSGaofbYdyTeOx
	 DitpoDQNFTJbsaicwP6WHcTZemPfHYTlBMKT1BrSsAU4JeRnZ+Zv+ax7sbTqK2Tijxa3V
	 5LaqvqIcqs+HNY+gT73BQqf8I+nL8tBZyBeQFl5eKGkEOHqmKUSLMRIPwB8Gf4oUycksV
	 iFP9ILXBlfcc0IIfpxhT/hlZzvVia0/ESuoqn/nPFrvcfpQ9R1WPAA3/TaumhaaiywA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aExjpMRW;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4050E606A69C
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 00:46:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4050E606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aExjpMRW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798764409;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0ZyXVaG+4Y5AzWxQiQZSNmHpVTRuaJE3Afe7sYii2ZI=;
	b=aExjpMRWauUluFeBhdkj3DLzluRl5iWYUBXB08BBFPV9jppsGRwmvWLYPvGoclzJDR21FP
	nzOMrGJCtGeb8QH9W1vNkz9PZ85kJj3E+ksqPzvY44WKcJOR9G1QhJoEt5aUW3GtomwPjk
	b5N7M+wYZR5orbSpZ0N8FL31i6d9eGg=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-679-JNk_0PnwN2GYAvvZCxCMIw-1; Fri,
 1 Jan 2027 00:46:45 +0000
X-MC-Unique: JNk_0PnwN2GYAvvZCxCMIw-1
X-Mimecast-MFC-AGG-ID: JNk_0PnwN2GYAvvZCxCMIw_1798764403
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 115281800578;
	Fri,  1 Jan 2027 00:46:43 +0000 (UTC)
Received: from dhowells-thinkpadp1gen8.rmtgb.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id DEC5B180055B;
	Fri,  1 Jan 2027 00:46:39 +0000 (UTC)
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
Subject: [PATCH net 2/7] rxrpc: Fix the handling of a shorter SACK table in an ACK
Date: Fri,  1 Jan 2027 00:46:12 +0000
Message-ID: <20270101004623.2197878-3-dhowells@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111

There's a potential problem in the Rx ACK parser in which two ACKs are
received for a call such that the second one has a shorter SACK table than
the first that doesn't cover as far as the first one did (e.g. the first
ACK covers packets 1-100 and the second ACK covers packets 1-50, leaving
the state of packets 51-100 unmentioned).

In such a case, the flipped-ACK checker may see some ACKs being reneged and
becoming NAKs and the calculation of the number of new NAKs will be
negative, though the value isn't used beyond seeing if it's greater than
zero.  The ->nr_reported_acks and ->segment_acked values will then revert
to the shorter ACK's table, even though we may have ACK'd packets in the
queue.

Fix this by reducing the mask that we're checking for flips to just those
old ACKs that we already have (which may be all of them), stopping the
"new" ACKs subtraction from going negative and only updating those ACKs in
tq->segment_acked that were in the SACK we're parsing.

Soft ACKs that are beyond the smaller SACK table are left marked as ACK'd
until a future ACK packet provides an update.  They are not considered
reneged.

This issue was found by AI code review and in theory may affect the
operation of RACK-TLP and congestion control as well as causing unnecessary
retransmission, but hasn't been observed.

Fixes: 9b052c6b92f9 ("rxrpc: Use the new rxrpc_tx_queue struct to more efficiently process ACKs")
Link: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261124161302.4044422-1-dhowells%40redhat.com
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
 net/rxrpc/input.c | 25 ++++++++++++++++---------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/net/rxrpc/input.c b/net/rxrpc/input.c
index 73cafe6bfa9f..776fb96c79f2 100644
--- a/net/rxrpc/input.c
+++ b/net/rxrpc/input.c
@@ -887,12 +887,14 @@ static void rxrpc_input_soft_ack_tq(struct rxrpc_call *call,
 				    rxrpc_seq_t seq,
 				    rxrpc_seq_t *lowest_nak)
 {
-	unsigned long old_reported = 0, flipped, new_acks = 0;
+	unsigned long prev_sack_mask = 0, flipped, new_acks = 0;
 	unsigned long a_to_n, n_to_a = 0;
-	int new, a, n;
+	int new, a, n, prev_sack_nr;
 
-	if (tq->nr_reported_acks > 0)
-		old_reported = ~0UL >> (RXRPC_NR_TXQUEUE - tq->nr_reported_acks);
+	/* The SACK table could be shorter than the previous. */
+	prev_sack_nr = min(tq->nr_reported_acks, nr_reported);
+	if (prev_sack_nr > 0)
+		prev_sack_mask = ~0UL >> (RXRPC_NR_TXQUEUE - prev_sack_nr);
 
 	_enter("{%x,%lx,%d},%lx,%d,%x",
 	       tq->qbase, tq->segment_acked, tq->nr_reported_acks,
@@ -903,7 +905,7 @@ static void rxrpc_input_soft_ack_tq(struct rxrpc_call *call,
 	_debug("sack  %16lx %u", extracted_acks, nr_reported);
 
 	/* See how many previously logged ACKs/NAKs have flipped. */
-	flipped = (tq->segment_acked ^ extracted_acks) & old_reported;
+	flipped = (tq->segment_acked ^ extracted_acks) & prev_sack_mask;
 	if (flipped) {
 		n_to_a = ~tq->segment_acked & flipped; /* Old NAK -> ACK */
 		a_to_n =  tq->segment_acked & flipped; /* Old ACK -> NAK */
@@ -919,9 +921,9 @@ static void rxrpc_input_soft_ack_tq(struct rxrpc_call *call,
 	}
 
 	/* See how many new ACKs/NAKs have been acquired. */
-	new = nr_reported - tq->nr_reported_acks;
+	new = nr_reported - prev_sack_nr;
 	if (new > 0) {
-		new_acks = extracted_acks & ~old_reported;
+		new_acks = extracted_acks & ~prev_sack_mask;
 		if (new_acks) {
 			a = hweight_long(new_acks);
 			n = new - a;
@@ -936,8 +938,13 @@ static void rxrpc_input_soft_ack_tq(struct rxrpc_call *call,
 		}
 	}
 
-	tq->nr_reported_acks = nr_reported;
-	tq->segment_acked = extracted_acks;
+	if (nr_reported > tq->nr_reported_acks) {
+		tq->nr_reported_acks = nr_reported;
+		tq->segment_acked = extracted_acks;
+	} else {
+		tq->segment_acked &= ~prev_sack_mask;
+		tq->segment_acked |= extracted_acks;
+	}
 	trace_rxrpc_apply_acks(call, tq);
 
 	if (extracted_acks != ~0UL) {

