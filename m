Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798256562;
	b=U4riWyn/ho6PjJRquTawEYyckFJ3P5mxpqBaq+9fN+AjIafobnOrPNxV575LvcZBzR2v
	 2mtkalRe1fF/YcLOrpsbARBthprxu/iZMsNiAeaYx0x3GhHSH/F/ZPaaaB1waHDl1Lf9X
	 +2PRUXN9pqZDN+oamqNkKo0WG8ObuTtKYe8cqAPPBcF1el0s9Lre9Yn2keOZVAV+VRMjg
	 tnFDd0BewAJHfqe3eB15/jkcKCBCD1ZOUOcshoSG/+CR3Tc6aM2w4iYfUyXPWw1DH1zEZ
	 nxazZkHw2S36a5kvg9AQeLDbxmVCmCD84rZKEBfLqowoDI9UXqUW11drEwbM8lwRUvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nsrAv6+s0zBCivZOuXa8evue47X7UtGGWAU4+vWvZmg=;
	b=0tlb+AlGyLPCTmms3HrFY+dAuGw7zlMRBQjmH45D6puUnUTWSlbrhybbEzSEysf8huPl
	 wHADDAO6H8xQgnr/LxPkTY1/FQd1+evvcmlpAQ9OyJytP1+B3xNxlZmLPUkaGmvkM/O7F
	 zbRQ7tns+9CtReIj7nyoBKGFjD1JCsSC7YYbf1U2IjK6JCEynopHhJbFjSGRuUqBzbwJm
	 2/PYiamoIvLCbNs4a52c0l2gsyOMvZ5UGdurWbruNbMqCoHvWzUiJ3F9qKn2tEpUEQaWi
	 WZmSuFWHVfDglAf6IrN9HvT/SG6jCbCn8Ps1P6NnPggUmTvNGIqEqfHKONWG8UvK6hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=JLhoY1Np;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00779606A31F
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:42:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00779606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=JLhoY1Np
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-8665dbe1d36so2486957a34.1
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:42:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798256561; x=1798861361; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nsrAv6+s0zBCivZOuXa8evue47X7UtGGWAU4+vWvZmg=;
        b=JLhoY1NpAlS22UVdP8micNfZ5hLkvBlvvVKc12TiCVDukfibSHZ60ENnmlfgumfA7C
         o/y1TL9yqg+3cmZr4d5s5LKOgyqPVy+7jzboc5TVXqgPXsgA0wxXhNj1OGlmjZKey3zr
         Q4MWA/MOlju6CWvKqITH6pVo4UQRfLdaFwXjid/qp/jONYNIyUGLiO4MhVDw9HlKiYye
         hOBbcLfL80bL0aoyfQZrbk2XL35xjvDuCDWyv1HKlR4UJvaywWI/ewdMBJilxaa0PJdI
         lHRVLvNjoKSygJgsJd7DrhB0O19r4Ucvuc4nmqbQZpixurDaagRz98IQep7qq2ORZp8N
         NK2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798256561; x=1798861361;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nsrAv6+s0zBCivZOuXa8evue47X7UtGGWAU4+vWvZmg=;
        b=f29pGPnL7hU7GfuJdwW5UEy+Ut/8aXVXGdILk69+K+R/nALZsUaMxY5mGxWRQXAtmu
         GPoLYYvSdIrVJZ4Z70UU1eiAr3sMagfTZrey0NT8ntX8BnP/tPr3ghyIF0nw0OjZXmV8
         5Z7rIjCB/cmZ4xCr8y1mK4PvCoYy8SaO14FWcwRwJzwiHvhLHSq1bT8ld+zza99p9WSD
         CoL54Y3AOPQH+HBnOrHtHYinwAjbxkaxFEwbeaj78m+WtYxGX6UHB2P4kgh614P85tPl
         R6IoZYCkyEJEgJfTG/kmz8Gb2wqzBQbyy5yvppyybvLO8vIp0V3A0BwpilyBdfZ4OYkZ
         uo3A==
