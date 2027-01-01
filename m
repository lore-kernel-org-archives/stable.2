Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833867;
	b=kIQlB3Rnl/7QTk4QQIqKilZyEnUEYLU6x/xS7nRKxymWysR+RpQzOqS4u4Gm6TEY1NYZ
	 ecTriwxyCmzf+0xkXvqdjvBW7qd5kCzzHS2nM6HIdO03sg4lfE/bjWykLHeYGs1nzkCak
	 OdUuMPw9Dd74YXBoCVYk+9h7Rkh2MwUwabzLj15SFOQsVXN2K8di3xe6J9r2/0+aMZQTa
	 b2Ox2ie7rXhAEe9izgnKMUOJcZKCBCLkIni9mmkOgRH70rrcGkOHRt6DNaJkS9ope2wOk
	 G6pebu/S31dpTKRqzsuWH4+/91lbpdNfCcTyAHbMvpouFiPJVr8YBmKHSW29MNXvVoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Lryco8wU/GhkT/qxA6kL5HV+dsF0SZDZb3Joavas29E=;
	b=KfGJ6C4FtFa3F1hNKh/pdYd7xNKJs/7NNcNcGxGjlcvvLR329FA1rxA+PJ//xHbPXk6w
	 Cp2avHjuPkGkc7STY1oeEBBtArJxRY5u8C1pYV5eUu3PNyBKEe/0+hZepuMrhmrBbLmld
	 u+rUN+3FTHX3B2z/tVYZroxchOIMK90e0EpRi90EXJuGu0Y5dRiLLjRansJTWAZP/XN3N
	 Lq/lzXBcWJ2LtIrxr+OPGM9JuuDlW6cxNKmUibcfUBCMpb/DJHAG3zAGqgowkWWyc5Ibx
	 pHPcnhWPv/pD2flokCS26pre7ym6NJG3NkOEGbVsOTMlYNJtifNKtowGDfnpIPCrVpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Ea3jXGTS;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D0A6606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:04:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D0A6606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Ea3jXGTS
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-8665dbe1d36so5860924a34.1
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:04:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833867; x=1799438667; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lryco8wU/GhkT/qxA6kL5HV+dsF0SZDZb3Joavas29E=;
        b=Ea3jXGTSF3og+RjeYftKfXU3/KL0RK1RrsRzB9k4fN3N6D8OuziTDlCVYp8DqrBzED
         uafs4vaBCG/UU5ZKDktX3IlW7mSCP9/zfb9+rKIrY0tkegzG/VhMErpyKwGjUzcSCBYm
         kBvoHr/ag/nsOFzDsk/Cp+HxHbCTuT1dcdpPkBAWGlo7O+w3vuDoG/RIGLUugO0R/lH+
         en0C8sEAlFfsJg0T2mT2puL20H9zLM241i08e1qvV7YI90ETnUGTuD6VtZ0HCkgybQkD
         4+hTtqLAppmbTMT4nv3bGdjUstM7oUKFnvbmpph9BBgSCQBxMJcN8XDhhqyqNK3/PGqQ
         vRFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833867; x=1799438667;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lryco8wU/GhkT/qxA6kL5HV+dsF0SZDZb3Joavas29E=;
        b=kvClog6eMYGmFBGDX2lq/kX6yCfKm5HVMv5hOCMmB/8b6IMzxGF9QfmKUoXadRFAS5
         dtC38kjbCL9mOGPLPriwyO1ycpWnFLT0louC0tHb9ozn2C3zVK5xdSAOGZ32gnyEavDg
         3WlDUncvyMQWOW+T9TUp8/bUg9XhNcG4fvAvcV+fgbBfOdUxIea6WHfV1llqEGkQd3MP
         NMCxjXmbp95u1ix9TKT8XjhVcOzhDeLhAHlHCNOIaRWHkB+VfC3iQ+jzwebtLOJlqvdO
         htX+M/atGYk4odeKxugRddXbHAh9OZPy5oLIpZG3qwZS9XrasZEw8lo6xrFjt+MJJcY4
         3Nzw==
X-Gm-Message-State: AB4q+uGoVOoCxr9uiQCVFp1F+/XkTzsdiYWyFWPld9vRfGkKpsTQhS0L
	LC4EA88nNo7ZQVhPnD8i/YSCaMQMZy0E5uDoUyQa0bQkljdbOW6vZ80XHtTW00Hs6NtS7l3RWfT
	LOFu7ISs=
