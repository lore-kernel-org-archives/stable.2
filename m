Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910649;
	b=SUonApS3gyBmGpSF+YZpU/uQaWq8CqOa4hN/Q52MflguoawdYckSnsQp4hKRetqJi9Ys
	 Shb3WUp/4FWXb1xz8QmJ5aD0MhaUoEr0cBT63xQLU+LAV0llKv184UXTMdIUC7s8zXc5M
	 LW5sSM1GQm6ceSMVogkdBVDPljmqFR8XYMfZ2oJF5AzojdcY9XWvgHeFW/oIdHN1Gihxn
	 M/Q6ZnCLABtLKSqI3H5/z0rh+5RQwnd47S8V4nGrtGqPOvvBcOixyjgH9fl60pvCi5gVk
	 NrYMxr6LQREnA+9OJBy6a8nDfBkEFuzrWDh5ItOh8z1P+3tYqOUlmPQeOp/EHp4yzpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910649;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uQHQdShaiygDHSNTSOJrNaaxF0Z1nuB+Yu8DiQ5rb/Y=;
	b=OB2f+UMHAUzhT3IKkSc/M409YSkGzyez0ICQvU6qU6uo+4F5LvmRJ7MYom07teaPxUDg
	 0L9wr21hofbw8WUAx06iFqeYoOGVo6yAmK55d82NzNxXNJibOAaYdHTDkwwY8pmLYfzII
	 CNgGx5JQ2cBq28lv0gIOtB39AQBto82Y9KiW/6qRJcZn+ZuFozWVFcxYxLABB7X9BJVC5
	 EslyJt/zEsnvjqiCYpbhDLl2duJ23/Bl1ULi+icSFEKtdH+z1DX6EYZvB0z+XtGTEL04U
	 i9gCU83BC/2qz47C9XWsTe6Ob23KC/gxznV0vKVmmWTXLt57LCPY+lsEZDdZP+1f/rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=HsXueSfd;
	arc=none smtp.remote-ip=209.85.160.47
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com [209.85.160.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A98F2606A325
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 13:50:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A98F2606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=HsXueSfd
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-475920b9ca2so775451fac.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 05:50:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796910647; x=1797515447; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uQHQdShaiygDHSNTSOJrNaaxF0Z1nuB+Yu8DiQ5rb/Y=;
        b=HsXueSfdPduez7CEZxmk2xujNeTRCVJ4uZ/rnVTMTOPWYcs8a92pnoE0fmwraQ4VuJ
         4uG97DvyeS23omK+QEQP2mBEQRhB4MR42Y6CEEd3Az4KiWF9VZIVuGtTRLAqIgo9Nf1j
         RA3389RHXW6+skE+t5WRs8uztk/VQZLs1Pt2L2Uob+PfEaoQ51SjAfxHQqq4/JJL/NGE
         vEwHqpdgQo/71E+gYB/SwOMuU4Ev3gwrY4KqGWwONPwGY/09NK3krC8mk/N1BSeC3BDO
         XwrersXzQ1WWeL5xHDd5X2Kie181Ic9wJCULPS2YTymSTe8knIateppf4wtFTBpZYJDP
         4RRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796910647; x=1797515447;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uQHQdShaiygDHSNTSOJrNaaxF0Z1nuB+Yu8DiQ5rb/Y=;
        b=YKdQ0q1XMoBzLvO0eWbiwpqXryYvm32eJnf/2WhoSUVIPySnBsoNR4EM0KwmLoMS5M
         /qoopcsQpPb50v813aSrUJ/FNNz7uD/sdQ+DOGZxVeUbhLFUkEXBSfWNzYOtPLHKS4m0
         8gePPIXkHRmkk88hUVcBSl+qywLGRaPvt2CDZjfCpdhNe4YnjrT73uFuC+dYhZW19QVH
         uavdOzYRmpZvhHe22b/tgO4NOv6XEoWb1+DhVls+RJrzmmCzU6NU1eJcNBKeM2A/lvjb
         ra++gGZJbRGW7bk3ChD/1MYlvjvQZDrivKl3owHb0vl/szUaqGFIwe5cxGSQUKziarys
         J6xQ==
X-Gm-Message-State: APuU4Z8t5EisLyHfdl/TdmoMU61Rh5AHfwXvl8CrlMxhw0Xit2A9yEx0
	8MI9D3uHmMgPDb/2Xev4TBPtqznbFquuVdX9g+sv1cUlT8n3MKifsN6apFHyqEKcxIsTmDVW6LF
	w3o7zAJg=
X-Gm-Gg: AZFdTZcgjyIUed9VkszFhEdiRg3klHi2Wk9s8WGiEDX4LpXR9o57+Ahjkb5nHeBjVjl
	/g8b35IkPXdFyQn1VKTc8dj3OmlUF1CSYskRhZy5nWgHdLOVghH3zqedo2e+UmdjXoxum0J+CzK
	hbYYW1gBkhSk4OVvE6LYnxFR5ekHu0hf/+MZvctH5O6W65iBv8fgaYI42n+QTUBYM59u+vbVtew
	QMHY3exLgeRt86dHaBEnyFFWQwQc3xvx/Xpcu6xHU0a/fFCIk4lc8jqI8tifdbibXC5Z3qIx2Rq
	dEOVg08xpj7mycs3duRYKCTBl7YeY50mHiFLgF97lKHHKOlqoJ8BuF1qA7Z5iuTCoKeRpJOdKu+
	3qeQXxRCv3cAlbfTdB5AinBvQxXBh4BIjqNfXWBiPwtqT53pwRipvOR+e62H4kb8zHIbgfjPCF1
	JZG180MV+aCsKdn/7EyVi/D2CkbVwHGpnehRQjgJ6NPUSgZjw1JErUVGuvW6RJ312w36v/cuzPw
	V/LHD0Me2HeMbCpwaQE6jumsJg3ukrtDhfffrIIx3/zzY7J5AvyYJj/myxd1PZFvUQzFKg5A6Na
	AKegqwXifRIRQ9xpQMsail8pUrbUCz1wduW7lQP7Xr2r3ekodEyiujiW1l+s5j4BxkFUKIacrf+
	3nVcVas/Dgu+BXXZF6oWt7aXSMEziak74cuaebNV4olKwLVqX6sww7XqPBw==
X-Received: by 2002:a05:6870:d95:b0:4bc:f742:2712 with SMTP id 586e51a60fabf-4f516fd257emr4271231fac.52.1796910647634;
        Thu, 10 Dec 2026 05:50:47 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c1030fedsm4241446fac.11.2026.12.10.05.50.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:50:46 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 2/2] io_uring/memmap: fix non-compound alloc fallback with memcg accounting
