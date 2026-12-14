Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246279;
	b=mfnDooLuUfqMamCFweCbZk2wE/rqvN/0A6CoV/e1m3DmDFwPQnre8xKGrOH/fG5f2pJp
	 4H5VkVmL0lQXxqYx4oMvoe8UpwZaTZ0Pg4TlUmyk4ZVf3F/a/KhGr2graKN7/4KtU6LIg
	 bKvDy+uxgBC3Zul7Z4mZyNGiZZEJXqgTd+gV1h55idE7wHV/qRs7qMZGkpym6WdJr4fQl
	 ab/WESBBbCtmPYJtZ+/y7q2hb0qjbPXnKX5JSpiYanvak8VrC+kbLGQcKSZ9yEsF3IyHc
	 G69VwoZxjuL6ResRgp18vLIgxFWKzOpPXXrwAInTqTFXptyNttECk9sLOFb1LYH1QBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246279;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=anTkeuznJOm6LgTjFhO0UFod+gazQA7w/lP1JY3ME4I=;
	b=POW2WhZiELYcXMw5KcVs7za2TtnoJbL8+PSyLWvZcPHMCjptZ2qzcSvw7jEcIdR7RW/T
	 C4UtU4VV/MfXAAUajDPSoQ5BOKJjnpJ6wzda8TJ+RkXEPI3kEAkvmh58Xr4pjFZLq5o0r
	 gUArdAX2z2eDRNvuAufejTxrwpBaVsta1VUcFMEt5ZFDqPu1esjyis9/R3lOjmfCSakfA
	 cPmyuTE8tuK52qdBF+14dsrw+LQ7gsSPqW+849mOVdUhKKICCv7AmGres+/esvcfci65e
	 3SRpYrtjJicjTvOnPdj1VLqEpVuDcyN6XGuGcDEC2lHcS0JskzQuNADmUB7tVFnle6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1HmjNexr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53988606A327
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 11:04:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1HmjNexr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52A851F01563;
	Mon, 14 Dec 2026 11:04:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797246278;
	bh=anTkeuznJOm6LgTjFhO0UFod+gazQA7w/lP1JY3ME4I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=1HmjNexrMEyqARwczSu6a9yK5l5IDeqaDVZCs2+3SLpUX/fKxIzRSt6cdvdZTwsxs
	 dcfmacRPeUUef/QH3ZfLiExqqhSpBuz5l42FOxC39OvMdsEHCDLWjHlyUbLr5gCulY
	 U05FXqiYmAp/81nE3g4kMEJBHrJVnpnyUkHKVud8=
Date: Mon, 14 Dec 2026 11:59:48 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Gyokhan Kochmarla <gyokhan@amazon.de>
Cc: stable@vger.kernel.org, Mike Rapoport <rppt@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Uladzislau Rezki <urezki@gmail.com>, linux-mm@kvack.org
Subject: Re: [PATCH 6.18.y 0/2] mm/execmem: keep the ROX cache huge-page only
Message-ID: <2026121425-turret-roman-765a@gregkh>
References: <20261120174919.3789837-1-gyokhan@amazon.de>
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
In-Reply-To: <20261120174919.3789837-1-gyokhan@amazon.de>

On Fri, Nov 20, 2026 at 05:49:17PM +0000, Gyokhan Kochmarla wrote:
> Hi,
> 
> Please consider these two mainline commits for 6.18.y:
> 
>   d80773cedde2 ("mm/execmem: handle potential allocation errors in the maple tree")
>   569db54d8b7a ("mm/execmem: make sure ROX cache always contains multiples of PMD_SIZE")
> 
> They complete the series whose first patch, 52d95a55a011 ("mm/execmem:
> free ROX cache chunks only when they span an entire vm area"), is
> already in 6.18.63 as e4dcde9709a2. The same two commits are posted
> separately for 7.3.y.
> 
> On x86 systems with 384 CPUs, udev coldplug runs several hundred
> concurrent init_module() calls for the same modules (kvm, kvm_intel,
> irqbypass, x86_pkg_temp_thermal). On a ROX cache miss,
> execmem_cache_populate_alloc() reserves a 2 MiB area before it takes
> the cache mutex, so these reservations briefly exhaust the module
> address range. Each failed attempt prints "execmem: unable to allocate
> memory", although the exact-size retry succeeds and every module loads.
> The exact-size areas then stay in the cache and are never freed. On
> AWS *.metal-96xl instances this shows up on about 1% of boots.
> 
> With 569db54d8b7a, the cache refill only accepts a huge-page backed,
> PMD-sized area and fails quietly otherwise. The allocation then falls
> back to an exact-size ROX area outside the cache. d80773cedde2 is a
> prerequisite.
> 
> 6.18.y does not have 4c4b2ed5b783 ("mm/execmem: use
> VM_FLUSH_RESET_PERMS for ROX cache allocations"), so both patches keep
> the existing execmem_set_direct_map_valid() handling for cache chunks.
> The uncached fallback is freed with plain vfree(), so it uses
> VM_FLUSH_RESET_PERMS like the non-ROX path. Each patch documents the
> change in a [ 6.18: ] note. Mike, if you would rather have 4c4b2ed5b783
> backported as well, I can send that version instead.
> 
> 569db54d8b7a is above the usual 100-line limit. A large part of it
> moves the ROX setup into a helper that the cache refill and the
> fallback share.
> 
> Testing was done on c8i.metal-96xl with an Amazon Linux 6.18.62
> kernel, without and with all three patches (e4dcde9709a2 plus these
> two). Both kernels also carried a test-only patch that keeps the
> execmem helpers traceable. Each run did 20 udev coldplug cycles of the
> modules above, with two runs per kernel:
> 
>                                      without      with
>   "unable to allocate memory"         20, 29      0, 0
>   execmem_alloc() returned NULL        0, 0       0, 0
>   module load -ENOMEM                  0, 0       0, 0
>   uncached fallbacks / allocations     n/a        709 / 88288, 346 / 87832
>   median coldplug cycle (ms)        5496, 5777    5845, 5986
> 
> Both patches apply cleanly to v6.18.64, and mm/execmem.o and
> mm/vmalloc.o build with W=1 on x86_64.
> 
> Gyokhan
> 
> Mike Rapoport (Microsoft) (2):
>   mm/execmem: handle potential allocation errors in the maple tree
>   mm/execmem: make sure ROX cache always contains multiples of PMD_SIZE
> 
>  include/linux/vmalloc.h |   1 +
>  mm/execmem.c            | 109 +++++++++++++++++++++++++---------------
>  mm/vmalloc.c            |  15 +++++-
>  3 files changed, 84 insertions(+), 41 deletions(-)
> 
> 

Again, we need -mm maintainers acks here, so can you get them and then
resend if that happens?

thanks,

greg k-h
