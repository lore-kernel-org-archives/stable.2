Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199419;
	b=Q26YJHX40S9cxkPdkpKwRYa81ri1zWly8B7ElOmCJFDcyQfEKOQV8sa8tLkdNB6Uy5RV
	 MhQrrvVsQdCzo/bIMjunV/4UmVZmVsfTmXxCcKBuvM3+E20SdaOTvpXWvO+qPKBmHcYuA
	 VByGD/CBX2jBxSgftdlB8UVC6tahKF5x1YbNrbN3XFquptBExCA3Oeve3lrfUQaqkI0dS
	 154U9qsc1IAYHYqvEWshKyMxRPk+GL/G+9fhmRy5kobwWRHGAkuW9KIFnhCRQAw4t3Y3O
	 lWPkFeGKqwLn01eIWMgQT4nL5q8Q0lkFM2vQNs//xJPW3dzZ+t3CEWRJ7Ol45sTQFrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DVsjZ8Ar4SkWcBTCaGpOT8GAOb0TpoRp+lIYPa7tPvQ=;
	b=avHKR6mxNR70iowiS42/XwAnjR44xHzc3JXA+W+QtbIL6WrkPv9d5UqBHJpieNEyz24q
	 0VTR9LUHPmzrCGuMW05JFZu5PFySKq597pJZS0GTbQ5OVtN+J4R1+wcUEvPot4P1yYY1g
	 8cmr639ftXk+BfnldhfA/EFeYnKi0SeX9OTVVpQRrfHdz6+NRwMXUP7bNTjIQh1lbHsmS
	 FDP32vN3MuKD+vB8JkI2BUHjV1vrvJc6POhoDyESmk61/ewxE9PMa7DvuNKW5mDpSryvJ
	 8k6+DNMJwWMBOBMTkotCOxMBMBYtMPB4cDKjqH0uDRH93yN3X1jZZOgNwTiOqmayAgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=pLrCArsc;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4312606A327
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 22:03:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4312606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=pLrCArsc
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-847ac7ccd85so2508626a34.3
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 14:03:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797199417; x=1797804217; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DVsjZ8Ar4SkWcBTCaGpOT8GAOb0TpoRp+lIYPa7tPvQ=;
        b=pLrCArscxN5pyhOEqrOIR20NZGiNaT/8IW/VkW47LGkCK2tmx1sbjxGnEsvCSf0bDS
         dqPhCdJjE9cyX4m+LuGFssI/qLhbcCj7Osv22+c+mzomdIF62hhTrsGu1sEKXVboJIxY
         UtbOqGm5wTTisTzaV+Rs3vdXknIUt7r0O4cy1W5ddygQoZlaI9J/oIHpU2l1VlUfRRJc
         pbdzzu3EcRiGdFSFXqexXHxvpbE40y85LYEgLwmQ2TynZDVQ8uQYQ4XX01wjww1OlStS
         QX7+hqofUVN3a63oxBb9zS7tbAZl4u9osu+biin8ZFno2MriY/OO6Nt71/usL+hmcdc4
         KN5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199417; x=1797804217;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DVsjZ8Ar4SkWcBTCaGpOT8GAOb0TpoRp+lIYPa7tPvQ=;
        b=1CzHbuFDS7OQJqDTqoBoWNgS95/HwliWuTMdj05ZYFYuuK37eE8mSDLUtYgZ9cZ1E7
         /DDOoVI060aW0m/fTmc4SH26LoWEiv6IvB0apT3GunIo+g0lPoqHRpnHk1oWOWdHQvCR
         KzblmTMhBqZNOL5pPURFWxd0mdYwdSr3eW9Izv4ZeEzQAk4WzXhjxeoH7Ujxu4STZXh+
         Wrk2lkjWQ8owzuUaPS0OGFV6D/NLLlYSrKUF0bHiT5nDZUQ2Vhhzw5rBOh53hrA8FQJv
         lCFQrqSaYLdFUBtAO5aeA0zwoeHshnVldh5EtC6BuYEw/CvV3nOiyO0rRnwyUSbiFxJm
         8+hQ==
X-Gm-Message-State: APuU4Z8mLssodk32AGI5pYBmGCTemCeMZADgjRhStxcazG2ZfZV7Y58X
	zBnXZBJIkPkT1dDrLVyB0XMcJb/tK4/q9gVzqix90EdIX2mff50xLabQCqguXti3KTlSPlXhlDy
	UDFzXLxo=
