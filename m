Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797176905;
	b=dggZDjFfAn8PGjOFw8p4e8+3ijPKFLwSB6dewWiaw6HQ9oI6NMbycb72+qyY9ZyRtI+h
	 7u2xWaz4q1eb5cqR6i6rjtzScPIsNWXcXbzgSf8/8QyB0B/yEfzjv0s4tQufy6zIGs5MP
	 kEQPBxbzDKsiIxzLrC4h35ieLs4grtRWjbuksoaBMDrE5gEIM1cJbBzRAEH5TwcxVfi9O
	 uVJWOYfBX4iyavFe5mxmV1Z6buQq6iAI0DHjuTkemKG4yUw8Fkgub7RW9+zzrTkkTCq2P
	 tN2ruVuB5FE+VAtez5YiJ3M7oi9WsKl7dzYTbCywzZ/CmAeb1B3cLVsy9uflnD0fYbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797176905;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=GYUa7b7u6iviVGKEy0j7yiv1toPa6/y6suHc3wC0tZQ=;
	b=vF9CtR18fXMPZq1HeOzw0wY59zFknsc+KXWTloeBlBAC75igvxMFvPR6DMdOQTrUAfE7
	 wKCLmXV9BqbGdc1uSdO3GawjPLA3vF+2yf7DqspAQzSvnbqAoJYXtA1KULyzzwTWdh80K
	 lUCZp354rYgLmQeq0qSG9pwUqqB4X18lfRT70TrQBmWsNhIlZrpQQdY1ngftiCu1jSbQM
	 ybxqWc/FWiT60DC/dT0IjclFrZqsCemYALcoQ7VHSkju++3nJVxReuWMwiz1IGvysBjA6
	 1mRWI3CSA6wjQMid6ti6y2iR8ULz/efGi0zzy1SAh//9bqkgEqCOuyirzGc22G2YYfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WG2EIf8X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F297606A31D;
	Sun, 13 Dec 2026 15:48:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WG2EIf8X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7BFF1F00936;
	Sun, 13 Dec 2026 15:48:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797176905;
	bh=GYUa7b7u6iviVGKEy0j7yiv1toPa6/y6suHc3wC0tZQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WG2EIf8XOtXXxPeYA7k38HKPXAjHjoCVzlsLg80cPkLUCFRoA6CDZInU2fYuRaBHm
	 iDavTqvqk60rBG7s7tAeaVHBzDaapRSUB1NKxn2INmhLIbQZwlnc5O4cjA6xjIrq7a
	 t8TcF2j8l1aD97PMu1yKocAAHf03Gm8D1ZWjtkrCNWFgwNp0/Ci+lN/W52lHIjVxOA
	 yI4rwrokO+G1qNZrqHDk13ztuKAzjUvHIWPUfAyIffbwzCbej0zv1pKhj71Lp1qo8M
	 zc92prVh7MFfbcWgCRPq7oRPpFZH1uViszCXlqT45bcOw6sO1e5o5sYvj167N4srM1
	 7gucXt4DIyBkQ==
Date: Sun, 13 Dec 2026 17:48:18 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Yu Zhao <yuzhao@google.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Ard Biesheuvel <ardb@kernel.org>,
	liulhong617 <liulhong617@gmail.com>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] arm64: mm: Reserve unmapped sub-page gaps in map_mem()
Message-ID: <ax6-QlYFH91g1h-Q@kernel.org>
References: <20261211011419.3785272-1-yuzhao@google.com>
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
In-Reply-To: <20261211011419.3785272-1-yuzhao@google.com>

On Thu, Dec 10, 2026 at 06:14:19PM -0700, Yu Zhao wrote:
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

x86 uses memblock_trim_memory() for that.
 
> Fixes: 7ace06a01efa ("arm64: mm: fix accidental linear mapping of no-map reserved memory")
> Cc: stable@vger.kernel.org # v7.3+
> Signed-off-by: Yu Zhao <yuzhao@google.com>
> ---
>  arch/arm64/mm/mmu.c | 14 +++++++++++---
>  1 file changed, 11 insertions(+), 3 deletions(-)

-- 
Sincerely yours,
Mike.
