Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659384;
	b=InH3zRWG55s3/orxjzqxID8V+r/pTdTKLzmMQk7Nqu/iYzZZr6cM+q31TBwfGdZ9X7AS
	 z7CVZj8KoHI7UozM0w4cB0pFp31n+dLlMLrCOxMKy5secDeGr9f40vZgVwyidZ9nD5Afd
	 ksHmRf74ycbeolvQ7ixL1RmMJ4TCAczwY32sIWVWrz5TEsVjlSNARUPQ3kfQzHUHbz5Cb
	 X/1SHcG6CYiN39dNifPZCjx+yT0Jey8nK53RNOBQ+izRH28IfLU7slM5EPecQy45bB7w8
	 Q3BZ+WD13Y0azbZbtrd7BGVdUlPSjztPckX/Oumq5C7Ayjet8ORrJhAs8aSTBXBU0ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659384;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=GkekkYZ7rXTBzK5CCvt2r2cx63dZ1qbJ/k4xuif5IwI=;
	b=hmmFJVlTRgIqW4rybFpddMsB7b+FlRIr72Lhh97fqXC1MOM+Cs5S0CHAtWdpb3jFzYQQ
	 vvi4JSPhgdyLVyUqRNbnkXRpOj8hrrkl5b6703PKZV32ULz74Eu58W/btGCRvFq3S49Gv
	 3vWHUUu6HbFt8Z5G/DfJOnHh6wsw8jECcSI5RG5HKuxs2emJaK3qmiXvx3MARCz/ubHzW
	 TYd4+OgMY5Ql//D6Pl8A1/4siQUm5Ysg1KWwWIR6p+jSTOLp4w4EtWGs0eiS7mRBYLF3G
	 MPUDflBNpNzZlWlVNzJaV1B8QYBPmD9/hmr79aU6eVkQWoAV91tw5TJDmX4C9PrKovw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kYuc90qO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAE86606A31F;
	Wed, 30 Dec 2026 19:36:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kYuc90qO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B0261F000DA;
	Wed, 30 Dec 2026 19:36:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659384;
	bh=GkekkYZ7rXTBzK5CCvt2r2cx63dZ1qbJ/k4xuif5IwI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=kYuc90qO1Qyg3HacbJ0llA/1X4/g/TXligX7efXO21kXBSP7mzlDg0R4r+m4I9EzU
	 EuDTd4Lulxe71MtoGyjJzSTNxIG0H7GqyJTtBJmyhG99oUsIECUn2vrJ+Ixfn1F1pi
	 YMhoCfzYrojo0UHxVABSiEcbu8qXmrLg4ldOIKaxX9l8nPmXvmpPgRRPe3SIdM/6uZ
	 3qio8bnlu2OkWPF9VgsH44Hu9RFs32gTz4BZRj7aS2kOVZQ8MZCMx5z+Nj03ZiFtMm
	 TlUE0fACiLuy1rH7bsdjXOHl1UOATuMZ9vYVr77Ze1e/d7a1dOU+28b0usW4pF/Mqz
	 XNhm+Tx1qdHHw==
Date: Wed, 30 Dec 2026 11:36:23 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Josef Schlehofer <pepe.schlehofer@gmail.com>
Cc: Madalin Bucur <madalin.bucur@nxp.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH net] net: dpaa: Do not release a channel that was never
 allocated
Message-ID: <20261230113623.41ef51b4@kernel.org>
In-Reply-To: <20261227201614.42268-1-pepe.schlehofer@gmail.com>
References: <20261227201614.42268-1-pepe.schlehofer@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sun, 27 Dec 2026 21:16:14 +0100 Josef Schlehofer wrote:
> Release the channel only if there is one. Tested in QEMU (arm64 virt).

What does "Testing in QEMU (arm64 virt)" supposed to mean to a reader?
You tested this against the model of the HW? Is that what you're saying?
Such slop.