X-Gm-Message-State: AB4q+uEIwP5f/FCKcLNiEeClMgLAjfYIeNJSocd1f2kT1NKB7YlimzAb
	Zf0SBsoNcSc577DTGN6/RYDAC7N8BFM13WQ8XF5pYqHgVfS6NB+hN0AKqb6UmqyQ568IUG3hoR+
	+mXCaf0k=
X-Gm-Gg: AZFdTZdl8DJGZCDhEZqdyFgP02Y8JwaYTygMWKDnQcv/qvZhfWiq1Q8u9nWQj4jc8xu
	2Xwrk1dJ084BBqkU7urKXjlqf3DAFbz8/VXAwpY9QJ54Mp1SLdKYgJm6giZpUc7uRFplI97DBDF
	IUplPj1NPGoq9nGaHQz9y56jqYxEZnKEy5oztRzyrCxj5Lt59/kCXuK6SIldlx90e1M/WFVOM3e
	5DpZkjTb61B3uHgIAUcsiRZf8tfrAB3oB9eY6Hu8M6NNRAIlB8bPeuFLnr+nnzKh2z0prZEN3qo
	KI6lY44d4sJMKmcgn+kL7FVTWR+QImlB0ZDX+EP/UdtIXXVbONrYZ8OHTRCjFAFLV1GIPpAm/Zq
	p0cJz9mj+fzDdcNpURWOz1V6cxhHNhXvL/BR3xpDdsZ8gdXUJcCsnoxVBbUfqjq0kAm13O6arp1
	QnJeO5Ynzdyo4NQhfsuzH/6PHWjjxMLQUktule2OqGanex5bm/8HQ/hrIdCsqNb1NanRH5wvV1L
	ag2WVUaXlpS8RVk2GxWRNKp22L8VBvrh2hejWn2deibWpJOstUqJpfE99yXdRAD8K75oz0Y9oVQ
	mDYaAhnLYG4GtzK09W2y1vDLjg+IAw2N4k78cGE2TIBkrJp8nfX3a0PNu7CR9sICQn1ysFERf+m
	7y/45O5iLN4HUkyUoL5vjqr6x7gmbBqp3NXZPcEJNnRpk49nCeOS+CKajdA==
X-Received: by 2002:a05:6830:270b:b0:866:5447:78e5 with SMTP id 46e09a7af769-86683fd9596mr11462449a34.6.1798256561082;
        Fri, 25 Dec 2026 19:42:41 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8684b9773f0sm125966a34.13.2026.12.25.19.42.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:42:40 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 03/24] io_uring/fdinfo: don't skip the SQE after a 128-byte one
Date: Sat, 26 Dec 2026 03:42:10 +0000
Message-ID: <20261226034232.3326424-4-axboe@kernel.dk>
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

Commit 16f74d61bdf2293e61a482e9599d4d3f051af579 upstream.

For a 128-byte SQE on an IORING_SETUP_SQE_MIXED ring, the SQ dump in
fdinfo increments both i and sq_head, so it moves on three slots instead
of two. It then skips the next SQE, and the dump goes past the SQ tail.

The i++ was added to stop the dump at the tail, but the sq_head++ that
skipped the second half was kept. Drop it.

Fixes: b59efde9e6c1 ("io_uring/fdinfo: fix SQE_MIXED SQE displaying")
Cc: stable@vger.kernel.org # v7.0+
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Link: https://patch.msgid.link/20261205104854.1207958-3-hang.zhengyang1010@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/fdinfo.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/io_uring/fdinfo.c b/io_uring/fdinfo.c
index 46e64b041360..bd7f80474144 100644
--- a/io_uring/fdinfo.c
+++ b/io_uring/fdinfo.c
@@ -125,7 +125,6 @@ static void __io_uring_show_fdinfo(struct io_ring_ctx *ctx, struct seq_file *m)
 					sq_idx);
 				break;
 			}
-			sq_head++;
 			i++;
 			sqe128 = true;
 		}
-- 
2.55.0

