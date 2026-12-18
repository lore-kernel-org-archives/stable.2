Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613109;
	b=DwvuwjTOcFPAqkuTicLC8n+mpy1ypqrKvd3OpcmtSe6qv1p3NtmVELpcM/NZ/G0hWc3f
	 7LfJO/ZK7aW/7l2Rw1oZQN60BtvEJxdKt4pDehIFle9UkWEBdgxiZPegfOvJAEMf16/1x
	 qYxiPVr5nTPx6atOsB+c/8uU4Fc7QBlO16X9Hq99ugIForLMIBBCXG5Oe3aKgro2//kzR
	 GK0LScLJaAbDw38MMchW8nKnNoURFTbX6PD4kHg7YYXjs6Ju32EfokJBpkrQhKFdvFIMF
	 1N7MDrV3q8828XQbxEsG6AmMJ8skKpuaSk3YdcW1Yirq1VeY4WftIBLbu0mh7kO2sAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=d3OXiHjpZdyEgp4OJs8oSWGWBLxA43OHfIx5NjnssWg=;
	b=txsTx+rjAL3FZx4IjWMhU0NgyIuJCA9tARO2575lyP+/WzXOdxFLB+wKLiwa8bjo773j
	 if1auyzf5g8V/gYExi+qXfRVQpJKYOAtLFtBr/o7/CTt4si/KM8+cU7dDJXCrjUwONI8g
	 fimPIxQxKOyUqHG7nt26VdkRfULtUA6yL/rjgr2TZ6rxT2D5ed/GItPl/BahUNPxYtioE
	 LikONWN/quaKFCxs3tn3ATn3mORs1dbi4xfKDrT0k4fR5eZPGydkqYXDypmq1C0M0hJee
	 QN+48G2+WeeiX3aYLj+R81OVsKSq2nhd93t5X3wokPteK4il4ZyI7Hyeuof2IOObcUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=kfpMO+dU;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0A52606A332
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 16:58:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0A52606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=kfpMO+dU
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-86588998470so1368091a34.3
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 08:58:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797613108; x=1798217908; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d3OXiHjpZdyEgp4OJs8oSWGWBLxA43OHfIx5NjnssWg=;
        b=kfpMO+dUPOHzlp4/Vw+6GX9qthkz+Ov3/otsVDSDI/9j1l6FiXEXaKPFOOsFX5HCqT
         Z5zybPkkuTN8a9tfxntK7X2M/6gXgjIA+35QuffmnHvpe+M9aEACu3vBoV8jQo05pN32
         d37m5WjgurqX8jHNbjevHX0rzcLA3GJT7znIhNmXuLSy8L4TwV1qT4ac8Dofo2DUSRt3
         JM7y9tXQlKvtwO/yO8nvTQNVDAYHA4IZHvAjiMzMvMXNOlG+Pxtw5zLQRJlSqhhEHfnI
         CWH4TGCLYRxNgxrRmjHF8vKfWpx14zKEsFxKtA4qoEgCaxNwePi/NYiNTawDia9u45Sy
         u72w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613108; x=1798217908;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d3OXiHjpZdyEgp4OJs8oSWGWBLxA43OHfIx5NjnssWg=;
        b=yOrJ2+81zkCwpA7ywjsGAOrA2vP6QoUKqvU8cMS05Kj1PgeRrBt4sSKdTsSZu5g94D
         o/bugMAtHK4M2wFSVefFzVAoUu9DCZuLItbgQHSQSnhSeDW4s/OkhDEcApnlzXXI9tNj
         HQ/Ir1N9a29sSQgpF7y4v5ttulPjfHWBoRmpWTuHQ2xpmAUatXIXxobEIOrLKPDArIhX
         TNl1qKitD+gpshPpTeWanyjRVYmoqwM/eT0fdCxzHnrv10rFkxyfQvyhO1JYOX+Zcp5W
         B0nKv/x/ZwcNHtELhghQLfWwa6LmOw/Hqv08qwLVvhc7R0VNEac2b3Scg6xISsAgosoJ
         M+nA==
X-Gm-Message-State: AB4q+uETg/WsWvdGYWObGwRNjF0NZ9mnyQWnbf4bEC6SoSaAWDrChwN9
	PcqDHSVL38tWnWO9xIytGOGI8fDXnWd036m5GS3SrgRiD1UhUufmKG0TxyHPDlU70Dx3Bxgnd3x
	KzKGfRRY=
