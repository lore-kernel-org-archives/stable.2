Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512391;
	b=c5mRW/w2xutZQgpJlXCreXf1qAhpOmviFCR8kj7dIGBF1zjMAlTsiElJlgSYJc3O+AbY
	 X8ZX18Jta7C1g3CmpayN+88YqTbLv8y7QXnArnHzNDns0ywRFTXbBqgf+rCZkthp+NQ0k
	 I9COXrECqUu8oe63L/wDRnpwqbKsEWDrAM6Ng+Xnjn5CmSVRYGzzbgoXlzxPz6wkCnues
	 vTGJ5j1xQ3WasZl5odgUxC7EEtl09N093M+zdPlgXMIZ7uKTjL0wka6ude1RGZTAvkOaH
	 rATqasiQCslgfwUvXphTzMcaVKgq3DeNueSxLbVHf1s+4FdANgpon1fWAIvarBnyqsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Br9gvDCfJhGHpGF7APh3K7cj/VemisS3dQlSvFM/kcA=;
	b=pHv5Ax7shmXAmEqR6rTC7x30rM8LLaau7RjFrzRtWleHSuBqSAquYXUMcQfqbqOJ5j3n
	 /kf8vtQZVKGwhz2dwf/V0W7SMNwJuAEYAzkyugWT9TJogUXbukE99xy83UN3EBgd5e6wK
	 lvYCFBBoUbJe2TWVhuBQO4+crW6RRJrSKF2CDhZF3PAtw9u9gTYNkVAMdB+4HzOTqutJj
	 Cl9AWpOMAYIMW2ow9W34JczMI7juQ4fTfOW9E+b5tCMgGZ4JtIHs13lwSnwuao+6ds5j0
	 TYx9WkptJdH5doC8yu1ceK9YAiwKlZWK/XiNYB7rk9vzfsm1DN7mVlz6RNXpEUWQGxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=P8QaW0xa;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CFBD606A322
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 23:13:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CFBD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=P8QaW0xa
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-863fb92df84so887356a34.0
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 15:13:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796512390; x=1797117190; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Br9gvDCfJhGHpGF7APh3K7cj/VemisS3dQlSvFM/kcA=;
        b=P8QaW0xaSSxwD0Jn+D7bY20n+BGdp2hHsBTG2xUHjAFMkdqkuRdLAYaN8gWgIosT8a
         8y9kdwTzujx1QpblUDAk0FZ7rz0upB7EqE/UeemO5ToRSisJj6xemUZi+rquJdhS7no0
         ugY0REDSvkKTjSNrXNeWhFaQfgg9e/l8MTOp1INV4oujB026MKV3hewWgA0lrb7j+SUM
         0keTqmwRowcuQVDFdasnXDqYXY1V8j8gMmcOOg4YntMPDA7vKi2Pas7PGUVSRZFTAn2V
         +nW7Xi+vqrzKCv3rYIsLkK2V3zP90FwRGA/yjuNIWiyFSmKsaAYv6x0hYe9PJb2mT7r+
         65Fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512390; x=1797117190;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Br9gvDCfJhGHpGF7APh3K7cj/VemisS3dQlSvFM/kcA=;
        b=gSvY5FFyeeXymqZCDu10JvHeOKLYcwxIrX/6psoPUclxc2laOc66P/XKYOAun63hT9
         ZevxOyYuTQosWJKAGBnItSm14kGZ3Z/pFBSIwfBySEhYOsMcH77+R4bitj2/thXXyg7E
         ugoXDGEhPiy12cipKKKQvnOTbeRCSDZ5l6HZFLTLguGeKO9MEzg8Gd+r4I1+bmP88K6F
         agKQVFNtSunsPLLU89Z9VPWrpejqH22wEKaNWpxgSAfoYm79H+iMnhG8a69tyBFfFAv+
         1v0CVBVlKhhOdwrZqMpo8/V11WWYQXtf+7s9fFtChMWITyRyxAdrfebEAzdw7bkJFri7
         EenQ==
X-Gm-Message-State: APuU4Z9dk5d3ZZQLU1Jg4DsMBEuMuijvQxqvtdwDxdDdLgNfL7diNkC9
	OqlYE5LhhhaFxrPtpPbjK4RaoiFoBxOWc0+AYJrTH63eHAhT7A/R2IPxY1eLjszkEJCPEviHyYm
	GQ7PpdxA=
X-Gm-Gg: AZFdTZfcfP2NybWuyqcOhqMeEOON6YN9kZsZazEKyn8uLtN6dYpai4rIqzb94+xe8Gi
	MYqvjx59W42EbLC8k6UF4rXbFZmrcdAI4wMxyCK4wnAzWkmz4z7x3B4BEExfOJ6AegXjOH4OG/y
	nxku3aZ0RIh9EbUZuujkqnULMl7w05bsZiwdrgISImRSe7uoW0YAjSezBQl36PptS1u1z5eEoGP
	XUB/w+1yWeRY2mIWyzEtUgAk0oPMR6u9N/oKAotjyw7cQ23+9G43R/EbdqyF3Dod/sEd4HKpxWW
	2M/PrzrEx9NIzOBaa+2RkiANx5DBiBgRgofDAaOs0tZJwqNNSllsL/JFYdsWLEnlsp5JrVXUXjI
	ug7GiPvE59SmnZtSJu6GeyXa+YQ2HjSd2V+pb8HhqdJL/6TLoY9ZaTSVy/X0xRW1rLo3IVhZhMa
	Ld9pgDLteaeTQHIWUVDGIpaui+faul8UU7CtPM5R/psW+mSHGKjs3kMksE51TgQeyQOXtxkZmsr
	8qRQ5lWkPdtc0LYCFMBO77SctVq7jAVGUxIM2h5IhIo8DAv3C44NJQt7Ico38x+P2AEUCNjUzAT
	W/moJ14ivFjwdEmaeXkE9d//dX/7WOabJjNfy0FGUXgsxBK5JHJU9dj3C6JgePO9SowKUhviNtE
	zG95ET2wo547cvHC0VpIf3yuNkHw5ldoAblXr
X-Received: by 2002:a05:6830:2303:b0:862:ca2e:91a6 with SMTP id 46e09a7af769-863f89caf14mr6752643a34.19.1796512390087;
        Sat, 05 Dec 2026 15:13:10 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8331ff6sm6269737a34.22.2026.12.05.15.13.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:13:09 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 01/15] io_uring/net: don't charge the folio offset to truesize for managed frags
Date: Sat,  5 Dec 2026 23:12:51 +0000
Message-ID: <20261205231305.4158103-2-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205231305.4158103-1-axboe@kernel.dk>
References: <20261205231305.4158103-1-axboe@kernel.dk>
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
index 4b36883e101b..d9eecff5a935 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1501,7 +1501,12 @@ static int io_sg_from_iter(struct sk_buff *skb,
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

