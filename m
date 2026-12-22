Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797940797;
	b=nhjel/ECrk/4fcCvYTaLdvYCCG/iAYnimEfa5OdUYKphSgFsJLFs7LQVZj1JtB9RHANz
	 RRAeuMPw9pG8+QbSOJuBWKSVZtlp53CbpgTNtAsivAFexFiKugNg7Rh0tnun3NGWgh/GL
	 GpuuSPFx1SKZOG/drgb7wCDzrtL5J8FZOzdRlBUtoGshIEd/f6F0Iq5DcgGau9tbsrt/H
	 Cfs9mmAa+0vKHKhYM0NC8G0YKDj8sG3ju/ty+IS19gBE3lPgCidhzs/+lRIjX7wxHk3OM
	 s0gSt6fKADnjg4EEC9H9K8mE68ZgNcUiba2kweDrnE07i1xW54c8w1Gcj/QJfh11/Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797940797;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=usDkaK6MyFR26yjAF7weXqif2SgAz0lfV55TLL2HOkQ=;
	b=dVUx2At/nOwT6NOWB9dofL0maA91PqTEkbI+2ddKZxxsFUeOh+3O3uziafSSdQYFobDZ
	 IRqpQbTJ/ywv8R2fVsb5pvvfvHAEIXAjKz+zSHmBMqS3AAMbAbDTNbft1+LTm9XuYHQHl
	 GzZPHdWDawqSOINp+SU7KoQoPsjfoWhtbOxHlVoQNK7qo6OyGtkvbMljgA4yDlWgTKYAc
	 +Fk0Oimu4qwsmGige+jrkMsfPqBiH8/hKod/Cl7dYL3DnHh1qxELmuiQIcvtcZLn8kE/E
	 TBrpYFWT9JKG/y0ZhzDmZ5rhfUgHf2BOlc2pVcR76APZW728rMcjmreYyqnkYO3TACw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qvcVds6J;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E755606A336
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 11:59:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E755606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qvcVds6J
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8f237ff31d0so384193b3a.3
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 03:59:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797940796; x=1798545596; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=usDkaK6MyFR26yjAF7weXqif2SgAz0lfV55TLL2HOkQ=;
        b=qvcVds6JKB0DjotIZGUWRI3uffgpUyii8Owje9EmAeAUCAhlvValbXocfrxvlfn247
         yrjgaO/ZoZ+n6VWdjDgulmn8a/aBhfOFIg6nJILZ3/m8o4cVH6bmRlqU3uv+OMSt/w+y
         E+2NJ5jU9x9AZhC+qyIEX3U3jBRkWESIsgmFpPPzbJ/3Dyl6yt5kZGCgIdfsN8Z3fndM
         4eFXd9POoW0hYp86zmaR0PtlvsXJTrNpxnr8lDi/pO0u6w9sjN4aytIqkzUnjRlFnI5Q
         4PTEGy6BglSsKqdKB505mWyVuCLY0PYdMb1g2Iax8IRyiFnkwnlR5qgvCMDc0H4rPg5F
         Vy5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797940796; x=1798545596;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=usDkaK6MyFR26yjAF7weXqif2SgAz0lfV55TLL2HOkQ=;
        b=M075nOuPw+Xmk4gIOdDZl2t0D6XIJCaTnzjd1WdQRrZuLwzoVZuTLYrHscwazcJpg5
         Ud/cWzkshdBjpfyOiaMJ51HxJf4ffYvjX28YgTczLHQBl0L7sELcBt0VVS8fTSqeyYmw
         9KqQF6F0tvc4Lng7BFaTOwkb8Av3LB0CglenuCsThhCvlZ2alEYmyGVCf5bZL52HSaHb
         9YQPKzoW2A7VfYzXIy1FRTU2aOtXPJn9/8SjY7skOeb8DJw2mi/NF4yLmWSFNlA/CuzC
         JP+23uzof/2+MLkU+8m4PaMb/kahmpjX44DMo7AsGeezzFBbCSISzcXaN5epQpl3QS83
         E2oQ==
X-Forwarded-Encrypted: i=1; AL+hErG+mLrq3uHT8OaB/DnGJLF2p2s1wzrqLADwArO9S/1U4I8iX39GytanOoGjiLCbUP1vBcq/99A=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlVCinl6HC4mx24l8v21ddo8MPcdIll4Teu4wtFe7sRy0EuOlK
	K/e1b5n6YA65+TcWSAHYwGZ+x+kwUSoOziPiyNpja3/FYwvKJkUEwk+l
