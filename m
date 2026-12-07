Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657690;
	b=qNod1zem8TpiOi3XhR83yaz+0vAsz0/oHY1T3Rm6ngyQBYFQZy2yj4zwy36sp9ADW7Xt
	 6pBJI7WlTufEoVA61ror9XAMDv3dJrTJmjirdMxIE35Gl436frt2mTtH9IBG/hJzioXn0
	 gWirX+0dGWoQRo/15R3oJXBd57a/QG/FiBxyX95fwq4f4XpRrEWYMd/1AfZWW5UiM4R56
	 fpN7Nw2XcrOVBEAy2NwVmqUG+KoJEJM+7xdUURHOyLhz/7httzKoRE2Xf3Io5OdOKY5Eh
	 bvg5VHvVYmCQs3CnUzaYFSmAMWESXXYvo/zoPIEPTGwNSgVwi1kZJE0WcrzWRxhoIeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657690;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+uxXsgcqleITlZAr+XdLYTbDBbXhQ9Xxd+gCJBK8q9A=;
	b=2q7EkuRtvLpPFd/lnTtcLLXABWUygd/GwC3cFR8D2LuhWOSUoitstqmdHhRFo9llzmyp
	 MNfFHhl6oZNN7zzaYVr/xSYM8hM8LZIxN+ykj3o1gyFV4ppg4eFx0fkzk22tPSqw2Z9eV
	 4VAEE6jRsl2H9ATbwLUL55kYdEX43BlFQsNpOkTKrOsJ2+fqGZbsuAyQOFzkU0Nempagk
	 8WVnH+N99+Y+to54cthBIZk/Pz3vyWOa/L7zT+/gJtm/utbSXBnCrqFhghL4V31bPzTVy
	 80e7OKnOiul9VtNYG23aNZfm/kQ+tCXzLeLo2rR4wTFKevd6v66gjG4zqHkNrkGyimg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DtMSs5HN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93A25606A680;
	Mon,  7 Dec 2026 15:34:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DtMSs5HN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE55C1F0093B;
	Mon,  7 Dec 2026 15:34:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796657690;
	bh=+uxXsgcqleITlZAr+XdLYTbDBbXhQ9Xxd+gCJBK8q9A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DtMSs5HNEpv3ySw8YxHzudDUucX0W8N8Dvg2v+Wy7XiIJfwuMKEfQKrP7NB5OyFpB
	 O6aGx3FJaV72Wl18akvvQd+JqGX6N2NB1yCZv8AIhUeWWM64zDClJd1zKJDIVLRrxR
	 RtxpIfsMbXWhtE8ZCNQKXwfYSfFVjJlWb0SrxPghPCAkMAU6r1UkGDbx2cSrpsznN/
	 50MHmZbq+Jb9rJmY+1H4MCUj8unaMXQKXBsicBDmYyOymfs8ZU4mVmtvzMv/FUVC+b
	 DWVPwlqjUCOp69bfVhLTSlwaTEYG8U0uPAF9NW20EPp+NzPWjEREOoaUlb2rxdoPPC
	 pmLRwOJnHAwDQ==
Date: Mon, 7 Dec 2026 15:34:48 +0000
From: Harry Yoo <harry@kernel.org>
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Cc: Hao Li <hao.li@linux.dev>, Kees Cook <kees@kernel.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, Chris Down <chris@chrisdown.name>, 
	Koichiro Den <koichiro.den@gmail.com>, Christoph Lameter <cl@gentwo.org>, 
	David Rientjes <rientjes@google.com>, Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, sashiko-bot@kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] mm, slab: guarantee kmalloc alignment for
 kmem_buckets_alloc()
Message-ID: <axbHZVUUgnBVoCGu@thinkstation>
References: <20261204-buckets-align-fix-v1-1-1526f39fde03@kernel.org>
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
In-Reply-To: <20261204-buckets-align-fix-v1-1-1526f39fde03@kernel.org>

On Fri, Dec 04, 2026 at 06:17:19PM +0100, Vlastimil Babka (SUSE) wrote:
> Sashiko report for my patch suggested that it broke
> __assume_kmalloc_alignment for kmem_buckets_alloc_node_track_caller().
> However it seems to me that's already the case for kmem_buckets_alloc()
> which does have this annotation but indeed the buckets are created with
> no special alignment.

Uh, I thought buckets will naturally have the same size & alignment
but overlooked that buckets could have separate alignment e.g.)
due to debug metadata or KFENCE doesn't know that it has the same
alignment as kmalloc caches.

> Since kmem_buckets work like a private kmalloc() array of caches, it
> makes sense that they provide the same alignment guarantees, which
> actually goes beyond ARCH_KMALLOC_MINALIGN guaranteed by
> __assume_kmalloc_alignment.
>
> Thus ensure same guarantees are provided by extracting the code from
> create_boot_cache() to kmalloc_cache_align() and have
> kmem_buckets_create() use it, with bit of a cleanup

> and comment
> clarifying that __kmalloc_minalign() is observed too (I initially
> thought it wasn't either).

Yeah it's very subtle :)

> As a side-effect, the non-kmalloc boot caches (kmem_cache and
> kmem_cache_node) will now be aligned only to arch_slab_minalign()
> instead of ARCH_KMALLOC_MINALIGN, but that's sufficient for those.
> 
> Reported-by: sashiko-bot@kernel.org
> Closes: https://lore.kernel.org/all/sashiko-outbox-247997@kernel.org/
> Fixes: b32801d1255b ("mm/slab: Introduce kmem_buckets_create() and family")
> Cc: stable@vger.kernel.org
> Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
> ---

Looks good to me,
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>

I hope we don't need to guarantee kmalloc alignment for buckets in
the first place but that's what we have now and this fixes the problem.

-- 
Cheers,
Harry / Hyeonggon
