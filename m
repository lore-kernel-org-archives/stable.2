Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796856344;
	b=2aBwNp24d2ID+VGyTqA7ctnugL4VAQhjrdaLdqsjeBtqBZmyCV8YXwjleDq0N3/ZNZB1
	 aGe5tdiv7WyJ2AwtH3vNa6JqK3ZbnJ7+MyfPpNBJYRbpKUPlgrdxIMY6sC0mFPapi9ZLu
	 G/x39oM0kN+zylY7PtU863wzrQpNgTBpSddaITHyhFIt5ycILe8n+Ub6M6+lw5DrKvWEX
	 NozMAKxrcQwd0688uYnPVnxkH8gmfIJOz8rz/zYHqyY0yBhS3+IgMxbEIhh8X7iZyrMTW
	 9/aV1JtmsWzi4wMwhqvIFa3ksVLAX7Qw3oLgYBJ5zf4IFNiWxq/S7JT41rzBnQiMozQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796856344;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=ounY2iWxU8c8rD6R25UMkMnyDq8uEFyZLU4k6oZpOUg=;
	b=xP2b4zeuhLnyA6sqb0dVU1amNNpp6L3/ABREKjB1bnYzuPcnxxgh114ZxS2Mqr9A6wgS
	 VfJDs3r8iUbPQHVO9cNr55oa/QOLHML4CMby7a+pq7xTS3u8CNhy0HxbdY8A7mc4QSsKf
	 o6FzXzvju+lmV8Qi8JiWFeex7bdJpU2gD2+yrZbgm4lpv2TtGXyO+JgHSX6ZKPEHA2mFL
	 1pVrtokrY94gc429bCD4LytqMugtx7Hhh70caxJYA1P7bCBZNOlnApEIiNaROKeyKwOU7
	 MbKCrYtK1n1L0wD9yCucybKLoEsgVfL4qwGZ6r8H8+f+wiI+y7dwZMGWBLphk+m8GNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=l08XslbD;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B420606A31D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 22:45:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B420606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=l08XslbD
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55e31e33b00so13908121cf.1
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 14:45:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796856343; x=1797461143; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ounY2iWxU8c8rD6R25UMkMnyDq8uEFyZLU4k6oZpOUg=;
        b=l08XslbDOPhicQI8Q7N6Pqu7hdHNKxs3hk2x5d7DrW04U8onqbiJpGIfawe3wG1/1u
         /AVNz0cabHt/6Un6yqioKxxoRPr+8o/Ao325nSorhYapgU25ZKMRkcDtLthA1i9D2pwm
         OeNEIHMcMkFmL1gbJj57IuGvviXETzOjhIrsbUMsr3JWR5oP8+SKurvXeT3RS8jOZ67J
         7gNJ8Aqjh3y9EuRiKoQmVt4KGXRzjg7qGUPNEGeS9yKdoeFaemhyVLLlol8UuQCg/4rp
         2eg/IzxbAUBKEjPmP8uAelhX0MlmkdSDF5jVs1ccMpfTvcK+kr9QnbfImhBl/V8iSf9Y
         bDow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796856343; x=1797461143;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ounY2iWxU8c8rD6R25UMkMnyDq8uEFyZLU4k6oZpOUg=;
        b=YcIxxjsn0g8Af412XLGmZoSdeobwXXzmADFQi886b3ODRZ/yTIuBY9BZbmpd3Tqu0A
         q5GtPycSf6tHjlPVa+cRhfVcydMeGKPNghXmL8HqmyFRcKNUYjGbBAnNSTrsOemxLA5I
         RtOc1KPEEML8X0zYcFyFPdQpNp7Ci9lKJN49+dV8lrAKI9PLFrbDL7rTPvlvOt4yjn3r
         wnMgO7L5Vx17zgmINRXLDtrWvSy7DNBb9TlUGN0Mn9rPWWEr+0luOnCpwPTB5Z4J99Xe
         ANfPGPH8mzGqFnCRaG8ucSEFQS8MaOBqafcBOC5uAeM0ZnHoGTQ2F+18HnG2DDR5UbCE
         0Ipg==
