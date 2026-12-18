Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613088;
	b=xlO32hZ3YmWuZHb/6N6WRbmfNDfyCQqQQRWTInchzJvTTSk/W8qpNIEWAk8cnVOLynUr
	 aOrb4yRv7aKXeYIxlRjsku6fGNlxbg4TiVEANvWYLds1OFbn9b3J6QstIaS+CcnL7VCil
	 17WsSI8IAQfb/ksbA5kVJiPsab7tz7R6FUUeFfu61oXVqh/GtIsKEpbVE1v95PHELcF67
	 iz8Ui08R2A/yfURrDL+0HJ6sdbi5GwGbx9q1fTU0qulld6OJc3sgfEzsShPxe2GulodZr
	 aYmwbi+zMUZ/igd0KldVCNGcgf34mNltYFsvqLqsYHrKMEIL1zIW+/hULESJ01Z6TlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gS7RMvPOAfQfuRBHkMR/+eVWlfO+ID/M45fTXQZ3I40=;
	b=OMLizwMyGNOM+RgcLoRvgckjrGeQiqtVxPvILgi8pGlnoWUClzv+4No4yvUCiT173t0p
	 0bCKRAx15HQ7azo4i6D8mhvGS46TngmgbFRJWTMsJ8oM5MPN2LekphyqZRk6jrYz9IynZ
	 /4k2014+4n253V1DJiypoHd4znK9WQ2TGsXgztvTLbhgNLL5nnXCklMX7ZxidTH6oQUDj
	 43SIhWo/snWAu9kMD1VzamicvCX941ph8nnMDSpyA9SWK4WJ1QwwXFJUYzTT7g+QToSlr
	 2IaxTefY4sJHTcca4z2tBluC1bU+CqfGerebGvGwP6h1DTAOhuxZTv4BXcy8ZF56ydQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="SeF/fwG1";
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 669CE606A332
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 16:58:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 669CE606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=SeF/fwG1
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-70b875f6f1fso1913041eaf.2
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 08:58:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797613087; x=1798217887; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gS7RMvPOAfQfuRBHkMR/+eVWlfO+ID/M45fTXQZ3I40=;
        b=SeF/fwG1mN/S37HKzVt41wb0dNSP9FTpArCNUQhnwlKpRPZNpkAoPB3ESvp+8oQ2GC
         cJl6g/pW3Y6xTifdfU0H2AXkCEsowdOz6jniP9Bid3kFCSIJBVGl38eM0CCYWnkNjbG9
         aU7gj8TNcOT1M553YF3orhHwWB5OZ+5zecDe36yBqKx1Id5tGIRSscKbBsK10DrsMVyt
         YZeSQcSG/YCYzBGkYGde2tT1UtaDWDkkrjhXrvKbfDL6cXh7sX96HCU+swchuGaj+gXQ
         jZfCuk1UZb3MMP4KQJS7HBsro2sUXwDbqq07HORVfzWZsHbITBmTYgmc5eFrRWIHTb1+
         RXbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613087; x=1798217887;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gS7RMvPOAfQfuRBHkMR/+eVWlfO+ID/M45fTXQZ3I40=;
        b=R3b36YlNEaRfstRmfCXeWfFi6mF5Xtxfo3hBgdk+3wngrjX0ZfWdrHzWQmlqdxyOI4
         aaS/jFwmi/HqHzt095B5YknKxdttOjFesE7SW0I3FTSmd2Sjcp/gtRx4iOB0SZ2YqyYW
         LjSknzQwz2sJMf6gvoGXai1RKnn0Ionfxu7mUVGFe/7+Z8SgZMq3B1gpWr6fvD+UAkWW
         1HaYWQKMo5w/M6Lyh1KNgclnix/MYVbZkldVfLEB1yY/pknKS06b3hrG1sD0wcClOTm1
         vmdURg32/TEdoiMS76NLH9JpolbN3HAFtrYkcDRs8Yd/lnikErd3Gng2TRkWYT9Rk3CY
         qrlg==
