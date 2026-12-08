Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817098;
	b=B0pCDx6bpRarLIogw/BDH/cXDD7iv/OeHKYzZBzY8/M/6xXIQneD1RwgsL8fl9oaDZWL
	 Tn+40VkSBIaJr2DCx3Lc+JbwPoxIOqQmAxfedQ5qB2o2fcDcWcPFFoxmyjQBv76U5iSAR
	 xlKTo+u29sARGOmEr4ImxIoIzNLRNA/uIKtU/0MLsjiGAetSIYdXwi8QIVv/2rj6C9kDZ
	 Ttkp4Q2bbsLMKfHqB6WOTkuKZ3m3Ly/10EyL2FUup+KowjWc40EkM0z19vNZHjdmj+MkU
	 O3zWbeQbzdZE02vhFbkVKFM8fEZXlltLdlvj30WZoKdvJqrZrWRo/JnNfX408u6pI3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817098;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=OTj7sBowtsVAl/cN4BElf3E0UjRvX9Ay0L21MZHIe54=;
	b=AQ86o98eqUqP34WOgPOCOXQWEs/bw/lPEyNi3lFPnHqGlOc3rfFleSN8S20GCFeeEwNh
	 32IxNGRFAMcri9NUQpIiZPVXPXiEL9f54AmWFluewWoVBF4P+VNidemlSy8sgCC3IEg2o
	 YJB8i77132Dcog9DpxgNE/KrJKm0aM94rgOjlmc3l3ntFok0qzc/53C124ov5HFRisPFi
	 FqPA1nXw6Gi2FG5g2sPSnuaotfv0TJyKpMFNNDg3To432yDoVkpZFYSud5gv3LolSte4e
	 SfM0yFTOdHZ36iHdlhB6HJ/lit+9ch7sJIw+L9JAWTSrRZNk7TCVvJUkkwC+mwuZP8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RJRokXvD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D82FA606A33E;
	Wed,  9 Dec 2026 11:51:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RJRokXvD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F37C1F0092B;
	Wed,  9 Dec 2026 11:51:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796817098;
	bh=OTj7sBowtsVAl/cN4BElf3E0UjRvX9Ay0L21MZHIe54=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=RJRokXvDloLbuMp+OrZkBjbK6e7gh5BfARWoCft7c+jAc9MKLp+rSoHmxq0UFPQgw
	 gHrPGGAy6ErygWKqbhjLhp9WGjMnT4sAhkMDxPoToMcOOSbsDeHsyZpBy1pd1nDbtc
	 juAkzlByv0iq5jZIwO6xE3jflgb+BytNrZq4CaoJ2LLxYRcI3EczPXgKLX6XOoGa6J
	 AFw+29tTcZ7E1Uu02nTkwiPoX/n9wr8+wRRQ7PUIHzdjTfksfPzqkUpAalNLdlI0zd
	 LpxLfwagiIkuT1UstjfzWEL0YRBfvqTHaKUOEeWPDTysBzb8iClfxWAz+3ul1EQi8k
	 xUrz7ABiNDSHw==
From: Mark Brown <broonie@kernel.org>
To: Shenghao Ding <shenghao-ding@ti.com>, Kevin Lu <kevin-lu@ti.com>, 
 Baojun Xu <baojun.xu@ti.com>, Sen Wang <sen@ti.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Ye Shu <hello@shuye.dev>
Cc: Andreas Axelsson <andreas.axelsson@androscientia.com>, 
 linux-sound@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261203-tas2781-spi-calibration-v3-1-9f7d706cf8b6@shuye.dev>
References: <20261203-tas2781-spi-calibration-v3-1-9f7d706cf8b6@shuye.dev>
Subject: Re: [PATCH v3] ASoC: tas2781: Skip calibration data for other SPI
 devices
Message-Id: <179674923222.6344.10655834662672553593.b4-ty@b4>
Date: Tue, 08 Dec 2026 17:00:32 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1128; i=broonie@kernel.org;
 h=from:subject:message-id; bh=Wt8Mi5sfy5Y+wtaO/B/K0pV5f3OzohXtiPVioCiSQ8w=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIlHY45p/3qf/f77I7KkoZDfhEL3Tknp7WWu/IwprTUb
 NoTnubUUcrCIMbFICumyBKXxf2yvuT1Gr6DC9tg5rAygQxh4OIUgIlssWRkODKh+8/8gmc/it5e
 by3fEnrDT0TrSEu7TqrZ5m3hobNOPWVkOFevGpt6c052mRhHacqHiHvsu9+9187f/1D2UtyLbbc
 cOAE=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Thu, 03 Dec 2026 18:43:37 -0800, Ye Shu wrote:
> ASoC: tas2781: Skip calibration data for other SPI devices

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: tas2781: Skip calibration data for other SPI devices
      https://git.kernel.org/broonie/sound/c/8821f4f4af17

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