X-Gm-Gg: AZFdTZfzarhavge7b/nAUD9ZTxqztLPOgQcxqZfMs4yen0QX0P4LLnKmuxalgQocf9a
	mN6R7C7NwENO/MMz6voS5cViV6Cy3EhahtZbn4ftS6As8BNs86K36kiFbRwA7VuGd2jeYpmMlkL
	SvOh0IlA3TtemDObakGNheFy/yI8g9ts+wb644WxWNnTw3j9Gyxvy/cy7Vy/I9WiSVKOTDaSXew
	wTrb+0C9VdmDTqlnzkwUqOErYpGM4GM4BfaNVLZ00qUDfFYnWUdz6PSBP9zCNq5inkm4IaZfhkC
	UVa1vBDhLBIJM5otXbVAMJt3lo5g25XiOy44KZLZ//8u7QaD+HA7QHYj36CeQTbVn/Sj6h7xHno
	tF9v81jfgbGWOQX6x7rShvUQBh8q6klhsFZDW7qb+TLNhU3t+7Pq7YrcFay5Og7zIOa+NBpbXvt
	zj3MahbhwKS3jJRRLwtdWdistJrmmQ4VL6ZD6a/lMJdmD8kz+2RX66ZKoLtm2iPwxxDp1zdnMo2
	eKLEJA8AxX5PPRDJplolYu0Dy+XHCLYFD4Fypr5e1uO0QY7nAqPfBGLkVfpwLsdpbMSPTOumczY
	elltZq5mBEKMQX4hpA3egBx9B5oB5lpa+xK/994PVOfK1HQyHroIqDyibCkKrGFVta4R7EWITYe
	sMlECWl0rHbFc1qjxdCW5owAgee4VeWq/R/SJlC51BellaGTqHwBH7L6j9ie635raJKCZmIF3nf
	tC
X-Received: by 2002:a17:902:e74f:b0:2f7:34a0:8e86 with SMTP id d9443c01a7336-2f772267ee7mr15650195ad.66.1797940796247;
        Tue, 22 Dec 2026 03:59:56 -0800 (PST)
Received: from localhost.itotolink.net ([1.53.115.97])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad16esm67334215ad.60.2026.12.22.03.59.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:59:55 -0800 (PST)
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
Subject: [PATCH net v2 1/4] rxrpc: Fix use-after-free of the socket in rxrpc_post_challenge()
Date: Tue, 22 Dec 2026 18:58:04 +0700
Message-ID: <20261222115807.289718-2-ihopenre@gmail.com>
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

When a CHALLENGE packet arrives for a client connection whose security
class provides ->challenge_to_recvmsg() (currently only RxGK),
rxrpc_post_challenge() walks the connection's channels and dereferences
call->socket to test RXRPC_SOCK_MANAGE_RESPONSE.

call->socket is never cleared, though, and a call can remain on its
channel after rxrpc_release_call() until the I/O thread gets round to
disconnecting it, by which time the socket may have been closed and
freed.  The peer can then make the I/O thread read the freed rxrpc_sock
by sending a CHALLENGE:

  BUG: KASAN: slab-use-after-free in rxrpc_input_conn_packet+0x3c3/0x910
  Read of size 8 at addr ffff888003813340 by task krxrpcio/0/95
  Call Trace:
   rxrpc_input_conn_packet
   rxrpc_input_packet_on_conn
   rxrpc_input_packet
   rxrpc_io_thread
  Allocated by task 92:
   sk_alloc
   rxrpc_create
  Freed by task 0:
   __sk_destruct
   rcu_core

If the flag is seen to be set in the freed memory, the packet is passed
to rxrpc_notify_socket_oob(), which takes the dead socket's recvmsg_lock.

Fix this by skipping calls that have RXRPC_CALL_RELEASED set, as
rxrpc_notify_socket() does.  The flag is set before the socket can be
released and the socket is freed by RCU, so a call seen without the flag
under the RCU read lock still has a valid socket.

The CHALLENGE is still answered in that case, by the kernel and without
application data, as it is for a socket that does not manage responses.
Dropping it could stall later calls on the connection because a Linux
server sends its CHALLENGE only once.

The bug was found and this fix was written and tested with the help of an
AI coding assistant (Claude).

Fixes: 5800b1cf3fd8 ("rxrpc: Allow CHALLENGEs to the passed to the app for a RESPONSE")
Cc: stable@vger.kernel.org
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---
 net/rxrpc/conn_event.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/net/rxrpc/conn_event.c b/net/rxrpc/conn_event.c
index 611c790bc6d0..474db9952b11 100644
--- a/net/rxrpc/conn_event.c
+++ b/net/rxrpc/conn_event.c
@@ -451,6 +451,15 @@ static bool rxrpc_post_challenge(struct rxrpc_connection *conn,
 	for (int i = 0; i < ARRAY_SIZE(conn->channels); i++) {
 		if (conn->channels[i].call) {
 			call = conn->channels[i].call;
+			/* A released call may still be on its channel, but
+			 * its socket may have been freed.  Let the kernel
+			 * respond so that the connection isn't left unsecured.
+			 */
+			if (test_bit(RXRPC_CALL_RELEASED, &call->flags)) {
+				respond = true;
+				call = NULL;
+				continue;
+			}
 			rx = rcu_dereference(call->socket);
 			if (!rx) {
 				call = NULL;
-- 
2.53.0

