Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417315;
	b=r3i+teWbcbFiAxy6K4sJx7pb2R/hFGetxuviTpRR/jhO+Rjjig6TEb3Om7IBMkI7HCBU
	 UZxRHauHpvXLcukn5mwzIkf74TP3TDZw7dEVJUuUpW2RDJKKUBfeJsh6FXnuLw6ohA0Kd
	 uuZ+sEimzqzddqvrNNl0wnM8JMDmtMnaJB9Twcd61tQL4E2kU7YhulxMndDj8YpN9KNpL
	 p/Dqo5wRMuO2Xg6LJZ7z+pLbU2LZQC6D7pH3N1yZZ9SEhEjAg6fXSyZj5mWdeuoMemqDF
	 ESVMzZR3COgOPDZk0G9mfQAw8swFBK+7g5D5h8EW4U3I1Zf/ruapYoM+WxgtonpU+JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417315;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Xv/9dUJBkUvs79mBMyezyzwfUYJWfn299OkV8co3mjU=;
	b=HKAfM9EFGoVZuBrEn3BtBXZGKmf7UjTs3UQgdyymI74PKTBOgZ01p3W70TvvxTnrlNZF
	 XfVWWoaFd8/xt9aE9X9g6OjdRmIM82eYsphk6rHvZax+p6dNMar7zpACy5Digbt7t0BqR
	 cD6ccVdZ2om611r9CSlXL3wvBrApHyexm8IiZBLdBi10bg2s/qMfIYIEoKXwBHSMFA23s
	 MiytF4cAXmdritY0bIOhu2STaU9lScXy+t1haCuZI6qr+7fx36bP8cVT+KgvT81Xe3IQU
	 puOXdFAQ8bV7p9SRWU2huYkMhT1SAHt389w/VEjropiOQkRwDGzppJpR0JOEAY9kpDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fm2GdcGG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CD66606A321;
	Wed, 16 Dec 2026 10:35:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fm2GdcGG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CFED1F01566;
	Wed, 16 Dec 2026 10:35:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797417315;
	bh=Xv/9dUJBkUvs79mBMyezyzwfUYJWfn299OkV8co3mjU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=fm2GdcGGdvHqnlrB1QuXtmE+WFIJbLSPis2jXmUMwU6n64excAaawRJOZetRjI1CQ
	 L6pVBbzyqx+ZYDDvyv8URaKbB9NavTRag+tmCnZtkUjNP/zNie7jUTM8Jv1Vs2eW5H
	 ZcG6WDfYBuY+FOKdZZNkxiK+dcVaFM98PIF55bNrY/YSMBWMY7roXBDk11KjK3l6nN
	 jsEu2rZ50K7Ep3hXJwtmcBeexmokVN9OvxNDZVtJhKOi1oh4VGmUZikSgrljrTHHj2
	 aEi2hITNbEutohbc5P1rXo7YhkH+1+nvUazOuvK6e+PwZsG7SCWg5uwJg7y4ayWgb3
	 KaTYXNmGKj86A==
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, Peng Fan <peng.fan@nxp.com>, 
 Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Jin Park <jinyoungp@nvidia.com>, Samuel Ortiz <sameo@linux.intel.com>, 
 linux-kernel@vger.kernel.org, Lee Jones <lee@kernel.org>
Cc: stable@vger.kernel.org
In-Reply-To: <20261213175227.3606620-1-lee@kernel.org>
References: <20261213175227.3606620-1-lee@kernel.org>
Subject: Re: [PATCH v3] regulator: aat2870: Duplicate regulator data per
 device
Message-Id: <179735028596.5619.10823183775407139879.b4-ty@b4>
Date: Tue, 15 Dec 2026 15:58:05 +0000
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1133; i=broonie@kernel.org;
 h=from:subject:message-id; bh=RjqQU4OS1hmAM77k3+jxElO6lvqxP2CmrBc09BT+/NQ=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKVMhPUWfbwr7dx6jQVMO3SmKCbvLviv1H/vpXmhmdkP
 i3mzXDqKGVhEONikBVTZInL4n5ZX/J6Dd/BhW0wc1iZQIYwcHEKwETUGxkZJikvKIw2mLvuvn2R
 0OO/88/PvGGfN5Xpo8/OOcmWfRaGmxgZ3nyOPhncVjyH66OezumH5ttX3D959kJe7tQVZ35lGVc
 z8gMA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sun, 13 Dec 2026 17:52:16 +0000, Lee Jones wrote:
> regulator: aat2870: Duplicate regulator data per device

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/regulator.git for-7.5

Thanks!

[1/1] regulator: aat2870: Duplicate regulator data per device
      https://git.kernel.org/broonie/regulator/c/e6581ea5f055

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark

