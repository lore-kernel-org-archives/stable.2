Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015403;
	b=uhyk5soWt2ulWdZG8s3aIdVkiAawM5VPfm3nHwKGhBmtn6Pc25xt53ilpwT0qoZDDE7W
	 pJMalrQs32thRzGwTAitHpYYmxd6kuhBKLSPc2h+HxnZ+UrJp/NcPnPNFrFBdQE7ulvTL
	 nXY1X7BNdhAzLKAbjNMVLmjdlUpvkNa3Q8tkOBz0/RkAPYj1RKAceo6JDkZZYg79XoJbW
	 7nJMmX7ndnWRvj1rdal/rbYSKXMmNuzFL47R9cK/tpjKxrZmz0/WUZGNUm7fGaIH1YE3N
	 uSJ6Erstsju4khsE6zkxqyw3IJluLx5VVKvJLjE/RJIKhnrBmjnYMR2czXNuvi3zgqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015403;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=MGOGIqbGezpM1xlZ01XxwrixlJlg9d2mXJedfjnpzjQ=;
	b=M1K4DdAfKzbX2YsQ97Nl6My2ni5NTHAElMP3/Bycs3KuiVgSl4dtTP1EpZ98HcBJOVGL
	 ctaH9VINucSwPc3vchKPYpmuP1dgetRnb2muda7S/DP96ttcj3ZZpvmH1rNQyj1oegiUS
	 sHlGCOOIi+QbSOzGPgjD7IGZr6LagQySmZGRO3c5dK80/OieFsEV2vsqnAe3BAKlqCdRR
	 iHKw7sgkfv8Cz2zuDa5o7QNr2f/ShNKPZ+32Q5Q0rFkrNvM9IsdPVK1vRCZUoeZJ2hXN0
	 EtTpZ1eo+SNA3Oj99uojCwGgN71jFZTiM3rBeOUa4nGGHAGtZRtpysjspmHeHPh0Tyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ky28uwu7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DCBE606A325
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 18:56:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ky28uwu7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF5531F01566;
	Fri, 11 Dec 2026 18:56:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797015403;
	bh=MGOGIqbGezpM1xlZ01XxwrixlJlg9d2mXJedfjnpzjQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ky28uwu7hgzXZgRkdWz0iX1Yk1rWOG/Ez0MpkE4un+hfnSose+V8Mr3TcFJN2eDRT
	 Nw/FD2EnsNWroU+O6yfxfdq7qjxYjT5z/IBuCy+FKUxCl/Ay4WdxbD5TWwSbt7XSiS
	 L0CjgHJzvqAVSsenlKOeU9w0M7hD/r0F20gMGTCU+HxY8z0qD9ivN8eUhhVqEVOci3
	 BXBQ6tAsFGnnwN9QGeWwnxBeMtNPmaRnIYk3hcRLzXj6ML1vgXyOPzFu1oz535DJxY
	 aCHF2tg/mawFuVNn5MPNtfqZNi/nU9FLlBYAjo+cfMIwE8ZUWMtxh45yKkdA2jvAXK
	 YILajzsvcQ4jA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Yao Sang <sangyao@kylinos.cn>,
	linux-nvme@lists.infradead.org,
	Dmitry Kandybka <d.kandybka@gmail.com>
Subject: Re: [PATCH 6.1] nvme: fix command effects log lifetime for multipath heads (CVE-2026-98814)
Date: Fri, 11 Dec 2026 13:56:17 -0500
Message-ID: <2026-12-11-1-daily-reply-0003@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210180830.55685-1-d.kandybka@gmail.com>
References: <20261210180830.55685-1-d.kandybka@gmail.com>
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

> [ Upstream commit 72ece656abd4de8645a421fb482d7a11e6533a45 ]

This one can't go into 6.1 as is. On 6.1, nvme_init_identify() calls
nvme_get_effects_log() before nvme_init_subsystem() sets ctrl->subsys, because
6.1 doesn't have cc115cbe12d9 ("nvme: always initialize known command
effects"), which moved the fetch into nvme_init_effects(). The new
xa_load(&ctrl->subsys->cels, csi) then dereferences a NULL subsys at the first
probe of any controller that advertises the command effects log. The backport
also loses upstream's subsys->lock around the store into the shared xarray.

Could you send a v2 that fetches the effects log after
nvme_init_subsystem() and keeps subsys->lock, or one that carries that
commit first?

-- 
Thanks,
Sasha
