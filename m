Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833837;
	b=5fkukzyX+G9etE5STB3opRxvxLE1xx0cU5Tg05TOfUpdHhp4nDT53P3GgxP0ozRwYJaW
	 Hx4G9l44dW8/aIDMNIm3yqFKYF33OPo1cCskf6/H4xFQTzyg/sYjvdL+nujM7NqGgpuQ7
	 n+jNg7ppmGbremQbPZsyWTLK4V5u0Zdnd1MIn0Zo2v736cl5zhKeqbGDjK+se8ePXxbGe
	 X/LT7vuZlkmTzKACKmT5FqWn05HjAxVEluDupenLWEE9fWjCW3+3T+WCriMwaeft7b9Y1
	 5zgvFETsbHDjp7Pxnx+/omMACQyMDJIvrLtkqVx7gzB4q+sZ52yarnZ6EnE687oRemQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DGD9GoWBunOUss3LROvJPrIE9R3EXFr8pXkZxco+ClE=;
	b=e5br0h/GCHSC9TMB35JGWr0529X88FCOwl+OJ11UV6o3UvPXkZI6LUbkNxgaCmWVFF+W
	 mDdFLyMpFVg9UkNIuixBLsWPmKF2PUvHdzz7tT7tMETHLZeMF3b2bVhRiXfV8s4sWb1Q1
	 p7uLwLSBBcYfApBaDzzc65JSRkL6j66DbrIXabmLN8QLDH5nk/NlV2EpEmWU/9jUmBcmY
	 zWKm/CPVByerCSFiq1i297eXQBAYuMoVGJUkTakUdBabbgPJFoFUDiRqNcghfXL6IO7YJ
	 dA0q0mNaRqhu/iroF1Um6IOAYdXY2mkKS3YG/M/tw0GZuPdbaCnjm8Bxri5EEs6OJNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ghRaqkhb;
	arc=none smtp.remote-ip=209.85.160.48
Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C45C6606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:03:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C45C6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ghRaqkhb
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-523fa40cc10so4623717fac.2
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:03:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833836; x=1799438636; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DGD9GoWBunOUss3LROvJPrIE9R3EXFr8pXkZxco+ClE=;
        b=ghRaqkhbNyN+FhrQzWLvV6YAOflfCGrttrWRgCKph3NP/BivoX7zTKi659vyktGM8B
         47nyY8/GGO/1/MxgmaH2xJYFg/mqwGxfpU/JEInh1PLqL0TARWGD27svzB9drdnDrTB+
         FXISe/2qzqDK/hMuFK/GzRfkct0I00GjjbK6q1Wee3V92iThvDTksi5FY885KSOnDDAs
         ojQnekROmh2SnfI3to+yh/aJqOhHGjnH4HpmzwSUrOhQ1szJz4j3/M+bqNPKj/E8q+70
         mx7z1hG5B3NUIuhcL0k0QzOTz3Cpi9xTPjjvcHJcCHULj6Tt8/kVMx4/FX2R544rHxYF
         t8CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833836; x=1799438636;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DGD9GoWBunOUss3LROvJPrIE9R3EXFr8pXkZxco+ClE=;
        b=NxmoOgsn2zyFW5xlfkCsbjCvJVd18miaz1B0erdwztvAdP+D/4DbyKfYOxfvZH05vl
         G0h9dypFlTG7pzjnzUHGEFqlqcNjcUeth6mAQCQcen2hF6FuAiejF38a9zIQlw9leXEA
         AaHUSP3d9+fxlhIIVaux62oly1ri74aITQTCCA4cMoMIuZwdZIkSULmRTiJx6TUucMFv
         FK14/tni7CxWNklI8/Hg0KMM8XfVIeHFfZEEGdAmVRnMLqXk84UWpMZ6RO8N8aMuyPLx
         Iz1MoOrYiuFuB64GUc7Ys8FnI4n25Jghj8cJL69KjWKaYKhkuaU5wr2UoGQkeqBj3UQW
         bnCw==
X-Gm-Message-State: AB4q+uE61441u05XoEF6HzuZMsngjd/NiYwD4Pnd2vjf6nZFA8lxIwuU
	bgLhEWTMUI7o7MnJEAuj7X492UkUgjiQp12YNNby1VA05c98WmfioNDaCRf9eHGN3X7FQnXbUaK
	eYjOYtIY=
