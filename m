Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811606;
	b=TFrHQ6TsYnGGGpBVHo8wvug5+kNoINYlGBoDYJITFUPggvajzW5Vuo0u4ExpJxU0K42O
	 5U6zxFgQpO5BUjdAVXkTRhuR5aMcQDbIwvecCtARLJvxD5tRtbTkercLH9L10BH9o/33e
	 IZBgB8jKMhgjMxiG2BLksBB80D2MKMG3t5ZYm+LNrTIKbBDghWFoFEZqe7TM6OHISVqZ1
	 xz0VSyO+9eR2NwspWrwkiPTNLIc0wU6I/Wv/kq7GSrhAmbp5izIKYvTY7nXb5CJc09aTH
	 RT6dubfVMTosh+LUJMSfe34DuhInvXMDFXHRsYVTTzGvMG8o8sS+ussB6lJnwSjd1UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=KqBrV1C8+2yjDS5YBAIsPKrDFsi7F1ivNKcLo0TEBDg=;
	b=bgrI3vU3U296fzl++4M76njZDmY+f7LH+r6/mKQ8h3lMK3w5tdZIRjMvd5lLRJAR8GyS
	 2jNXh23OmmTpHizIiZnqR1MSepI2QeBz1hq95mpK2Z6Vns/2mgfhSyz0tklxU/3eJttV/
	 JA75J0NlUG0CcX0YNqWGourWiwi70kOj4jJXyTilvT3UkUqFGy5Pc7Wyn78yG1LdeFlcf
	 gwB7z5Km6JCPqFfmrJ1i3KAcUYZ6GX/Roa06YWp5rtALAYkzkTvu/BVmXa4zQvjHb3OcD
	 hyl82KRtY0IVIiHBtKDDMLoTep/Fmhf2p4aXynRZsRvSighkS3qrgRUOm5QmjNnY0cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n0wLR+my;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F867606A33A
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 10:20:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F867606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n0wLR+my
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c54f99933e8so111151366b.0
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 02:20:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796811604; x=1797416404; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KqBrV1C8+2yjDS5YBAIsPKrDFsi7F1ivNKcLo0TEBDg=;
        b=n0wLR+myXHTwT7v8PUCiX5fpZFqei2h5FzSmopaCqt+vxNv0g+4lFoeUWMWBVvahNz
         silYAakUoTboX+p7/6m9rK23TRnX1fByzBzZQeU9hgOiD+RFSId5dohf4My43mpR40AF
         HLLo+TCbBKigechEYMb5TXMXF6fczlgh85QPoaH0YzQPr0asF4ze/2dsv21F+/w/mK7s
         DdjYLOxqmAG0Qnq0rbU/sM0NV6JSidxaoXgRh6AHoAfwYKlpHQiNf7U6+e64ZD0vyKJR
         D3EL3ji6NG3gp015XWEWtQKieYkzq2eHNvtIof8CpvC7ZQliZ4oN3XeylJZB1OCSTN6v
         bsWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796811604; x=1797416404;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KqBrV1C8+2yjDS5YBAIsPKrDFsi7F1ivNKcLo0TEBDg=;
        b=1E+6NtJeBLGjB5KsTPKSPRO0jV/5gSkhEhlC17WFxSvzvLLOR/De+/nJruU8TVwRRF
         5KmlqoPadlmlpRNqEC94v/BuQpZS/XYHamYFr1BxPS8KC7qCjNPD+P1MM+4Jb957gFJh
         MpRrygbG41pfKd9OjgWslOfimHCsKV51I703A684yQHKuRRFID8jHkvYBFyX9/Tn11sf
         liYnX299lJtshHyNS8SHS+0eczhRNb3Ws1fche1331KV9pj3mA5yzpKXQH4xeocXeJOw
         fo8kbAHq+7KFszUClvX6hopwHg1f09jY5axP9auBaBQsuuZn1VdvswmeLyP9Z87GC/EO
         lEPw==
X-Forwarded-Encrypted: i=1; AL+hErHzRBg5IDPLGMvQN84+6k4u6D9eT/aEr0ZU7zivUl0U9dMUUV1qnjSE09njlnH7svwfw/6bjWg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgV8fuCdTOBCIvq9ae+0YnyvofYK9N3zMwRMi3jp7RdIYiEkTF
	wyiY7Dvh9Mi2ua/y1gHIwF3PQBBRH93Xxl8YLoVqWklChX3562DHF2M8
