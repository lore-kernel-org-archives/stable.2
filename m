Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796086428;
	b=sC3aS4yjZqd89YPnyufMbngd1AIzDS6ghixdjsvqiK2PsG76N5dvAsZr5V53/3sdvVWx
	 ivR6+N68rudy7cQNKbnf61GEV/9hUuFijXMO/DQBv/vCveSVGdxgxTFPjEo5XiAb6Pbbv
	 MGnao99/ZpUNn+fQcwEnjZbV1d51xpldj+QV7Dashb2t1K4ljQhnujoS7a0jxsFgh+7eK
	 +pxtAVLZcojB6lIgUKGDglbO/0s4Q6X9XlBcCNntUATMMjV3/nao/lIW8StGJHu5vhqkv
	 LMXgVMpTkxgbI5SpySw4JOd89HzyZTB3LQw89WxsIjBIKIGArnKbFSoRBswiAbQD+ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796086428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=x9vWtRUN6wMy6HuMGhWpfFAIB1kQ+VKyiqs7oldfENw=;
	b=vkcX6Z5ANOPq/80UoB2KuKVj59/BHm3noRNwaX5kFK44J+9vwxMC36RyaMMIAVRl63Oq
	 ETe5pI+F++ftA7KAmgzy6PnEA9ZrI8IbcceiapZNBeDwGp/7aFyBsXmjZ5Fnn3ObNmRBH
	 9yppZYw+RCAMQRM1akY5maiYXV3emPP3uvlegeMQbUKqjTA9l72j1iUGtxd+BLBAHXS34
	 E+afGXg1HuVjLOSHwLs0Ty78Pm0l5Gth+cTBIn9yVvQrs2Q9xy+ubYH2O0XOMenOXVrGx
	 tXMhMWcDqYn5al+8DnI6cI9EJXIC2Q3XZ3CqdNjtNaWEjdikslYU46D33MgumaJqkww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=F85wdNki;
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BFB7606A31A
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 00:53:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BFB7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=F85wdNki
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-920fed989b2so104533066d6.2
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 16:53:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796086426; x=1796691226; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x9vWtRUN6wMy6HuMGhWpfFAIB1kQ+VKyiqs7oldfENw=;
        b=F85wdNki9WDquZCmIY/EKv2/TaTZWIYd/SvsfSsvtk/Xs5aO9VZrBDvpuYKQquGR77
         pFrDPqPvIc8cjo5nK0pXh2i12AcwfEYh371ANO/LOaodu0I273QWCGoqpgRW2WOGEj6X
         1QijWG4dnWCigtJVi2kfph/ziN5IVmzdpZoX+tfahh4icNd/v248EIvLOR0whDk+y/Fz
         U3GnwNOH8YD7zKEFuUdX/aDA0h1bPKEWhv5kwcT+vR8c0mRXPVMPeH/SnvuKNeF+oEMx
         PxSEKnfm3dsQWyQsasRDgOxw8XWF76WT1kcNPhIsCptHPeXcNoWvc5akFaUrb5GWQ1DX
         o2eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796086426; x=1796691226;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x9vWtRUN6wMy6HuMGhWpfFAIB1kQ+VKyiqs7oldfENw=;
        b=qXmV/k+8jfIAK7Nrt0F2VgxBLxnihxaY9/wsvDEOuOSSgOo7rel/EGL+r67C0UznTJ
         fzc2BPUvW4103f8fGQ4mr/4QSztFMqfGULJ8tRRIbNHPMeSY4OwskrnHRJ0GwWdLRJqD
         5AOtOcR4D57hrevY+DRwM9T5/uPB28/0ncTonE12qppSGmkA2EWEtKyDcbE4XqDDcYl1
         r4JjubjvAtfP9LwA6gTTnsk8/hwFj66KS/kZfOTXKjuEuKGYLAGVa8cnbhyh5YV8pAZM
         pv8bSYvMqGpE900WGOree9+FFF9Mrq65LzCmAAj8Kddlvow6Uc7i+jF4Zy5Q7pr2ortR
         Javg==
