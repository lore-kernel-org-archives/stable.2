Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796147038;
	b=1naoEQHn4rrVr6OMWsB0e2wFQFDgxubdXj65xn2h1WwRlLgDzEdO9wE8au67tU+XB8Er
	 PuydGkxTFZHI7L2CqxRnIfGw52cJa6DkQkndXkYWP7lunUZ9xMLH9Qj9n4ciK0qin3B/l
	 trOU4ENX2RLvvCixEkoVAzUFJLPqNdpZrsXjkyjJLtu0CCh/RiKO2POPELqnPiQ6Xgbu6
	 2Cb3uRuF2HP+2oHSsr2r5sSPJQ/05JfNnJvraTlHCi9AOI0d4K6eAJNqmEa3PYmk661vY
	 9WKyPlmgZHdipPWu+wUtTTXxcnYO0WR1T/i/JSrhfD05flATruih2SAaQTzC+IswFew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=q/2pQoeSXIThvDPDH+yH5+zdtb7GUfIhyna4xnXmd6Y=;
	b=4WMKR9+SbISwAGBcu1dXm6kwIeSR9Kehpcpc570ywF1HFRelklTym6i1zw/LkAi1KnPc
	 rlSbVrUGPlpPIZTGpWVyZm2xvI5PSCE7YxXWUZKLwLAf70QwkAxB1gN3ipq/G2/aDKNoP
	 ro/aN4w8BkUlc5t+d3eM3PQ1bE7DfsrmPtzj5JxZcfJJFvjT7ijOnH/ZEzhm3+VPyA8sb
	 +9ndlTfz1xWQgQPdZ2TE1tj6O/MXx26N1fr56izTEJhPFR2NREdxuMvBWJ48KVe4ktD01
	 ZUnqtda61dfyZdsG/KEjl1WHAGIvZdbyy+h4Dji3gAattbzmpAY2xJ05FOG3mCykDug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=modal.com;
	spf=pass smtp.mailfrom=modal.com;
	dkim=pass header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=HIAmZRba;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D6D2606A687
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 17:43:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D6D2606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=modal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=modal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=HIAmZRba
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-949589c1495so1087495685a.3
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 09:43:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=modal.com; s=google; t=1796147037; x=1796751837; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q/2pQoeSXIThvDPDH+yH5+zdtb7GUfIhyna4xnXmd6Y=;
        b=HIAmZRbavCsRX7/bAiD+SGpgHK7tuCsbNEDkdBJKKwiB34/ftl1EfaC1z9Cb/zGmeb
         XcmvFUC2fGV9vEJ7WGhVFp9yM447gfqJBnT/pPJnKeMC1hgAMzuAyZf6d8h62wymjz3m
         HThe5YDNdOW7Ms+ntKu6U+Zp8cBrlS9LuqJJkwZg9RM5p+H94l+U44a+UlvlD5KKpEwa
         bArU5Rx3I6hIrLoG91kUItnlunjPAHG50kBzJkmsOb/bkbTik+oZYDFkhpKMVhbG9oj2
         SABKQD5tmX21XjwaCPW1yS5FhWp9jvCI1S+mudfEuqCWwLRJ/FUlH6eWkzXc+o1WNhS2
         EHTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796147037; x=1796751837;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q/2pQoeSXIThvDPDH+yH5+zdtb7GUfIhyna4xnXmd6Y=;
        b=SIoBU1qihTmXrrqtv3V+DwJKDAxBs6f+7TuWm3Gad46ouNfTMwxVBajYPvGbKr+3MH
         5/23K66m12Aq2VWYHUhoewb/HvshiC2XrTPKx26fmZ0pxy5rBsjYhRO0L7YQHGRXKgbs
         9zEYmgd2ZFADDQIkq0FqO5j7rBofc7vkNqVdcoIBOBdje2xe48xvbE89MCFOkVXG6MZE
         FscVqt+mUSoM93mUdJTOeshtkwytwkfaH2ZvdbixlVrSVj83GJ3Fnkj+eyaCGO303Y3Z
         EWD0GUiGLpF5Ul7gj/yR8dZxR7NgXQ/vC4ExyB7MR8DDBTLjIbDPzT5omVCozWFQC92s
         v3Kg==
X-Forwarded-Encrypted: i=1; AL+hErFeUscMy44YaBDWqq5e+tQ9rt57MmBzF2il84d02O8/9eiaBC8VtJSL3yUCwjGxu7KsGa4mmS4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8PYuJ+qawkj67UgCZZt2DQM1bEvCdLj5zZ2pV8ZXOTENnTB0sX
	lUG6kNi3Qv1iMGe0wf8CTxSidmk6hG0kmdimAIabvhd8W4hFw7I8dhQEYvUtyoJvdro=
