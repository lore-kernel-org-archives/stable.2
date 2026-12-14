Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254817;
	b=OHS9Z08QKrfE1E9cpnaBj8s1/KEtFeSVIHdb61Glcui6kr0jOTVkNlcndXVRmj8MJ5GJ
	 q8Y0XcG3o6cERWZ0cH+oqZVYNYCI+s8iJmFPDSDPwH0htY5LTt/MJPRfEi7eHS0jrZTE/
	 ycfLD/pJn4vEgRP5FjMuYyypsu/ykKrA3zCK2BxwHaZz+Zqgc05a40BHmmkr1xEh4/tTU
	 AYnDaOYDPm/IwvCZbGbn4Gqdec73PKzFF3FRg54GmDgROFlZKiWcU9qCDekNFRgjkw/Ux
	 SL7x52OJCV6DFh5FDdPqtXuUee4CAFZq2lw7WDseWjCodlG31JfJ75aciRGEUCWBOHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254817;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=BQVTpfUMaCVodguqAEMNcQM+ediYG+RB6FB/XA3T60Q=;
	b=VmT6r7EoOYd/72Qtn8PKKPMg4/AuFhF5dN/lj1UlcFPbpEXsC972c7fcK4rhWrQw6QC/
	 6sftqZXGgO3bYE63hkZMshzLQRbzdLWJS1kzZrEio8JPfNnuM3VAvdYwNoS3s4HtHPyaC
	 D7Tz76C1O/3SOn5kuwTZnJhQg4z9Ul7NjV2uXnG0ugQ7li0DfNwtPy3/sfvacv/SHFiPu
	 hW5PkkBmG4VZq69sXGYz3qgPO7B9/aEId2IXpZaA7g12kXSq7HlJAVFEvJmjk9Bnxhpc9
	 JHajtgsxgppKXAbL0xOPUMLAH97HJE+oy54g1UV5GWK7mdw01foxEuf2lAMyUs5P8Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=T6w91KVK;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C56C2606A31D;
	Mon, 14 Dec 2026 13:26:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C56C2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=T6w91KVK
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 44A12143D;
	Mon, 14 Dec 2026 05:26:53 -0800 (PST)
Received: from [10.0.154.42] (e121487-lin.cambridge.arm.com [10.0.154.42])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id CE1A43F632;
	Mon, 14 Dec 2026 05:26:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797254815; bh=TbEJbL/zIYe4ybOEfnvNsPfe2xR1+15eOTMh60ROUKI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=T6w91KVKoyx1aKw97pcjSREO4bVg/dHkSH3wHqkiuWG3FPStLQUsBJ1b/jvE1l8Tp
	 O817/3NzlWReagsR03/o1yosisDyxBLQBX1X5Ya5SUWL+peqR3nMFH2nJvsBWiv7rG
	 5Jckr8PLX19tjlGIHMhHCLqupwNmQ9ZgcCL5JlR0=
Message-ID: <7908eaf3-e0b9-465d-b0e0-7392c1c6acad@arm.com>
Date: Mon, 14 Dec 2026 13:26:51 +0000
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
Subject: Re: [PATCH] arm64: mm: Reserve unmapped sub-page gaps in map_mem()
To: Yu Zhao <yuzhao@google.com>, Catalin Marinas <catalin.marinas@arm.com>,
 Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>, Ard Biesheuvel <ardb@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, liulhong617 <liulhong617@gmail.com>,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261211011419.3785272-1-yuzhao@google.com>
Content-Language: en-GB
From: Vladimir Murzin <vladimir.murzin@arm.com>
In-Reply-To: <20261211011419.3785272-1-yuzhao@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/11/26 01:14, Yu Zhao wrote:
> Commit 7ace06a01efa ("arm64: mm: fix accidental linear mapping of no-map
> reserved memory") rounds each memblock range inward to page boundaries
> in map_mem(), so that a no-map reserved-memory region that isn't page
> aligned doesn't end up in the linear map.
> 
> However, the sub-page fragments that this leaves unmapped at either end
> of a range are still free in memblock. An early memblock allocation can
> then return memory that isn't in the linear map, and the kernel faults
> on the first access to it. For example, a 128-byte no-map region at
> 0xffb87000 on a MediaTek MT8189 board leaves [0xffb87080, 0xffb88000)
> unmapped but free, and the kernel crashed early in boot when it zeroed
> memory that alloc_reserved_mem_array() got from there. The page
> allocator isn't affected, as memblock_free_all() only frees whole pages.
> 
> Reserve the unmapped fragments in map_mem(), so that memblock doesn't
> allocate from them.
> 
> Fixes: 7ace06a01efa ("arm64: mm: fix accidental linear mapping of no-map reserved memory")
> Cc: stable@vger.kernel.org # v7.3+
> Signed-off-by: Yu Zhao <yuzhao@google.com>

There is another issue with sub-page NOMAP still remains [1] open.

Ard, Mike,

It seems that conversation on [1] ended up without any conclusion, or I've
missed something?

[1] https://lore.kernel.org/linux-arm-kernel/20260908162033.74509-1-vladimir.murzin@arm.com/

Cheers
Vladimir
