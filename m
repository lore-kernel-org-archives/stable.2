Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910654;
	b=cvm3s87izg9PNpRQ+vUNcxatloDwIpLyVSDMyGitUlnYRiBBTMuAKxdKrIaS3charjtv
	 Qu1R9vsII0cfoJqd9wM6H4lIL1m25e/ybPdQLyz3SmFW1OWtF8U/DqQKymD1D8m/NLNbB
	 WlsFz0SId71PTG5+l2rgdtGmnX7lO2LkohxJSCg7uVcC0uaPenHb8FxRhnCY7ciF+BuBK
	 L4HyCNLSZ4JJPtFkrSTI8fqwpBJZceYGGpnqjGP5cfDshkZ5Xmw9GvPzo0wsgNiFkPugx
	 YDg+LLPUhZ8mxR5QnqRHMHZjSvROlW/cnaYKbwimg8MI9O0egbz26+cudeB3tluZeLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=z/5ccgmNQW68EQNggi3BJ7NZsn122JidAf3DRfkAT4w=;
	b=I4eeBWv2W4/+ZNT7wVmqRmO2NoVjghf9c65/DX4igozXaX0GA0gYwuN+IMGz09Hxna/j
	 FmL+f233y5WOSvY2OszQeHDJ0enGpkQcvg6BQ9VIthavactYkDJDyjfLJSnVXyu5aR1e8
	 PRsaPZmbSoBsZx0mAeMJNTFqlH6OOL3z2Hv2uxN+CJk6jMNC/8vtgD1gjUWT4QOLoYxsC
	 jG/C3Et8MuTG5y9WS+rSGAfSqFriAR6yOfaBl+MsCUqcijTJxlPM4p50EI7QzAk32gmnc
	 hpGFEvJnZOH6ZhP3XBFAoYIeogC3wqpw8UOKo3/KXfAPgKsjJ2uxRIXPt5MOFGy/OFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=eS1OogR3;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FDCA606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 13:50:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FDCA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=eS1OogR3
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-8629ef48703so327426a34.3
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 05:50:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796910653; x=1797515453; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z/5ccgmNQW68EQNggi3BJ7NZsn122JidAf3DRfkAT4w=;
        b=eS1OogR3ZYDWWWq/4kslHMrpWx8P8ZC8Mqekq8b75oX8jtH1G7YlSJoxifr8K5SbxV
         IzJg/6s8yzzBWQsTvtPLWlu4bMP9W3z/K9iwTvWfqIPG+LQ10BGr+HHdaT3bHgbcmwiX
         s1j7YDICbrmD/8tcs+l2XnX/NxUZWF1uwzdd/Cnte/kyHdUodcJmL172LfZayN/VnkIL
         0Ch39n91hBc0a4PWSt55W+qepIO4c/yu3ISXyDnvPLhzaRzZOk9EOJZie9m0Wi9oO6d5
         A1AeWCKRLvGUs0BI6ONUOLqBm7EyQspgQtEznfKV4hHaK8m8OrkY/BydJFr1FXJO3v1L
         PNow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796910653; x=1797515453;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=z/5ccgmNQW68EQNggi3BJ7NZsn122JidAf3DRfkAT4w=;
        b=y3QGm8zLrJN8y+zYcMy7YQbLuGysu4cX88SvaaauStRJQffvt8jiONeeLMI3mX3opP
         OiNyfqD6S9LSgMbIChJkqwQ33kIYnTnytoBxuSL+nD6OZTofe+wkukOJVZwR3Gfvv/tj
         lUc9f6QqG8WOcclqmobJTIjSMeeXeKkY/Gvjzro2at+lFHuK7cn4PKCrMlbt9SsoEoTg
         XabH0q1WlbGqg6a/UhOhzb6Xvn4qlQ9bK7uPpregRa0M3qO39wFalL19YYdcQdUdj1fl
         LwLLczizdwhb3reCVx4tPHygrCkpq/mD3HPm37vdA3z+UtnBDusqvodjV6x2eCV12I6Y
         8Wgg==
X-Gm-Message-State: APuU4Z/pWeqqP8givE0/9gdhVPMPSVaM+1wYbeAM39GSzV4FJPHfAQtp
	9qX2mg8kohmksnPqbzEe4RgWYBnyho0NeuZr+xfTgdQ++lziRV62giCapEUzltPC65H694uk24n
	zwVLFT+g=
X-Gm-Gg: AZFdTZfeJhxO/lyeoA8GlwvTXNiG7vKDN/JaVSwACYJEnL+Ody0UAz2ZBCz7/jSgvYF
	aRWAxXsJ8AHbMnqPJqjWGU65DOpPfb1Ufh3v24zn3Jc3/OtVjEDvfXopj5/hayfWnKTj3KNzqfu
	KDU4Pa7EXcmisMEXs9dwC2yVzPD+dzFrZSCBbxMF7XJM4dKay8O6v5plsqjcdAuQB7PdMoMRFC+
	dMh8W5rJwHr72GTbsDUo3VIeDLycnUWx9Ds/NqB7jxruiK73Uf1K89VRbp4puudCKIjyew6Fg1q
	ywE2lsRn/mB5ro2RHgpOhJwFA44gXlIPBYg77DxxqUF3pQSZ3tMs2sw6AgBOOPWY5gl+AjIJdZh
	cNmdEbd6mGHfuGLURKakV8jCm553cPZ3yn7bjwT38BgzFHYHm3JV+CB23PpapyKMloqHZq0IXPt
	loXgql4WXVlKHd75ntEzvvGhpX7N9gLCQt/0gupmzOfLfz4RSp9/FyQ7T499bhwA7AqkBXtVUJG
	eQPeHo4uHe6XR2fdtZsmYBEXUUyMm/NDu/5B7ACrHpjf6WSIjgJAuofhphjsHGgXCfcuLj3EbQc
	37cRuOd2+AsGpBe0mcXZfaUT0CUeRuCQtYodFtvc2RY9c4aXp4o3OxgHm37C+Hh6sbm/ChtON6/
	x1/2+CkvEGb1vdskw9OWxcU/V6hnmP6erqAGa
X-Received: by 2002:a05:6830:a258:10b0:864:50df:c3f2 with SMTP id 46e09a7af769-86450dfc613mr1019272a34.0.1796910653426;
        Thu, 10 Dec 2026 05:50:53 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d98032fsm5315117a34.19.2026.12.10.05.50.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:50:53 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 1/1] io_uring/memmap: fix non-compound alloc fallback with memcg accounting
Date: Thu, 10 Dec 2026 13:50:50 +0000
Message-ID: <20261210135050.1301970-2-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210135050.1301970-1-axboe@kernel.dk>
References: <20261210135050.1301970-1-axboe@kernel.dk>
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
index d4d716946971..8d88fc7221af 100644
--- a/io_uring/memmap.c
+++ b/io_uring/memmap.c
@@ -180,6 +180,7 @@ static int io_region_allocate_pages(struct io_mapped_region *mr,
 	size_t size = io_region_size(mr);
 	unsigned long nr_allocated;
 	struct page **pages;
+	struct page *page;
 
 	pages = kvmalloc_objs(*pages, mr->nr_pages, gfp);
 	if (!pages)
@@ -192,6 +193,13 @@ static int io_region_allocate_pages(struct io_mapped_region *mr,
 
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

