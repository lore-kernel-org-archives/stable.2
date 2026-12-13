Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199428;
	b=2ANu72YK7UtPtpnbJ4CiCRdyyxky12XI7BnvmFwutWcaDnVOIjOpteud4ePMWnkHiD4e
	 Qy3l2+LlRlSaOMfY/cgrCUSrswEJoe44N/wLGbRYQ09fTqNqH1k1L4FmDAhAHRHrhuw1B
	 1qB2XGo5X7a9olcdblVReHT7MiapFIrTrJsnFAx8n9PE2+qbaQbf67ct5MgVgnIi4PKD+
	 +Bwrtt2GYwF6kBPwBScsfqWdVm61cYVUTMsdiRY+u/5pR8qdS+peiMrHOcsYbqD4Y/DRi
	 Ee6xW+d4uiPNPJoe/ZwlhhOG6ZqI4FDTh9yP2UEvhoMyRAfwjc3hgK/nr9HhosLdpCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8OcF7Ay4BthfguNdaRRuT5/f+ctJwIGkcILtBYIHuqw=;
	b=whfw9UP5avuH1t2wc7uitXpx/AYuCKZ3YJb1EZtjMxuFrXl4zd/oxdg8MZJ37Skl9+qi
	 NFAjmAuy4xiIyt1R9KA7cfEb/5o3jv0O+bTTKQHngYqCRujm1UA7ipcuM0MdrqSKKPUYY
	 WFUJkTB1m8mkwaUosZoIRYlLX6LMDazLJONfGyeHreWS82Bfa4uONKHlsSObvW0kSSwpj
	 kQFVQRB+s1jwQnwCFIpSwwmZ5dFLCutaHR0g93htHB4LiXVO70Fg8mUvYRlj8n46aiBgl
	 cKvyt1foTPWmgD2TrHjLDFK5ytAHpAl7vi6oc5RB/yZgBj+h23cF+j+AdQuEtvwbznQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=H0GK9K4D;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61AC7606A32C
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 22:03:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61AC7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=H0GK9K4D
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-86430b4ab3aso1733420a34.2
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 14:03:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797199427; x=1797804227; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8OcF7Ay4BthfguNdaRRuT5/f+ctJwIGkcILtBYIHuqw=;
        b=H0GK9K4DM8/LySP9Qb6mY/M4iO6T94OQH7qO1gxaRLgEzl/dDO0ZVjO6YvJN0NajuO
         Bwop3EVoMw0QZ2jbjoJiiDBNrWE5z8TBTkwDivBMkgvQhxagFgi3iOo3oOSAPWyO6RWX
         rNvK/ypjclEiThRM+Fr+PHVx1K4oRN59WoDMIWLH95tO5+FZ64dvncITye/gbeuTf1He
         mkP0a8Xz0gMofP18tkBaewFyK+YkLKp9+FnnjwirO4SWJG84YwFXKgl+K5FT2XQA8g8y
         U6jVCFLCGfztGoU96aYdR2YeEvat/Z2oVr0UvALXaHpx92ZviWipjj7GXGL+Axp3Vh+H
         0Ixg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199427; x=1797804227;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8OcF7Ay4BthfguNdaRRuT5/f+ctJwIGkcILtBYIHuqw=;
        b=kLO69fvVO9YupOU4UUgfRQsk4ZKwdWgkIlT0QXytdpuE3IBfL0zb9wLGIcnmscVq8+
         lWcgPMYBUilusGboB5iV6mDDe771eDZzAKHAXKn8dourTQkG1lwybKt/7twI0Z0MUy6f
         PWpZ6MdrIPXnMgaoEWN5eBnPkxLSl4KVCtZdR0mVVb3zlcQm1N/aIQ3417MHMuKGyJsO
         vlw1iiAIYLiHe0CdwzoiwfOYDfww1i/wuSUmQYiT7HfB6VZgrmwIz54banoPWT1xvszR
         mcYsvFBLZ/w9+nIB7kmN094Cx6RTDIhhoEWJyU+x2hlNpe4DxD7Nrt5OreXhrLte8gI7
         gNEg==
X-Gm-Message-State: APuU4Z/8712oseIVBrrXTpfhsK8rr5fgMLR5NfD0NPpvChMDuD04Qhwt
	knaDpCQHV7vZWUj1s4dUtHb93CIom5YXRV1VAL6dWR+k34wDPHAvNiGAQdWRqmXQNOO0yYZweMv
	OFIUpUVU=
X-Gm-Gg: AZFdTZeKxFbv5YnX1k2IdrL5nvYcHrdKtXK7PAGZF0TopvhRpcwK62pszHbr5mIU3dV
	OBXohG2Tvw8ivEJFxppC/CZxDX//3R+Pxf1Udp6pEu1vZCV72h7XZcXRpnyZPp0XKkcDbq5V3hr
	ZkEpm20J8+Wfymm+apwUaulaXdKm1M/urj3WQ/75C6EQR6hVoGkepNFgr2Jh96AZOxyB8HjCO7c
	Zt/0960qasKVjBcwbqDVQJnU07RBzKhGgijLgSOSf2IG7DEMIKbO/JjZ/I/A6z/3JTd2pfo63N4
	ZFr8mM/CarlC1q2YKWCymrOy01mMX5m+q/Y94n3h5cOFy2wJRkVJYtXe41uFjXocpxfaoup5SQH
	QWKHWh44CrWnU5zj+IpLjKUKJ0JyL3h9hV7djnibhepPzTuXtqTtKO01SieZmnO78GaDrDE+Xj9
	wArsTeDfHhWI5ItAZa4kN/k0a8tUvMnmS8WJ0apDzZVDkvc3/L60JP6Z8i6GHC+w/iNe/B6sPTn
	MOuVGsVLZV7WLR8bJlQxdhMJJE9h910WQU3cw/Je/Wh9JoqHYVX66ARs+cGuErrUfgQsb/k/LaZ
	O0OxRWXrJf0ubg2qK0R4petdW7Aa8OaF2rJ5wWPEb0LBlB2gGvqf75DeYnn4KaszehFWj3MkSwP
	eell1qR/gRZI0c+v2sfVP0bUsQaOBffUmbouNBnkqLxhc5alkFxmMLaCopA==
X-Received: by 2002:a05:6808:2516:b0:4bb:ac05:9ebf with SMTP id 5614622812f47-58014a3a1f2mr496198b6e.14.1797199427470;
        Sun, 13 Dec 2026 14:03:47 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe7137f67sm4774028b6e.9.2026.12.13.14.03.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:03:46 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 3/3] io_uring/rsrc: don't coalesce folios that don't fit in a bvec
Date: Sun, 13 Dec 2026 22:03:41 +0000
Message-ID: <20261213220341.2620734-4-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261213220341.2620734-1-axboe@kernel.dk>
References: <20261213220341.2620734-1-axboe@kernel.dk>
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
index 36a9bc279e74..42b8d7193f2b 100644
--- a/io_uring/rsrc.c
+++ b/io_uring/rsrc.c
@@ -808,9 +808,15 @@ static struct io_rsrc_node *io_sqe_buffer_register(struct io_ring_ctx *ctx,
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

