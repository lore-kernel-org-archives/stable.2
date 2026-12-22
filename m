Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797940801;
	b=xhW0bfFdZnzBwXLqgs1bL2MEXcs3/WyBsUta/efdf4MlxEemocAMIApkH1G+Ital18oX
	 K8eHsjg+DacxcKeniPXzhYedIfMUATplhk6VF/ljhLvVRaBjKCgTe5PbTWLxtFleevTdT
	 yyAc9VVUg/5X22XAwiM+FvHLcadW2FeY7ufcTocMhXkgBJmpA98bylmAlnToVSxUiWw86
	 0LqzbDOypo9NFJqfew0BF9tO8BXYCJN7m6eC0p51NMEPMaW5d6t/n2j5bVy5F74v4nxBS
	 u09zEjzbPMiwpJjH+mLSfRCpLerXcXvsOeCNgmi9kDbw7mRIL9f5KxvioBsF5sXlnZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797940801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=u5kt+yG7bR7u2N8JHEXX9X1/S/mNzmNb784axjlKQRU=;
	b=0tlMgOwzcDkLKUsyLBU7/0xEm7h43cw2nCBR4uQPqjrGUBQX4jaimDUqFRdvFwsXeUid
	 6+C5saG0d2dUquUdMLlWZFPoooywWeaTR7PG0YQ4o8zpHZQtLmSkXczXaTFRsGKNj7eFn
	 VZnPbuk2BUwf8Uz1MTZ1Nn9xR2N1xLZQqGZwzhtffUw9SKelf9CV0BEqE8SeRVmIbLE2E
	 NEVj5sjX9tuN9zEm96oYP68YXy8Lq2pz/Gqyz86eQtehhey0qAihWK9abaDwJps5p6lWa
	 4KJtKhqDr9f4C2X7nW91lNXgWp/MbHWuDTtvBSLahYhaa/NP9LMkip4GrLzaM9Lcurw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vWayzAu7;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9049A606A33F
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 12:00:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9049A606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vWayzAu7
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f72cbf9d45so5567295ad.0
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 04:00:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797940801; x=1798545601; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u5kt+yG7bR7u2N8JHEXX9X1/S/mNzmNb784axjlKQRU=;
        b=vWayzAu7J8XS7s9dQNsIQVvcUmqu4+2mWwYoEqUr2DQH5U1WBm5/FVc9QiAuhOzq+3
         A9uwzHRdOuA0eYkGxZ5g4qRS5A8PoZDm8wwZ2kBJsewbE5kCDZ071D1QXRbNWog2nNHC
         14OMTBQA3ybGamwBF+MpOO5mNYvTEfs6H77EfeorrGr2VB/UJtGZn/PZhwzyO86LGU/g
         jA1o5LKCiXUPHyXnAtxK4Gb4j1NFFE1ZVRClUjKQ2bP1FO3LYMUUNOApGr2w6tXVDtjk
         7NVXxKOELCDln1AgFDXtyCQnWyl6Xt3EaUi1jLcUav0QTy1sIIQ6eJASSezeKyvVmN4K
         M39w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797940801; x=1798545601;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=u5kt+yG7bR7u2N8JHEXX9X1/S/mNzmNb784axjlKQRU=;
        b=uSXXv+B+7VOXM1GBvVIPfJpxq+cPcuC5E4iMS0SXnfleXIsznMSmNZvluktOisT/Qc
         HzQGW0jEVUckmjdzbfDO6K7vtzUu8lNtkFWt7oT/KaFFAdqPMIXATJ5nlIEaT4wq7/3T
         pDp2FYChnTYCsPFgeBe2RlhUG4P4EQfij6MFHcnVR3WNwlcortVIEQyiyFdmONu3MzgJ
         FtatRe3UMD5+GSyUAM3+mHjb4S8kjbia0kT6yNJsOMRsKYn943el9/SCOUoBJjSHgv/v
         rchFfPQzFIJVuUXoQyw8kuACEBj2uAdRpiPZprhtQdvYCLgqE31dkQbTJgosVe9/vjNX
         emNg==
X-Forwarded-Encrypted: i=1; AL+hErFM5EWUrpsX4BxsVkwccxE0jka7N7rPfvYWWVh6hlF3/5lAqffPRYXtZasQX4QxUHcxdt+WGk0=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0PLFMLpT2ju8aUxJBucOADWxh4NgVshTSD1E78QSSZ6atSKlc
	JhKNxafpcBm24wPkls76pYKLzo2F+ckosFzMerwWj/SVzn/mfJviTdlW
