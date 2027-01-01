Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798764419;
	b=W/G850kDix7Dax2YUkMa+8irH+lVIzMHf+AfwljPqzrOmBHrRxYLwD3onhPpNrjc3JpM
	 DNNoHH0X3hMlNDHDSRbzc2DNFxqwXS5fVxwKlNFDlipD4KdITBOK5u+ISjBgerHGWlkHr
	 cFzanlMKfmdTJgYqy2v0PS+5t7TUX647RiFFcVxJYR1VOLgnlaPt7AE+7g/w060rIbXiV
	 bzJvYnbLSR5lJtlIqMqXKbkmXQPjlr5Frg6Lnvsf/QqRqIvohVNAg4nZwyy22tYdlVrK6
	 LfBPXy7Onn/3fR2+r/Kc9QUpYmdmysQtdDiKxN9vx+NawmSkbZtr4jZKDZbQ8508sZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798764419;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=+QYwYt8itenvJQDmxEMcQmsiHe0A7cjQnNZy2Np9joU=;
	b=3OEJOcihHbAPi/wEJZKeHYiOfBZEyqwoCqC2kbJjIQV76UGM4I6X9ddsqR/Q/AiaF3wN
	 b+FFBid5lQAtpJVnkoLvQjA77Pd4JemSwEGdz2FnIJj0OCcRyRTDDzIk8uINRmqhfW6sM
	 UHci3yk/KKYoB6tQdVNgxSnEb2a7OLkDCiaa+9Vx3XOTUqFwsgD2SAsgpYyQMwgPAS0vh
	 5bQ5ja97YUfhayj47Q6Qe5fiXkfH28lk7lAXn0b77+klbI1Q+2TMdpsOvdPpI5cpMxtK8
	 yImMvxsfEnlCDgeNKmNQZFMGUQ0RydEyL8GbnRBw0X0G/AM3E+EU1Cua5E0hTHwGsrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TVWU64XP;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D839C606A68C
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 00:46:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D839C606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TVWU64XP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798764418;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+QYwYt8itenvJQDmxEMcQmsiHe0A7cjQnNZy2Np9joU=;
	b=TVWU64XPFHNyv+vGjmWZH0tc/NADpXPONPeEqKNRhZzo8D2POB72KmJGWJgYrfcLZ8pVni
	n/YnhcFEwnY6/9AxrGAr6OQd4K4DpiwwD7MuDIPA7pC+XJ/HSZTW+0x4IKrbsl3/dMS0Sw
	Xv8+pNR1RteRIbmJwBoOagCS9PnSgNk=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-171-c3uHx9zLNEK15oPhO9Xo3A-1; Fri,
 1 Jan 2027 00:46:52 +0000
X-MC-Unique: c3uHx9zLNEK15oPhO9Xo3A-1
X-Mimecast-MFC-AGG-ID: c3uHx9zLNEK15oPhO9Xo3A_1798764411
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 145B019560BC;
	Fri,  1 Jan 2027 00:46:51 +0000 (UTC)
Received: from dhowells-thinkpadp1gen8.rmtgb.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 59EFD195608B;
	Fri,  1 Jan 2027 00:46:48 +0000 (UTC)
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
Subject: [PATCH net 4/7] rxrpc: Fix missing backoff for delay ACKs
Date: Fri,  1 Jan 2027 00:46:14 +0000
Message-ID: <20270101004623.2197878-5-dhowells@redhat.com>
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
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12

Fix rxrpc_propose_delay_ACK() to actually add in tx_backoff.  Currently,
the value is calculated but then ignored.

Found during review by Claude-opus-5-5.

Fixes: 153f90a066dd ("rxrpc: Use ktimes for call timeout tracking and set the timer lazily")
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
 net/rxrpc/call_event.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/rxrpc/call_event.c b/net/rxrpc/call_event.c
index 4def732352e9..599bdcedd30a 100644
--- a/net/rxrpc/call_event.c
+++ b/net/rxrpc/call_event.c
@@ -48,7 +48,7 @@ void rxrpc_propose_delay_ACK(struct rxrpc_call *call, rxrpc_serial_t serial,
 		delay = ns_to_ktime((u64)call->srtt_us * (NSEC_PER_USEC / 8));
 	else
 		delay = ms_to_ktime(READ_ONCE(rxrpc_soft_ack_delay));
-	ktime_add_ms(delay, call->tx_backoff);
+	delay = ktime_add_ms(delay, call->tx_backoff);
 
 	call->delay_ack_at = ktime_add(now, delay);
 	trace_rxrpc_timer_set(call, delay, rxrpc_timer_trace_delayed_ack);

