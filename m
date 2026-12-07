Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659631;
	b=NGrjCSUh8k4+gYFeud/Rcer1Pr6uZBMxJCvE2xHFYuSmdZ3+NidrvwqFa8ikv/7paVy8
	 YLQ4sJgiqgYGaw1vpISk6tj5IlqiJ4IakHA4cXNWiVIIPeITNV+CG2DtYxEk72ZKjZs/i
	 aTOr9+UBjz/y9Ug49vvbgZ5JXnhHD9eQ6f7neA0p48j4kX4Z7ha4c/Utt740v7aR2DS22
	 I6dw/WWVKrKrui9cXaA1fjSftIJrxszpLH90Oh68KpauTtFTASu8lyMVg4YCnLKG4a0gc
	 noAW80eHXQCrJHleAcowZTpvpBlqfqYe9mtpTy2r2A1WlM/Zy+341xNXyGAze8CvR1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659631;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=0T8BJFiRXDloEn/EKETAL9O2kfTXmFN1W+rotcIGKQg=;
	b=KywzZpQStwQl9lMOTvZ+3nNwRA8ijFs6I94nJEMjqP5MStB+BK1Q2Ve8He/EeOhjM9lc
	 FPJ0ab1ieLlDyZVrfCTZ2ygYj3ojsik2ZbDDtYYcpY1r9zELe/doONqCnBDqrptqTgeDj
	 f4XH+720JSkiMT2jtyIafyd93SwSqgYAJuazSC6PNRFI+Umf3GEtYI9PMzL7Z7gF0zKev
	 RpqcmAvK/PazpTDyBUbKryKuAIvMKqXKOyqdD1MdBLN+aVqKAz+wkzhIYjy92bUKQXKj+
	 ycvwf3OVnHFCAdp4301Qyebv9UuHCDjedEEh8B+XaVyuknq6ovdZ/nw9GJrPFFbMSBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=NsecGSam;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2B341606A31F;
	Mon,  7 Dec 2026 16:07:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B341606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=NsecGSam
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 421B51476;
	Mon,  7 Dec 2026 08:07:07 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id E1FBB3F632;
	Mon,  7 Dec 2026 08:07:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796659630; bh=SGBphTOEld+iWC06KSqPmeuqG7XLxYL0mahFKx9xZCo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=NsecGSamb0MjbMwl+65IvQw3iU6iwueFtAxVpFXsyVZ8U5n6w25HrHJftGYNndqP0
	 6wzihRP/zMfmIkyz3U0Nc/CJILppGBxnLPBKp6+2FxK8PpiJN4SmNIXsFIDKtM/zuS
	 FcL7zPkccLbUk9WqN+tU8rqTrbBqbK3IkiilTuN4=
Date: Mon, 7 Dec 2026 16:07:04 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Harry Yoo <harry@kernel.org>
Cc: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, Hao Li <hao.li@linux.dev>,
	Kees Cook <kees@kernel.org>, Chris Down <chris@chrisdown.name>,
	Koichiro Den <koichiro.den@gmail.com>,
	Christoph Lameter <cl@gentwo.org>,
	David Rientjes <rientjes@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, sashiko-bot@kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] mm, slab: guarantee kmalloc alignment for
 kmem_buckets_alloc()
Message-ID: <axbZqJ_pP4fHxe11@arm.com>
References: <20261204-buckets-align-fix-v1-1-1526f39fde03@kernel.org>
 <axbHZVUUgnBVoCGu@thinkstation>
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
In-Reply-To: <axbHZVUUgnBVoCGu@thinkstation>

On Mon, Dec 07, 2026 at 03:34:48PM +0000, Harry Yoo wrote:
> On Fri, Dec 04, 2026 at 06:17:19PM +0100, Vlastimil Babka (SUSE) wrote:
> > Sashiko report for my patch suggested that it broke
> > __assume_kmalloc_alignment for kmem_buckets_alloc_node_track_caller().
> > However it seems to me that's already the case for kmem_buckets_alloc()
> > which does have this annotation but indeed the buckets are created with
> > no special alignment.
> 
> Uh, I thought buckets will naturally have the same size & alignment
> but overlooked that buckets could have separate alignment e.g.)
> due to debug metadata or KFENCE doesn't know that it has the same
> alignment as kmalloc caches.
> 
> > Since kmem_buckets work like a private kmalloc() array of caches, it
> > makes sense that they provide the same alignment guarantees, which
> > actually goes beyond ARCH_KMALLOC_MINALIGN guaranteed by
> > __assume_kmalloc_alignment.

[...]

> I hope we don't need to guarantee kmalloc alignment for buckets in
> the first place but that's what we have now and this fixes the problem.

Yeah, we do for the DMA bounce checks. Some search shows memdup_user()
buffers called from i2cdev_ioctl_rdwr() can end up in the DMA API.
dma_kmalloc_needs_bounce() makes assumptions about the buffers alignment
based on size. The patch looks fine to me,

Reviewed-by: Catalin Marinas <catalin.marinas@arm.com>
