Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798256570;
	b=RChmDLzV/EvgpBUujc9g488Qm/cd3ftQE2IvCnSBnEg1GFCvLffVPU2K/QxdXsGvx/m4
	 axubbagCWJx/C1/u8CmqZuujrtc0NPRPaiA5yUcnE168jrXCqcdp07Su3iMw30FHzyFB9
	 F57NWJJ1rSrX4cjfrDEIDZzLQYlJjHOu9V7UWbYBIz+3zPm9c74GWRarFH8lEeokmmjXm
	 hcZRPLvYm7G4Y7t/l4SV+Y2XCpvAFs3G23/KoE1gki9tMeYMTfycWP8u1UOcxSEEwQIpq
	 hQdWJ+9fw9Z4eW6xxQ9hKSzbsVytkOUTmV+UptIYMkc5nHCKovA0LF36zvABBEt7AxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Mv+qu5E1nK8G9US7tfREtkq4Sm8xSxzCuilnDnSMQGM=;
	b=oh8kpcnWLrSGj5c94Ujb8JXuxqd2o3dR6mCwn1bTsiC9YY5IIonla0Nuysv4TDsnA4yK
	 qysjZ28o6L08cZmQLzCCg1FUSWi1SUZaLFrG+dKaIUDkxusdzRtuSpCb3KuVpBLDU8MoV
	 Rlrjd3cQB4gIQuSko9rK/Z/O8wm5U6XEYzznCmyh5rMroDf1taaM3JySSeovqd6gPJazr
	 ib6U7TRyOtMX3Jlhy81ue5NgDbrhkby/PKEGZMJcaTwKthd+DYbycPCxGnsLNyVrd6/ZE
	 IPxXa2Vup9n2JqFZt/BH6yHe+H48ISns5zYiSA9e/vw/XyYmd7gt10zHilInbanb9xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=je03TOwX;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57413606A31F
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:42:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57413606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=je03TOwX
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-866c37181a4so335806a34.2
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:42:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798256569; x=1798861369; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mv+qu5E1nK8G9US7tfREtkq4Sm8xSxzCuilnDnSMQGM=;
        b=je03TOwXEaaPUaoU0QpR1uwDsdFZg9Okpb1+AuI9s1I/nyPAxU8ZNzgqWsCieKCjR4
         lkQ383KiEh8co94wgb7VeFxFh62rEWkvJESIAWjYwxl5q+7lDm05GmkAkHwAyulPxqR8
         HkVjSVL4h3/0o4TG2gCDIkU5ZsG+vEXUUpP5nRVnmXyWGZZZInxLw2+Wpk4ElUtZDhqe
         cj1P/ulQVdFs0G3V3+ZicsSNjlPph4mc0s47j4VYV47IWJaVYMJhTFOHJT+SjZimrbZf
         BSrcUkfBo+j7XY9y1DAKXxMgfow6Kvit6XAciZ9N9T0nDVrpMXJPAp0yy4rhJ/bzlQAf
         68ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798256569; x=1798861369;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mv+qu5E1nK8G9US7tfREtkq4Sm8xSxzCuilnDnSMQGM=;
        b=EMn1l/6mpgKjtmK38j+tOEW8OBNfQgT6cWlbolPKIlAhnKTwogpWR/T587d1nz7WjE
         bZrJZLqR0z2hg5uBAI/HZtjXtigHrP/HWaULydYLfZDhvd7c848csgH+u618hF9HnMWi
         SoDKLNrev8eqILEInQPV4SDMCyXAO3GkyTRj3GzxvVDGCCdVR/7fPV9SmIFWK1P9Puvs
         8Y+Xmct5eUvypwMnSWC6OGYCkTlInJPDUuRKV88SQVzJdSmXCJGLFnLA5xBxlbntRJAH
         Xx52kkiLcHPZ5PVATGRU0LBb2yIXG2f/Q3edEtLJijbMwHk1aQNeiAU5N6IACUJHpQqy
         K3oQ==
X-Gm-Message-State: AB4q+uGiXLGeXndQs0RhQC7iWt6SwvWDeaNQNpMOgfl7I5RDtXN61gsa
	4Nh28BuHOC2v79kV9f5vjf18TClVyDuAu7ZlPJ1l/snXH9gYLllHMkcCoqGviAQi71DcN4OCtno
	ISOWM21U=
