Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928049;
	b=dgdhdDQSWiHRGeLsTd79PUYU2gBOx++jACm/J8/I5d4rPTkFKdIMI2ob/IYwu/GyhUK7
	 XGmQAzxZdVFF7A2U88urUxbe0ieR4qR2zoQcchf8HRrxeOPlaNkP6DCka9qhF069n9XEn
	 cEU6go7Yvrz6jjUJevQ6tRO4NY094h7ICItK9JULXidd9Mk1p2n7qQxB6hf+gQxCfcR/e
	 srIvl23E/TYchxtkmAH361+5efFUa0nmrNEsID7RCNZybnjpE0CZl0ayrYB9YL5SOgpJq
	 y0tvlJvU8a5hFzvSzD7epiVmPVfZkrSbMKs9zcGrCgEyLR5RgIlzeD9O88Dp0QgaYcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928049;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=gkfhgPHQTnMs3KhixpUot3dCN1ythEXQZ25yQBrgdJg=;
	b=fWrJCjp3dUQdc6wklkAxn1lZtgUGddJf5x2CkFWQkMNTZHNqHCWhPNLrGIQUF39jEpKW
	 /8+nOegt9zG37By8klokgLfTsel8vlInS8UVsEkwDB+/YJQcDkFJpLlcLGIjhFBArUxdw
	 Yl5bg9v+NEzV+Idw7HsEdw6NLjR/xHpFtlx2aaEAnKrgNL3s8vdo4OhadQUW1xdHtUDsb
	 q+B89yjCuQKqZIK0FQvnNp+/QQwRmWGnt/GB5JKYSIToetg895UpFIEd4+Y6Sm70cc8YZ
	 b2R6FLNL/AvdOXj+qtpX/vafVIHZu2LjfGEhcV297jBkSiihUjb8LngQau6L9uaKYuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DwKTpXrt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D971606A695
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 18:40:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DwKTpXrt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EF271F00A15;
	Thu, 10 Dec 2026 18:40:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796928049;
	bh=gkfhgPHQTnMs3KhixpUot3dCN1ythEXQZ25yQBrgdJg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DwKTpXrtr0qhxL31UAAaz2eTTVzUguTKSA01Ih4FBLuz0eCSP56QErhgl9fH+4T8r
	 a9l/cuTf/XbkxOlCYPrFJrAZK96U2rsOPfz77tFM2L+Jr+qEHcwd7G6uP1Owsz94SK
	 tEmjvNj1UnciXBslIa8jPgLI/EmWnycDvOxGQQZcHpnDyXPqq8PcdFUDP2QuraqIuX
	 wDdm3mHwoHHjP+4FOD8D1ge4AiARUnXh6lr7u6tDAhh9JeO6Aj0V4j/pHfvZJR8o6C
	 u3nvsDgKciWwFd2PcuFbUY0gA59WvplSTdfJS8pEt8H5xDyiq9vCXqJwimOxUZBMOu
	 8OlmN5I6cPmdw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Benjamin Robin <benjamin.robin@bootlin.com>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Xiang Mei <xmei5@asu.edu>,
	"Miguel Gazquez (Schneider Electric)" <miguel.gazquez@bootlin.com>
Subject: Re: [PATCH 6.12.y] netfilter: nf_tables: add hook transactions for device deletions
Date: Thu, 10 Dec 2026 13:40:33 -0500
Message-ID: <2026-12-10-1-daily-reply-0009@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210-cve-2026-63858-v1-1-e8fbeb3bfefc@bootlin.com>
References: <20261210-cve-2026-63858-v1-1-e8fbeb3bfefc@bootlin.com>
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

> [ Adapted the commit for 6.12 (helpers not existing yet, ...) ]

On 6.12 the duplicate-device check in nft_register_flowtable_net_hooks()
is still an open-coded loop over hook->ops.dev that doesn't skip hooks
flagged NFT_HOOK_REMOVE. Upstream gets that through nft_hook_list_find()
since
2a67414a143e ("netfilter: nf_tables: Flowtable hook's pf value never varies"),
which 6.12 doesn't have. With this patch, one transaction that deletes a
device from a flowtable and adds it back fails with -EEXIST, which 6.12
accepts today.

Could you send a v2 that skips removed hooks in that loop, or brings in
that commit? Please also drop the "Signed-off-by: Sasha Levin" line
copied from the 6.18 backport.

-- 
Thanks,
Sasha
