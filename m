Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796856163;
	b=CNkQxRLv1NkDCNG4ZMvjzykGZIVIUaeKI41epq4VIS5QodYfVzuDiRIBE0MzBXY113GL
	 HVhTzSzTuoOM2f7VO78UFFFjV7/PC92c/ouXlAOVRQWpFsX8T3+RCshJA4Z3ddlvAAdmA
	 D7CfLXbQyERetw7EpGgxej+F5lQoN767K+Bd1yKbCBYDIyrN9Aj2nEHv8iDBQ+uHqB5BP
	 S0qnpR3NVC/ZUrNYc0HvVYYI8E0YKczR/lx77FszQYUCWTr7KZbDd8S1ZKbTCiCvFHNNx
	 WFmji2mR+PpRZO+PqcaY0Dq34giGEA137ukIPTnlDoDJlJ/UxMFZYk9bEBJg8uj36gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796856163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=0V0oLwX/J5Qi7WvtkKW5XZqZupiaI3cHxUJRQt1ORMg=;
	b=M/QRaxl0pFmdG/0AfYbvqRBiL3zRTbr2i3Pcc6cpwZ6bGl2jhklIxtPMwH8jXMIUwLgd
	 dPBOtAmdRJWRHI1UqUMKM1G5j+Ta4tSfNCrL466I26Kp4KXCNIGgeZzIwE3GpNtF8sF7X
	 LRS7Q+W1NNI/7ixiA/242dkX76U8beoYjZQUzXIbZEQVUf27Smwbf1E6S7RSZ+rc2tyfG
	 iR30of85dyKcoxvgvLxOEhM1O31VzlcMQ+FviPumZS9oPKbzmk8IHPAl3qFyecMsjs8v2
	 Rqam4wV6Ys7vIqRKz0uDCnrmU5NNBzhQwkSHupIyNYOHiEBXk3xy+vmQWe+7e28fLpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=KH9HsNiB;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C93C606A31A
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 22:42:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C93C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=KH9HsNiB
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-55d2b4a99d4so13946411cf.1
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 14:42:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796856161; x=1797460961; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0V0oLwX/J5Qi7WvtkKW5XZqZupiaI3cHxUJRQt1ORMg=;
        b=KH9HsNiBvXmyeCufMbgNjcPQOPsITTPbakcrpNynfgjUJFDrSpkd15bxlOjvecqwSW
         37MYeacNL2yZMCLv+f9Qy7wPcKBQOlRpV2fDBQTDsgLnVuNM+1GhCPTPpyQdT4hodq3s
         /UToRrrm/QWSxd6a6xKQul3lVHOdKpXaNmQYo8TiWoHrnDF4JnP7gnwwUfppetYgPakQ
         UTNUZNFRrmdMPGQlWaALjZbDBaKL0iFOaYPDd9c8E657Em6GXccgxNgJ6YbcIPd3VRwa
         qC5+oLRG+rQYDFpeXBAK93D0jPKtQY4lDnEwU8ffRslV8XFcGWalcPRilIzFN5bu4deD
         hKKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796856161; x=1797460961;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0V0oLwX/J5Qi7WvtkKW5XZqZupiaI3cHxUJRQt1ORMg=;
        b=Z0fPs5biS6lK+Fpda8zbwnpzg46OLT1CeYA0ef+yzRBttqT6uW2OtsNFZFIBM4OJuG
         jGfk/Hl5Z3BDW8+q7xWF34a7+wnUOnszbZNbYJW5JdSZStKGnuMLCpi/i3CVepcXOL81
         d1aiTt96CMv48bmIABMkMaQQt2xQqtDR1UjWL/gX61oHeFoEeQhxW2QSf1GRxyv4I7Vj
         m4IEI3361TEZoWtohCqXoPuK9ki5lsBzLNv5cP8nJtXGZLZJUlvDC+YbJMovTbqXvXt3
         KWYGw/meZyWP7iEDrSzAMLCAP2u+aIXoFG03rITyGb6W80xX5Mjyod3e3G7YcgJwusCz
         ug3w==
X-Forwarded-Encrypted: i=1; AL+hErHQ5YTTp385r4cCt1BYJE7UKpA+i+LsG/P8tMOwpfdKIgI0+gf6mPM/pRu7EKGvhnzkg1m6dAw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+FFlS+xnZwXgFflBJQAC7dXr2QASFbnhCwCzF4HJAgvk8offXA
	W1jnvjmMR/yvghMSL/KDcw0Q0lNIeFONzrpLLL7tfURbkJOyCWroDo1KvP67SBWEyl6EjH21YNG
	zvACb
