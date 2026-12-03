Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325254;
	b=0UOy5X/UKEOSw+g3VBa98h9aXnhbASVwhjIF0WLZEx3a5eEsQuUmbM1M30mJoidLXIsh
	 WNTitaJ4Gi7KpOBbgHwZ6uVe27tlmoIav+kbDoE2W0pTg2qPwmCqUS4JHuOr9bhcb+a5+
	 Oh3o3MG4HPSwGfYzYrgEdcmVxf620J4EZza4I3t6rVg7QN8ojvcth4ZKGP7OQh2wp4GyB
	 1R6+rPYBxsV8lQi9wPvSRtncBw9Kg4WoADedmTPXstw/tFbQidc/FHp6nK7GDFM0pwAGd
	 /diy15uH+wDF3R1M1Mdd6nbwmktvU2gd0gkuVj6lPWB8nbluQjm7byHDRlDxS3RvHMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325254;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=EzSKZ9IC7OVHidoHxX1hRNfNzNT0301u7mQdEmySCUE=;
	b=OudbKsRNpZDP5eWvYiE8Qq91AnKdCfS/z49uDl8K6yFt8EM0L5Yzmg7jGWMQKdnqLc7F
	 r9HMR7dkXBHj3mKceHONeVlr2SZsG3gcJgajmeTyEIeMW2tE3+IH4NG4vhfpdJJ9dmxLQ
	 y33Ywf5rn/2xhHgQycA+Vq+AA8kcvPRmwsgzaMPTv1rPUURiHbDAebNHfyqdTrDLV4koI
	 ok4dFI6xcDZ8YozuOOEcy+InJRcJ23USS4WNHcH7woj3pxxb3kO13qtXmrTprBJDCQThU
	 3qSNUDcabA82L4Tm6o2ljERS49wvlSD7WxLMMYSjPZ8Xf5FRmD2H8K59Eh0YPpwWxwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mMFQyhvJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE0BF606A32D;
	Thu,  3 Dec 2026 19:14:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mMFQyhvJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C1901F000C2;
	Thu,  3 Dec 2026 19:14:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796325254;
	bh=EzSKZ9IC7OVHidoHxX1hRNfNzNT0301u7mQdEmySCUE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=mMFQyhvJrD1rqUiNPYOr5o6pcozHjgl216hHWsdCWVrYdD0+y7LXc9WiHbbah1Tm3
	 ieSKPhx4dGCHHZLS0unWxpTGK8NmrTnTKIN/gOKx/7z1XELXmXZCJ2R1GpJ+0R+gU7
	 qyIhIg8IV0gEjQhC1dzWyLk3cq3YXyoBR86R3C0s7SF98AQiOILWaYkZfBF5DHo9jb
	 oVvkDVWslkjape9rO6ybDgvb7HYyPIcPFuJPLi0NaO+MqI9I1MZ+RXLVHvP45zAjdc
	 aV2oM3uc12ClQoDLR0jzesdRYGmw7UcYNpScnc3U443Tp/xMhrXWu5y5Q5tACL9y0D
	 SjPU9VYt3FJoA==
Message-ID: <1e16caf1-c4ee-4af5-bcf6-5faacd987703@kernel.org>
Date: Thu, 3 Dec 2026 20:14:07 +0100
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
Subject: Re: [PATCH] soc: fsl: qbman: flush the private memory before enabling
 QMan and BMan
To: Vladimir Oltean <vladimir.oltean@nxp.com>,
 Anthony Pighin <anthony.pighin@nokia.com>
Cc: Madalin Bucur <madalin.bucur@nxp.com>,
 Claudiu Manoil <claudiu.manoil@nxp.com>,
 Camelia Alexandra Groza <camelia.groza@nxp.com>,
 "linuxppc-dev@lists.ozlabs.org" <linuxppc-dev@lists.ozlabs.org>,
 "linux-arm-kernel@lists.infradead.org"
 <linux-arm-kernel@lists.infradead.org>,
 "stable@vger.kernel.org" <stable@vger.kernel.org>,
 lkml <linux-kernel@vger.kernel.org>
References: <20261203160158.766599-1-anthony.pighin@nokia.com>
 <AM0PR04MB119140B526AAAD4A5DC387C19EC4B2@AM0PR04MB11914.eurprd04.prod.outlook.com>
 <axGb8nky2QhSX8xx@lxl00025.wbi.nxp.com>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <axGb8nky2QhSX8xx@lxl00025.wbi.nxp.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



