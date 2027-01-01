Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833906;
	b=X4uHaJIGYaGFx9Yiq2F9Mvd0LR3tI3tA3T6W5kIASGznSZ5utrgFT70xscSFDepQFBzm
	 gp3zMKE1Jn7f/g1GWWyi9ByFoROmuqXt/O5qn5S6Z58/Rktx+9MtUxWQmtiEFET7qGMGw
	 WEfpqH4EZBAyxXR/XKsbn7ujSX97EwzDaU6T8gyrpGK+nKzpHnp+oBnJ5qXF+uGhiFMIC
	 xhRZgOsGYd7FUHB2UQHMwyujnPuxUDaXJnJS/23Yr5rgqeF3W9PWHQjyQJt+tAfB4jWjS
	 No7fMglRVrotXUM6dYbXkW/NMLcYfixeFAgzujIPLgeAQEcJ3baOxG1RWqogEk1CD1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Lryco8wU/GhkT/qxA6kL5HV+dsF0SZDZb3Joavas29E=;
	b=yQ9AJHarZQgB+Q8viwkDzI3ymP7EK/RZGGHzXrqwcPbURHtjdb0sCYyHeTBUIsTFDHSf
	 xMZZBP8qQkBBg1dpsd5326fHfKhpjFkzgiB5oCzENWv4fu3HMAMB7/bOhiqyncRz5DGFD
	 hkttuuptSMqvdG+giVq3nuN1eQCsUN+Lfaypm9816D6W17YrFMRtTrXcGSwL5r0dO0qF/
	 9BSPsYM24YgekSFpnqQwaJX8ePTamsb2Uz+91PmlGxobz5Y3Oj+iCAoV4kbfjruu3iFSr
	 UX31kK7Ss/g7IY5JzRzbIeNJlNHB6fHTETgjkS7hNEp5GHHVwr5ntFZyP7KAbkLyTiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=YDH65jK7;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFB78606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:05:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFB78606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=YDH65jK7
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-8654be80da9so6921298a34.2
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:05:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833905; x=1799438705; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lryco8wU/GhkT/qxA6kL5HV+dsF0SZDZb3Joavas29E=;
        b=YDH65jK71xwaw3JTcXP6tEXPvQVMf0RJ5VmPI8xXVP3/71zaRqZYOI5sJRa8g1LGne
         vBJMRA+4e5ajuJNjdpF20ATbzN9ajSDR2NpgZvccHHYDUdW4625NJ6pwtNOfE2U2L6A+
         QX4R0pGLAkgs/wjqSrChqbgmSouCfQzWRpulw6sMYkg85vKo4fzNR112MkStzTquR84i
         xYKdicyQjQmAOLhJdZi1AL6sBK/bOy5Ut8s0g0+IbEUe+vFFBpqhcpAQ+9dOswYnyo4o
         X2bL4OWfqezElStYfUqs0v8lKtW6oPf2dDmOzR7+WsIi4gb/YksIRv2BZrtt4cb9h635
         Qbjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833905; x=1799438705;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lryco8wU/GhkT/qxA6kL5HV+dsF0SZDZb3Joavas29E=;
        b=PV6YqwIACPBHoMh4aEA+AURm+zUnrCS9fyIFWVNmQlfYzDmtTSKZWKE7crlzw3czFj
         RT9ASTcDfZW+HPtC1PZkRclZ2OFpaN0zr6/COO4pheEI3c8EXshrq/wccrXtOF7oKBwz
         H/sZN5qWCk4zOLt6QVcMwuIHK0KllGOyygMzav6t0I4YX7y/PIFKvGn2r9+GZz7j/5oX
         x05S3HA0vUJzHqr7vTnbd2jiLQOEqSWaUhIRq/0o40Dbj6dnyxg6Ecp5Ez0jvUQNm+wT
         MZa9Rxcilj1BnqIqBzJOGWfc1X685h6jNIl2BgvrvjqOCvhn6eK2Jj4MjWidW7X5a6MX
         f6Jw==
X-Gm-Message-State: AB4q+uEZh9Ynmc5zQuMvO6v/Ob5W7R5e21GxvZJKTpfFvKdWLUlguCvf
	c8EQKu+sETan8UBC0UggwrvSjbcUfMSLMvMOv7nDum1Pp9qJspQrG+9EVmS3NhUelaDz7nE531k
	djYLgcMk=
X-Gm-Gg: AZFdTZdaXnCZR8LF93hO6YKDVgvpBFZs69y9hkkPhGwOqbsaeZL20dA37QQtK7hKnoz
	zd79yDO0NSWsMNHBtRf8g0JrTd2DR24l8/n20RgYErjwfEoGwQGaM3ZQbDPoQ+29xsNOIgSiHmY
	/rdtbVAK1fq0kUcPTEB2yvCeN3YSoRgyl7KtZuqA/Qy+hfebui5MkIUIQIL43q3s15fEpwJTmBS
	TzMg2PuaK4MMv5F03wdog5pohmja98uvR0JI63Ki5A6eWHgUS0guXYeJDgJ4VzKtHjsPVqKu4wC
	RYIX1GDAnrlHdC/kpfQLtkDZEoc13iz7Sf6f5s1IPjKmB3LbwPC9AOeFven/SBfM8/w2TiUm4WS
	FbewtjQ9rglUV1pduq8bpMWiGDn1uL2eUebw09/wusgIqj6iovfd2FEAtmoN6qtLNkaQ/x+I9rp
	PqP55mnnJLePvngHHMYZMmF+THHfA/SFLTK5SHqisfDm7VaVH9PZ4IkmEY7HlKVlmAdGxuRKU9f
	Z56/RSXD7sr43lzaxhe8u9ytFfgpRBnhXhg2bFoobv1EdlMFH6qBwqZLY3mHa+r++FmoOUuG3ui
	Im+h9dSkqi5x6hXsF9wwyhCZjivjPnUnNeSnwYd4NBUpqwhPoYmJXLWLRDNQRhrs0bCSldXaOAw
	P3GWTEIQQAgRZ/P27VwuXyyciyzM17f2x8f2lcfPDEsqa5ySVyvfSXf9Oew==
X-Received: by 2002:a05:6808:c12d:b0:589:6b54:fa94 with SMTP id 5614622812f47-589a38621dbmr29549183b6e.51.1798833904940;
        Fri, 01 Jan 2027 12:05:04 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58942ed8d15sm24216699b6e.10.2027.01.01.12.05.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:05:04 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 09/21] io_uring/msg_ring: don't pass IORING_CQE_F_32 to CQE32 rings
Date: Fri,  1 Jan 2027 20:04:34 +0000
Message-ID: <20270101200446.2885154-10-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200446.2885154-1-axboe@kernel.dk>
References: <20270101200446.2885154-1-axboe@kernel.dk>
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

