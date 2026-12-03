Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010468;
	b=mWuWqd/q5KsWGPo5Hl/1x9yF9auvGfaytq6kSJh1e/Ym+6AjZNrd3UZR6mu1sf4NGsoT
	 oVynmI/BHdzVTE9G6FOVoUOIpRn4t0TPoX2XmkDa+vwh7CQ7bTMgIW46DvQkPm+Idp2BJ
	 X03zdkHKT0kQSEYgXzDTQ4FWx9u2fb4A47FyYpC8gPwdIKTSwBwT2HrkxOMbRoLo1YSkU
	 TS3PPin0sJ7WqNikReGB4biAEa0q/Tjnu4OtzCqEUpeeX92bZDNCGDAO10Ay2Qas1iBfX
	 xKCBV7e/pRibOPVCL8hGjgMdInem39QjiqpATJuy+ZeETKlkBdzvgK6osl4aFRMnN7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010468;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=u3Tyk8JKb5f/IHfSY5rqHzZ17AUA/Y8fve5OkRYYS6M=;
	b=5Dh/0hjKfagHJQBl1OZB90bpKX4AVw7ehgP08Mp+fTIVAPumxrGAQGW2P0aDN6Vk+Gjm
	 JTWEbMh8fY8EMzna5XNX8Hku6JTfK+ZjzHcWGq7UTMvEYdfVxsmcVLnH9Lyt88Qa/zD7B
	 lK/gSFXvBEg7T0wjkhSnKRuasnM1Q50dr4y9gFpce0h9vqPiuSLxGKICEevONZW9e9UY/
	 W/uF7/gg20IyRzNyFH9Z5WK+NfXhGXnVkXLNfBz9Pdtav0bpk5aRPKoNm3KD2D3f6dAno
	 QbjyNHiYJ5NKTB/jfnKOZZQAkS6qHGNyLeOcMsCAz5yYlwzypbvoAs3neffBK9BUFtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yv53CC6h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94315606A31A;
	Fri, 11 Dec 2026 17:34:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yv53CC6h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC1291F01562;
	Fri, 11 Dec 2026 17:34:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797010468;
	bh=u3Tyk8JKb5f/IHfSY5rqHzZ17AUA/Y8fve5OkRYYS6M=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Yv53CC6h1+NrJ8FeAIzkdrqS3gAfE08e9swS1f4Xx4yYUX0DbXuJ7goXfxEZ14vjF
	 J94n0woHY3T8nRHnEZRp6aRk5NbvfRM5WmRD3qj/lar/tkXZDFANL4PdelRyLQ1mnH
	 Zzly00XN7H1hDCDh1O7UiFoQcqvqLEKqCDmgY3YYOx6x1O4t017ADht5jj2Z7CY5vZ
	 JCnRVZ+HlY1atbBPv0OjgtKs+/vzitL98ZF+HQdhnU4EGNvcQb6Wk5qoJ9/InL27Eq
	 HpcDa7r4xALwB338TbrMfyktKzpfRsezlcLRvI2nY64hbhJSo6nkKVkjutmyJlmnvO
	 wEOzB+oUvO27w==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id AB6B035E0A66;
	Fri, 11 Dec 2026 17:34:24 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Matheus Barbosa <code@matheusmbar.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Matheus Barbosa <matheus.barbosa@toradex.com>
In-Reply-To: <20261201-nau8822-sequential-play-v1-1-7d79b093f0ac@toradex.com>
References: <20261201-nau8822-sequential-play-v1-1-7d79b093f0ac@toradex.com>
Subject: Re: [PATCH] ASoC: nau8822: reprogram PLL after it has been
 disabled
Message-Id: <179629523011.888730.17541178499723783325.b4-ty@b4>
Date: Thu, 03 Dec 2026 10:53:50 +0000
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

On Tue, 01 Dec 2026 11:17:19 -0300, Matheus Barbosa wrote:
> ASoC: nau8822: reprogram PLL after it has been disabled

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.4

Thanks!

[1/1] ASoC: nau8822: reprogram PLL after it has been disabled
      https://git.kernel.org/broonie/sound/c/390cdd61a947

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

