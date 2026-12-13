Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199420;
	b=z6GsVgXTPxBBhCBN0j4q14NXYqLQNLUPShrW/EGfPqFuyX01aZuluDdoMDdyNeJ0Dj16
	 +XQTRTq94WmHD3N33o6ugAnmoijNCPGmB2rmBnUcr3+o/d2Ps9cZYYg6l+RVR72VEJL2I
	 Z664F2RbszyrZRPpchOQ0Kml0w/nmi80sEOiX3oVqTAcJh/WZ1p6q2If8/vESlcOGu2HJ
	 ayqhxS4tSed0mzeTEeUAC1mvIVvc6Dv9pWb5KMkvUh0TLpv0Wf+e7cmGqyIQUkS/h+4nl
	 2IrKudi4riFVHHABXvbPI4prk1NyqQlaPIX8CpVmajaER+dxocofijI9j519ttcwVQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8NOPj7p+K2HInVUBNCswJKBcBmWZjaDCzHDFZpoo588=;
	b=5hybn1zaQn3raxD0hFP0IucHBv4f+njwsDEjv85LOSu0+3DrazBrAtPmDNLkbXnbGzT/
	 ZdHZAA49BgTIKERwl6qSZ/dN9EYE6jkTH97MMSFuFj/lTK7sOdWPqDBCXeVEzqiU6Swu2
	 ddpqzvS09U6lPbhJxIQhQ1d9r3jV79FirHI9KrfsSDSkRz5OI5YhatYTdMZYigncMlyQU
	 NIPXLTH4yq6C6EtsY/HKxZH834Q/JTSjwwTMeBNg2Ij9Ak5VlJDrH/lLnBsg1PzNdJXVD
	 rfFS6pvCJQG9K4EmFu1GLLuOpFkAyfPV6u9wN6JOOxIK353MJIydmHv2k0GEgUZvs1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=YiYMFYeB;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC1D2606A31D
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 22:03:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC1D2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=YiYMFYeB
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-70b875f6f1fso3763360eaf.2
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 14:03:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797199419; x=1797804219; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8NOPj7p+K2HInVUBNCswJKBcBmWZjaDCzHDFZpoo588=;
        b=YiYMFYeB8Ae/vMHbbCQYAaV1W4optbQ75c1EEYG7ht3ByeGxvXP2J6nfgP+qIdi8w4
         rRuCbn6F4oWh+m7YI54XkEgccwyOxn489cxF7ZhKDlDcV5NIyhRWCmvZOq3ZedKT1vXj
         OfB/HChCFoO6GjKHjYYgAJLdSTrV2q4uwMR2m/FsC493MCgmCQA03Li81bstkzo539uT
         a90Iljj5OVzMx0Ga7mneYGnLKVV1MEdAuK4jvjOFnOrXZjDHmPgMAZYrzhn+Ilyknc0p
         3f+AJJcHGp5o4WxHdV92c5IxjCQseSl+SauQ+Jmg95XfqQHTcYWsQWL5MuDYW/gv8FUd
         ioyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199419; x=1797804219;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8NOPj7p+K2HInVUBNCswJKBcBmWZjaDCzHDFZpoo588=;
        b=zEEMJSJiQHSLUtfth9Qe3lurxpk99sG1+XPRMbvLG209vt01qCjJu9XUJdZzfMcQ/9
         WhoWYixqSWpfHHdcmQ5shcvdPUYqM69lC+uYI4hpMGDjq5uVbErlik3Hx1V6hwX7Hd2h
         AYYI0/XX32S4D7lbrrn5iUGpKhkxp9x9Tv38jPHJOKw+rDf9Reikzx6PCYBxLK9ldMhk
         O0Md3hqHfRHpmLMNNFHDBDZueNIDumZSilyGIyjbnybqH70VESKasMmKnqskhPOLGZTu
         DZbTgaP+z3DJ2cjICJ8mTfHJNXazyfZCgZ8Ep3UcaSR4dd1Ok/coiC/mwY+ILo3vcKUF
         BQsA==
X-Gm-Message-State: APuU4Z85b5kw+Dj6sq2C9fYsyQPqSTqBBYori6eM6rNiTwmzhZL93PPC
	nyyaAwMYewv2awHXRm9vm2b2PdE9oEd+TAM2qgvyxESV9GSVgdCiw2UxFp7o6Au4He4xOwRcty/
	jP9ZH5Xs=
