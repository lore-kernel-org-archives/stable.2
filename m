Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613113;
	b=EllgDdwJUo6go9jJ3DO5C8ejXKiC0onVCAtHe8t+1xkCEYk+9XkqbRmMjoH6i12ycEee
	 VL+GHQg7mhUpRDloORfWwvhO1rLeVlSveR/lghkyreULgQwuNu/K0G5X6L8cjsutBdfmA
	 hGOlMbJsL5sSecbRArEvFTaHCH7MLhEaNAKHNf1g0yrw71h7R54sPbcHLhoPKE0W58e2p
	 wucWnH7AUpcKAF8FvT2mBp126moV5up6B5bZr3BnrTdzWNs6yXgyT7Q9IdrM8JliNabSA
	 BaV28scNBfJ7a6x9amX7LoPdOmoWN53JWPv7c0mRuaP0iO9Z4OvX4upoag6H80hrkVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613113;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jJuQXa3OqdsqCQhf7HZrWNj6GEljxzfclyXVSqBXsPE=;
	b=qkSTyByLCsI/EYdLOnsDy6gRLIHZbdEb50M3Ml9ezUsgQjaeUntCpLMC1vaEJKe8z+l3
	 txe/l5PCI7M7vrdFXBkSd7tDc75oqurcmcFNLmhFD3dJvuxgTTZjqdGRCqk9VjG+pjx2S
	 z0Su1sdSnp22IkmvEQ+vXOUYTXTW3aTpDD1VBwNr76MD0UI8DaMgD2uIzYrHE3m6Dp8Xv
	 bH5S8B9ET2LQOtd1F33ew3El4rUKUhbGlT/8aGzWLnGAOiiTi9KwD9tjdrlqOh7ViyO64
	 DXo6728qmlSh3Kx6kE52jeRKmzGj0zgI26l42rGc8EPrvox/N4zZzY3Rtid1Lh9WYbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=bC+VwrBJ;
	arc=none smtp.remote-ip=209.85.167.181
Received: from mail-oi1-f181.google.com (mail-oi1-f181.google.com [209.85.167.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7611D606A688
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 16:58:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7611D606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=bC+VwrBJ
Received: by mail-oi1-f181.google.com with SMTP id 5614622812f47-58420540a1cso345483b6e.2
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 08:58:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797613112; x=1798217912; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jJuQXa3OqdsqCQhf7HZrWNj6GEljxzfclyXVSqBXsPE=;
        b=bC+VwrBJWbZj4LB6AV1SG20xU6IIzEg5uJcD1j/gL6q7LqTV8RGketBSXxh+exjt49
         psbmw0NVFKdc+0oShFseLie6MSWGVQHBbKVy4l/tpIfPujppy43x0rjTRFqDDl0RC1aV
         V5wD6SQw6kQDSf4rV0o7MS8oBy36O3FxGkT+h6Ou88dJxvBDTBJx+nsYS4B/s1HrS/xi
         UyXvcn7vUlFeFdY/xGQA8n1XWr3li84JA+U9vLK5gwR49ZZ2VekZm/dQTUrA109keCq5
         t4+LSUW/+SpA2/sS+okk6FN7QmuBdZooxbZ/ewECCeCLLDGN1fhWjVvPT9z0jaig8O1v
         p7XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613112; x=1798217912;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jJuQXa3OqdsqCQhf7HZrWNj6GEljxzfclyXVSqBXsPE=;
        b=WyH37RhkAbvX7Ih2Wfp7r5NfsMsQu0xcLdcs7Xqm88SXJXDqYDlBjTRVuQVLrNsQqk
         ZCQQ3CKrjXSvuQYOQ4bpHzw14T6b0LLRUcMTp1W7BkYMc1i/ca4r5HA8/SEz34ljU3eu
         I6taiERSIcqze5yjiKGVlvmk1nOVzRyFX/w0tD5XNq8BROfja+IUOqvwm64m/DUg21AN
         sw5C/kQv0+OL4G3oMLbSmxm+7oYV7lH7BNJe6dsjEwwP4m9bxnEK7t/HXXuKonk8x+W/
         TXXYvK90eBFDOiXaptlWDuCVU6OuBq5Kz2vDx8H1Kf5wAlNGDR/+gC2vnezvSPQ07XNP
         wBug==
X-Gm-Message-State: AB4q+uE6YRkGCqgkgRIkhtFIRtu0WCiazowIaoZQguyVroKJvSOtRpEM
	13AdtUSYah1pMnqSWRsXip15QVYg2uZg9X8kh5IwGP0hJ8gt4UcdIggoKIMGrnfFqIKTPXVfb3E
	vI49fuhQ=
X-Gm-Gg: AZFdTZeLlLTm5JyGrFa6HOeNK6nZhi/rThgAdrF3nYU1sSD6uehAudoceBFMQapckhT
	iN7z1YoYeejUPYL/a87kEO7GS1IuUKtWV4v8Z3k32FWZ1AXec9ucljV1+rfrZ/+t5/e8bwOYGDO
	vT4KzgwVLFswiuL8g3npuu2oqqzc4YyNBK0uXGcQtDB3im0EFdBL60pazyY3cpfNr/ATrBnra0e
	V3gvjS7zHrLAsnkF3NFE6ube9vU/ilqIjiFYTZgMLeBQ67RR/P4cK+u7Hbt6wZUDoAQv0kC0o5m
	k0gQI+1nWHNwkdsC9IUfhfk+eXlSz2yl+cEwlJN0kdoOzygCM4WxxrQjyxfz91dJWRKBWGQhZiF
	JsLTZZo03ncZIQyr2Y2O9MzgstbZmGwzEZ+MplqP5wjSynnQ71YR9C8VDsd6wVuxzbTALIId7CG
	KW6XkzJM3IfKpQ85VmQ3QxKfZva0WGY1YhbUeEd+4Zos/3o9fBCEbszBUTISLMriq35W7GiEz28
	3QRzD71O6ZFV8LzMRQ3KMr0FovuB9ZaPs8e6Uyeu+tFMZ8gBb5YaomdGFsgevbaPZQEIaT5XvYY
	vwIPtD8grDJ2MnlALeXyUjnl0LzfN6UZKXecE1KX/z1kpkgaXsZ36gzusOJvfvVWvkbICA6we5y
	4p+wESyoG6u47DVrS0wmJcKzTeunasrNXbcubz0pqQmoMNQOCZzDTn/ZDGA==
X-Received: by 2002:a05:6808:c2bd:b0:57f:d85:2393 with SMTP id 5614622812f47-583bcc42f5cmr2229435b6e.8.1797613112636;
        Fri, 18 Dec 2026 08:58:32 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-5824b0dedbdsm5889443b6e.13.2026.12.18.08.58.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:58:31 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 5/7] io_uring: check for room before posting the dummy skip CQE
Date: Fri, 18 Dec 2026 16:58:19 +0000
Message-ID: <20261218165821.1683067-6-axboe@kernel.dk>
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
index 56b376cf75d5..b7877d43d027 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -873,6 +873,9 @@ bool io_cqe_cache_refill(struct io_ring_ctx *ctx, bool overflow, bool cqe32)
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