X-Forwarded-Encrypted: i=1; AL+hErGe8Fp84ugijfLcB4bynu2YMmHohHiNTrmPFYqKZzuwiLprE7x18tTlklwL5Mc/FF8FzSQ7iYo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ts4zMiPs/YGjJfDFK7PZWgHkLDKXLEYLCspijhflpcTIFBjHP
	nzSKsBDhEVL0eSbEPKuMQ9X7Ds2r151c2CYcKIXVpM3oPhIi46Bo4VhOKB0Rz4P5zfQ=
X-Gm-Gg: AZFdTZeKJGc20Y7XL+VPZKd7vcYUqbI2S9vwF1Pt9d54ckOKK1wxTXOmuFwiuxQlkdg
	dHQrcRVDaXDzH+HP8AxyuxGdzuSO0g2rifgKpVt3kciHb2KPeW5epLcaJFyFkwk/bebSXwDpbpI
	5aITCl9xUJAVJAs5G1pndUtVDJjHAncEpWItkwyfuae6PvViKxr7CVWJahZS0HInCUtBw6wArAa
	6o0uv92BBK+zms/NA5dMQSjBkepdKq5PUeDY7bLB7Qpi0pMH3k7LiH5mSF2TRFR/SRq/9zWQBzF
	TqEDfhIm1GuzuB964kNM5mj0vkTDvhXBtq+5js4aEN1ZxmAzaQ9/IaiD6PhmNsOL+N5vcHqoTsu
	iaoa+0rY/TTLvUW3g2dY3E35jF6FZQOmR0TVzPGILkd2EVQ2cc+bzBN4hFgb1ezUBZA6EXTpbbM
	sJv56+3MA/uck64cNzr1wapETMJSai6PHSlKO9bUsJe1AWRsLYMOYSECaFF/ChmCQTK9Puw/rrw
	as0RZc2Vp6zhVDhiD8bspNgu4c6bJrFIwV1lE6PbGi5sOyPSGSX86rQInjDhdUduUlvXZh1rXRF
	ef8EYwbobKn9VV96zgjq5S6YOynv+G/4kbBIFkc3Q55/TowENyKvv19NC6VYXE5yRtPoLIG9wqE
	2GvXogrI=
X-Received: by 2002:a05:622a:2296:b0:536:5004:6347 with SMTP id d75a77b69052e-55e7da43065mr62012671cf.25.1796856343196;
        Wed, 09 Dec 2026 14:45:43 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c318bc62sm28111496d6.40.2026.12.09.14.45.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:45:42 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 2/4] mm/compaction: call set_page_refcounted() after
 preparing the new page
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
 Michal Hocko <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>, 
 Jan Kara <jack@suse.cz>, Kiryl Shutsemau <kas@kernel.org>, 
 John Hubbard <jhubbard@nvidia.com>, Johannes Weiner <hannes@cmpxchg.org>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Oscar Salvador <osalvador@suse.de>, linux-mm@kvack.org, 
 linux-cxl@vger.kernel.org, Chris Mason <mason@kernel.org>, 
 stable@vger.kernel.org
In-Reply-To: <20261209-set_page_refcounted-v1-2-9608eebc4f7d@kernel.org>
References: <20261209-set_page_refcounted-v1-0-9608eebc4f7d@kernel.org>
 <20261209-set_page_refcounted-v1-2-9608eebc4f7d@kernel.org>
Date: Wed, 09 Dec 2026 17:45:41 -0500
Message-Id: <179685634185.3270528.1208161136593763430.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-09 21:20 +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> Speculative references, such as GUP-fast through a stale PTE, must not
> succeed on a page that is not fully prepared yet. For this reason,
> we changed the buddy to set the refcount to 1 (unfreeze) after
> prep_compound_page().
> 
> compaction_alloc_noprof() still sets the refcount before
> prep_compound_page(). Consequently, GUP-fast can pin a large folio while
> compaction is still preparing it, which can corrupt the _pincount and
> leak folio references.
> 
> Let's fix it by similarly unfreezing the folio through
> set_page_refcounted() after prep_compound_page().
> 
> This has low urgency, as the race window is tiny. Still CC stable, as it
> is rather unpleasant if hit.
> 
> Fixes: 733aea0b3a7b ("mm/compaction: add support for >0 order folio memory compaction.")
> Cc: stable@vger.kernel.org # v6.14+
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: simplify description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Reproduced with a bunch of concurrent allocation, free, and compaction
with probe that explicitly does a bunch of speculative references.

LGTM

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