X-Gm-Gg: AZFdTZfaVU3b2NciJVRXs7Y5oW9wmA0LeYtx0VCFowAyW9onsWJe39B+n86fUdx22Uj
	l/LJiLue23UM+q/CaxoJglIx5YhoRD33VjZiYaESTgoJhP71MXLwFapWX9mJXCAeKfAIliy0Gn8
	LR1CdtOUgkFZWPhOpMU8zqsE2DwhSsURc70P90JCbZlyKx88ck/E5hK6K5buZYd50MgfaJVv2CT
	WXC3hAYzsbqzaRZcWiJaTp/Mt3oFHXmbM7LhT0b5XnjuxdfvlwvlAr8nkSgFRQGVhGXIbGfv+cd
	UNKCqy1511DAahoqegvWa6A73hlJ4GZ7+8k7UM8hfGv94yTIjQ4ZbNJbz2sgD5XaYmgWVxQVEvy
	NcISiRl+QuH8/Qlc9D0D1P2qRMQS89lUs80Y3CIgu4FsSwsbMZBHKti9ypIcFWPN33RVajOvS1m
	dZHo3BEL7P+j3F5eg8NyR11YrQvcK4a6Le8r807d02XohzKewKrUpo9jCs+7P32q9eEU9ewY8IV
	mlG+34i12iVRUnNtrbJv1iRowcuRk3u2aP5YrEJX8P5rZFrleUYTzIx/QcpB6OMAvyHhulD1ksu
	1MkRKp82zHkMhYS9gbrnTfj5zvaNpff3NxBH3hsQnyk9r4PQVh3Dk9DwzZc0eQSkN2yCkmJFbfF
	0Cg0ZhAg5KiDzt8m23tTNXDt/EBbuUQW6Nmsd
X-Received: by 2002:a05:6820:4df9:b0:71a:f543:d4a1 with SMTP id 006d021491bc7-71c5fc332f2mr5055473eaf.86.1797199419053;
        Sun, 13 Dec 2026 14:03:39 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd10225sm4220173a34.6.2026.12.13.14.03.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:03:38 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 5/5] io_uring/rsrc: don't coalesce folios that don't fit in a bvec
Date: Sun, 13 Dec 2026 22:03:29 +0000
Message-ID: <20261213220329.2620146-6-axboe@kernel.dk>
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

Commit b24e8943f90105a06677ab3c187ee8f93a4f2183 upstream.

When a registered buffer is backed by huge pages, the pages of each
folio are coalesced into a single bvec, with the offset into the first
folio and the length of each folio stored in bv_offset and bv_len. Both
are unsigned int, while the import side works with the full 64-bit
folio_shift.

For a buffer that starts 4G or more into such a folio, bv_offset is
truncated and fixed buffer IO goes to the wrong place in the folio.

Since the 1G cap on registered buffers was lifted, bv_len can be
truncated as well. A buffer that covers a whole 16G folio ends up with
a bv_len of 0, and io_import_fixed() then does:

	if (offset >= bvec->bv_len) {
		...
		seg_skip = 1 + (offset >> imu->folio_shift);
		bvec += seg_skip;

for any offset, which isn't when the buffer is a single folio. A folio
of that size can't be described by a single bvec, so don't coalesce
those and leave them as one bvec per page.

Cc: stable@vger.kernel.org
Fixes: a8edbb424b13 ("io_uring/rsrc: enable multi-hugepage buffer coalescing")
Fixes: b4e41050b212 ("io_uring/rsrc: raise registered buffer 1GB limit")
Reported-by: JongHyuk Kim <malhyuk97@gmail.com>
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/rsrc.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/io_uring/rsrc.c b/io_uring/rsrc.c
index 5c6eb332c246..b9d023b5d6bd 100644
--- a/io_uring/rsrc.c
+++ b/io_uring/rsrc.c
@@ -991,9 +991,15 @@ static int io_sqe_buffer_register(struct io_ring_ctx *ctx, struct iovec *iov,
 		goto done;
 	}
 
-	/* If it's huge page(s), try to coalesce them into fewer bvec entries */
+	/*
+	 * If it's huge page(s), try to coalesce them into fewer bvec entries.
+	 * A bvec has 32-bit bv_len and bv_offset and can't describe a folio
+	 * of 4G or more (16G hugetlb on arm64 64K pages and powerpc), leave
+	 * those as one bvec per page.
+	 */
 	if (nr_pages > 1 && io_check_coalesce_buffer(pages, nr_pages, &data)) {
-		if (data.nr_pages_mid != 1)
+		if (data.nr_pages_mid != 1 &&
+		    data.folio_shift < BITS_PER_TYPE(unsigned int))
 			coalesced = io_coalesce_buffer(&pages, &nr_pages, &data);
 	}
 
-- 
2.55.0

