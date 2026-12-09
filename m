Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811797;
	b=iiFS8sbhwF6vTH5F1cDZz46Bd5RFpoRb43BNdPPvsJB0TQKUYzb1R+6MxvCd/rmW04FK
	 6/Bfe//7tMpjWRvDAhEHv8kTWBGps5CPYOCWpkMmFASP+oOJapMZLfPfFgq6X1LUaMmaf
	 8vImJgEiNkXsn/34tmRYNHhjku6Y6kxQIWRPNCUVCXUf+lgbhZuj0FZOsCl4Tfn0PQzph
	 g45QmKUWqgpwrcRcMSC0d9VL6y3N6k+e1o4RsOzlGj6ABUaJYTzYPUG2lyRIO8FMKIWRa
	 pA7xlFJFEpjCRQv0Q8NNUqDkrk7eXhWDsrk+geCWGW72kGn/z0vIzTtkX5sPeCiY0dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811797;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=jEf71iT1XX5iFlF5WXp6x1cJF2yGkid9NcyH7TVBGQ4=;
	b=jLPsavTTC/Q/sZLUJfUI/swmiDDuvgxPCdBqsuQPOWRoADUvb87WrY30/CGe0orDTMBn
	 skETTBK/t0G75fgPGIeqObdPB3UQ2Y1V/wkMF7ZTkeCx0Cz/qmfzAUFiWmHg0RJESOESC
	 L4hlFU8oeaOOeCqBSxI7PvraNWO33dYmdqQW+kpAT4f+kvOtQrZBF5afciqBGb7RXxWk8
	 oqChi6V+wqxyTAmhgYgxWPaTozWqhzD9yf1v5/DRUOHBWNrQD8hQtokVB09nHApCzK/Ik
	 d6jIC5TVI2YBMjXQl7UVoDZZLfx1fwKtGaMDZO2fIibU+56MvSAySPbtB2E/T8TlexQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rZ8k50m0;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9DCE606A335
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 10:23:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9DCE606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rZ8k50m0
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5587af3de8so117760166b.2
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 02:23:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796811795; x=1797416595; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jEf71iT1XX5iFlF5WXp6x1cJF2yGkid9NcyH7TVBGQ4=;
        b=rZ8k50m0q30lytyGG9+MVpG2493heWGnG05DOuomBrPNz9+pIbi2/UiOM89c+lAC5v
         UFYZN/devEI7TlwgcPbqdjdb5CxKxe5AOXwx1+hONlUfIRZPW66duW3TjuhKyp5Vsuqz
         8+mJAOcGjGCzC9xCZ1n3m+CeOFZgh6KQPNlWlhcEa4jvOdk1jPnUhmeuU2QDxbYOZLqD
         gJStoNePfy/ZUi3SZYEWQ9CVc+P4m9gDFSD/PBv5WzjqMrPsEUUWeSFCnqEkDD8FwzDv
         JPanxveCM4UNyXkWskqZgVzCCh+Upb4Sj0gZ5wzl1+LACMY74SPTzO1AMLEDyTXBkJKB
         YwzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796811795; x=1797416595;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jEf71iT1XX5iFlF5WXp6x1cJF2yGkid9NcyH7TVBGQ4=;
        b=KAek4it3A7WZv4FWWHwDdBQUtc0NbO7SuT1UjjLxgt+I1d6nwlFJk8SLrMq8UPPLQs
         qZ8BGU5kIoaZsAYSZBiPiwAMpNx/QYeJvyar1HYKUq7wUKw6QjUo3o/l3wG3TC0rcoNP
         fZt9VLFCOJOWtFgwzq7b2AX57AlrxODaMETJ7GTQDroxRj9gVldESD7jMsr4dUNkj/9H
         /4DYImwuKojjkMA/mAX95ZfNy1DIdccBbmAgT3//B+aQxsQpPJWaI7f0wTOijnavaI1d
         ZuXeQt+h4gHUJGgUwhF5VQhxeQamSQo6lfRp1Nv7KmTijAotqN7SwIWGANSD7/N4Gy7u
         brmQ==
