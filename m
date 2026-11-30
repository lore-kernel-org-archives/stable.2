Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796127907;
	b=ti11YGDjTxPb2KdBC1qfOrbRpqDvk1wUundjRgEcNpjSz2Q5BIgUA8W/+VmaDt7K2p1X
	 tQjiLbBXUxeROfEIP8nhz63kQZ10Nlh2U5j5A8bAizJXQithWRtgzUlNHCajgUB2yk2Sn
	 cOC6CzklFMiZaanRBvrL4oNJjbI6VXoVOSW/1PyOY/smkBSeIYxEN9ZAEIGtGgEkCcQPq
	 /sIsRjyZuMBWmXdssYQEbvX61in3HvEAfy0s0q0GjxLgZMby7Ea6GK0XNDApYsHrxrYEq
	 8Ay610/GzsVjx0iLUPeLkb+IGvtp44ZJ7qkdyL5Z8IFaEJWy60e9o1GCQwD3/IfTWTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796127907;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Q4jPyX2dSm7thpFznmvx8yDSR//pEGE6ZBDwi6D/vzU=;
	b=R1rZTiwDgXxE0xSq7W1o1AOvMbPY0rt1K14zCfs2r8FljoBZOamrIDmAx9+zfc6jevZg
	 NgBV5TS84s6GFArDVYDhaTeyC4Ot0AvWN7zZoEpqTMIuZ45IjbXOnGIrPtNuH/DbMOkJo
	 lYyyu8who4w7CgqPwBCjWGm6NhOqq1KikCayQWG7ZF8+OSGrN50QlLFo08PyAAcszEes0
	 UEETvG8zvMduY0cygOkoec+AXVwO34tlG99mYkZ/8LljNxfYj5krFduHOG8SdrV0aKAJ+
	 0KEReSg3pLpabvQHwIVYalhOnVyEImprBl6kcsb494qEBjKsjcn1vYWXVsxx+Tf8dHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ga52isgu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3F0A606A32D;
	Tue,  1 Dec 2026 12:25:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ga52isgu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5C9B1F00931;
	Tue,  1 Dec 2026 12:25:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796127906;
	bh=Q4jPyX2dSm7thpFznmvx8yDSR//pEGE6ZBDwi6D/vzU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=ga52isguwUGVlUYJKrEFymWwzPRYYKTmn6G9aoLvNa+67OwCO9hLKVX5A7EGTLmYb
	 sOR/JpVN+HHZWpgkZiQw3VZkhXbrtR3OMx3LWhzQ07f0/1UojEEAS4tKj04gHWEB16
	 MqqXARAAY7A+XiiXjShbnkyrpi3AlRQZT8gxSAe+aJz3ShRiFYrV9R4twW6znwy6P5
	 CJKptomfkGu4e4ss90MwKzGoyLDIdPAWcWKdJuEVEMDnNQ0p5tpvyDyv122Ex8w7cN
	 9kS4KnuQ3v8MZISMUtS/kz/vgFyNSNZhKf1XD0ee0sSFmZlTN1YZzuAYhGT+VlVW2z
	 obwLqLOm1zuYw==
From: Mark Brown <broonie@kernel.org>
To: Yuwei Chen <2522445001@qq.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, 
 Thomas Petazzoni <thomas.petazzoni@free-electrons.com>, 
 linux-sound@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <tencent_86B07AD72DAA64FF2CB4325A9765543C0506@qq.com>
References: <tencent_86B07AD72DAA64FF2CB4325A9765543C0506@qq.com>
Subject: Re: [PATCH] ASoC: kirkwood: armada-370-db: fix device node leak in
 probe
Message-Id: <179606557164.253439.8129475594723606841.b4-ty@b4>
Date: Mon, 30 Nov 2026 19:06:11 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1136; i=broonie@kernel.org;
 h=from:subject:message-id; bh=fGmoJtQ2O0pyLPYhIVRQXSfbUqO7y0hsSTmegTKJjLU=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLL59szfsWRtoDb/P9kP7xQemW/pMbr6mydHOfNrg513w
 gSuKBXZjlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAEzkQRbDX4lTRxTidx/19uxj
 VN59lqXL0o7FnMvnw5an6w/L15Vs8WH4pzbrCeNhoRPH7yW9z5na12je9fHH0eXrhFr01/+OmVv
 OwAEA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Mon, 30 Nov 2026 14:28:24 +0800, Yuwei Chen wrote:
> ASoC: kirkwood: armada-370-db: fix device node leak in probe

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: kirkwood: armada-370-db: fix device node leak in probe
      https://git.kernel.org/broonie/sound/c/edf7d974a5ce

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

