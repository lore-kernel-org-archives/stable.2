Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512313;
	b=20/kNBwxH/bdztzTpx/UadzsXFA0ZWiNyTFCC1cFD+jFIO5DuDfsEPzISlqx8g/jYTOB
	 iWB4sohwH7Lzlx2yn34xtCFuEuqreyGqno6ZiQVRTsdRQKdUKkRg6zkolp+/DvclsxrCC
	 bGYoCMQZ7fPFewkXSiE+g/IZm6o2Kahetwv3v2QGHEjYXX/YsBlk3ldZWGHi1FjiCXgy9
	 /8h913X9MUudJ9KA9JqsXO5ujYHz/A2UFOptli0yiCGzzSgDiwSZtLr5UV5G/eikSjwbU
	 W1NyBweNLHk7jO7aPZtOHpo0MmRFtXBBbCNtUKUeRoQtwAfGwqkvEiomze9aV3lz8bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512313;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=C38O4dBw3xunHpxAwf0otlfBHL0FjI5DgXUUNbUzmDk=;
	b=Pmt7xv3Oa8uZ1wZ4faujfPF4mG+FyD8a7jbgGI11DznqRo2bSMJsRl4nB/Yje7om90g0
	 CbqULTODuhbeBoZW3GvAD7YXHOAf1X9QS7LaxC7NDqFEDcqdvzuSPMjnHBKDEw6C1/a9V
	 Te80vGbZS7Pbg7PhGFtSfFpGPamMPexFBc0KfDhxPFK3V8QPVmQaOC9Y8L0kB1YYREfa0
	 BAJ3kUV5HKtPlqpipPzfCD8sGtai45fvrbfI5xxo/pouXiutlgj8jkJenJMRlHo7mDG4g
	 ogUpGyygUhwSHu05q3rfWzUocL1x7PtNmseAorVi/VWgjJcZJVVSXX3CkeNcpZY6H/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=qtVJsm89;
	arc=none smtp.remote-ip=209.85.167.175