X-Forwarded-Encrypted: i=1; AL+hErHE8FYa+S4gBWGFwIEL8LkCklVNYg2COYP9y0cszKUp7tHUSm5qE/mh0gzhFvJx0qotdMcjPzg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMUajiRGoshN+FuNEJjm7MQa6nz5/nF10PvKXeV7I8X7regR76
	oUcB/r8xWTWTrHOPJtMT8qhOoa8RAXu8J3fFfU7WW71QqICOzvVip5kR
X-Gm-Gg: AZFdTZcD2hOmTE0Tw2wbeTP7XPsvm0oWomlzbK++paQFAqNp4ZQtqQn7si+1XAemcD7
	AbRjWTer/i8658gYtKm8cCMfQ9L/IHP0lHF99gVULI3WBlN68g6l0rlFn+PFBpqG8bxHgdubldf
	/tyLsZus6pV1WJnyh+UpPPhL0jQqY1VQ5lu5zulVcncImMfvQ5t8GmE+m8bRGSctu3VX6RYDNXD
	eI5LJ//ppCuy59uzV4to0WMGAHKWZ+HJhDYQjU017pbEwdQEGoLiZvde9wySh/Z3LYMLXoRDWJu
	uMEctHtLgX4wgL0jafaCHy0S5PjMyquvNKKrOEor5uyW1jNWcFeUhyU8qqlA4blb+1IldYnRt/W
	flVUv8lVVpMVsTnttgeBGdKCjdFWv0SLy2xPfCGfFV4FLRHRnlmVSgnyCBwZqylg9sheBijWNKK
	TGhSqy1GT1POuBl0DPFy5GVA4Qzq+SmyMbNjP5p2uRmhCs5zxOx8iKMbtAduOT2D0ni0SXQv6y1
	t7u6MEefp4U+qkOqJEXooEpPE4xTGvG69OHEkGESqZKAyjzv0wbRkJfMILywtn9IZbz
X-Received: by 2002:a17:907:3da3:b0:c55:93b8:9deb with SMTP id a640c23a62f3a-c55964789damr181180166b.20.1796811794776;
        Wed, 09 Dec 2026 02:23:14 -0800 (PST)
Received: from milan ([2001:9b1:d5a0:a500::24b])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c8dfbfsm64768166b.74.2026.12.09.02.23.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:23:14 -0800 (PST)
From: Uladzislau Rezki <urezki@gmail.com>
X-Google-Original-From: Uladzislau Rezki <urezki@milan>
Date: Wed, 9 Dec 2026 11:23:11 +0100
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
Subject: Re: [PATCH v6 04/10] mm/kmsan: fix the metadata cache flush ordering
Message-ID: <axksD0r1AqjKsBUx@milan>
References: <20261203092728.157806-1-hao.ge@linux.dev>
 <20261203092728.157806-5-hao.ge@linux.dev>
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
In-Reply-To: <20261203092728.157806-5-hao.ge@linux.dev>