X-Gm-Gg: AZFdTZeuNWdXyi8rVGtAdG1LsMo/hMH6hX+qDT44xknwi70oilbKWAfrqaLPgByuoEZ
	F6lxcqdgQwGQPDm4wYyfUD4Roo3axPdNvYFJ9tCeIk+N5j2YJhs7HQmDTOE2bER9KZp0Tyayxoe
	yLFKiM64uwIUg4ay2sDF/UpOsQGXA/AI/dPQyVxinGvWj0Ml7b+a2pophBr2UAMlbeeu9EZhzIa
	rGs7FYjYaZQKzScbq3ogrt6i0PHoZT+1Ts23rymiypUhEvy35kTozJdTGI+TfY8PkNMu5hRRbjc
	q6ZFfGBdpXi2LJnrbJMpcNLEMUZhQWFbZ0qFC2aXfbVU/qNFiSrPBqRTfR6AzuxOmgp8gq1t2e3
	oLwLyo2EWDnNGWrm9eROCE6/P/jkz7UTZrKZ71WvuWEyXE4CkDYLVswGyQbQ2IHmCg31FWD3Rea
	KXHObjPH8ceyyVisN78I9DJZTRArB09mEi3Uf1oXPdufOZArIHBZk24gO/Cr1pFRrVvqe+3lAQe
	nrugHvQISavFn9Y7SV7wChpZvg/QqIZ7uOdcABvgwyCPCrW6DYc3KMljU1xrJq0xpEKCKenTFdf
	Nx+aDl/sdlen9STHMGKAmuX9YCKRDdOZxZenPWasSPXEVv6mfPGY/MiDjpaST93kHmEeBBgn3xA
	76/0qTTl/0UxJRUfkn0ZP4MiajW4t4/YEJ6Aidqqj5kADC9AS8nErZv/4BQ==
X-Received: by 2002:a05:6830:449e:b0:866:5cf7:d33c with SMTP id 46e09a7af769-86684095b87mr10884542a34.25.1798256569315;
        Fri, 25 Dec 2026 19:42:49 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8684b9773f0sm125966a34.13.2026.12.25.19.42.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:42:48 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 08/24] io_uring/zcrx: check the DMA address alignment of large rx buffers
Date: Sat, 26 Dec 2026 03:42:15 +0000
Message-ID: <20261226034232.3326424-9-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226034232.3326424-1-axboe@kernel.dk>
References: <20261226034232.3326424-1-axboe@kernel.dk>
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

From: Hang Zhengyang <hang.zhengyang1010@gmail.com>

Commit 84f45d800ab21560491377806de81f9b3a0abcdb upstream.

With rx_buf_len set, io_area_max_shift() checks that every DMA segment
of the area is a multiple of the buffer size, but not that it starts
aligned to it. io_populate_area_dma() cuts niovs from the segment
start, so they all inherit the misalignment. For example, without an
IOMMU, a 1MB user area that starts 64K into a 2MB huge page is a single
segment. It is accepted with an rx_buf_len of 128K, and its niovs are
only 64K aligned. A dma-buf can have the same layout.

Page pool pages of the rx page order are always aligned to their size.
mlx5 relies on that: it maps rx pages with MTT entries of the rx page
size, a mode it uses only for naturally aligned mappings. devmem
rejects such sg entries when binding a dma-buf with a large rx page
size.

Check the segment address too, so a misaligned area fails registration
with -ERANGE, as a misaligned segment length does.

Found, fixed and tested by Claude Code, I handled the review process.

Fixes: 795663b4d160 ("io_uring/zcrx: implement large rx buffer support")
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Link: https://patch.msgid.link/20261207005157.2228682-1-hang.zhengyang1010@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/zcrx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/io_uring/zcrx.c b/io_uring/zcrx.c
index b026e10c5003..6b83a0c5e1a8 100644
--- a/io_uring/zcrx.c
+++ b/io_uring/zcrx.c
@@ -92,7 +92,7 @@ static int io_area_max_shift(struct io_zcrx_mem *mem)
 	unsigned i;
 
 	for_each_sgtable_dma_sg(sgt, sg, i)
-		shift = min(shift, __ffs(sg_dma_len(sg)));
+		shift = min(shift, __ffs(sg_dma_len(sg) | sg_dma_address(sg)));
 	return shift;
 }
 
-- 
2.55.0

