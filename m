Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942380;
	b=TKpb5F9olxkDTV3PJKIrQuQ405awbh/dn0T6JHRBCz2J9rF5zWHWHaJdDtlu8YgzqPCM
	 l6hSvtHZ5Kyq3SncQrC+xJqaWfDccAIuuTzyGs1TkfqJoZwpaqp+B5zq1hx7vHkO9xV5W
	 sE6X7Il/1sEO4rAtOayVN6NCQxRueFnzDwIwOwwLvDP2gB2KzV4Ai5N1y9jlVuUcE0IyH
	 V8iOEj9/TFOD5auwJSb+CRJZET33ZJy6FMEnjYTGQJvsOd3pXQSCMB+LEN3P0rcnEF3J8
	 1g5auMLDlBciqqCuE/UcdhWLAPLtLICGXl3F3Dcb/8bEmkBDEMcKpE/mFVtnTUxzBUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942380;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=MMutoVF2ulnS8ffUJsqzr7cP1hxvkG4adkmn/4z941k=;
	b=BsLDDZq08IylJpeApBUBOpkxgdj4dUz/uh4GkWghihZ5oa4sqK2gExErQz0NLzj3K1pl
	 QR88HUXAbkWHsuyXhEJgwW6UJVa1iaI+N2pFG8927Vj4dL7SYr+KYYTMGc2XQI4+AL/nj
	 T9ZUoQ2cgwn4P8fMy+AiSZ5A/SP2+QHpHa59AG5h0Spsu8qKg7EhNJxpLobrymKemOMfc
	 nvLu2kkzmQVjW72hiiWmJVJVlT7lx+8HwLukqBXfFHk1JGXID+2A01LUxP9uWTKWnPB22
	 3nLFB1Zt81bgWCkSHt6YObm4FyfsR4hYYNxk80juO32FH3VAuH9KruyFoVzcqJwTOXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uozu7pr3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38921606A32D;
	Thu, 10 Dec 2026 22:39:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uozu7pr3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 905CA1F00A04;
	Thu, 10 Dec 2026 22:39:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796942380;
	bh=MMutoVF2ulnS8ffUJsqzr7cP1hxvkG4adkmn/4z941k=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Uozu7pr3SwycRKhH4GH5qppmmLaFw/mnl19CKa8apJamtnzVnfLrrrjIhQofIQfbK
	 MNDev784K6Q/6mIpOQAXzckzHOJOx+EbFhBOXDcBBD5IE6UtvGdRJDdH3qVr1AqG0c
	 9atpravEDgxrmUSvY7J5zCgpLbTvlMUFy3o1X6iHPyi6S1cVG6G+BKFLFJJUgRCa1v
	 Tjc76QeFkRWL2wuGsy7OWl4Lav1XZOp03WD0xAskuo98wWVxsaqqdKSBc1A8pebs8v
	 12o2k3Gb2KSJ2s6V4zqOsvm7a5DENVcfe93vy3T5D0OakJOFrYbM7AgcUEtzHTXRB0
	 Yd6f5vHDSyifw==
From: Mark Brown <broonie@kernel.org>
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
 Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Andreas Paul <a.paul@paro-it.de>
Cc: linux-sound@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261209-um3406ga-mic-v1-0-97c74a00ea5a@paro-it.de>
References: <20261209-um3406ga-mic-v1-0-97c74a00ea5a@paro-it.de>
Subject: Re: [PATCH 0/2] ASoC: amd: Enable the internal microphone on ASUS
 Zenbook 14 UM3406GA
Message-Id: <179693005061.176092.9299050320330788006.b4-ty@b4>
Date: Thu, 10 Dec 2026 19:14:10 +0000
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

On Wed, 09 Dec 2026 21:10:54 +0100, Andreas Paul wrote:
> ASoC: amd: Enable the internal microphone on ASUS Zenbook 14 UM3406GA
> 
> The internal PDM microphone of the ASUS Zenbook 14 UM3406GA (ACP 7.2)
> is not detected. Two values in the BIOS (version 305) get in the way:
> 
> - acp-audio-config-flag is 0x10, so snd_acp_pci takes the ACP instead
>   of snd_pci_ps. Patch 1 adds the model to
>   acp70_acpi_flag_override_table, as already done for the Zenbook S14
>   and S16.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/2] ASoC: amd: acp: Add ACP70 ACPI flag override for ASUS Zenbook 14 UM3406GA
      https://git.kernel.org/broonie/sound/c/84573272fc50
[2/2] ASoC: amd: ps: Ignore _WOV on ASUS Zenbook 14 UM3406GA
      https://git.kernel.org/broonie/sound/c/f2168302ca5f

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

