Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797940811;
	b=5RIL0gd7x8kD+6M8UDInveadqYVMCpL5hE4DSPppvI5ZGB7rwanHtg4D13HKZjD5cZ1x
	 /OmiGX7lQR2+Sx/43eWEsDUKo4EbkSKPDdTGPr26PF2DRk0Tq0wN8jT458EAz6TNODtFp
	 Af/ivHnhf8Gk3RpaKmAVDGuN+DsbyOAG2TJ1lKmpoiGcWqs91DWcjt8WKle0usATtk0cj
	 35BpUjMMvDlF9HE7Pryt0bBOXTHSvj1f70u/3072KQ7MjhN5+Bs0GTmGOh05eHwFHHmgd
	 vT1/i3AgFAcVeStTG0TnDWUSXDlLBlqopXLcQlRf/XYup28rmL2aRrs/OI3yHKnvAHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797940811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ma4Y5zokjtUedh6cnI0r77t7ixpj8814/ZH6t2uNUmU=;
	b=bEre8GEtfYDQT7TEbtqxvJuyPzRfpt39cRAfjxD4ZtX9JDjGpZzDvNThevtRrxsegxaD
	 cbNxRI3evGE0bL5+/davXAEwU/bwDwE7LpfI4Bx2qOY4kAKWm3j3KVFuNIFkV4U6+Wy1t
	 VOrLp2ZZow9uIyhu1ZKmFdVD4FVYyPT1KEtL71sZtH7s5b8mLBH1so1VlQppszvtXRs5l
	 tpmRzP2gGcfo8uVNwMK2xKsWFmgnTHrjAdU+MANMVYxalZks4iV+vT42bFrgb5KV10tgA
	 DoRgRUjwsV2eHWzQJDnnc9l8q9bE6w3s7BxlD45iN8vMHsdK4XwaD++LHPd086n0wDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=we1uPUiQ;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79B71606A339
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 12:00:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79B71606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=we1uPUiQ
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f715e64388so4908125ad.0
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 04:00:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797940811; x=1798545611; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ma4Y5zokjtUedh6cnI0r77t7ixpj8814/ZH6t2uNUmU=;
        b=we1uPUiQV6KZ4zfWqAywbpMr4Ef/9GJQwDGLM9kw1FvNkMBgscLqhG2ZYQMPWKxmcJ
         t6RZ2esWYE858Oe9HUoWsUO9O/5ZBlo80MAzram8BS7hdCC0LikGgj/Sau++tCMqgQi4
         LMn+H25L5DnnpamRIH83hXoHGqnodBs+CbwGPCebLktdNsWJ5TSHC2GlE4Tz7UJp3TnZ
         1Nx88IKqzUJsroWtSJfM0NGCdVJIQRgolP2+x9+hVzh9m7jf9teay+zlp3RB6eG9kBw9
         fElH49AM4DGG1pMSpAvUxXtLg8xFv7rDVdsAS5FUVZGHvY8wzAzcjmGIdJGVsNTyltiA
         4dIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797940811; x=1798545611;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ma4Y5zokjtUedh6cnI0r77t7ixpj8814/ZH6t2uNUmU=;
        b=J8w51cXLYuVCqt6TFJAipaP1HiAG1tto9FrkhOVuAxKmaMzF3FehOHCq4IW9m2MqsT
         b+xXAFW/FTkx2KYcIMnyW/2e1ZzIfqWFuDvbE1aC2dcz4qPkHudOfwlCJHu9eV+px5P7
         FKbZJJ+wr1sf2A2gcCuEvMFf9ktNe9L4yJlU4oKpPZwjwsFsf6uaIh8J+SEbHjxaUZ+7
         2LNe3TXyX2Y52pL9XWoz05eTvz9mQ2SYeLlYSnq7JrTkOkAa1sRchMfuzEjv3NmEj8CC
         wr4cNqLpa8iOfsXrfA64sk3qyKlUqXqiHxc1Q9MdOAs7pXEgyebyjzuYFqYFRRj3yGME
         TLcQ==
X-Forwarded-Encrypted: i=1; AL+hErGRFzVigud3FuQhk7HwQUaJeP9cB8yoUliCv4pWO2NfV07nzjgadKCtiIK7m1z1XduA8W90x4g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGl7y+Ex1lxtK3qhIs5jvtUm+tgSBlrEIVWjhygIRTwNfRQMsJe
	NJxscIN1iOJNOVMTLEq4a1nAclkJYNrfmtxhFG5u2y8d5waWIfIBMfcX