X-Gm-Gg: AZFdTZdreeu+wnpMMshm+uEgyjtn+x8JwbOQf42M9SEI5G5ctUphGgCZP9fQHBgGgD7
	9+f8OF+y+RkyvWKdv3QSk8XVXm1jLQl7jCBYKA/qIrmzyReLtEliiOKZjEWlD778/J5xWNaKPOU
	62sHSpsGdLKqrN5bfYVWk+/MqFg0zdkJt4okgh43Mk89GiFaQBLdsYQQVIHKKK5l+V6OorTTgLI
	inxFJ4rfyndN+GMWm90/cg9+/8PzxEHqVOJQtpZaXoBmDBlhXpORSsanyDQMcmIqSCS1PwBTbbu
	1xHjmKjSPyZC6IOOchtF0ThJmxbBpeR3IMUqC7EL7MPkbKwUlFcXAef2UOh+V7cgSHIwGlcA5LV
	rFGPUj3bLEUHXnfo1RPmlhHmQd7FlBDdE1jbw4T4NLW4DsKrrZhftOhmVpEE90sqME4kaJe5z4E
	nMn5D/ewsyQAU3WOB93De+B/UuKAidrEYzQf/SnEvOu8TZXm+k8K+Ql3JNV8XcTfZZzoi8FtKAw
	YRzeFyAoXHU8LwAB9PIHW/DdnEfqohNdvg1P+ToX//YvbDiKvPEmnrydnfBlpvCj21wGR9VBK63
	b8lkzT4b7NFqPQ==
X-Received: by 2002:a17:906:5184:10b0:c50:f0fe:438a with SMTP id a640c23a62f3a-c55960f5b99mr164005066b.8.1796811603541;
        Wed, 09 Dec 2026 02:20:03 -0800 (PST)
Received: from milan ([2001:9b1:d5a0:a500::24b])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c559c30b688sm44204866b.78.2026.12.09.02.20.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:20:03 -0800 (PST)
From: Uladzislau Rezki <urezki@gmail.com>
X-Google-Original-From: Uladzislau Rezki <urezki@milan>
Date: Wed, 9 Dec 2026 11:20:00 +0100
To: Hao Ge <hao.ge@linux.dev>
Cc: Suren Baghdasaryan <surenb@google.com>,
	Uladzislau Rezki <urezki@gmail.com>, Dev Jain <dev.jain@arm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Alexander Potapenko <glider@google.com>,
	Marco Elver <elver@google.com>, Dmitry Vyukov <dvyukov@google.com>,
	Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>,
	Christoph Lameter <cl@gentwo.org>, linuxppc-dev@lists.ozlabs.org,
	kasan-dev@googlegroups.com, linux-mm@kvack.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v6 03/10] mm/vmalloc: fix a typo in the
 __vunmap_range_noflush() comment
Message-ID: <axkrUIjwIelxPTPa@milan>
References: <20261203092728.157806-1-hao.ge@linux.dev>
 <20261203092728.157806-4-hao.ge@linux.dev>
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
In-Reply-To: <20261203092728.157806-4-hao.ge@linux.dev>

On Thu, Dec 03, 2026 at 05:27:21PM +0800, Hao Ge wrote:
> The comment asks the caller to call flush_cache_vmap() before calling
> this function. flush_cache_vunmap() is meant here, the old comment that
> commit 4ad0ae8c64ac ("mm/vmalloc: remove unmap_kernel_range") replaced
> said flush_cache_vunmap(), and Documentation/core-api/cachetlb.rst and
> vunmap_range() both use flush_cache_vunmap() before the page tables are
> torn down.
> 
> Fixes: 4ad0ae8c64ac ("mm/vmalloc: remove unmap_kernel_range")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hao Ge <hao.ge@linux.dev>
> ---
>  mm/vmalloc.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/mm/vmalloc.c b/mm/vmalloc.c
> index 1fe81a7e617b..1580b2c72727 100644
> --- a/mm/vmalloc.c
> +++ b/mm/vmalloc.c
> @@ -506,7 +506,7 @@ static void vunmap_p4d_range(pgd_t *pgd, unsigned long addr, unsigned long end,
>   * vunmap_range_noflush is similar to vunmap_range, but does not
>   * flush caches or TLBs.
>   *
> - * The caller is responsible for calling flush_cache_vmap() before calling
> + * The caller is responsible for calling flush_cache_vunmap() before calling
>   * this function, and flush_tlb_kernel_range after it has returned
>   * successfully (and before the addresses are expected to cause a page fault
>   * or be re-mapped for something else, if TLB flushes are being delayed or
> -- 
> 2.25.1
> 
LGTM:

Reviewed-by: Uladzislau Rezki (Sony) <urezki@gmail.com>

But Fixes tag looks odd.

--
Uladzislau Rezki