X-Gm-Gg: AZFdTZct8ncnQw0LMjuy4wHX10gM2r3WWr0GD8U7LbXkfOC3XIVn/eSTQ+l/hBE7aNJ
	MV7fRYuFSU9RlmLqMJ7tHjcQVaedSNwmAT84ldih2GnRehOg39ef0L8k4AfqngsvVo8fSg9x5uM
	8aC3W+fCk/daZuAMRtdabpm3rBlLTYHl8WwUMk1ni8V1frxMBwB+9jsazBTvlIxuFGBkrpw29S/
	iNjlrERg1A048h40g++4QEpoyHft8NZFlAoXa7Dhj8bvZZ9OURc8FZgStTwuhFZ1Iu3drsBV+t4
	c9MPXo7Xp6YYEB2oMcs4RNQpq44a3CJe8xaz+nwTkjwUDXVVl4niT6b/qbhRELX/Sld2D6kzm4t
	2+BNrm7qG0I3Wq/fwNGc4yjndmnE6q4VYqWPX1kwWs/cbsaXpBN2KPrvCEva4tyFuPyrBgBMJGa
	c/H24/Iy0YW0Quw7+wD4FDZLm2BcpdGttxG+FTlOVYJLLYXuMH09O3r+NoskoZfoLM4ffSPZ/bJ
	V3eglYWtiJZEbvv37tsLf/GSoOounbMncLGVhcK3+FteC4AlaNpq0aSzjgGwLXpxY7y61xllfvQ
	oeFvjCFq2AKdX5EIbyissReAh50SeoF2yKqWiPJ7SkHrb93Jz34UkeTpjU+6h/nL1fPmg/jVcRr
	ipnr1Qy03Zfh0Br68tgb3zSQg83TqSiSGE3w9192dtqnbHsq96+VVI41KtvrO8X2zEsdN9v3MJT
	/Cttc=
X-Received: by 2002:a05:6870:e88:b0:4a8:bbb0:bcaf with SMTP id 586e51a60fabf-51a77027af6mr28345689fac.27.1798833835752;
        Fri, 01 Jan 2027 12:03:55 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5220f0d9bc2sm24484373fac.8.2027.01.01.12.03.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:03:54 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 06/13] io_uring: don't get stuck on a 32b CQE in a 2 entry CQE_MIXED ring
Date: Fri,  1 Jan 2027 20:03:33 +0000
Message-ID: <20270101200340.2877106-7-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200340.2877106-1-axboe@kernel.dk>
References: <20270101200340.2877106-1-axboe@kernel.dk>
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

From: Sidong Yang <sidong.yang@furiosa.ai>

Commit b8d0f9b9c426a4a647e4292f1ac5c79f8f5d0244 upstream.

A 32b CQE doesn't fit in the last entry of a CQE_MIXED ring, a dummy CQE
is posted there first. Since commit 4f3c75125533 ("io_uring: check for
room before posting the dummy skip CQE") that is only done if 3 entries
are free, one for the dummy CQE and two for the 32b CQE.

A ring can have just 2 CQ entries, which is what setting up a CQE_MIXED
ring with a single SQ entry gives. If a 32b CQE is posted when the tail is
at the second entry, the check fails no matter how much the application
reaps. The CQE goes to the overflow list and is never flushed. As pending
overflows force later CQEs to overflow too, no completion is ever posted
to that ring again.

Cap the number of entries needed at the size of the ring. With 2 entries,
the dummy CQE is posted once the ring is empty, and the 32b CQE follows
from the overflow list after the application has reaped that. Larger rings
are not affected.

Fixes: 4f3c75125533 ("io_uring: check for room before posting the dummy skip CQE")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Sidong Yang <sidong.yang@furiosa.ai>
Link: https://patch.msgid.link/20261225032131.1539912-1-sidong.yang@furiosa.ai
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/io_uring.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index 96c50b52f7e5..885452c9c695 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -873,8 +873,13 @@ bool io_cqe_cache_refill(struct io_ring_ctx *ctx, bool overflow, bool cqe32)
 	 */
 	if (cqe32 && (ctx->flags & IORING_SETUP_CQE_MIXED) &&
 	    off + 1 == ctx->cq_entries) {
-		/* one for the dummy CQE, two for the 32b CQE itself */
-		if (ctx->cq_entries - io_cqring_queued(ctx) < 3)
+		/*
+		 * One for the dummy CQE, two for the 32b CQE itself. A ring
+		 * with only two entries never has that many, it has to post
+		 * the dummy CQE first and get to the 32b CQE later.
+		 */
+		if (ctx->cq_entries - io_cqring_queued(ctx) <
+		    min(3U, ctx->cq_entries))
 			return false;
 		if (!io_fill_nop_cqe(ctx, off))
 			return false;
-- 
2.55.0