On Thu, Dec 03, 2026 at 05:27:22PM +0800, Hao Ge wrote:
> kmsan_vunmap_range_noflush(), kmsan_iounmap_page_range() and the
> error cleanup of kmsan_ioremap_page_range() all call
> flush_cache_vmap() after the page tables were cleared.
> Documentation/core-api/cachetlb.rst is explicit about the order.
> 
>     6) void flush_cache_vmap(unsigned long start, unsigned long end)
>        void flush_cache_vunmap(unsigned long start, unsigned long end)
> 
>        The first of these two routines is invoked after vmap_range()
>        has installed the page table entries.  The second is invoked
>        before vunmap_range() deletes the page table entries.
> 
> Switch the teardown paths to flush_cache_vunmap() before clearing
> the PTEs, and before the metadata pages are freed: a dirty cache line of
> a freed page may be written back after the page has been handed out to
> somebody else. The iounmap side does the flush inside
> kmsan_iounmap_pages(). The successful install path of
> kmsan_ioremap_page_range() keeps its flush_cache_vmap(), as it runs
> after the install.
> 
> Fixes: b073d7f8aee4 ("mm: kmsan: maintain KMSAN metadata for page operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hao Ge <hao.ge@linux.dev>
> ---
>  mm/kmsan/hooks.c | 16 ++++++++++------
>  1 file changed, 10 insertions(+), 6 deletions(-)
> 
> diff --git a/mm/kmsan/hooks.c b/mm/kmsan/hooks.c
> index 69008b085658..f2d6a598ad3c 100644
> --- a/mm/kmsan/hooks.c
> +++ b/mm/kmsan/hooks.c
> @@ -139,12 +139,12 @@ static unsigned long vmalloc_origin(unsigned long addr)
>  void kmsan_vunmap_range_noflush(unsigned long start, unsigned long end,
>  				bool can_resched)
>  {
> +	flush_cache_vunmap(vmalloc_shadow(start), vmalloc_shadow(end));
> +	flush_cache_vunmap(vmalloc_origin(start), vmalloc_origin(end));
>  	__vunmap_range_noflush(vmalloc_shadow(start), vmalloc_shadow(end),
>  			       can_resched);
>  	__vunmap_range_noflush(vmalloc_origin(start), vmalloc_origin(end),
>  			       can_resched);
> -	flush_cache_vmap(vmalloc_shadow(start), vmalloc_shadow(end));
> -	flush_cache_vmap(vmalloc_origin(start), vmalloc_origin(end));
>  }
>  
>  #define KMSAN_IOREMAP_META_ORDER 1
> @@ -162,6 +162,10 @@ static void kmsan_iounmap_pages(unsigned long start, unsigned long end)
>  	nr = (end - start) / PAGE_SIZE;
>  	v_shadow = shadow_start;
>  	v_origin = origin_start;
> +
> +	flush_cache_vunmap(shadow_start, shadow_end);
> +	flush_cache_vunmap(origin_start, origin_end);
> +
>  	for (int i = 0; i < nr;
>  	     i++, v_shadow += PAGE_SIZE, v_origin += PAGE_SIZE) {
>  		shadow = kmsan_vmalloc_to_page_or_null((void *)v_shadow);
> @@ -171,6 +175,7 @@ static void kmsan_iounmap_pages(unsigned long start, unsigned long end)
>  		if (origin)
>  			__free_pages(origin, KMSAN_IOREMAP_META_ORDER);
>  	}
> +
>  	/* ioremap metadata mappings are always GFP_KERNEL, so resched is safe. */
>  	__vunmap_range_noflush(shadow_start, shadow_end, true);
>  	__vunmap_range_noflush(origin_start, origin_end, true);
> @@ -235,9 +240,10 @@ int kmsan_ioremap_page_range(unsigned long start, unsigned long end,
>  
>  		if (mapped_end > start)
>  			kmsan_iounmap_pages(start, mapped_end);
> +	} else {
> +		flush_cache_vmap(vmalloc_shadow(start), vmalloc_shadow(end));
> +		flush_cache_vmap(vmalloc_origin(start), vmalloc_origin(end));
>  	}
> -	flush_cache_vmap(vmalloc_shadow(start), vmalloc_shadow(end));
> -	flush_cache_vmap(vmalloc_origin(start), vmalloc_origin(end));
>  	kmsan_leave_runtime();
>  	return err;
>  }
> @@ -249,8 +255,6 @@ void kmsan_iounmap_page_range(unsigned long start, unsigned long end)
>  
>  	kmsan_enter_runtime();
>  	kmsan_iounmap_pages(start, end);
> -	flush_cache_vmap(vmalloc_shadow(start), vmalloc_shadow(end));
> -	flush_cache_vmap(vmalloc_origin(start), vmalloc_origin(end));
>  	kmsan_leave_runtime();
>  }
>  
> -- 
> 2.25.1
> 
It would be good to get some input from KMSAN maintenance.

--
Uladzislau Rezki
