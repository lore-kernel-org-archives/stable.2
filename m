Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797274580;
	b=kJNk4lY1tgH/kXlaTmcP0QT6QWSklxQhEDK461w3/GKOfrGWRQ1I4LKFlcso5Y8Zrrxf
	 I42EHx5rf/qvPOezU2nm4X4IsixY7XMRehyhuFRQo47ZB/J3C+NyaJdZugN74CAgmtaG3
	 NdLgE11cmtdyRLuBCp4w9sl3vGJTYFdB4qV+czfFSLfSOFajbNZBtqPNr8NxRYzOo7xRm
	 Iv/NNe8HWxqckvp/pE5VHeiGWbJZAfcqXngnOgvBwnXyoRPi1lqWOwuvTbBJT7StkQP4u
	 9qModRf/0hoh41KiOX5f2sW7rthF537klQ1AQfA0cOOJ9vnRxOOuucPtlr2iS+ZEHlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274580;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=00DVMcBfCdgEqvJ73h4cr8yRuGLk08Fx5twNKXhdyWM=;
	b=oivgDA5ikPH1E3gAdrxMePJqybdP7mBmIHhOlzFxufUBf7jf7wMShibOAeYkUyunlwq4
	 t0+Si1/RyMBx1NeOO8ICOZoZuqm845QgJOqQl6EHFC8V1LLGpl2L+b4sS3IyNIat87f5Q
	 Ly8MLHjuM7MzxhJ4X94li8KWWQF4ncCsRfnMJBnhpvLRemI7OaKfWzNFi55n0K0dAC12w
	 und+y35jCAy7GYlykCxpbnpdvcGRFts14H2LEm0YUZp5J8YEgTkd6ps09O/Kqawqvceg4
	 /rfFzN5pBZ58TQZZ0XZm9QVQYB4gllPLpF5IdWZWR8BC0aoVGGvz8jv72U1FBLKTB1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0PkXEbNt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B2F7606A33E
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 18:56:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B2F7606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0PkXEbNt
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-67e722a6200so180d50.0
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 10:56:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797274576; cv=none;
        d=google.com; s=arc-20260327;
        b=mjRrsClM80O5mrnMCXYshJe7Z2/+Le9ukAb3e5vNESNKNVESeH4LvshODNJ0QpBZTH
         OyKwB9EMkWwGSOWo6tUdUT/QBMBabL0yLpi2D/L2IL1KCPH4Y/UJN2uED5doWEA30SRL
         4X0E5U9k93eAN7UzLh2L+BgMxFK91Hkzq0aDC8N8XJuYw638/72sPni/d8VRCedbEJWb
         Xhq5Ia2/EahpaAyoRV5M0IIku2TveEE8PzO1RXRTYC/yL6htTtQWIbnYpEgH19REcLU4
         me6OXG/2ZeKbdc14rejQSXuBVF73Nby+dMbJl+z8MZZ6GybTYmVP8NAg/Way0GPHMKGx
         ppiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=00DVMcBfCdgEqvJ73h4cr8yRuGLk08Fx5twNKXhdyWM=;
        fh=5OWvLL4ChJlv1wdJ44S7rKvD5TsGiyv9Blj0H7DHmAo=;
        b=KWeJHtZZxsK9iOyVAMaI0M3LlVgPMXrnpCAow5Kxkx89/6+eHT1t4IZJ85vqWk3wYn
         OtZSUOheVvYUWKP1zGHfkJi2R2qsXbedm7Pa00oipAYIDAC0WcXNsbjpqu9n8gCyLKQI
         gj5kzTswOr8KTKju2ZK9GO9V2ivrj5aaUx/vGm8ftGtrSXdsT0O0adKqKngJ95QzK/FH
         kuMqILrG/DzD0+kWvjQNry7xe8uHfnU4qe6fyNpPTN1SL5+N94/O3dw1n8H+Szahbl/m
         m+x4h14AzC3Fs/5nca5YFNqkD6wkIQAWhfXpk/5svvfeSm7eViQSU7cgkulXS2kKG/Ap
         Ndaw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797274576; x=1797879376; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=00DVMcBfCdgEqvJ73h4cr8yRuGLk08Fx5twNKXhdyWM=;
        b=0PkXEbNtxnKpCYi2d5tPCF+J0D6KlQkE1wB727U94EoDUn4evhKMVbeERAv7TGF+WN
         2RI+6haUoFxWi2VaAlgQzxwZnNWgyiCvicBJvi4oQBWrKsR+cmSNcGHNZ+NJ5NwvMZsI
         RY++3j3zK+1LriwIPTF+QlTO4bdpyPQmCuEP/L4oNpTOZoLHO9b1olQ5MXnmxGGlKi/J
         W7l9CPHnLNrCYGjl4wLXwoQNkV2N2PbLo+NteosfaHIF97XA0e7RHH23Y4r+9x0VMKcR
         Ii61NNIdZ2FtrPvxkyKVVRE+RrUoYOLseQ99ZsSlwEgXKBcIog6fedmVP6vTM3FGlFag
         ucfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797274576; x=1797879376;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=00DVMcBfCdgEqvJ73h4cr8yRuGLk08Fx5twNKXhdyWM=;
        b=0UgBT9n7R6c5HGw39JzpqY8T41r7t/bz9xqCLBw6cBvDzUjyMKvmflRmFsvox4WQ4l
         ZMITIFxnJaNoqllSycCI5bdQUrzy1iLoiw+KwSUDb3NCJsJ10PzOd+nG3RW5UbNk6Dq+
         pMRhiM1D+CeDaDdGDtZCe/ZmHAG7YxiZYZm9cC2r6Mj13/Vf+5t8Jt7y2g2bCq+9WqnK
         iJI0/uy0wHUEVIw0r1JKt9U7QGDf3W90ag0Um9+ouGVRsWcaoEhK8egBI8rlwPKqBQUo
         hyHR42JneW7/0HFW46szDmuU37N7Q24pfEnVKuiDFFvbmoekg+ZblG49cPLWRk8TfUgm
         M+Xg==
