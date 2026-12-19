Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797708984;
	b=r0O/vPvBaxnu9lLMBy1o8+iZnW6mPJWVqwprRlFoFWkTuoNkiVwPztIfPNYhRjIly7yX
	 VjGTY3fxB6IbxscSj6+TYR0CJUDZZ1/TnmpjLWAB00T3hg5Yczz45H8XpS69/GS4d3o1W
	 /uDbVfs9bW76Ps9cSX3ag5+Z9/EeoYYI4XHipdljJXHI/aFsSIECPfM9WVVo/M5gCTaZb
	 nQmLPwYmnEZnoxq8AD3UKXWfSiOmV2IWUSzCUiYR8ogNqhBShLZRR5E8rUqqnAbFcETRc
	 TjIXDfeUTvDQwb5tB0ooVGrKY96dxVzYXumZFFDFcsZ5z4Lspy7iBdq7XU8b7TKQZRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797708984;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Yrdz1eOwP6bDpp3XSzULbXlL4CA5yDw/RmXjTavM0rA=;
	b=RXgNQtJrD7m5UVP78wn1DDHf8v6HKYSf1l0lu/g5KhPfw3rSAXxgkKuWLyL1PENmS27P
	 OIOW4mG530XCqtUUVZxPirxqlCekZwzyP5uYGvZd25j/ozUfl9uIPELE2X1NMZN2hF6iV
	 deaWvX3Eg12ZOeMW8bmRLjvBEgpFjr5S69P7zTvMHeBkZDLhJDveI8P+DnLfCC/8bl11K
	 7Kw569u1FCD9jsxpCX9Iz0IIOX0NCPcFDOsC24Jl50WQQ5nHzPMdjiN/87X5Z0LC3SEpG
	 iM+62EK1CBynfdQXGRPsFpA/um4k8yw4bvQYYTSTDgsgn4BT3BUwuwtfr1D0zJZR4ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b0qTyNe0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B714606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 19:36:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b0qTyNe0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E59FD1F000D9;
	Sat, 19 Dec 2026 19:36:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797708984;
	bh=Yrdz1eOwP6bDpp3XSzULbXlL4CA5yDw/RmXjTavM0rA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=b0qTyNe04SGMH2SLZd22EghR3u59LFOKR0cbmobe9ZDjxzbJJaZ01r/AK6uykNTSG
	 LqM7vjcFeHhN+D4QNHVjoGv10YFKhx+eTShxE0+6UPKjy0rEZiglkIniD4q3QCXUvT
	 dRITN5PYXTLfHs1nuXXCYrc4Y16QEOTjlKgqMKJ0X1HojRvz8m6gLyl043geSsoRRu
	 4wfzrXshVrB3BoMyavCE/K0S1OZndlwmYlxSUOOAt1xWJQUgVhfYHkVVphTrPpIRfp
	 fIsn4ta1jVkKm+6tifvooXIZI6YtDvWlP/KeGj0MOmEtNo5ZR8+ZlzrdOupYWy1ctk
	 KISupIXIz5Bdw==
Date: Sat, 19 Dec 2026 11:36:22 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Sasha Levin <sashal@kernel.org>
Cc: stable@vger.kernel.org, Christoph Hellwig <hch@lst.de>,
	Andrey Albershteyn <aalbersh@kernel.org>
Subject: Re: [PATCH 6.18.y] fsverity: Hold inode lock while building the
 Merkle tree
Message-ID: <20261219193622.GA2042@quark>
References: <2026121935-cartridge-refund-9a63@gregkh>
 <20261219164707.4052115-1-sashal@kernel.org>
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
In-Reply-To: <20261219164707.4052115-1-sashal@kernel.org>

On Sat, Dec 19, 2026 at 11:47:50AM -0500, Sasha Levin wrote:
> Fixes: 3fda4c617e84 ("fs-verity: implement FS_IOC_ENABLE_VERITY ioctl")
> Link: https://lore.kernel.org/r/20261209073318.GJ2380@sol
> Cc: stable@vger.kernel.org
> Reviewed-by: Christoph Hellwig <hch@lst.de>
> Reviewed-by: Andrey Albershteyn <aalbersh@kernel.org>
> Link: https://patch.msgid.link/20261209231745.53819-1-ebiggers@kernel.org
> Signed-off-by: Eric Biggers <ebiggers@kernel.org>
> [ sashal: Kept verity information directly on the inode instead of using the upstream hash table. ]
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Can you please stop?  You aren't helping.  Your backport note is
incorrect, there are unnecessary and undocumented changes in your
backport, and this wasn't sent to the fsverity mailing list but rather
just to individual people personally on a weekend (so not only do other
people not have a chance to review it, but Sashiko didn't run either).

I'll send out proper backports myself.

Nacked for all branches.

- Eric
