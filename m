Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015413;
	b=T8CNskZa5T2xG1zMqJu6ZPQ71EhD70Fuem8maGZ4uf5/mUrzcqPVAbNNsWLJgxdYZUv9
	 orDwcuwHG7wXCdx7OrljM0w1G4gli2y1bjm91NFuqrKR9GP5I4wOyXuJxGnVkdYqqXKTg
	 8v/dZoZgAZfKKGVYv0j3Uzv0ms3GHxKv/SWmqx1wkCVUJgiLiHbt1He4aF+4LCWX6NoLJ
	 RA+x9y9iCmS/PrMN3bzt6tTaIV4T60hXXfhBv7G5anEOAsFqKg+9eNNEUX7/KvOpvoKUM
	 Thcneyaq7jPlvkdf8jF+3J4j196vMJ1EkabmDjc/GqZHZl7kPic4+qDuJd7cVRoc+vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015413;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Iot88giSi+F7MMCUWzwBJMTvpPsqE6TuBV3C7/pNLKE=;
	b=UUJBeuArTmhKyI8WN93b3AQ/HuafHHVhiDJtCXIQPUn5fjqEm+xmFSiBnZXLRiWc/l8/
	 N0hqnsKfxCeY11yY5v5t4YMHInR/MCy4aGKlWHnhQFzV7DPkGLFJkGrkEufvlbEnsOtVv
	 07YWFSLCCS2b5OvWMHByBVfdcov4R/8eC8AEipD2fuJfuR/PmR64nphfILUxpMfEL29Bt
	 g7xinAKwbXj4B9AUN5MtjW7pDDxu3Vkt7hUvnbTJTcik0F5tJF7Ui5nGzYavV3RKOJ9XE
	 y1im3hBR9XH+xgop8IhlNhZYdq6VcW6vpubnWtrSPpzOcK7vT+YvRQY3hiVexNM8NMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JuV6m2vR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB3F9606A31D
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 18:56:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JuV6m2vR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DD281F01569;
	Fri, 11 Dec 2026 18:56:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797015413;
	bh=Iot88giSi+F7MMCUWzwBJMTvpPsqE6TuBV3C7/pNLKE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JuV6m2vRIvTip6NCNZML9xJCiOkiOtfw8M2whJrqyZe1BdRUN/0u32pNNxEzpoH6b
	 SeZCPuLO8ZmUpBqNHU+b7BbTv8cwsyeXaVRjv132YzZ7AHL3JpMR5P6892MLCQqSL4
	 TaWZUJx1SvOlwOGKpIeJoH+vwU4CcLzirUBrOU893MPz6/9efHdW6SFWEyfDg3SDxD
	 tN/4vPSiQYvsQB6QZk2Nhoo5rNcXoovgtCJqw497EI/8TZJiRBxT0uaA/w/gbeuIro
	 W9H5N9tv1ST9pt19FCPhVlh2J7G2qtd6BOS2FSdgZS3YX9vmdULpaGkcB1mmaoodZw
	 Q/h1UchKWcXtA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	dongchenchen2@huawei.com,
	steffen.klassert@secunet.com,
	herbert@gondor.apana.org.au,
	tpluszz77@gmail.com,
	Xu Chunxiao <xuchunxiao3@huawei.com>,
	Ravineet Singh <ravineet.a.singh@est.tech>
Subject: Re: [PATCH 6.6.y] xfrm: Fix dev use-after-free in xfrm async resumption
Date: Fri, 11 Dec 2026 13:56:24 -0500
Message-ID: <2026-12-11-1-daily-reply-0010@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <3a508884681e018137bc277d576ffac8634531cf.1796826646.git.ravineet.a.singh@est.tech>
References: <3a508884681e018137bc277d576ffac8634531cf.1796826646.git.ravineet.a.singh@est.tech>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> [PATCH 6.6.y] xfrm: Fix dev use-after-free in xfrm async resumption
>
> [ Upstream commit 8045c0df98d4f14c54e5cb875f1c9c0ce89fe4ff ]

Queued for 6.6, thanks.

-- 
Thanks,
Sasha