Le 03/12/2026 à 18:01, Vladimir Oltean a écrit :
> Hi Anthony,
> 
> On Thu, Dec 03, 2026 at 06:41:07PM +0200, Madalin Bucur wrote:
>>> -----Original Message-----
>>> From: Anthony Pighin <anthony.pighin@nokia.com>
>> <snip>
>>> Subject: [PATCH] soc: fsl: qbman: flush the private memory before enabling
>>> QMan and BMan
>>>
>>> QMan and BMan do not snoop the CPU caches when accessing their private
>>> memory (FQD, PFDR and FBPR). The LS1043A DPAA reference manual
>>> describes
>>> these as non-coherent regions owned by QMan and BMan, and says that
>>> BMan
>>> starts writing its free list as soon as FBPR_AR[SIZE] is set.
>>>
>>> On arm64 the driver never cleans the FBPR area from the CPU caches, so
>>> stale dirty lines remain there. A line written back after BMan has
>>> stored an FBPR at that address overwrites it. A zeroed FBPR yields eight
>>> zero-address buffers and loses the link to the next one, truncating the
>>> pool. A frame received into such a buffer crashes the DPAA Ethernet
>>> driver (x4 is phys_to_virt(0)):
>>>
>>>    Unable to handle kernel paging request at virtual address ffff4bcd800000f8
>>>    Internal error: Oops: 96000005 [#1] PREEMPT SMP
>>>    pc : rx_default_dqrr+0x30c/0x530 [fsl_dpa]
>>>    lr : rx_default_dqrr+0x2fc/0x530 [fsl_dpa]
>>>    x5 : 0000000000000000 x4 : ffff4bcd80000000 x3 : ffffdec2e49fe008
>>>    Call trace:
>>>     rx_default_dqrr+0x30c/0x530 [fsl_dpa]
>>>     __poll_portal_fast+0x190/0x1b0
>>>     qman_p_poll_dqrr+0x1c/0x30
>>>     dpaa_eth_poll+0x30/0xc0 [fsl_dpa]
>>>    PHYS_OFFSET: 0xffffb43280000000
>>>
>>> Commit 97777078d695 ("soc/fsl/qbman: Rework QBMan private memory
>>> setup")
>>> started zeroing FQD and PFDR through a cacheable mapping and flushed it
>>> because QMan's accesses are non-coherent, but only on PPC. On arm64,
>>> memunmap() leaves the dirty lines in place, so QMan is also exposed.
>>>
>>> This was reproduced on an LS1043A by dirtying a line over a record that
>>> BMan had just written, letting it be written back and acquiring the
>>> buffers again. Groups of eight zero-address buffers came back and the
>>> pool chain was cut short.
>>>
>>> Clean and invalidate the private memory to the point of coherency before
>>> handing it to QMan or BMan, on arm64 as well as PPC.
>>>
>>> Fixes: e868adf21c0a ("soc/fsl/qbman: Enable FSL_LAYERSCAPE config on
>>> ARM")
>>> Fixes: 97777078d695 ("soc/fsl/qbman: Rework QBMan private memory
>>> setup")


>>> +/*
>>> + * QMan and BMan access their private memory without snooping the CPU
>>> + * caches, so no line of it may be held in a cache once the hardware is
>>> + * given the region.
>>> + */
>>> +static inline void dpaa_flush_private_mem(void *ptr, size_t size)
>>> +{
>>> +#if defined(CONFIG_PPC)
>>> +     flush_dcache_range((unsigned long)ptr, (unsigned long)ptr + size);
>>> +#elif defined(CONFIG_ARM64)
>>> +     dcache_clean_inval_poc((unsigned long)ptr, (unsigned long)ptr +
> 
> Technically here, dcache_clean_poc() is sufficient, correct? Cache flush
> is what we need, not necessarily invalidate (there are no subsequent reads).
> 
> Note that we already have this distinction in the existing dpaa_flush()
> and dpaa_invalidate() macros. These are only implemented for PPC, however.
> I am not requesting you to reuse these macros on arm64, because that
> would create a larger change than the minimal fix for the issue.
> But once cache maintenance operations are also implemented on arm64,
> dpaa_flush_private_mem() should be replaced by dpaa_flush(), not by
> dpaa_invalidate(). And while on PPC they map to the same primitives
> (hence the latter being mapped to the former), on arm64 they don't.

On powerpc, shouldn't dpaa_invalidate() call invalidate_dcache_range() 
instead ?

Christophe

