Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797580336;
	b=K5QwJ9SzCXCfOwnavuLZWVS4GofksHgh67KazNnTQ4xvxhsmFgqIagLRbiUOUhxxVVtl
	 w1P6MV3+GxJwtvy8olFXZshzsC+GQ5O+/5srKyTf+AnPLWnVlDi+J98EzRHEbQzlvVQV0
	 3u2jGzJq9wQGXB0uxtwRiI6qxJY60485NADxwULFvnH7Yfo9hRaBuuYsoPIJGYwvePLfb
	 KwNe4Ol+1YNYucpLfYzgDhRSIkhixKz8frqcGWAHXuFgyGoxAXbvbXkIxpBPTWWerTJyY
	 BI5unZaBT/Vr6lU74VonDRqyAIBnDSSzZrZn84dhRW0dw3vjlY6EIfwfjuPJ0I4n5iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580336;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/BgwmnFUCgoQGMrZq0kBOT0lsxbFH5EHvj6f04l8xvg=;
	b=y2wgKt/meaSBx/R8QmVRdqcWt5VLa/QxsG8FyJUXJz3VQ6FAuyReAKRbDDicv2CPPaDI
	 uXZe2NQlb793fUa0wqedLUFYulSEi4V1GGOoF4ltSpVEz8ia4ci/z+fPxp5LeYGhKGVGb
	 AtdsHfp4aoC/SBngP+cSX8g1Ebzb4lPv7/6KC9r1Gl2DvWOAOlgbnF8fRvoQshP4ccg4R
	 a4zQ5Ngkv4TldF6yNGYl2ljks8SQuTMkhEGfg0JF3XD9TdRccEOqX5LlyiCXQ2SHEnN9d
	 npWlEXokYeGar0LHwM9oozFnqA5bHMydlLnUJKSxUB+2KDQbEbOIa/aLQ+7FMZnhePA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VPXSJ7IE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41CE8606A32D;
	Fri, 18 Dec 2026 07:52:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VPXSJ7IE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B2301F000D9;
	Fri, 18 Dec 2026 07:52:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797580335;
	bh=/BgwmnFUCgoQGMrZq0kBOT0lsxbFH5EHvj6f04l8xvg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VPXSJ7IEfgZxc4nZhj9zQdkqhWe7V62MXT05WAtLaQedS7A21ZyMCLceG1CQvcP43
	 EeENDj8MBGLfVHzZWG+Eohgm15cCPb7qctL2/uDGG5xOhozVXGVdsiEdAIdcKcigBa
	 A3kCiFP8NGv03jgBAB5iOljAVXwWaMWIPDRTYEd8=
Date: Fri, 18 Dec 2026 08:47:40 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Jialin Yang <zeshimengxin71453@gmail.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
	Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Jianping Li <jianping.li@oss.qualcomm.com>, stable@vger.kernel.org
Subject: Re: [PATCH 1/2] misc: fastrpc: allocate reserved DMA pool before SCM
 assign
Message-ID: <2026121831-upriver-drizzle-1802@gregkh>
References: <CAJ5MVFLC4jO_y3jLg2GEfLiUfBrrajr1hdxc_zKnzdx+v8UNPA@mail.gmail.com>
 <CAJ5MVFLFw3Y9HjYqU0MTK=OcmchEyrKJdYCQmFxO8Axs8_oYpw@mail.gmail.com>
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
In-Reply-To: <CAJ5MVFLFw3Y9HjYqU0MTK=OcmchEyrKJdYCQmFxO8Axs8_oYpw@mail.gmail.com>

On Thu, Dec 17, 2026 at 02:15:34PM -0800, Jialin Yang wrote:
> Since commit 9e47ad9c562e ("misc: fastrpc: Allocate entire reserved
> memory for Audio PD in probe"), fastrpc assigns the reserved-memory
> region to the DSP at probe time without allocating it from the device's
> DMA pool.  For a reusable shared-dma-pool region, the pages remain free
> in the buddy allocator as MIGRATE_CMA while ownership has already been
> transferred to the DSP.  The HLOS can then allocate, migrate or map
> those pages through CMA, dma-heap or page migration and touch
> XPU-protected memory, which hangs the CPU.
> 
> If the device has a CMA or coherent DMA pool, allocate the entire
> region with dma_alloc_attrs(..., DMA_ATTR_NO_KERNEL_MAPPING) before
> calling qcom_scm_assign_mem(), and verify that the returned DMA address
> matches the reserved-memory range.  Release the region back to the
> HLOS and then free it to the DMA pool on remove and on probe error.
> Regions not backed by a DMA pool (no-map reserved memory) are never in
> the buddy allocator, so keep their previous handling.
> 
> The DMA pool fields in struct device depend on CONFIG_DMA_CMA and
> CONFIG_DMA_DECLARE_COHERENT, so guard their accesses with the matching
> ifdefs to keep randconfig builds working.
> 
> Also set the DMA mask before devm_of_reserved_mem_device_init() so a
> coherent pool is validated against the real mask, and initialize the
> channel lock before the reserved memory is set up so the release path
> can use it.  Keep the devres-managed reserved-memory lifetime instead
> of calling of_reserved_mem_device_release() manually.
> 
> Fixes: 9e47ad9c562e ("misc: fastrpc: Allocate entire reserved memory
> for Audio PD in probe")

Do not line-wrap this.