Received: from mail-oi1-f175.google.com (mail-oi1-f175.google.com [209.85.167.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4151606A334
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 23:11:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F4151606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=qtVJsm89
Received: by mail-oi1-f175.google.com with SMTP id 5614622812f47-57e49de1d8bso1184337b6e.2
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 15:11:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796512312; x=1797117112; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C38O4dBw3xunHpxAwf0otlfBHL0FjI5DgXUUNbUzmDk=;
        b=qtVJsm89VNxi4H6L5LQ+AsewTBAsc2XGG7iHPW90IoWXnZ4y7+6UamVAWTqSLlbvmI
         NLxMvhz/AQBwpaHof1i2xdEw87kfsNRthTEivgCFN0wAmwuAmoWhglIEAgsWLlSyVf1d
         Z4hOFWwA6EHq2ZdQ/bzOCk1xmpTYWR0XRYU251IlF/VOVy/cXW/n2gDF4c9idD8SJ5k0
         sAaH2L9vJeq8l8sKM6vCRsnkoqpTpGmb1ym4X9KsAYLwSU4sLspSV6jqRT3dhuGPAgNP
         lzkPQrIXw07Rsr09H4QIcYlCzEr+UFs/4hiUyUNZLBOyT/Q1ith6T/3S34WwM5m1173N
         W/8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512312; x=1797117112;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C38O4dBw3xunHpxAwf0otlfBHL0FjI5DgXUUNbUzmDk=;
        b=fjIy7kdL8lFdXGFOFmerYX9HvtHuL/Ol7zJtE/CfxT8oTkvJE25Y+eR7YG+9Y1fKF5
         rmp/5+kK+7eW0iFiBOXqRUQK1UTneBwemq2iP3swv/EJ3NpQg1W6BmhtSXdFc6UdLmMs
         4spXtI6kpBBk7OV1GT4zkrLXOUQS+7mK6hEK0aOUFwjLm/friGzZf99qIQiuLZzFJjSK
         +H3dbpBZd+mwSSK+k5YmthxgvK+DtWy3mpVR3zmdkhEjrqo2IeoyCZvACJ5GRlkasCXm
         oRIbqEPqNIlRNTxFQ4yKxXV7WTcW38NLPi2n40qN7U53/QZLnSomk2y9P7sC3BCZi6MP
         34yg==
X-Gm-Message-State: APuU4Z+gFvOmUrVJmBEfuwlyJIvRGxIdVzVl3+Oi7cHnRO3XGlF+n8Fw
	30q8uAAcbh6Lk6z75HQuB521/RoefZA1w8/5yPvYLbvFpjmVBTmEOzLJMuiJwyGemXtaHKBr8gu
	Ccjq42bU=
X-Gm-Gg: AZFdTZcuZLT4UmHYChAGrcej37TzsvobgOg9k1wT/HnEJ62VecI2PjQAGZh/7YAnNtN
	Q0ckk31DJPlZOuwn/yxcnxVfkAzuMfiGKdiAohio1mwAfab5kXdHpxjQqfx9F/JquTxHagQPVBf
	h0f+JLsivOfrHEPNMuxoHUrLBFBKFmzHVJJDEsQj4UKmzzyOlkJ8O6wEkCBY2mgBr8FlG2MfclR
	YpUyD2qBIYhQmCrpQ6B2bup4348cTCwK8p9QrRLfa3zhQbd5CUfoZ5xjV7BZScisIcXqSfXOgsj
	LLwcnAYvYEpAbGto6UfDms2YMU9rk5GOw5HVADhu3foeAkgusPzdoTr0DWH85vINoOexgCNvZD6
	4GzS1dFM9+b95Sj3/HSWK/yPKUYoBdhHxuJglFC9Kn/ul+Fbs+r/xk2me5b6uVQ5KwqnQ7Ce2Pj
	jILr/vLXIENsRQCvqgrLVARNiSVHr0MW8p0fwP9L9LZxz9X4JaotMNnR6JXgHfkMTxzGSZjO/Dk
	Zk+H4+TRti7ZmccKB3QgR56FaFrO3Og+iCcZGSrATzqp6LHVkF80+ssl1CAt04bbUI8I+PaM5wW
	BcGsA4JuihtprrFqpeVTGuZ4C8F3PiCgheQJf+gtN4aKQ9qReIFe2F6hbXR2HOin3sDmKor5PLY
	0Jv9umQRuTc94SGlN3IINfNOOXkFNxSivGMdy
X-Received: by 2002:a05:6808:6615:b0:572:e0b1:18f4 with SMTP id 5614622812f47-57f205a7fafmr5775492b6e.20.1796512311966;
        Sat, 05 Dec 2026 15:11:51 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f6fe2ecsm4086916b6e.14.2026.12.05.15.11.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:11:51 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 01/14] io_uring/net: don't charge the folio offset to truesize for managed frags
Date: Sat,  5 Dec 2026 23:11:34 +0000
Message-ID: <20261205231147.4095031-2-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205231147.4095031-1-axboe@kernel.dk>
References: <20261205231147.4095031-1-axboe@kernel.dk>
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

From: Louis Thiery <thiery.louis@gmail.com>

Commit aaa55c8ff9147b1ce1ba50267aa9f080d469a963 upstream.

Registered buffers backed by huge pages are coalesced into one bvec per
folio, so bv_offset is relative to the folio, not to a 4K page.
io_sg_from_iter() adds PAGE_ALIGN(bv_len + bv_offset) to the skb
truesize, which charges the socket for the whole run-up inside the
folio. A 64K send from 1.5MB into a 2MB THP folio adds about 1.6MB of
truesize, and sk_wmem_queued fills long before any real memory is used.

The visible effect is a socket that looks full: with a 2MB send buffer
only 4 of 128 queued 64K sends complete before the sender blocks,
versus 30 of 128 with the same buffer registered as 4K pages, and most
pipelined send_zc requests come back short.

Only the in-page part of the offset matters for how much memory a
fragment ties up, so use offset_in_page(). This matches what
zerocopy_fill_skb_from_iter() charges for the same data.

Fixes: 57bebf807e2a ("io_uring/rsrc: optimise registered huge pages")
Cc: stable@vger.kernel.org
Signed-off-by: Louis Thiery <thiery.louis@gmail.com>
Reviewed-by: Pavel Begunkov <asml.silence@gmail.com>
Reported-by: Brian Martin <brayniac@gmail.com>
Closes: https://lore.kernel.org/io-uring/CAC+fX10wVVSqGnfCg+aazorsCxB34sUDV-XJiBPd6R3Kuqc-7Q@mail.gmail.com/
Tested-by: Brian Martin <brayniac@gmail.com>
Link: https://patch.msgid.link/20261119232935.1708458-1-thiery.louis@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/net.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/io_uring/net.c b/io_uring/net.c
index e8d5d17fc754..f9ec1e709ef8 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1484,7 +1484,12 @@ static int io_sg_from_iter(struct sk_buff *skb,
 		struct bio_vec v = mp_bvec_iter_bvec(from->bvec, bi);
 
 		copied += v.bv_len;
-		truesize += PAGE_ALIGN(v.bv_len + v.bv_offset);
+		/*
+		 * bv_offset is relative to the folio for coalesced huge page
+		 * registrations, so only the in-page part of it matters for
+		 * how much memory this fragment ties up.
+		 */
+		truesize += PAGE_ALIGN(v.bv_len + offset_in_page(v.bv_offset));
 		__skb_fill_page_desc_noacc(shinfo, frag++, v.bv_page,
 					   v.bv_offset, v.bv_len);
 		bvec_iter_advance_single(from->bvec, &bi, v.bv_len);
-- 
2.55.0

