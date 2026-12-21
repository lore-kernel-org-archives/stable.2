Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797863787;
	b=UKX8hy6EzWlwyfJDR28tWlNgGrxuGSCeVXL+WlQYSrm194nIuWS74zZNazfoZtA2uDzx
	 PI76In97O5Xy+rIDda4Rvleq9OuVMhgis58CVX5DqdOTj/GO6cJRrEENKwQjZXDekIPWt
	 lg7E2+5XIP+VvyAs/Fk9KwZ1nhY8yTwMqfi4MWS7NSaaZpUt0PYDQFbD2hpJDW/h0v4dY
	 QCcmypDs/J0PZsMNFOOsl49qtNZtkV5hdoZs/lqEafYXAJgBG0wpmlb+aVnqSe04oHbgZ
	 uGeRcov/1kA+/9K9jQ47EP3cY9kPBQXTYeAfIlnVHaao4KgnLQtGDdwvLp6ZaktoGZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797863787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9yT8Ylnp5Sjeyd6pF3QZs08N7zHlPZqCkSXVkDeGvls=;
	b=Fi3RpzZ4zwHRNvsDbyGd977C2KnVqMKbYqrNRZSr4s8CImkDahghV5/zRs/zKAJWKbLh
	 3Hs5bX0O/cqJoZIr4cJ0sHlH5XgKhIjh6Xm0d4GCcahJupvO0nPD7t69d7icoP5XjSuwo
	 26fPxMoaeQRix5gD2bI9ixIk05RKBwpYfr0+dV0NNj3V0VcxQj5UXIQBsGs6igexDQmp5
	 sRoG6AQ1MuApQGqCtYwThVtQee+9ZOcHtavvsBeAoRhH5yi1Uf6UKa17BLzrsRnU7GL0c
	 Uj7ojcAvhNwaDxNZLjiXzQdd2VxA20C+2dWKyibX9TT/ln6kNmtpRljDffCxgcYGqDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W45YqdFF;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9342606A336
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 14:36:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9342606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W45YqdFF
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8f22cb83019so1328096b3a.0
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 06:36:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797863786; x=1798468586; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9yT8Ylnp5Sjeyd6pF3QZs08N7zHlPZqCkSXVkDeGvls=;
        b=W45YqdFFJXiuQizHcnEWELjdgfEVohyBbvNOCM6NCPNxswLNd6E1NgXboQqtSGeduo
         iemamCVyT7qPMuB40eU5JjmQ4nTZPqmThS9ehkW00CnRHmHHU0s2LrQJqArqUKok6OXP
         WmaWXEQtJbxnST2vmwYxNUVt8XldWZ4KKBXEx2PsIKFR9KbZZ2oArZUW4y49UNuxs9mb
         2jseTkBWB91NZ8NPY/r0DoYYT0Q7eIx9UJvcvV3qVNGax5x1Wnpgw1hcpNoByxzLRRTf
         GemFbV2i1IXIp7t02SNrOV8IZHr4QClIXiNZSdHpcuqA7vELaUZWR63/AFfWILxv+INf
         h4DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797863786; x=1798468586;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9yT8Ylnp5Sjeyd6pF3QZs08N7zHlPZqCkSXVkDeGvls=;
        b=aTz6o3DHRHvoHv34MycjTCrgXAzw/JbAP4b8x3aACBjN0klIqFrZpVYEVDV37/ZBFs
         TXjSLh3KwDef+fi9jzhDLuu93n9PRtrre6DKsYWKTR34EDgRHoSJEkSWfUCkbrnbPq6z
         0mTOZlBBgL6ICCPckNDbY50fY9W/A8ydhut5S26OARdkRacMb3Pf0Y8z3mMsIPbIO8pY
         AklMTrfLpGP6b9dAff4bqFe6uzF6LvAM0DB/l8p3c3ScRtms2UwSbz1ND9GyH2ZcVDgq
         hIrsR/M4Ar4VMG5+T5o3rvLi+IOid+Gn01l0aliL4g7lgnv8H7jmeYVK8Tt54we7bWUw
         3Hpw==
X-Forwarded-Encrypted: i=1; AL+hErGSeJpDA/uNj42/KI9kN8Ga0jfyvUOkTtGyir1TF3BUCOTP2hmNXbSA7CX5OC1DjzGPZ/pgVRs=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2lwl6id7jLk+KkOhJ1UBOVlY1jQ6rvl9nSJRS/2xxFZhHaaXA
	6MsrVB6TX3sZOmORLOyrwo0xS/SAIvUNNxLvIEX+OiZGGjywcvUuoPWy
