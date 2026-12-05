Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512273;
	b=AqzOCofAeCdNY76ykIZ+K9LvHxH6CnZM6IMdk45rHQNKK68GD9PKpfLb0VtuKi5vi09r
	 eWcmOU+7eocodOVCdXrxB6sgkcm8aqaRlp3hax/QGawIK6AjskF2vZ+ya5WssxzpzWeW6
	 YGCRTYNl6uRo61wLEY5v3OjeeekGkD8p/TKjw1qYAf0571AwJbWABAZaSOA1ptCi1/LYU
	 OC11dSLR4DRdbTcym//OLgdOoVjTydhK0VFK62tnvqZEuEO58JDmCXAYSOJXREUt2VpZv
	 cl/tkOwUGNyslOJrJnnvjVqBRXYUbfeweSHvBrnKMjj6CbIHbLI4pSs82fKz0yiR9VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Cun0glnwzTLETjsWHgmT2AI50sfug4gC4EfxjnxuZ/g=;
	b=nBqaOjIgggSmplbLp+fRgarITlwAY/G9NwTbAXYiAcWKEIwoEB31wnstb2z1z63Pa/LQ
	 3tTgKqDlwCoTPgCbdKfisaxjizK06F8iInltBY//ogsI/23r3526JcwqHN0/CDuOvzIV3
	 FUz8lLJZpzXSFK+WMTkIL4U6N5/spZrluOjlmZp8LTRcsmIk3SSSK1ZvdjK9aQs0e5j7S
	 a8XdWvyQ6jgohfEl7foFOpiHnbOInjwwFh9Mjv8bME46QiOCVuVQccDPyi2FMAE926O+V
	 EDqernJD1bL6hbUlsVYfG8lZBV+gyp8mLul+W7XtQGeoUM4ySGw5Y3T0hwKdaUmytyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=cV29hRA+;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E96D5606A31F
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 23:11:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E96D5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=cV29hRA+
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-843b6f8e2c7so3244587a34.1
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 15:11:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796512272; x=1797117072; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cun0glnwzTLETjsWHgmT2AI50sfug4gC4EfxjnxuZ/g=;
        b=cV29hRA+LyIuJtyw9PTwGeVTeuRP4GVgX+urP8D/R+5ZlNgSBBkuOuoWA1X+Yvbsqo
         jpPGWZWB6v6f6FUJgU6IC6VEHgE2ML+jSjufer8AYa4S7imVPRE7vcLjqwgVT+lD2/Pg
         NI2D0O0zTAN2Zd5R+xTmBI/T8XUVp7F2KDGOM/fRvsar8M+PCfNCYnna8jKqDbbVDmml
         2GGQyAYz1Nf1qs4+ga28aqvAOpIsHR8EAHmOYGc2DR4plpZBv8X0Jr4d0ZgjdrpC7zhn
         eVUaUKdUgMlUFfcf+X+a0o5ZzvTQqA3nKMhDcCW5nJhIJzWHpGwzmkP5t87zjZbaosHX
         QORA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512272; x=1797117072;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cun0glnwzTLETjsWHgmT2AI50sfug4gC4EfxjnxuZ/g=;
        b=pVXS66vp3WxLHH9hpqPG8+t4G0nE0ssdrl/VrtGRNNvEatDls0iFXM7un0L7106b6c
         yc3BnjGHa3dwy9ggr2LYyy9zekeNX25QSek6m198OFcjMKGRWwB9Ou3ke7MVG7rjeGHN
         C+yegfVrQXxGtHy0VqP26+6GgX1fqOur7huygrVpEHYzn2TPHN969UnBbKFxDP+hRkq4
         7CBXbjBYh+8SJiuN9QDhMgQIifOSMIgG4bG1KTicqGh1+H7/lLqErB58rEpREWiRk+J+
         4E6dwHRubbVMEKS+PIClR8XB4CWt2eAXE1UPzU0dtAOB9VIiSmF2f7gxcKY7kSxhelT9
         MzDA==
X-Gm-Message-State: APuU4Z9F85ao4sLWS01kuYHxJLqTkvK+xbIW8Dx2jlSVHwWmwk1xmFwC
	O/u0b4YN2vE1NNR/0oY9PTHv7MNOFXcyJ1tNlnze40stR7pm7/qpO5x3JLENIJnalQrYX4nnTlo
	xo5gBVcA=
X-Gm-Gg: AZFdTZfrgPdv8Cp5NTFc6wF7gPG8ODDjBt7bXIHjMoIYnpjJF5jAX2ubOBtV0S940iz
	NhupQ0x+xbqtKf40C+3ivrO7/OtudSZQW6YXPQ/DuIop5QDUZFrum5xr0dykwmLLnz3oBR/DSE2
	bzUy9KsCCBwp9UCnJVNNvx/tUlAS3uDLC+4jWdYiCYHyX+Yu0729Ha4bPc1vLS2RlsCQ7DMYHpr
	0f8EcsZBjXPDfINw3NuJV0Dt1nUpSqUL1X1Mc2sdb6vMfpiY6eMlv9imfINiHWqQJJuNYdhgB2l
	v0cBu0+NMToGjNNp4Sco62dGHhnX9GBIMcBgOUhEOitIMhRk1RGMXdtPK7TaaeScZXKQE8EctI4
	yWutTar9MWZePV7Hd90fhBjyAYN0/TLGHktd/16ATCZfwpenou5MmJjpnpwfAxya2O+nS+th6zN
	eyUTUblbtbato/78slKhjA2U4Unz4bs6WU5Gp+A26586pQisJyUxMu3mm6gLbIhsGapgR3mhK8Y
	7SVZt1wSi/9WJXRGCtMntIso3L2hAaUNxuqJyWLTPED9p9GURwMXl3FNFa6wzN53VojaIlq96L3
	/Z4myJ8lyXYhAy/T/gXKTz0vTQchX32max+lFuvdCfNbOEQkxOfqLPldiro2yhINdMe6ho88RuT
	6SzDkwvKEy1y5zOMG6wKwJ6ktGreaF+VLuoUXlYJm9jbnLMvx/H/FaeTyCA==
X-Received: by 2002:a05:6808:50ac:b0:57a:5851:f586 with SMTP id 5614622812f47-57f2087b804mr5483444b6e.49.1796512272065;
        Sat, 05 Dec 2026 15:11:12 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f65febbsm4163964b6e.6.2026.12.05.15.11.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:11:11 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 01/15] io_uring/net: don't charge the folio offset to truesize for managed frags
Date: Sat,  5 Dec 2026 23:10:53 +0000
Message-ID: <20261205231107.4023506-2-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205231107.4023506-1-axboe@kernel.dk>
References: <20261205231107.4023506-1-axboe@kernel.dk>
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
index c6512064bdda..53773b0d5276 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1414,7 +1414,12 @@ static int io_sg_from_iter(struct sk_buff *skb,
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