X-Forwarded-Encrypted: i=1; AL+hErEnOHxP061HD0SE83x1mizNLHBD4FrGFOh3e5HyBX5qatO7FQwJza4qoZJg+1Pv9fFoe+vpi1Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z+wTiONihar8c9MCL/cWYDyI1ZzMQU2FZqgg1QqpLghciwiy47s
	Kw2gdacfFqlGaOUTYbPbvnzpyAkdjdDQwweUjOCswbdlyja2C6O9jc8b+Nhi5NYxsMM=
X-Gm-Gg: AZFdTZeI5gYZOw4Ez2cXb+bq0Y7sd6dFgTeN7YIgRyCRMgmq0ssjGu6TzcQ1HGEkm7T
	dYlOu2lYdB6r/n8fG9g8jv9e9p6iX0HUJS4ll0at+lRCDDvjlhhNPcO7qvtbDuHG9fTBHpvxN6m
	6KDol4G8Z6L3tZXLJslq0Y2793y10T83xKAEJpzLhTcwImwlhMgCwxxgwwt9WdrWgp0k/wT6h5/
	uKvHkX2Q3V0eAQefEiGvY0aP0qt6tP64PV3VfHPVIqQFU793jAB2ikUr7pHGg0+/QoFl5uJ5CnH
	02dhpWPE4j0c3o0iJBhz6V5ej0rCaOd7+ruFV738naqh7UblvH3+zHvKRw0dTlIqNm0StNiESct
	J1myy597x1UkDz64l4+qI+BGJTYWokpqSDOTiXKDfUN21ona2LuyejKZnSxB61d8FlyRWz2AU43
	LBLJgVjXokBrg5uKQp5QX7NNc4PUNA4VwqGrZX/0qv5tGrFmInNhv5VkZBsRCTaHn8CkMpI0xbz
	RDAvvv+eLHJpkMetyCRfnWnKsBuB/uZvt6QMJZmKdvYwaCZRTd+CxXtorvMyGa/ozAgCTu8o76L
	U0T/xQ==
X-Received: by 2002:a05:6214:5541:b0:921:ba34:26fd with SMTP id 6a1803df08f44-921ba3427famr24246556d6.47.1796086426227;
        Mon, 30 Nov 2026 16:53:46 -0800 (PST)
Received: from ziepe.ca ([142.177.118.84])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0c33fsm306499136d6.36.2026.11.30.16.53.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 16:53:45 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xYC7s-0000000GuGc-3S2G;
	Mon, 30 Nov 2026 20:53:44 -0400
Date: Mon, 30 Nov 2026 20:53:44 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Leon Romanovsky <leon@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Mike Rapoport <rppt@kernel.org>,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	Hagen Paul Pfeifer <hagen@jauu.net>, linux-mm@kvack.org,
	Chris Mason <mason@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH] mm/hmm: refuse secretmem VMAs in hmm_range_fault()
Message-ID: <20261201005344.GB1856591@ziepe.ca>
References: <20261129-hmm_secretmem-v1-1-113c4f5e18a1@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261129-hmm_secretmem-v1-1-113c4f5e18a1@kernel.org>

On Sun, Nov 29, 2026 at 09:47:02AM +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> secretmem folios are removed from the directmap. GUP refuses secretmem
> VMAs for that reason, but hmm_range_fault() hands out secretmem folios
> to drivers.
> 
> Consequently, drivers that are not aware of this might access these
> folios through the directmap, resulting in a kernel page fault. For
> example, the rxe ODP code accesses the folios through kmap_local_page()
> when copying data or performing atomic operations on a memory region.
> 
> Let's fix it by refusing secretmem VMAs in hmm_range_fault(), just like
> GUP does.
> 
> This has low urgency, as it requires registering secretmem with a driver
> that uses hmm_range_fault(), such as rxe ODP.
> 
> Fixes: 1507f51255c9 ("mm: introduce memfd_secret system call to create "secret" memory areas")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: adjust description and comment ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
> On top of akpm/mm-unstable.
> ---
>  mm/hmm.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)

Reviewed-by: Jason Gunthorpe <jgg@nvidia.com>