X-Gm-Gg: AZFdTZdoe2B9SoS5d0uskOU1SQmQ2D5IYYi5nvFRvz5v5GWRTr4Ao6RWxJN3k9bLbIB
	rur8dWO1Fg648ewaHXAreHbyW1zF0tdEB/vj8sue0lfAAafeBFXih2W1A4Ra/ZlHCRsJSDsCijv
	tCqNvcmh2dzKWwpwND6hZeZcvliV7jiTjL1zAhILTwd6W8fHAEmEyReqllzqpEkQ9DxrbYTbDLb
	AomKGPytPADM5tUFHwP36qP4I+L1yTKy8KsD5iCq7u8otS/nF7GFHvU6KFSTR5EXgdAU506mtCw
	HpgmsMm/JI2FMtYzjGzCrM7uxxeovNIf4Ld5BWpV5h2Js+VEGmNhCqX2RkDD8wvZ4Njn3D0uXvO
	NqHmXC7acMWyNAHjUZSdI+9ghReFhCv4ZgXvv7y1Gqpr6+E2uUcynJa9+t2Cuuw/V9Plj0F7bdD
	RP4Hg9vjPzQfYvg5YE68DOxj57eZkFDZwg1VDP5qJwX1TmZphCPWUlNG6v0cNfy6W+yIY8Y9eig
	2tby8os4Z7AaubAnAHGmAhyGVvqxYPZlQ3o0kVRyGYbeO43SkQyls9TIc/UXdQaf+0l2+yYUFNk
	yUDXtio4HjcnZj5wIR4e3+g8VKq7tnG1rPa71kWrrdmPiw6U7HlXELLlbMv+FRs579pYE8lEBAn
	bat9w+fYRk7bGIaSJ9U0RNpCj5Ssr0S3MeqkBOxTIH83N4IIherr4B9x4Ew==
X-Received: by 2002:a05:6808:c1fa:b0:4e5:c2b4:33a4 with SMTP id 5614622812f47-583c0bbc518mr2229350b6e.50.1797613107908;
        Fri, 18 Dec 2026 08:58:27 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-5824b0dedbdsm5889443b6e.13.2026.12.18.08.58.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:58:26 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 2/7] io_uring: only post the dummy skip CQE on CQE_MIXED rings
Date: Fri, 18 Dec 2026 16:58:16 +0000
Message-ID: <20261218165821.1683067-3-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261218165821.1683067-1-axboe@kernel.dk>
References: <20261218165821.1683067-1-axboe@kernel.dk>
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

From: Hui Peng <benquike@gmail.com>

Commit 2107751744287996a9bbcf40b5055a5b7fe30b5c upstream.

io_cqe_cache_refill() posts a dummy skip CQE when a 32b CQE would
straddle the end of the ring, so the real one can start at offset 0. That
only makes sense on CQE_MIXED rings, where slots are 16b and a 32b CQE
needs two of them back to back. On a CQE32 ring every slot is already
32b, but io_fill_cqe_aux32() still passes cqe32 == true, and the dummy
then gets written at cqes[off] rather than cqes[off << 1], inside another
CQE.

Limit the dummy to CQE_MIXED rings.

Fixes: e26dca67fde1 ("io_uring: add support for IORING_SETUP_CQE_MIXED")
Assisted-by: LLM
Signed-off-by: Hui Peng <benquike@gmail.com>
Link: https://patch.msgid.link/20260919203516.2581409-1-benquike@gmail.com
[axboe: split from Hui's original patch, edited commit message]
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/io_uring.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index da1e0a241052..93eaa2e5df15 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -871,7 +871,8 @@ bool io_cqe_cache_refill(struct io_ring_ctx *ctx, bool overflow, bool cqe32)
 	 * Post dummy CQE if a 32b CQE is needed and there's only room for a
 	 * 16b CQE before the ring wraps.
 	 */
-	if (cqe32 && off + 1 == ctx->cq_entries) {
+	if (cqe32 && (ctx->flags & IORING_SETUP_CQE_MIXED) &&
+	    off + 1 == ctx->cq_entries) {
 		if (!io_fill_nop_cqe(ctx, off))
 			return false;
 		off = 0;
-- 
2.55.0

