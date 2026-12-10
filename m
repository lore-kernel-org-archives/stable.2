Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796944213;
	b=xP3AtAywhFenTU9NzM2OvYmo4prH8lBkjkJVgCZKEruB1eGXnHWwIGE4kgxZ4W71AEvL
	 pMmEUrTDT3bm9waxMy0Dle2ZOojoLah1CmczgntETjNYpoaky4qn0KrQHZP4jH3DCqejL
	 uw1cVUQw31/uE4559NtIVazADV3m00id/vaK56vf85wqZXSpBbDU2HRbwgiZOPPbvXI1h
	 sE1MRNnbq9qg/CBLP3QAgnUV3WKOqovh6VFzelHW3RmJmBolD2OmtBOyxUBiXDIuP3FJs
	 L0JaE5U2CzcESclpHua/yWpowpRm37eiStC5pKwjEuD9sc8Jk+eAbeHBto13PZwsXHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796944213;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FEeoC+Sar5fqWW8y8IGAaZVW4sI5zn66gH2iHCIhGPo=;
	b=UYRsutDzZv7pak8yLgBY+8KbCKHsy09Qe5t7BXEy4b1jNUDpTaNLN/h+U2CpkAXZwUyA
	 FyI1rkjEqXGoEPmJUs1m+Mim10BeAuRGrmEvlqFor0XO++gBaHhyuVZzQU/P/D6lBk8Y8
	 BcY2sIdcoKcmoDORn8WxvtYbJb9944BhqLxEYnSX5hJFtZaj+W/HiySw/XDhfpE0ErPzY
	 pns1pCuXsX+x3dPr5adY/eCmtC739CEC7bWQQ3V168uaD1MeqlrhCS5hSj4BE37lIgyyF
	 S/VQTQSMSTYCSUwo4yRHqDzFvUCsmA9jqIJlVWlt37u5KWtPHUFm8m7pL/GpdZoLCmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AHcSeh8d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0ECE606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 23:10:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AHcSeh8d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25C111F0092B;
	Thu, 10 Dec 2026 23:10:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796944213;
	bh=FEeoC+Sar5fqWW8y8IGAaZVW4sI5zn66gH2iHCIhGPo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AHcSeh8d1XQqOMF2mk0xm+i6VgdY1mrXn0AwK9jz50zZh0OqlTh2bbBtHU4Uh8+xj
	 YjHO1aL8c2gr8WF249SkzjQPbGO2qxSX601JVjdcjw6MEEsCf4pwp62N+YjLEifiBw
	 LjaMyC/NGnWELZDHiOMoVad7vlb3cZFLExkhFdgGTiTQVD1nuueokMZHBnKCF7z+cl
	 oNS2FbaLnuFcGzaM8GGg1dm7xIPHNfi2fY89E8w9MRtaw1gb5P4h02vmuSC3Fr0zeR
	 8IzDgXkGz2fq0uPKJ6wVWIq+OXemNDR1McdJTjRM1iCI0zXTfilWBr+uBEiWFmIAwh
	 z31mq39G9BD9g==
Date: Thu, 10 Dec 2026 16:10:09 -0700
From: Nathan Chancellor <nathan@kernel.org>
To: Sasha Levin <sashal@kernel.org>
Cc: gregkh@linuxfoundation.org, stable@vger.kernel.org,
	Ard Biesheuvel <ardb@kernel.org>,
	Eric Biggers <ebiggers@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>
Subject: Re: [PATCH 6.18 1/2] xor: arm/arm64: Move NEON xor_gen() dispatch
 into the glue code
Message-ID: <20261210231009.GA2802875@ax162>
References: <20261210044320.639565-1-nathan@kernel.org>
 <2026-12-10-1-daily-reply-0004@kernel.org>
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
In-Reply-To: <2026-12-10-1-daily-reply-0004@kernel.org>

On Thu, Dec 10, 2026 at 01:40:28PM -0500, Sasha Levin wrote:
> 6.12, 6.6 and 6.1 need a v2. There 1/2 turns xor_arm64_eor3_3/4/5
> from static functions, used only under IS_ENABLED(CONFIG_AS_HAS_SHA3),
> into always-built external functions, so their eor3 inline asm
> (.arch_extension sha3) always reaches the assembler. Those trees still
> have AS_HAS_SHA3 and document binutils 2.25 (2.23 on 6.1) as the
> minimum; 6.18 only gets away with it because
> 2555d4c68720 ("arm64: drop binutils version checks") is there.
> 
> Could you send a v2 for 6.12, 6.6 and 6.1 that keeps eor3() and the
> xor_arm64_eor3_* routines in arch/arm64/lib/xor-neon.c under
> #ifdef CONFIG_AS_HAS_SHA3?

Thanks for catching this. Done:

6.12: https://lore.kernel.org/20261210230235.509738-2-nathan@kernel.org/
6.6:  https://lore.kernel.org/20261210230415.662203-2-nathan@kernel.org/
6.1:  https://lore.kernel.org/20261210230514.737308-2-nathan@kernel.org/

-- 
Cheers,
Nathan
