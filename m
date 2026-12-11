Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992550;
	b=0Fh9XEXk4FLonX5PCPW1Z6j/0GfCDWSOuyE6+cry55OodGJrKF3f0eeXSC0oO4bDESqN
	 Xt01um7huVuhFGWCrjsglBYy2hfnu7mmXLl/qMPpeqwOYH2PXzOamubtd6uk22rItnsgp
	 AzDVi81s4kJOYfijzqaPbrzy5prCUGqSZlONHpU+PvvIZn5AS1Sf4Tq9LWZTBNbno/CKn
	 7f6XFKCwvt/CILpMsjdxeqRQSL3aUcu3KNeakOTJKUbEaBCqYTeaQ3r/3Pjy7pjm0M7mE
	 F8lWqpgyhkQeaqKQsiN87tzUGeEQg0DAhWd520bCmS73m2Tu/BXERgydrSz6YkOIPJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992550;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=w4KUD3tSY1HSgknFhNC+9N9Ixj8S8a0CjajcSDHvn+0=;
	b=WvpW4sP2eZlxu0ilGNi9vPJPueP/54ETIk0ExOjERL5jdjnpTCxO4CrrcGQe2qFFBI/J
	 yO5U5wNiWE88LR2hLj7uUF4PW0Vg2Z59yUGO4BOPa+5q6Elzlt2PW5bQqIBBMzYdQePzD
	 Nuc6wffzzT2nHH7nFXEzRN1hiU60hhU9/8Be6hi981w9xHV1VFma21JjphiC+3XkTlNrJ
	 Ll2U8Zi5zwL2AUyPBba9ojZPtvMluFDmBD/Lk5oupB1wNzFZSts4N+4JwNTammLqR4zPY
	 25aWWkPAu4xxHxGa3OZxpO7h9MWApzLjsU4dCRwp/AwVSLKB632BQ9TdNaeXIglAf+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75B18606A6AE;
	Fri, 11 Dec 2026 12:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75B18606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id 31DF9100497; Fri, 11 Dec 2026 13:35:44 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id 2319BC11D2; Fri, 11 Dec 2026 13:31:16 +0100 (CET)
Date: Fri, 11 Dec 2026 13:31:16 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Imre Kaloz <kaloz@kernel.org>
Cc: linux-mips@vger.kernel.org, Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	"Maciej W. Rozycki" <macro@orcam.me.uk>,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3] MIPS: c-r4k: Flush the cache error vector before
 writing it uncached
Message-ID: <axvtFE96ZxRyIicY@alpha.franken.de>
References: <20261102094345.27840-1-kaloz@kernel.org>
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
In-Reply-To: <20261102094345.27840-1-kaloz@kernel.org>

On Mon, Nov 02, 2026 at 10:43:45AM +0100, Imre Kaloz wrote:
> On R10000-class CPUs, a store prefetch while copying the preceding
> vector can leave a dirty line whose write-back overwrites the uncached
> cache error handler.
> 
> Write back and invalidate that line in set_uncached_handler() before
> the copy, through a new flush_dcache_size() hook. c-r4k and c-r3k
> provide it with r4k_dma_cache_wback_inv() and r3k_dma_cache_wback_inv(),
> renamed as they are no longer DMA-only.
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org
> Signed-off-by: Imre Kaloz <kaloz@kernel.org>
> ---
> Changes in v3:
> - Renamed the hook to flush_dcache_size() and the c-r4k implementation
>   to r4k_flush_dcache_size().
> - r3k_dma_cache_wback_inv() becomes r3k_flush_dcache_size() and is
>   installed as the hook as well.
> 
> Changes in v2:
> - Fixes: 1da177e4c3f4 instead of e01402b115cc.
> - Moved the write-back into set_uncached_handler(), for every caller.
> - Renamed r4k_dma_cache_wback_inv() to r4k_cache_wback_inv().
> 
> v2: https://lore.kernel.org/r/20261026120430.13238-1-kaloz@kernel.org
> 
>  arch/mips/include/asm/cacheflush.h |  1 +
>  arch/mips/kernel/traps.c           |  6 ++++++
>  arch/mips/mm/c-r3k.c               |  9 +++++----
>  arch/mips/mm/c-r4k.c               | 11 ++++++-----
>  arch/mips/mm/cache.c               |  1 +
>  5 files changed, 19 insertions(+), 9 deletions(-)

applied to mips-next

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