X-Gm-Message-State: AB4q+uGNzcHzzAXWH2+h/0qj67zokUEZvd+JcmbVDKln9IiUvUBtrv4I
	bjLZJSIx5aqPOJCa/e43cINffklvhvMlLsXXcejTdUo4e0ZGJ+tFjXfxPElzxIfTehvrvxfYLch
	i8xOtBDQ=
X-Gm-Gg: AZFdTZd74HYTrAEbYzJvXjvZ68kwyIklrEIIyubxdtNfuq4EeZZ6RGp0Yj3IEivsgp8
	NwgrVrhArR/phqOJS1Lei4XIIGUbHZxxIbPlfNTzfGsVTF/remJBWIqTdIk7ep+mLP5BLl4L/v9
	w9mtUr00meVyxwI5Ll4VDaO+rjGJi4RZ2PPfXB4q3m1V0ZS0vBZ6Ex3gr2qJ6UN3V9QbrH8itTw
	lOU0QrkMALXSwjhQU4MCroWGSgmuZmo5VbXtmYDmZBrVVQ1cyfj4PMU85oSYsLOtIW5PhN3EP+T
	/INGps72yNeaX9mPg0JmYjDjAJozbWXEFma+pCAPvS57xMFXk9QpyyfR9EAbBzpVgji4zartMpv
	mtDhsmKZZfNzU2UsPpiP22DQTVF69TuCYq/Qc1EmKlH1vAz9Xts04VqBM3upK/QUCsD4OD9RETx
	qbb1q0ur6IzeQzFwjgCf4849NvTL09jPrHx7bLLbdKEkrM20qjsQhWjjkn/uBrclT1Q9TjIs8PX
	lnabeGVew52asmcNEUybEOFWQbuyoX+WMq4ygt80VAmLMZhMo5sBL2sqLUChBR7UXq/NwB8TDuq
	yR/1Y0Mae780gtPFNjLDthrg9kzYxJ18FbindGkAL9ZNaYirNz8NWgQ8QuAoVtpOrMpNgwMulmu
	KMf2kTCw5xH37X5YUbHaLFX7Mnq8jGENCPY3kCb4IfZSl/zm+ePBls1WDng==
X-Received: by 2002:a05:6820:1393:b0:71b:5ec8:ce32 with SMTP id 006d021491bc7-72a2a69bb8bmr1861119eaf.65.1797613087486;
        Fri, 18 Dec 2026 08:58:07 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa146602sm11042072eaf.1.2026.12.18.08.58.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:58:06 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 1/4] io_uring: check for room before posting the dummy skip CQE
Date: Fri, 18 Dec 2026 16:58:01 +0000
Message-ID: <20261218165804.1625064-2-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261218165804.1625064-1-axboe@kernel.dk>
References: <20261218165804.1625064-1-axboe@kernel.dk>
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

Commit 4f3c7512553344c8bc35f9e4f4d307c28ab82645 upstream.

Posting the dummy skip CQE at the end of a CQE_MIXED ring needs 3 free
slots, one for the dummy and two for the 32b CQE it makes room for. With
fewer than that, the dummy gets posted and the 32b allocation then fails
right after and goes to overflow, having wasted a slot for nothing.

Check up front that there's room for both.

Fixes: e26dca67fde1 ("io_uring: add support for IORING_SETUP_CQE_MIXED")
Assisted-by: LLM
Signed-off-by: Hui Peng <benquike@gmail.com>
Link: https://patch.msgid.link/20260919203516.2581409-1-benquike@gmail.com
[axboe: split from Hui's original patch, edited commit message]
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/io_uring.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index 67afa59a1d40..5c9bcacb2f2c 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -804,6 +804,9 @@ bool io_cqe_cache_refill(struct io_ring_ctx *ctx, bool overflow, bool cqe32)
 	 */
 	if (cqe32 && (ctx->flags & IORING_SETUP_CQE_MIXED) &&
 	    off + 1 == ctx->cq_entries) {
+		/* one for the dummy CQE, two for the 32b CQE itself */
+		if (ctx->cq_entries - io_cqring_queued(ctx) < 3)
+			return false;
 		if (!io_fill_nop_cqe(ctx, off))
 			return false;
 		off = 0;
-- 
2.55.0