X-Gm-Gg: AZFdTZeH8qTrkmMVtfU+YHhoX2Up6NONdmwYh5aSvUjv4+rMblQFfeGoPsF9JFya9Aw
	BiYGtFRO2fCTDmbSc4w5IwltHtw57+xOlIJIODXrQpSX/3lyY7gE6xbs8NwXhc+Bpkn6elUCwbo
	j9ggwzSzNddVkxo6YQXZz1c3xJmShqsAPJmgRw6oflBks+ZbIGctRTkd+rcxHWG7Gf3LueJOWyG
	Eo5KFQaqJrufnGkT8p1Lvb8DEcmL9bvQrlDFlk8JpL5lVfU2u+aTnCkJM1OuPgJboY7X05MCa7Z
	xo+QSiXLB68c3Nm9Qwvz80smrPDakSR0BtlENhPo3L3NvLvxdhzC8tAJs7CJmkBmJC0p7kA4Lsa
	4TTES8Ij6fPQn1m+LswLGWsl0JhfN0/pXbPgjlwPFqgNfDkNL7Kjg5h6cx5w3pYNkTT9YwH3ljU
	m8c5LbPQJtyduK4IX3uRQ4ln8hjr2NuDoK2SsBSv/dPkAptaoce7do5n1qFzlj6fXOR1KklLpKW
	Gs+CvZPmcsP0vjFdxZ0ZkPGYtcLBVUjCMcTI4DFkTf2+3Brzy2lPUbCFgZgtcb2HsvO8CXbKGNb
	QfGud5xGbxiUZj/0m18IXGIrSt+ySU/sQCxZ8P8s2AhIRge9gHI0xzJJdUOv18MWFi3r3cY8jGK
	8qeCeySRCX6d4ask/dNjegPy/k+IbwTpFnuIxI+rRFJoYsMpspio1rAs=
X-Received: by 2002:a17:90b:39af:b0:3bb:8c11:c7d0 with SMTP id 98e67ed59e1d1-3bb8c11c957mr1770111a91.3.1797863786073;
        Mon, 21 Dec 2026 06:36:26 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b43a6fsm12831987a91.12.2026.12.21.06.36.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:36:25 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: ms@dev.tdt.de
Cc: linux-x25@vger.kernel.org,
	netdev@vger.kernel.org,
	Hyeonwoo So <sid753855@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] x25: re-validate neighbour and state after release_sock in sendmsg
Date: Mon, 21 Dec 2026 23:34:04 +0900
Message-ID: <20261221143411.1737-3-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221143411.1737-1-sid753855@gmail.com>
References: <20261221143411.1737-1-sid753855@gmail.com>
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

x25_sendmsg() drops the socket lock around sock_alloc_send_skb() so
that the allocation can sleep.  While the lock is dropped,
release_sock() drains the socket backlog, which may deliver a
CLEAR_REQUEST packet.  The backlog handler calls x25_disconnect(),
which sets x25->neighbour = NULL and sk->sk_state = TCP_CLOSE.

After re-acquiring the lock, x25_sendmsg() builds the X.25 header by
reading x25->neighbour->extended without first re-checking that
neighbour is still valid.  The existing sk_state check comes after
the dereference, so it cannot prevent the NULL pointer access.

Add a neighbour and state re-check immediately after lock_sock() to
bail out cleanly when the connection was torn down during the window.

This was found with AI assistance and reproduced on v7.4.0-rc6+ with
KASAN enabled.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Hyeonwoo So <sid753855@gmail.com>
---
 net/x25/af_x25.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/net/x25/af_x25.c b/net/x25/af_x25.c
index ddb32d582e4..6d38bf68b99 100644
--- a/net/x25/af_x25.c
+++ b/net/x25/af_x25.c
@@ -1174,6 +1174,18 @@ static int x25_sendmsg(struct socket *sock, struct msghdr *msg, size_t len)
 	lock_sock(sk);
 	if (!skb)
 		goto out;
+
+	/*
+	 * The socket may have been disconnected via the backlog while
+	 * release_sock() processed pending BH packets (e.g. a
+	 * CLEAR_REQUEST calling x25_disconnect() which sets
+	 * x25->neighbour to NULL).  Re-check state before touching
+	 * neighbour.
+	 */
+	if (!x25->neighbour || sk->sk_state != TCP_ESTABLISHED) {
+		rc = -ENOTCONN;
+		goto out_kfree_skb;
+	}
 	X25_SKB_CB(skb)->flags = msg->msg_flags;
 
 	skb_reserve(skb, X25_MAX_L2_LEN + X25_EXT_MIN_LEN);
-- 
2.53.0