Date: Thu, 10 Dec 2026 13:50:42 +0000
Message-ID: <20261210135042.1301374-3-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210135042.1301374-1-axboe@kernel.dk>
References: <20261210135042.1301374-1-axboe@kernel.dk>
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

From: David Wei <dw@davidwei.uk>

Commit 68477e4c562e3ec1333f64e010d75b3a257e7997 upstream.

io_region_allocate_pages() first tries io_mem_alloc_compound(). If that
fails, it uses alloc_pages_bulk_node() to allocate separate pages.

The bulk allocator does not support memcg accounting. __GFP_ACCOUNT is
unconditionally supplied, so when memcg_kmem_online() is true, it only
allocates one page. For a multi-page request, io_uring treats this short
result as failure and returns ENOMEM, even when the memcg has enough
space for all pages.

When this happens, fill the rest of the request with order 0 allocations
via alloc_page(), which support memcg accounting. This maintains the
existing fast path, while fixing the incorrect ENOMEM return when memcg
is used.

Signed-off-by: David Wei <dw@davidwei.uk>
Reviewed-by: Gabriel Krisman Bertazi <krisman@suse.de>
Fixes: 1e21df691ffa ("io_uring/memmap: implement kernel allocated regions")
Link: https://patch.msgid.link/20261001181752.537767-1-dw@davidwei.uk
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/memmap.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/io_uring/memmap.c b/io_uring/memmap.c
index 013a5eef72d7..5948a295b944 100644
--- a/io_uring/memmap.c
+++ b/io_uring/memmap.c
@@ -157,6 +157,7 @@ static int io_region_allocate_pages(struct io_mapped_region *mr,
 	size_t size = (size_t) mr->nr_pages << PAGE_SHIFT;
 	unsigned long nr_allocated;
 	struct page **pages;
+	struct page *page;
 
 	pages = kvmalloc_array(mr->nr_pages, sizeof(*pages), gfp);
 	if (!pages)
@@ -169,6 +170,13 @@ static int io_region_allocate_pages(struct io_mapped_region *mr,
 
 	nr_allocated = alloc_pages_bulk_node(gfp, NUMA_NO_NODE,
 					     mr->nr_pages, pages);
+	while (nr_allocated < mr->nr_pages) {
+		page = alloc_page(gfp);
+		if (!page)
+			break;
+
+		pages[nr_allocated++] = page;
+	}
 	if (nr_allocated != mr->nr_pages) {
 		if (nr_allocated)
 			release_pages(pages, nr_allocated);
-- 
2.55.0