X-Gm-Gg: AZFdTZfxjNjr7ypKCjJYiIlgwpFJJ7MlfwrGTW0W7FgbBqocUoH8+3MyEnzrSizDQ62
	E7hgCCig7Cmu6zquWTlO+EfQDdb2iJl0AlmVbZpcibS7qKX6Sws4YEP3EKU1N/Jhimw+21shtvu
	UOpWTIi4dah0JqzJHs+VTw6iuKlzl3zMfusoa5IQxbQNkoYZYrW5ch6VdJofi5G+kAjaD5pkeYU
	6i6WfUasvoA3I6pDk2t6Hv6pwBc+Xh9W0SBGtZfh/BdUHnKYRJ1zz+g4HP2hEX7wFZyphgH9bMB
	a52Asf/kzRu6cK3oVmCWUhY41HEOmVfow5OeTlwOw5ENucAJRf6HYhVRGYeIsC6oqS90idCRCZQ
	R0SDFfC9QZhW37hujpYB2EbINGYD/kMzl5Zq+j43qZjOXCqC7qsq1igUjxShC9DCAbBMLzpemge
	BLGHiA1EnndErAcpo1Fpme1VIxJSQ97/hD/55PVuXhwTQiZGDKtKH4Uiqn41tago+NoemdXSCyg
	H/aT3BxPyjDY6x3JQxfuULpzkNQXPfNT5WOx32k5coBBM96P9++bYTESfw0FCzkOJLrhcmW5S//
	XTVEODgNJWdktZ7TnbTH7K+vgexPjW3hF0J2luAsy1g/wdn5m9QvjdJjvWeAMomUYwh8kAbOuVM
	GF37rjgrrh38hvRqkcabR2NQ5YZ/4BZFkyIEI
X-Received: by 2002:a05:6830:2e05:b0:863:7bc2:478 with SMTP id 46e09a7af769-8646f55284bmr9039184a34.3.1797199417633;
        Sun, 13 Dec 2026 14:03:37 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd10225sm4220173a34.6.2026.12.13.14.03.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:03:36 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 4/5] io_uring: don't vmap single page regions
Date: Sun, 13 Dec 2026 22:03:28 +0000
Message-ID: <20261213220329.2620146-5-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261213220329.2620146-1-axboe@kernel.dk>
References: <20261213220329.2620146-1-axboe@kernel.dk>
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

From: Pavel Begunkov <asml.silence@gmail.com>

Commit de3b9e2e48190be28473ea84c384bc64931facf7 upstream.

When io_check_coalesce_buffer() meets a single page buffer it bails out
and tells that it can be coalesced. That's fine for registered buffers
as io_coalesce_buffer() wouldn't change anything, but the region code
now uses the function to decided on whether to vmap the buffer or not.

Report that a single page buffer is trivially coalescable and let
io_sqe_buffer_register() to filter them.

Fixes: c4d0ac1c1567 ("io_uring/memmap: optimise single folio regions")
Signed-off-by: Pavel Begunkov <asml.silence@gmail.com>
Link: https://lore.kernel.org/r/cb83e053f318857068447d40c95becebcd8aeced.1733689833.git.asml.silence@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/rsrc.c | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/io_uring/rsrc.c b/io_uring/rsrc.c
index d9cddd162a8d..5c6eb332c246 100644
--- a/io_uring/rsrc.c
+++ b/io_uring/rsrc.c
@@ -926,15 +926,10 @@ bool io_check_coalesce_buffer(struct page **page_array, int nr_pages,
 	unsigned int count = 1, nr_folios = 1;
 	int i;
 
-	if (nr_pages <= 1)
-		return false;
-
 	data->nr_pages_mid = folio_nr_pages(folio);
-	if (data->nr_pages_mid == 1)
-		return false;
-
 	data->folio_shift = folio_shift(folio);
 	data->first_folio_page_idx = folio_page_idx(folio, page_array[0]);
+
 	/*
 	 * Check if pages are contiguous inside a folio, and all folios have
 	 * the same page count except for the head and tail.
@@ -997,8 +992,10 @@ static int io_sqe_buffer_register(struct io_ring_ctx *ctx, struct iovec *iov,
 	}
 
 	/* If it's huge page(s), try to coalesce them into fewer bvec entries */
-	if (io_check_coalesce_buffer(pages, nr_pages, &data))
-		coalesced = io_coalesce_buffer(&pages, &nr_pages, &data);
+	if (nr_pages > 1 && io_check_coalesce_buffer(pages, nr_pages, &data)) {
+		if (data.nr_pages_mid != 1)
+			coalesced = io_coalesce_buffer(&pages, &nr_pages, &data);
+	}
 
 	imu = kvmalloc(struct_size(imu, bvec, nr_pages), GFP_KERNEL_ACCOUNT);
 	if (!imu)
-- 
2.55.0

