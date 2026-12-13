Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199444;
	b=oMCo0F0AB1vodgPlm84hrSMtV9aJhW6PwMyYRW24PUwb8WOH3G8HEmjBx4Q7esKJExeZ
	 iBSMaKSkquuk7nwSMGScjIyGiLntHNx7MBVEPnmjw1BokUn3101YuMx4bfpIMbZBzKVSF
	 yrvT8ATkGBGjnLj8jWOgxC2e92g5Y9M8bJHnPQ552jGhd0Qo0FmMaX1/YtnGh9MbgiXU7
	 +M+zKsngtqJoHRNNsrUiLKcXZz7YzyE5o5we4UWNkA/H+CT/PdtlGNWLeTo77sBn16C9Z
	 xI8UxVoAjbSPLHmzCy1vyzKvEJxfsjtck9F77m4WM3kIUU+e6jks3LyDa6LY8YuNjuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199444;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=I8HMV57WYb3iLfn7EeFGS9j0NKLvmVYn0yN4HXQhAic=;
	b=Be8bj4IzdLR+WGapwTFsfeXwsWW9Clke5JjVbSb/OjJbKdyI2sc+gnE444+lZ5tVnFDE
	 0/Oh95uIckFmoYNdgri5fGxwxOEpo3ajZNkQAo46cN7crH/uI6rqmbKnMONoLjnZBhFuU
	 ghOxp71v/m6Ksq5bfqZb0Gbg+/1dz/K1QturLRzJaFAdUKzyRyg8tUNbFY+JLPfp0/Vp3
	 WyBh4y4m7NXsxKv6NQr2dQBygDvpUP3sYNk3V2jc4Q8xbbL9fYW02HE+ybsTdeE4nln6l
	 dbxx+CejZvX17h/4rf61OwmAXa636jhPgyQ8m9i9P6xc3pp0lH7gZSKZmUfmi/MJaew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=zdujdGWZ;
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8BE3606A327
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 22:04:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8BE3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=zdujdGWZ
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-71c451c1efeso2032572eaf.1
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 14:04:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797199443; x=1797804243; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I8HMV57WYb3iLfn7EeFGS9j0NKLvmVYn0yN4HXQhAic=;
        b=zdujdGWZfPXplAxMzLOJiiSXyPnkQM4aKPTKuzJuoF5diqTXZ+m6Cp/TbzAoyxEYET
         2QhXtJ3x7nsXuS0oZWtuLANzmHz7BNIl0sakzSMGoGaBL/7OHbiOeWMsZA2/f/BnyCIJ
         PBVXCGIhoRRjuMxI2xGJpXw9aG00xZkaKF/lTssVcL6Rjr+buQq933z82GPnE4bTjV6v
         Jefz8n10NzJtY0Ym5nxqk4XPtI2Q6TjFNfFj7N8noHb49L13D+mbQRdd3yw/do29ncCc
         jUokgqXotJLdEOafIWMjWoDOUxUx9zlYD1ujxOrLSPlO3Ext2UC95vxLS7eEkRSUwxAF
         bg9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199443; x=1797804243;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I8HMV57WYb3iLfn7EeFGS9j0NKLvmVYn0yN4HXQhAic=;
        b=NBQbGCYRvoAOBxX8z1KZkODupxBLI823LWFxaUN9ErLMS+9BosIOpOcRcXEbuYTr+P
         K2MF4Js2uSUzPWjCyl91dfC4srNI+a8c7cD7ZMeb5Hq6Qp+9lvyn79w19TeA3kh8wCOk
         bncC6SkN/XQ04aPbhqgn6RJm72w2YzJJKnpniW6afSSwJPdAWtRcKqq/AMw2kfKq88c/
         akpsnVrMPogrHieXzZpLSVmyAAmWvgpCUEdVOQuiNmUlWvSINtmr2aecQa9ZJFCut/x0
         hLjc1eY3rOI7JPQEMD78F/7wluW/dPI10EXde4iBwN1KdrX5GgViMJzNz5uNbmHkwgLc
         p9Qg==
X-Gm-Message-State: APuU4Z+BggRb/hVnBgnPheIAe3Z+2SSWIsJyzchSuhrv4dONZsFWe5tK
	XljaoTmvCdhqgzapdFjxZ1HsAEuONMad0VfpIVYaUfjM2qPSWCK1lG3CmCGQALIpnyke7QCJ0xG
	iqGYZdRc=
X-Gm-Gg: AZFdTZflJ0RHSHd0q/Y5cy3ZbjJSi7c08nOqbPwp6s08oTWaMBdFTDn3fS+Nm6ivbsX
	ZlevvReXyYhzyn4bO1mVEhzOpm//YpIxqPgwBUMRzr4E1GDAM2Ke/s8/nMyiHIveGIwQG+Zwp9u
	SmW+zCISLjXwnoDRRttEuj6Mnr0t1P8Fi6eGQtA2d/GSP90gfPDHwH52dp5XBOPOgzP2eoElvzy
	bEH6me7UyYxxISX9ZChlbugBhmMLPPX7G7eO5z3gVbU1+hu5+SDrmf8DUfkLyn6PAPUc9bvCITu
	7Fg8QaT5dTWsvsIgKJomTVLn2N+Ma60YjDm0RFdW0MqhS/LaDG8b8z1PgPHRH+qJEhoFx2CPT7d
	4IfooovKwQ4/dUBqABQooaT2HAyFb+9VxXwya0nBH7gpnktwz2RXN021RBH4Qxpqz2YMXdvVyQ7
	RFG4MSNvx3jGDetNBo5I8FmBanH5CdrcqKtkqNZXAYFMKwYtkZ8xaolUOkjs4ut7QOA8ia1yeoa
	b07s/pfLwFYwhcaaYULJjp6q1r9z9IGJQRGszbVpUoDZJmCj7H5Euaf0JZtQXPitWND2UQu60X1
	/N/9PVCPR6tXIn1TfNZurTAGXmENe2tmQxCQCljtyLGwpujYaLQdtaoSGk/55B67jWnSUGMzZDX
	UD7hAh/CBHDlXXPItIcjb7j4EJzYineXS9Kan
X-Received: by 2002:a05:6820:310c:b0:71b:16dd:fc2a with SMTP id 006d021491bc7-71c623b6a2amr4736759eaf.50.1797199442826;
        Sun, 13 Dec 2026 14:04:02 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dc3fa77sm5871865eaf.10.2026.12.13.14.04.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:04:02 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 4/4] io_uring/rsrc: don't coalesce folios that don't fit in a bvec
Date: Sun, 13 Dec 2026 22:03:54 +0000
Message-ID: <20261213220354.2621924-5-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261213220354.2621924-1-axboe@kernel.dk>
References: <20261213220354.2621924-1-axboe@kernel.dk>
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
index d1ba00390c58..082482df5ace 100644
--- a/io_uring/rsrc.c
+++ b/io_uring/rsrc.c
@@ -903,9 +903,15 @@ static struct io_rsrc_node *io_sqe_buffer_register(struct io_ring_ctx *ctx,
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