X-Gm-Gg: AZFdTZc4J3vzlKjdBX4kaHGVXU684vKWnPq9kJXLfrkbGaRK/u/QsC2ScYM44c5XCzr
	KeoI483AKnfnx1bru6741Fs519itrSvxFZRv4IylLfW6DDfwtY7y5n3EqDfK1Zce8ESayCk/PTU
	VVmXUqiU6ai35lAK1IS617ogF++xpq5LraD9z8EA/ZvMRWuFQTKWd9oj3vKp05bxIyXcPEAJFVF
	uPzy0HNkyS09qXCR+fSLYT6UHSDdRo6dHvx3jAYun7pZRXWtRcEsd8LAqWkNjHfe+fhMvVs3G9f
	8GpaKc+rYwB2NzZ34zhIuAvBm3Bzno2SymI2FtQG390yajY7jyhUQrS/Oa/zGL7MxQMbr3iMDN8
	miJVrOnM2fKEIo5FGh2fxHVI4EmnI42Zlyo4mFyq9+vZ12lFOOivhMvIyxLlXjYpFKK5+7z/zy1
	JIJj5Wa/zUKt7yToC9Z95KBZmn3qOUbt2eNHmgzaRDSHRPN1acu26T0VtdRz1kr4XtKhCTlfPiP
	nT/yXtYLGeZSAXZz+neuQtq2sPp6gyG5Zd932YD/TKzXsX4mL4FNJJAw8hdIG+apM0RnygoEi9P
	q5XAtPhnvDQljeF35GBZu55rlyquuUzHIyvECmzDqXQVx8Zci0iHFaAHaiV6xLX0giBLHHcdr/Q
	iA14fQCeueWu2EaXoXA==
X-Received: by 2002:a05:620a:460d:b0:93f:4d4e:ff6b with SMTP id af79cd13be357-949ba81a543mr6791660585a.12.1796147036948;
        Tue, 01 Dec 2026 09:43:56 -0800 (PST)
Received: from devbox-amit-63ec.ec2.internal (ec2-44-214-141-241.compute-1.amazonaws.com. [44.214.141.241])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a017cfb46sm1840863585a.28.2026.12.01.09.43.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:43:56 -0800 (PST)
From: Amit Prasad <amit@modal.com>
To: djbw@kernel.org,
	brauner@kernel.org,
	viro@zeniv.linux.org.uk
Cc: jack@suse.cz,
	willy@infradead.org,
	djwong@kernel.org,
	alison.schofield@intel.com,
	nvdimm@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	Amit Prasad <amit@modal.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] fsdax: check the mapped length for all dax_iomap_direct_access() callers
Date: Tue,  1 Dec 2026 17:43:23 +0000
Message-ID: <20261201174324.5991-2-amit@modal.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201174324.5991-1-amit@modal.com>
References: <20261201174324.5991-1-amit@modal.com>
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

dax_direct_access() may map fewer pages than asked for, e.g. when a
device-mapper target ends the range early. dax_iomap_direct_access()
checks the length only for callers that also ask for a pfn, so the
dax_iomap_copy_around(), dax_unshare_iter(), and
dax_range_compare_iter() methods may use memory outside the device's
returned range. Additionally, dax_iomap_iter() passes
dax_iomap_copy_around() the remaining length of the write instead of the
length the device mapped.

Thus, unshare, dedupe, and copy-on-write writes which cross these
boundaries can read/write to out-of-range data and corrupt it.

Check the length in dax_iomap_direct_access() for every caller, and
limit the length that dax_iomap_iter() passes to dax_iomap_copy_around()
to the mapped range, so that these out-of-range operations fail with an
error instead.

Authored with the use of an AI coding assistant (Claude Opus 5.5).

Fixes: e28cd3e50f30 ("fsdax: output address in dax_iomap_pfn() and rename it")
Fixes: ff17b8df224b ("fsdax: introduce dax_iomap_cow_copy()")
Cc: stable@vger.kernel.org
Signed-off-by: Amit Prasad <amit@modal.com>
---
 fs/dax.c | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/fs/dax.c b/fs/dax.c
index 9d161d7ef3ef..0bb029e6a1eb 100644
--- a/fs/dax.c
+++ b/fs/dax.c
@@ -1281,11 +1281,13 @@ static int dax_iomap_direct_access(const struct iomap *iomap, loff_t pos,
 		rc = length;
 		goto out;
 	}
-	if (!pfnp)
-		goto out_check_addr;
 	rc = -EINVAL;
 	if (PFN_PHYS(length) < size)
 		goto out;
+	if (!pfnp) {
+		rc = 0;
+		goto out_check_addr;
+	}
 	if (*pfnp & (PHYS_PFN(size)-1))
 		goto out;
 
@@ -1688,18 +1690,19 @@ static int dax_iomap_iter(struct iomap_iter *iomi, struct iov_iter *iter)
 			break;
 		}
 
+		map_len = PFN_PHYS(map_len);
+		map_len -= offset;
+		if (map_len > end - pos)
+			map_len = end - pos;
+
 		if (cow) {
-			ret = dax_iomap_copy_around(pos, length, PAGE_SIZE,
+			ret = dax_iomap_copy_around(pos, map_len, PAGE_SIZE,
 						    srcmap, kaddr);
 			if (ret)
 				break;
 		}
 
-		map_len = PFN_PHYS(map_len);
 		kaddr += offset;
-		map_len -= offset;
-		if (map_len > end - pos)
-			map_len = end - pos;
 
 		if (recovery)
 			xfer = dax_recovery_write(dax_dev, pgoff, kaddr,
-- 
2.54.0