X-Gm-Gg: AZFdTZdAhMbkoAUKKErgk9tEK1UyiVX3H8xNu2fdvXY/9gq5TXgNX9GlRz5V3/u6ZVE
	MIuSc7yyWmi81z01BAPjqR+5/NzoJBoYQjb8Z/pmHT1ozrxBHwE7Q674Ujeb0wR0E2ZAgXHUGN9
	SduDjUBCZvT9W50pfYgxvWbMpHC1VA7H/Av8t0ZqEDmiuVHPOLJ8VOOUJSZLAt+ggoMM2QpeO6G
	b+dGxDVi/vpIKhBDiIDfI1GufxEYf1Qs0qEFHdnn1AoCyTlr1J1EuCmmQ9qYcMfpu3xSRziDmYV
	uCnNyrkE6tC7mR4jmi+aAEkcUdE2o3XUY09louT2ZY7q+htATcu+v3bSGLyUhp148EwRJ9vuunM
	Ho6Vr16vemt8bXQN1YqsbbtLUAw8u6O5mib52FKHt5NQND3LUg1ZQsvMrDhbii9sGnB7EIsPqK2
	1auD0FMobfWrUsR4MteV197OdJM/mR+OmST/g7vJG9n/l33sGEDPP0yVlu8kYTHHXt5dWvQFppn
	p27wr/RghZlXuq8GFtccYuyCCN0c69F6s6WakflZNOyDnuvFsxJgjcoEq0m4JUX2TnIiCWwZJtI
	am75THNEHjHFuekiwyYeq3t1kEbm5aXdFB52oKE8lB5dpPM5JAnZtjjagxiqZED/NFjGDkBBOpd
	yRGds1wg8sU5vcFFEY78/JWZuaHlahEwhjT9tSeK4VQwHVpTjl0hwdEZNpEMfavxNCOfQiS+5tZ
	MGrK9mBI5gfiRdyECqDYgz
X-Received: by 2002:a17:903:1a0c:b0:2f7:2041:54b2 with SMTP id d9443c01a7336-2f77228d1e0mr16648345ad.9.1797940810784;
        Tue, 22 Dec 2026 04:00:10 -0800 (PST)
Received: from localhost.itotolink.net ([1.53.115.97])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad16esm67334215ad.60.2026.12.22.04.00.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:00:10 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: netdev@vger.kernel.org,
	linux-afs@lists.infradead.org
Cc: dhowells@redhat.com,
	marc.dionne@auristor.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	linux-kernel@vger.kernel.org,
	Lee Seong Hyeon <ihopenre@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v2 4/4] rxrpc: Fix release of the ID of a client conn displaced from its bundle
Date: Tue, 22 Dec 2026 18:58:07 +0700
Message-ID: <20261222115807.289718-5-ihopenre@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222115807.289718-1-ihopenre@gmail.com>
References: <20261222115807.289718-1-ihopenre@gmail.com>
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

rxrpc_unbundle_conn() releases a client connection's ID when the idle
connection is discarded, but only if the connection still occupies its
slot in the bundle.  If the connection could not be reused (for example
because it was aborted) and rxrpc_add_conn_to_bundle() gave its slot to a
new connection, the ID is only released when the last ref on the old
connection is put.

That ref may be held by a completed call that has not been cleaned up
yet, so when the last socket using the local endpoint is closed,
rxrpc_destroy_local() can find the ID still allocated:

  rxrpc: AF_RXRPC: Leaked client conn ffff8880038c4000 {1}
  kernel BUG at net/rxrpc/conn_client.c:64!
  RIP: rxrpc_purge_client_connections
  Call Trace:
   rxrpc_destroy_local
   rxrpc_io_thread

Fix this by releasing the ID in rxrpc_unbundle_conn() for a displaced
connection too.

The ID is released again when the last ref is put. That was already so
for a connection that is still in its slot. Only remove the ID if it still
belongs to the connection, in case it has been allocated again by then.

The bug was found and this fix was written and tested with the help of an
AI coding assistant (Claude).

Fixes: f06cb2918936 ("rxrpc: Make the set of connection IDs per local endpoint")
Cc: stable@vger.kernel.org
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---
 net/rxrpc/conn_client.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/net/rxrpc/conn_client.c b/net/rxrpc/conn_client.c
index 48519f0de185..a9d2379d5a52 100644
--- a/net/rxrpc/conn_client.c
+++ b/net/rxrpc/conn_client.c
@@ -40,12 +40,18 @@ static void rxrpc_activate_bundle(struct rxrpc_bundle *bundle)
 }
 
 /*
- * Release a connection ID for a client connection.
+ * Release a connection ID for a client connection.  This may be called more
+ * than once for a conn, so don't remove an ID that has since been reused.
  */
 static void rxrpc_put_client_connection_id(struct rxrpc_local *local,
 					   struct rxrpc_connection *conn)
 {
-	idr_remove(&local->conn_ids, conn->proto.cid >> RXRPC_CIDSHIFT);
+	unsigned int id = conn->proto.cid >> RXRPC_CIDSHIFT;
+
+	rcu_read_lock();
+	if (idr_find(&local->conn_ids, id) == conn)
+		idr_remove(&local->conn_ids, id);
+	rcu_read_unlock();
 }
 
 /*
@@ -692,6 +698,13 @@ static void rxrpc_unbundle_conn(struct rxrpc_connection *conn)
 		rxrpc_put_client_connection_id(bundle->local, conn);
 		rxrpc_deactivate_bundle(bundle);
 		rxrpc_put_connection(conn, rxrpc_conn_put_unbundle);
+	} else {
+		/* The conn was displaced from the bundle by
+		 * rxrpc_add_conn_to_bundle(), but still has its ID.  Release
+		 * that now rather than when the last ref is put as a dead call
+		 * may hold a ref beyond the destruction of the local endpoint.
+		 */
+		rxrpc_put_client_connection_id(bundle->local, conn);
 	}
 }
 
-- 
2.53.0