X-Gm-Gg: AZFdTZea2TZ7CPVdHXlZJrbhn9pEavjNqWrIJPZbsn+r6MSOcni9ihGwX7LIDM9F8l7
	U9AIDtbPvJnX3cp9iEWn9IeFqaFOmFz9+Sxqw7FBJdnsuvCw46okpD6wrsSIpZGdAelQJ26AP0R
	WGEE1GhxOEREXjQt0vDUgNjsMf2MKVqdE41qZmID9dfgmFnWrGhpskLaLconQoiJknFuYjiQL5o
	+rCMABI4F16CgHvwFcBTe/fCTndyKup8p/DxPBzd0irx7XKYhTOoAnbgi26FjkzjejjQ8BpbY3p
	T/ric5D4gC4KzslsK+aZ3LcePNKDpIGfIWj0oaZA7kVKaQ02DQFTeDkiLn6oufKVJki9cfZu3rn
	ar7MfXiz8cu87XMbjL3wauTGpXQNWf2/oT1PdJ2UmsuL+1DF55jifi1f4mUolLdMLzFJKSdf8Kc
	jh7sKOAcC6AEe6V4NiRA44+Bmy79hXZOabSt5GFFLL6riLOetX0st0k6IpHwkmYcyzaozSJ0M8n
	mwAiMKKubKJnI0g5AZs33dvTcM4l45VYqh4mO9bs9G0UswAc1y1FFPa+GCaJYMRhjmT1hIOiOYD
	FGhZM97WHRYIJEt+UXM39hzLMm+YN8KE8wsc9C6y/pmTRjNo47EpzUn9BnkfiSHzb6WOkEcBJpg
	AzzQj2G1yMP89sM5ql2p/MlKAiKoDTTFkA3i799eTmlxjHjnmXNI56p5sfuR8VVFQOGausfzQl1
	Y=
X-Received: by 2002:a17:903:3783:b0:2f7:77fc:1794 with SMTP id d9443c01a7336-2f777fc1796mr12047665ad.58.1797940800604;
        Tue, 22 Dec 2026 04:00:00 -0800 (PST)
Received: from localhost.itotolink.net ([1.53.115.97])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad16esm67334215ad.60.2026.12.22.03.59.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:00:00 -0800 (PST)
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
Subject: [PATCH net v2 2/4] rxrpc: Fix call not being disconnected after being aborted in recvmsg
Date: Tue, 22 Dec 2026 18:58:05 +0700
Message-ID: <20261222115807.289718-3-ihopenre@gmail.com>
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

If a received DATA packet fails verification, the security class aborts
the call with rxrpc_abort_eproto() from rxrpc_verify_data(), which runs in
the context of recvmsg() or rxrpc_kernel_recv_data() rather than in the
I/O thread. This completes the call and sends an ABORT, but nothing
tells the I/O thread, which is the only place calls are now disconnected.

The completed call therefore stays attached to its connection channel
until something else makes the I/O thread process it, which may never
happen: rxrpc_call_timer_expired() and rxrpc_propose_abort(), which is
used when the socket is closed, both ignore calls that are already
complete. In the meantime the channel cannot be reused and, if the last
socket using the local endpoint is closed, the connection is still in use
when the endpoint is destroyed:

  rxrpc: AF_RXRPC: Leaked client conn ffff888003b86800 {5}
  kernel BUG at net/rxrpc/conn_client.c:64!
  RIP: rxrpc_purge_client_connections
  Call Trace:
   rxrpc_destroy_local
   rxrpc_io_thread

Any peer that a client using rxkad or RxGK talks to can cause this by
replying with a DATA packet that does not verify.

Completing the call there is also not serialised against the I/O thread,
which changes the call state without a lock.

Fix both by having rxrpc_abort_eproto(), which is only used by the
->verify_packet() implementations, hand the abort to the I/O thread with
rxrpc_propose_abort(). The I/O thread then completes the call, sends the
ABORT and disconnects the call. recvmsg() still returns -EPROTO, but the
call may complete slightly later. The abort trace line no longer carries
the sequence number of the bad packet.

The bug was found and this fix was written and tested with the help of an
AI coding assistant (Claude).

Fixes: 03fc55adf876 ("rxrpc: Only disconnect calls in the I/O thread")
Cc: stable@vger.kernel.org
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---
 net/rxrpc/ar-internal.h | 27 +++++++++++++--------------
 1 file changed, 13 insertions(+), 14 deletions(-)

diff --git a/net/rxrpc/ar-internal.h b/net/rxrpc/ar-internal.h
index 865f05fe37ab..3447f9ab3bd6 100644
--- a/net/rxrpc/ar-internal.h
+++ b/net/rxrpc/ar-internal.h
@@ -1444,20 +1444,6 @@ extern const struct seq_operations rxrpc_local_seq_ops;
 void rxrpc_notify_socket(struct rxrpc_call *);
 int rxrpc_recvmsg(struct socket *, struct msghdr *, size_t, int);
 
-/*
- * Abort a call due to a protocol error.
- */
-static inline int rxrpc_abort_eproto(struct rxrpc_call *call,
-				     struct sk_buff *skb,
-				     s32 abort_code,
-				     enum rxrpc_abort_reason why)
-{
-	struct rxrpc_skb_priv *sp = rxrpc_skb(skb);
-
-	rxrpc_abort_call(call, sp->hdr.seq, abort_code, -EPROTO, why);
-	return -EPROTO;
-}
-
 /*
  * rtt.c
  */
@@ -1500,6 +1486,19 @@ bool rxrpc_propose_abort(struct rxrpc_call *call, s32 abort_code, int error,
 			 enum rxrpc_abort_reason why);
 int rxrpc_do_sendmsg(struct rxrpc_sock *, struct msghdr *, size_t);
 
+/*
+ * Abort a call due to a protocol error found outside of the I/O thread.  The
+ * I/O thread makes the abort and disconnects the call.
+ */
+static inline int rxrpc_abort_eproto(struct rxrpc_call *call,
+				     struct sk_buff *skb,
+				     s32 abort_code,
+				     enum rxrpc_abort_reason why)
+{
+	rxrpc_propose_abort(call, abort_code, -EPROTO, why);
+	return -EPROTO;
+}
+
 /*
  * server_key.c
  */
-- 
2.53.0

