Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982362;
	b=mGjcvKyYT9/6P0rpELVyFLxN49ga84xo8QpO5lVWu9YUmKGqi60v+c7lzABckCZ7Errw
	 DsCVbS+Vg9o77b3X2dosfh6/X35ogXu5gmuM65q1R6VFmVNV5hCcseSy2BQ0VepUWt2sN
	 lwy9c2gXWzcxFQq5poBaxrv4YsMf87Mu7dZka2p6wegIQ2XSD5p3+Kffs8KcKcfaAGL6L
	 BhNGocZzhKzhXDwM2LgANsw0JmfMmAdBjvDe5pDMsfpS8iiqQj80lP9VDPE/TIYN2oiuf
	 slpANhvrGzUW/Zxi0Wpt/oZNs3+SPmYbvS0TiPv8jW3mgf9R8gPQ5PqmOspxy8zDPgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=y9Pi9BUT9+N6s5GERg23JnJaJELNxyxmqvrWB+43/aI=;
	b=XlAM57mQcPA/gVBoTlCTtMxTDa+FaM82r3F3OL4cuDvioS2swFrybDvB4WJunJoski4X
	 c2tfkYNvyUOqVmWG+n6tFcqQFmDsQ3Bb7n9Yc2OQzgr1Ig+GPKJVbAd53Tqxg9HXrNRuX
	 F9icOrAb1pTerSgWUWi1shwCo8vMfLIe6vxAS7BSc1yYLvbgvwrE1AxwzMzzr9e9VGuLF
	 u3NgFa7VFoK2BZB/DeqkDeapq+wLvCAywVqPqNe2ZdBssaReCXPAh7nOsHRVfRYVrEdqq
	 /ac3usVrxGEcMIIlqHZAkIzdHinT3k+YI8ojij6d6Wmisbbs25YyGeXYMRjc2kV1RqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nYzd6lZN;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 981D6606A6BA
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 09:46:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 981D6606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nYzd6lZN
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4c84abcb549so303787f8f.1
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 01:46:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796982360; x=1797587160; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y9Pi9BUT9+N6s5GERg23JnJaJELNxyxmqvrWB+43/aI=;
        b=nYzd6lZNYlVcpv4cZa/Y1QOKIo3mHrYOpOwQc9qh7kxR5a6HAHJvO0/I+zrRcJ/ZRw
         dYrCpMtXxEXVQMhmcNk9i4nZV60EY/usdKKXTZYz49nonv+1YKoMAJudb+KNSc009QeQ
         ++M5UH7pDY4Sg4crK2kyXKd3QU4fe1D+rjXCd6I/I97xBE1ClOkJA0243+CMTq8KUkFD
         2TdbQv1IH1lBxQwXzCR4MZxq8gGkY9h+T3y4GiOJc3V4qNkhiKbxI79E2T7B6/bd7anV
         EiClJi3sOBIIiCxGlgk6oxjV53dHYjp5490G4KuumZreZUcpVsdwuqNw5UYeFwOFYCez
         PLlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796982360; x=1797587160;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y9Pi9BUT9+N6s5GERg23JnJaJELNxyxmqvrWB+43/aI=;
        b=ZpDYYkBu2EBzg5VfstDbpt7PUofSzr+tqcapWzTlJudKbd4LSVvojUB5q0uFmuxylO
         Yd9sDQy20X9xJWYyKbIz6UNCf7d0eRCghrQRqpRnRt0DLg9C92LMMW38hu1FkPNsKlQy
         u5hiRHH3CUY0pXIe++1oTqWKzxTlpqE9G/8hwW2jSs8+TRCaJ5iHYitUDCiqeXCQJJGt
         U/RPga8SzxHrtMv55zvW84gWCxXJc3on7+dKHzhPpC9Bc9ctzEx/p7VDov8mRnH51RYV
         2vuKymVv25Hhnw/UD40ju3GVbb/4h8gMRaaCW9Mg5uio6PDGEWMHGc5BXMV561AvjonM
         S7YQ==
X-Forwarded-Encrypted: i=1; AL+hErGwtsYBnN+mSOieq6wpJg9oe5xGep14gTVBZepIV4rA2H7mwjioxMLsd66ObRK6jlhw3j+uNds=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmZ1qsjkUhlNujxFBQtHBIAhw/SvCb5zXLrNBk3lysfFVXSK2c
	qUKnWz/X2/rkDy3m/+NZZFVVYZz/Hsi+X9jSBTgLCXiF1StHHZ4mVpNj