X-Gm-Gg: AZFdTZcRX6Kw3YIBm2ENm/hIKiUcq6EdX3OfODCiYvYewKxfwd3VVQXQUIFVL+CX3TF
	CLHpUmtEcAFTCePpaa7IQv3Lgc3e3tvHXMqhMXylFzgPohoMFuYQUs86gcisL/9hiMQMnWfEero
	cpQ9coUhjjF5tZJ3wME8fSuibjlFtTS6dYGMuUJbyGZl7Tv4Cw3Z2cJhayTFpDQJT2FVVXz1amH
	z2z35z1RvQbip/p27g2DEzNJJeeqG5RMvyh4d39GPvle0sylkFkkDZTDqljMZWYhNpINhDVIeNZ
	nti2mYKOvzLHudO+GkX/9X9XEhuAGtt2AZWEbHjG19nYVyJ6rKnmZN40DzVR5DMtaeSTGmS+iGt
	AL5SGITh0CxzyuPgFlH4ihvKHuYmWr/pJIb55G32ocRTh4NYor8QRdl7qAsE3ppkuP4W0SKePaP
	9qmVAzXC9UZYImQ/xHQv+/V3y8yu5cRulVPRNTaGo6j3FpdRWO3tqgu/aud6rWIcAPm5vNuKxNx
	/3PXVf3cpWGRXTQvGnLtx/a6MT9Xd/8APq7+qw4VfuNMl23IX8ki/M+trzToMqVrBLsoHC6nIZd
	qQZAus60F3m9OG/TJ5fJDbCoT0y51yVvjB1u+0jBzaCkC1qPoYWEa1GgTzGn0HfKcvBJ6tDS4dh
	fnT9eJ+k=
X-Received: by 2002:a05:622a:54c:b0:533:a4a:8826 with SMTP id d75a77b69052e-55e7d9bbb26mr65132281cf.19.1796856161296;
        Wed, 09 Dec 2026 14:42:41 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c43b6a0sm31774241cf.11.2026.12.09.14.42.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:42:41 -0800 (PST)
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
Subject: Re: [PATCH 1/4] mm: use release semantics in set_page_refcounted()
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
 linux-cxl@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261209-set_page_refcounted-v1-1-9608eebc4f7d@kernel.org>
References: <20261209-set_page_refcounted-v1-0-9608eebc4f7d@kernel.org>
 <20261209-set_page_refcounted-v1-1-9608eebc4f7d@kernel.org>
Date: Wed, 09 Dec 2026 17:42:40 -0500
Message-Id: <179685616000.3270528.1659341105356365844.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-09 21:20 +0100, David Hildenbrand (Arm) wrote:
> When we hand out a refcounted page from the page allocator, we can get
> speculative references as soon as we set the refcount to 1
> ("unfrozen").
> 
> Users like GUP-fast expect the page to be fully initialized at that
> point. For example, they assume that a compound page is fully
> set up (especially _pincount initialized and can be modified).
> 
> However, set_page_refcounted() uses a plain atomic_set(). Consequently,
> on weakly-ordered architectures, we can get a speculative reference on
> a page before initialization finished; for example, GUP-fast can then
> corrupt the _pincount, or leak references on large folios.
> 
> Let's fix it by using page_ref_unfreeze(), which uses atomic_set_release(),
> just like we do when unfreezing frozen folios.
> 
> We'll now trigger the page_ref_unfreeze tracepoint instead of the
> page_ref_set tracepoint.
> 
> The release is free on x86 and costs a store-release instead of a plain
> store on arm64. Even when setting the refcount of many pages, for example,
> in alloc_contig_range(), this should not be relevant. If it ever is, we
> can optimize in set_pages_refcounted().
> 
> This has low urgency, as the race window is tiny. CC stable, as hitting
> it is rather unpleasant.
> 
> Before commit ee66e9c34fd3a ("mm/page_alloc: move set_page_refcounted()
> to callers of prep_new_page()"), the page allocator set the refcount even
> before prep_compound_page(), so kernels without that commit require a
> different fix.
> 
> Fixes: 47e29d32afba ("mm/gup: page->hpage_pinned_refcount: exact pin counts for huge pages")
> Cc: stable@vger.kernel.org # v6.14+
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Could not reproduce directly, but did confirm by inspection

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