X-Forwarded-Encrypted: i=1; AL+hErHUiaoHmFwX3fG8FeRO5gpeAI5KxSqoIopHt8AYcVbbomQdrgSFaDwdvUDypHN1P1tZSOSYlXQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uESwZh1NWot5K5bI9e+v3cdJXmpPpgpQG3qF+7mxemkPpOUPZFE
	tqCQiGxXsA4cHcC5TlgjxSfu0/tSTGRhYNCCSV+3Oz5Zbo1/pBqbg2vt5rwmMybnIypIDy6DJIH
	2daih2UVf9sGMmA2x9thgrsKQpsAWUnI=
X-Gm-Gg: AZFdTZfs9w7TkEA3O/eEiMEQ09UmnEtRuZJ5KV2EI7yg2YGj+Fr5MnLUmqVYjefnwdi
	4PoI6itB2HhXnY26TAtJEaxK0NDFbQO/d6jnIBfTIdHxlMJLzliUB6zaUIOx7+M7pfeiFi0b3j9
	PygSWk4WNAfrZtRhytnt+fXCwKdYnaJ+YX+lQNgX880PB2P8sr8SZQ5SCk+Ytofna+BppODFIYm
	fHfSTg7VLqP5yr9ZhknopuR8Tf4WXzNwmEgFWu7K4wONIsL0ce+RXhCRKuEQViQEop6T8PzJyKl
	D84mEUs9LxxRqRqz+cN1fRnOafOKm9LQY8Azwulwny/8ClVlnBUd99Y9/l350k0sDUIEeZOj1od
	LNaTUAULxqthUMMnxzWzaGvrPNeGVqcxUA/IETh8a3kGlKVEEUDWwtFc8
X-Received: by 2002:a05:690e:12cd:b0:67d:a798:40af with SMTP id
 956f58d0204a3-6805e8e2d7bmr7642148d50.4.1797274576460; Mon, 14 Dec 2026
 10:56:16 -0800 (PST)