X-Gm-Gg: AZFdTZf0eAVS5r8kyhF7+TFTACy98DAq5JJCSe2PocUodJi1tX9jle9YbasrkmMlXXq
	Q4aoxwRg7B/XqwC/8BhCWNiYdKCandrNvdoJXH7Z6nvuYMu/pYue9bmV1OJmdxIKRD/O92pmZE0
	95eovuSzjq9Sd+zWrNoBbXv0ZqcWvFwhTJcWKiM95AFmMhIxqvhZW5cN6VdKkr7dpIHLL7AvPp3
	GtvQ6Jz45ZrCpZ6VmkUXnDswO7qnAZszjf8P5YpqVLUl+hfPq6etCjuKx5i6O8hl6ne2+LhBD3p
	bYTOhUnrIcDnWcz5wUKwXY7XHmU7atzIChdeILvgHLlheBsv4z6RvBfASI0Ju7C5fcXOvOo1Swu
	h1kent8vr5+UmhNTNBAwkUExLgXaB0p3ATjmTt0lTfRYenPqXtNf6j7M/f0rF0cWszQX5cxgh5J
	tPW4x+M+h2IhewggpKmnCclxwYkf2V9t88oZaYRDMY5UpK/NjlE6CJqiumPPuc2s0xGAuMsCSmO
	JDCpvzM1iwRChPhEqAdeif6gT97mc561VpW2T9r1aCvLcSVbVQSFq4EY4ShnjSWMnSWZWIfxTnP
	4fWesAD57ZpZhFlDNtp9nEijtSydPZ0XjjMdlPZWWy94UtgonTl5k7wOwvEMGCY0XrHOyVVjiUU
	owg==
X-Received: by 2002:a05:6000:4504:b0:498:be72:6371 with SMTP id ffacd0b85a97d-4e33d16fb78mr2056593f8f.21.1796982359832;
        Fri, 11 Dec 2026 01:45:59 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342348818sm4380089f8f.33.2026.12.11.01.45.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:45:59 -0800 (PST)
Message-ID: <a307c0bf-fb77-4fde-8c8c-c9ce88cd635a@gmail.com>
Date: Fri, 11 Dec 2026 10:45:57 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/4] mm: gup: handle fault retries in __mm_populate()
To: Yeoreum Yun <yeoreum.yun@arm.com>, Jason Gunthorpe <jgg@ziepe.ca>,
 John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>,
 linux-mm@kvack.org, Jan Kara <jack@suse.cz>,
 Josef Bacik <josef@toxicpanda.com>, Johannes Weiner <hannes@cmpxchg.org>,
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>
Cc: David Hildenbrand <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Harrison Crosse <harrison@crosse.dev>, stable@vger.kernel.org
References: <20261210-infinite_mm_populate-v2-0-e895230d07d5@arm.com>
 <20261210-infinite_mm_populate-v2-1-e895230d07d5@arm.com>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261210-infinite_mm_populate-v2-1-e895230d07d5@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 10:08 AM, Yeoreum Yun wrote:
> When populating a file mapping whose reads repeatedly fail,
> __mm_populate() can retry the same page indefinitely.

[snip]

>  		/*
> -		 * Now fault in a range of pages. populate_vma_page_range()
> +		 * Now fault in a range of pages. __populate_vma_page_range()
>  		 * double checks the vma flags, so that it won't mlock pages
>  		 * if the vma was already munlocked.
> +		 *
> +		 * If we dropped the mmap_lock due to VM_FAULT_RETRY, retry only
> +		 * the faulting page with FOLL_TRIED, so the fault handler
> +		 * reports errors instead of making us retry forever.
> +		 *
> +		 * The VMA may have changed while mmap_lock was dropped.
> +		 * This is acceptable since this function looks it up again
> +		 * and populates the mappings currently covering the
> +		 * requested range, rather than preserving the original VMA.

these two paragraphs can be a lot shorter, something like:

	* After VM_FAULT_RETRY, fault the page again with FOLL_TRIED
	* so errors get reported. If the VMA changed meanwhile, we
	* populate whatever maps the range now.

>  		 */
> -		ret = populate_vma_page_range(vma, nstart, nend, &locked);
> +		populate_end = (retry) ? nstart + PAGE_SIZE : nend;
> +		ret = __populate_vma_page_range(vma, nstart, populate_end, &locked, retry);
> +		retry = !locked;

why not have __get_user_pages() drop FOLL_TRIED after the first page
only the first address fired the retry:

	nr_pages -= page_increm;
	gup_flags &= ~FOLL_TRIED;

and here:

	ret = __populate_vma_page_range(vma, nstart, nend, &locked, retry);

-- 
cheers,
jose a. p-a
