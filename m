Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798764406;
	b=Ely/KCza+KjrnzXXoStQ+GWzrtsDQRxdEaLgp/UTsE6WdWNcnrnVT2WBf5oY5Qb45Y9s
	 /aAOQvkU5GzUorUcIzDf5PM+7cGg7V1lMZxscNXkMmxy2dNNBYpS45qN7VpJrEvxqdZQV
	 ZttG02JY2rGBgI9D459ydByD1ntKYiyMaaeV8AER65CWcY27IzMIa/L/fIrnqgfdykRC0
	 Z4hR5rScuc9PTwOF1A1BeAntFsh2iqQBbGDqpAwgCgYWUeTGTBDtqgvWtQKq50hVCHIjP
	 7sX+EDYlwfgUW+9k0Cd6a+lXOLkm8P8HFmenVOoTLvXOpfxk+teIULh/F0j5kNWxGuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798764406;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=YS8BRtMQv4UEEvpJgzb9opxqroPmaGRRZ8V10K21GWo=;
	b=w85D5ZcC+U4dpHd7aBatCOXen0Nl/yduEj6TYnaHgtGRmqaaO2WaPXKUnOqOCrrSotbT
	 gZ7nKenxUCMi4g8AT91nv/XmV2mIYqXEepbWzpKNeayfdd4ngvD8O869GxGdTdF35xtfp
	 JBGcExhnH2JGGqYZeQd3sKDxQKbEMbAxw1+qZ1FrIB5dK2+D2XP5mGgdhifQdpAnPfHoj
	 3sHe6fJnNQOVfL+iBCUyT2SkBdQo+Cish9k9I9ob49sVtga7ZUVzFu9DJ9xjrfs6fFjJE
	 pRdAhLtmfCFFmHyobJOQdOzR0S3fyjZhA56ULWC7Awg7aIRxtp/UF82aVFqvI/1yI+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Q4qz0ov8;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BFAF606A685
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 00:46:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BFAF606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Q4qz0ov8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798764405;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YS8BRtMQv4UEEvpJgzb9opxqroPmaGRRZ8V10K21GWo=;
	b=Q4qz0ov8CqTcprbJPCtetaWBvEhkyBfBQ+1agSa2lH6uY0+H/7igzh7P08v1J0y0arVvKa
	2r4hSnBNGtzY6Aq36Xr2NXjaZDajLb/slFXW978//D12H+k6Hw/KZ8KjSWWOfMKBw3CyTr
	/UNOAOW6HEXmhY6dbbVe3TzD6mxPZTg=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-44-qVhPG8DRPZiaUYB2VifGAw-1; Fri,
 1 Jan 2027 00:46:40 +0000
X-MC-Unique: qVhPG8DRPZiaUYB2VifGAw-1
X-Mimecast-MFC-AGG-ID: qVhPG8DRPZiaUYB2VifGAw_1798764399
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id A80D1195608C;
	Fri,  1 Jan 2027 00:46:38 +0000 (UTC)
Received: from dhowells-thinkpadp1gen8.rmtgb.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 64F603005179;
	Fri,  1 Jan 2027 00:46:35 +0000 (UTC)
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
Subject: [PATCH net 1/7] rxrpc: Fix limit on packets to be transmitted in one go
Date: Fri,  1 Jan 2027 00:46:11 +0000
Message-ID: <20270101004623.2197878-2-dhowells@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4

Fix rxrpc_transmit_fresh_data() to honour the limit set on the number of
packets it can transmit in one go.  The 'limit' variable is accidentally
shadowed by another variable calculating the limit dynamically.  Without
this, we can shovel a whole bunch of packets into a TLP probe rather than
just 1 as the RFC specifies.

This was spotted by Claude-opus-5-5 run locally.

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
 net/rxrpc/call_event.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/net/rxrpc/call_event.c b/net/rxrpc/call_event.c
index 21be9c86d7a7..d97df4dd7995 100644
--- a/net/rxrpc/call_event.c
+++ b/net/rxrpc/call_event.c
@@ -189,7 +189,8 @@ static void rxrpc_close_tx_phase(struct rxrpc_call *call)
 }
 
 /*
- * Transmit some as-yet untransmitted data, to a maximum of the supplied limit.
+ * Transmit some as-yet untransmitted data, to a maximum of the supplied limit
+ * (UINT_MAX for no limit).
  */
 static void rxrpc_transmit_fresh_data(struct rxrpc_call *call, unsigned int limit,
 				      enum rxrpc_txdata_trace trace)
@@ -212,7 +213,8 @@ static void rxrpc_transmit_fresh_data(struct rxrpc_call *call, unsigned int limi
 		struct rxrpc_txqueue *tq;
 		struct rxrpc_txbuf *txb;
 		rxrpc_seq_t send_top, seq;
-		int limit = min(space, max(call->peer->pmtud_jumbo, 1));
+		int jlimit = umin(umin(space, max(call->peer->pmtud_jumbo, 1)),
+				  limit);
 
 		/* Order send_top before the contents of the new txbufs and
 		 * txqueue pointers
@@ -242,7 +244,7 @@ static void rxrpc_transmit_fresh_data(struct rxrpc_call *call, unsigned int limi
 			req.n++;
 			if (!txb->jumboable)
 				break;
-		} while (req.n < limit && before(seq, send_top));
+		} while (req.n < jlimit && before(seq, send_top));
 
 		if (__rxrpc_call_state(call) == RXRPC_CALL_CLIENT_PRE_SEND)
 			rxrpc_set_call_state(call, RXRPC_CALL_CLIENT_SEND_REQUEST);
@@ -255,6 +257,11 @@ static void rxrpc_transmit_fresh_data(struct rxrpc_call *call, unsigned int limi
 
 		space -= req.n;
 		rxrpc_send_data_packet(call, &req);
+		if (limit < UINT_MAX) {
+			limit -= req.n;
+			if (limit == 0)
+				break;
+		}
 	}
 }
 