Received: from 95991385052 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 10:56:15 -0800
From: Andrey Ryabinin <ryabinin.a.a@gmail.com>
In-Reply-To: <20261211002027.1385448-2-jeffxu@chromium.org>
References: <20261211002027.1385448-1-jeffxu@chromium.org> <20261211002027.1385448-2-jeffxu@chromium.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 10:56:15 -0800
X-Gm-Features: Aa3M54pmmB64jaw7QtmlDkni1TNsxGezhpAc15IBuPKS9tP0HRr4SAGS6zLVZco
Message-ID: <CAPAsAGzhyOjUVRqAOCs3tB=+LKY3NVt8jD1KQ5UnKEF4jSY0Cg@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] mm: kasan: skip KASAN for GFP_HIGHUSER
To: Jeff Xu <jeffxu@chromium.org>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>, "Liam R . Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Alexander Potapenko <glider@google.com>, Andrey Konovalov <andreyknvl@gmail.com>, 
	Dmitry Vyukov <dvyukov@google.com>, Vincenzo Frascino <vincenzo.frascino@arm.com>, 
	Marco Elver <elver@google.com>, Boris Brezillon <boris.brezillon@collabora.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Chia-I Wu <olvaffe@gmail.com>, Dev Jain <dev.jain@arm.com>, 
	Ian Rickards <ian.rickards@arm.com>, Jann Horn <jannh@google.com>, 
	Jeff Vander Stoep <jeffv@google.com>, Jeff Xu <jeffxu@google.com>, Kees Cook <kees@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Collingbourne <peter@pcc.me.uk>, 
	=?UTF-8?Q?Pierre=2DCl=C3=A9ment_Tosi?= <ptosi@google.com>, 
	Ryan Roberts <ryan.roberts@arm.com>, Tomasz Figa <tfiga@chromium.org>, Will Deacon <will@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
	Miklos Szeredi <miklos@szeredi.hu>, Baoquan He <baoquan.he@linux.dev>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Allison Henderson <achender@kernel.org>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, linux-mm@kvack.org, kasan-dev@googlegroups.com, 
	linux-arm-kernel@lists.infradead.org, linux-fsdevel@vger.kernel.org, 
	fuse-devel@lists.linux.dev, kexec@lists.infradead.org, netdev@vger.kernel.org, 
	linux-rdma@vger.kernel.org, rds-devel@oss.oracle.com, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Jeff Xu <jeffxu@chromium.org> writes:

> Move __GFP_SKIP_KASAN from GFP_HIGHUSER_MOVABLE to GFP_HIGHUSER so
> non-movable user pages also skip tagging on allocation and poisoning on
> free under CONFIG_KASAN_HW_TAGS.
>
> Pages that userspace can map with PROT_MTE must not carry an in-kernel
> KASAN tag. Otherwise, tags cleared or written for userspace mismatch
> page->flags and trigger false positives when the kernel accesses the
> page through page_address().
>
> GFP_HIGHUSER_MOVABLE already sets __GFP_SKIP_KASAN, and arm64's PROT_MTE
> paths rely on it. However, since commit 25c17c4b55de ("hugetlb: arm64:
> add mte support"), HugeTLB pages can also be mapped with PROT_MTE while
> htlb_alloc_mask() still uses GFP_HIGHUSER for non-movable hugepages
> (runtime gigantic hugepages by default, or any buddy hugepage when
> CONFIG_MIGRATION=n). Moving __GFP_SKIP_KASAN to GFP_HIGHUSER fixes those
> false positives, as well as the same mismatch on GFP_HIGHUSER shmem
> mappings.
>
> This also speeds up non-movable user buffers such as DMA-BUF and DRM/GPU
> allocations by skipping per-granule tagging and poisoning. On an
> Armv9.2-A device (6.12 kernel, kasan.mode=sync), 32 MB
> /dev/dma_heap/system alloc+free latency drops by ~80% (~59% alloc, ~98%
> close), and an app-loading OpenGL benchmark improves by 15-23%.
>
> Trade-off: callers that access GFP_HIGHUSER pages through
> kmap_local_page() or page_address() (such as ramfs, pipe/FUSE buffers,
> kexec, and RDS) lose HW_TAGS checking on those pages. None store kernel
> structs there, matching the existing trade-off for GFP_HIGHUSER_MOVABLE.
> Generic and SW_TAGS KASAN are unaffected.
>
> Fixes: 25c17c4b55de ("hugetlb: arm64: add mte support")
> Cc: stable@vger.kernel.org
> Reviewed-by: Ryan Roberts <ryan.roberts@arm.com>
> Signed-off-by: Jeff Xu <jeffxu@chromium.org>
> ---

Reviewed-by: Andrey Ryabinin <ryabinin.a.a@gmail.com>
