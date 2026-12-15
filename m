Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351222;
	b=T98a9RPDIgT9WDXmxKeg5zQVFIATIqpfEuvZ4r5qBqZFyQ4V7Iu80aXoUnhAHVNj5V1n
	 yO3CF+FlUW9jU/0Yuk8ggDrZSp5vjs163aJdamelD5VQKoJE9VW8/5efpWrWG6nVEeaJq
	 MaECg+4b45ZSenCcSxN4A3JYC9CbbtC4pH+hZIXIiuL9RnfLy3Sex9G15/Cdvip7ADUnf
	 V6YHm7SmVxr106qN5JiyXdYWkZZL7RKPAanptJd467d3O6vfOfrorE5eKkFoFSf1YBCEu
	 UAPU9ovzKwFlx6lhdgak1K86at4Lu/J0VgBgdXhFKg8b/OkKYWut1wGLLArtULMF6wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351222;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=JRDdtsZCXeDfRYirGnstUcpKkKP3c7reXr53jOkUrJ0=;
	b=0Vgh+OfhpZYEoKO4vrFAOLE8bVSaDAPlUdorEBhTuXCX6mPrf2Io7DTH4nmVpC4o2hfd
	 9qG8+g25FwJ7GNUAefDRGg4eFx6BNwLkYivxCdignpZAMwHVjZqiK0AlU1b427Sv1NAYu
	 Ep01Wgks/eVPR07P2VZ8styhZQIkXeV+A0dwvcIOsQdTs52BzMFQqM3f750Z8WWI/8swk
	 NnrS4JlIy8avInwdRF7cECB1m72hvmO9whksq2Cd8WoprdDwp6zaunnICaULxLCxrqKHJ
	 67f9MS6nZGgHogz5LV+JwRd0A1eDwEEn6mwvbn56MLDgahWFQD9ca6oofhw/WvbvLwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=vdfYVKS9;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CF6DE606A31D;
	Tue, 15 Dec 2026 16:13:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF6DE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=vdfYVKS9
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 7547A497;
	Tue, 15 Dec 2026 08:13:38 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 251CC3F632;
	Tue, 15 Dec 2026 08:13:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797351221; bh=FVb5e+j1S5UOKei1zvFYIT38m8/KNk9zcIT209uSZ8g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=vdfYVKS9figsWbVp4McWdVXNX6nx5TnEB1C3tf3X5yont39bp2V4JzQ1WPgDByONl
	 qGxQcAV69nm08vgia/ocMtOe61QaYPk6fHvTaHFe2xh/LkdnyRj3uenDLMRsXr/XDT
	 uo64cuI68whJG7b3l6Z8gEm0YfkW6udcLZNDtw6E=
Date: Tue, 15 Dec 2026 16:13:35 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Vladimir Murzin <vladimir.murzin@arm.com>
Cc: Yu Zhao <yuzhao@google.com>, Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Ard Biesheuvel <ardb@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	liulhong617 <liulhong617@gmail.com>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] arm64: mm: Reserve unmapped sub-page gaps in map_mem()
Message-ID: <ayFnLzHvpB8I-nyc@arm.com>
References: <20261211011419.3785272-1-yuzhao@google.com>
 <7908eaf3-e0b9-465d-b0e0-7392c1c6acad@arm.com>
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
In-Reply-To: <7908eaf3-e0b9-465d-b0e0-7392c1c6acad@arm.com>

On Mon, Dec 14, 2026 at 01:26:51PM +0000, Vladimir Murzin wrote:
> On 12/11/26 01:14, Yu Zhao wrote:
> > Commit 7ace06a01efa ("arm64: mm: fix accidental linear mapping of no-map
> > reserved memory") rounds each memblock range inward to page boundaries
> > in map_mem(), so that a no-map reserved-memory region that isn't page
> > aligned doesn't end up in the linear map.
> > 
> > However, the sub-page fragments that this leaves unmapped at either end
> > of a range are still free in memblock. An early memblock allocation can
> > then return memory that isn't in the linear map, and the kernel faults
> > on the first access to it. For example, a 128-byte no-map region at
> > 0xffb87000 on a MediaTek MT8189 board leaves [0xffb87080, 0xffb88000)
> > unmapped but free, and the kernel crashed early in boot when it zeroed
> > memory that alloc_reserved_mem_array() got from there. The page
> > allocator isn't affected, as memblock_free_all() only frees whole pages.
> > 
> > Reserve the unmapped fragments in map_mem(), so that memblock doesn't
> > allocate from them.
> > 
> > Fixes: 7ace06a01efa ("arm64: mm: fix accidental linear mapping of no-map reserved memory")
> > Cc: stable@vger.kernel.org # v7.3+
> > Signed-off-by: Yu Zhao <yuzhao@google.com>
> 
> There is another issue with sub-page NOMAP still remains [1] open.
> 
> Ard, Mike,
> 
> It seems that conversation on [1] ended up without any conclusion, or I've
> missed something?
> 
> [1] https://lore.kernel.org/linux-arm-kernel/20260908162033.74509-1-vladimir.murzin@arm.com/

I'd rather go with Ard's suggestion of rounding outwards in
memblock_mark_nomap(). IIUC it fixes both this crash and the
pfn_is_map_memory() problem. With the rounding in place, I think we
could also revert 7ace06a01efa.

-- 
Catalin