X-Gm-Gg: AZFdTZdN+2S75yJBChup5skfrUMyIF01Ex9Nd0iLS+SzDF/PhVyJ6GgFdrY5weDIQnX
	KM28lKqtxh2njGS7vEuS+oAwC/mSqcCUqjmQC3438u1L1pbBrQhkyzJ1zxqhO17tJK4Y6gGgDj6
	lNLUCuoTUufE5gjYnzom2+7P5C6g28B7GLJXfS9fed1UxCTbHjrUs4IpU+r8jwJfGvN9jBSI6U1
	4DWdKK+vhpm2K3pzEFVHNFCh4rLDztsu8st6+2eUv6IBnAeWoJcqEcvVBu7EirYe8ib8U16qLtA
	4E2NZVQQN1iY7Nkv5k+nBearKnk2I8oKU6mPnemKBy9C6rKA3bRYNQT7QJvsg9NyZehAlgM/iTw
	hZfWME8dTULyevkon3G0y5rnLAqzelF+B5k+6Kw2/TCBaJo8nSHVW8EojfqyJbfNHLIouD5N8YA
	AL3B+PppIwU2puJAnmuivGJhvPHXFKZiiLza035eco5RNosGeboDUUy0Zs6rRdRbD6SG49fYZF/
	7HA2gUMdYeB6J4MFEMlgo1PwkdygzAEPXBFyIGTlKoJrTwX4UUYXBjRdc3XNtnmG3i6pkvLqgf8
	LzBaLQIY3FrXkaJlrI6LNFq7bv+K3DTHtJ4Vmq+RZ/EjLAg1CuDxcTGu6u9BBEFSWh5VwxWoQ4i
	sJv4MR6hgrz/m3uQuMF6bQ+Lj9FMYT6fqzpfwhtobZTKkyKKrUs6avSjHtoWOJFbnG5Rp8yBgiW
	OKnXQ=
X-Received: by 2002:a9d:6519:0:b0:866:d154:18bb with SMTP id 46e09a7af769-866d1541996mr14892482a34.13.1798833866738;
        Fri, 01 Jan 2027 12:04:26 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8666655dc92sm35251263a34.18.2027.01.01.12.04.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:04:25 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 08/18] io_uring/msg_ring: don't pass IORING_CQE_F_32 to CQE32 rings
Date: Fri,  1 Jan 2027 20:04:00 +0000
Message-ID: <20270101200410.2880912-9-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200410.2880912-1-axboe@kernel.dk>
References: <20270101200410.2880912-1-axboe@kernel.dk>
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

Commit 6a3c25e545e481f632ea564c2e7a7fb4848e9c8b upstream.

IORING_OP_MSG_RING with IORING_MSG_RING_FLAGS_PASS lets the sender set
IORING_CQE_F_32 in the CQE posted to the target ring. That's rejected
for a target that has neither IORING_SETUP_CQE32 nor
IORING_SETUP_CQE_MIXED set, but it's passed on as-is to a CQE32 target.

IORING_CQE_F_32 is only meaningful on a CQE_MIXED ring, where it tells
userspace that the CQE takes two CQ ring entries rather than one. On a
CQE32 ring all CQEs are 32b, each takes a single entry, and the kernel
never sets the flag by itself. Userspace that sizes a CQE by the flag,
like io_uring_cqe_nr() in liburing, advances the CQ head by two for
such a CQE. That either skips the next completion or, if it was the
last one posted, leaves the head one entry past the tail.

The CQE posted to a CQE32 ring is a 32b one regardless, so just clear
the flag for a CQE32 target rather than fail the request.

Cc: stable@kernel.org
Fixes: e26dca67fde1 ("io_uring: add support for IORING_SETUP_CQE_MIXED")
Link: https://github.com/axboe/liburing/pull/1714
Reported-by: Karan Kurani <karankurani3k@gmail.com>
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/msg_ring.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/io_uring/msg_ring.c b/io_uring/msg_ring.c
index 3067c9343991..f5952a34a027 100644
--- a/io_uring/msg_ring.c
+++ b/io_uring/msg_ring.c
@@ -102,11 +102,19 @@ static int io_msg_ring_cqe_flags(struct io_ring_ctx *target_ctx,
 		return 0;
 
 	*flags = msg->cqe_flags;
-	if ((*flags & IORING_CQE_F_32) &&
-	    !(target_ctx->flags & (IORING_SETUP_CQE32 |
-				   IORING_SETUP_CQE_MIXED)))
+	if (!(*flags & IORING_CQE_F_32))
+		return 0;
+	if (target_ctx->flags & IORING_SETUP_CQE_MIXED)
+		return 0;
+	if (!(target_ctx->flags & IORING_SETUP_CQE32))
 		return -EINVAL;
 
+	/*
+	 * All CQEs are 32b on a CQE32 ring and each takes a single CQ ring
+	 * entry. IORING_CQE_F_32 is only posted to CQE_MIXED rings, where it
+	 * tells userspace that the CQE spans two entries. Don't pass it on.
+	 */
+	*flags &= ~IORING_CQE_F_32;
 	return 0;
 }
 
-- 
2.55.0

