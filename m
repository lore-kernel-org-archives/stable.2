Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798155436;
	b=tUgXoZ2Kci6yd8KwlfO6vTGmmIn2wHcbFhtfbC8sxsijVAoaUAQkGGK6n2kn81l1BMMJ
	 gUU+efnMQEJwZ62KsgwIH32v9XxSEDylRGOd7mi4WMBUTA+hI7pVvQLTecNK33DMs3FBV
	 NZNJmDXYR5WCe/uIKdjj++QhG0NYSVB2YPowOKNgxQbx53kiKXKBVzNJgd1Ce6o+2sm2b
	 /zFBGTQ1k90yySJZEkIkdvAOCZ8/RGbbEl+wIvCCdVzzBoumjZgekIS0WK3crWfp1/PjY
	 CvDzGIWM8s1WQ1Ne/xnJmneGZMwfBNsNxhFr4fTxs1BCoYBBQXLT77+BYcyZAnPeNjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798155436;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=PQWR3r3nK66brJudhp3rBoCWaPT7rBW8IJtK32DB+Gs=;
	b=yoMTeWIdQiz7M6/NK5qDz06HSjTYRi9o1o3DMQrSkbcX0U9J3tKtx77b7KvS93zE/gRd
	 eirU+WGkFrXajbSQvWVvyLgpDxe8wb0M4dwpaZUh+4kV0KqoonUlRoa1/WMGOTQzzhK8q
	 DVXCTCHJQ8qdMQDvqofMD9Tgl6oUauceClBp+EHj5dIrGWkjJ80CKmfGp2dvd76GH6wmD
	 eyx0+zRwsWRxcbjMU7PBbsqHGICUn/S8mnCl2Wfy6klFllcRXuWSvxuJTRTum94mUIWiO
	 uJGYjG8KRz2cLJEk4bPtCJAIKMll+by03Gz80Kqz7VuD+XIFJryaCV2x1aG7yNh/wpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gh/K5p/X";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B13E606A336;
	Thu, 24 Dec 2026 23:37:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gh/K5p/X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29BD01F000E8;
	Thu, 24 Dec 2026 23:37:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798155436;
	bh=PQWR3r3nK66brJudhp3rBoCWaPT7rBW8IJtK32DB+Gs=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=gh/K5p/Xo8ew7VZk6cbGyKgYz6j7KoaN1lTWPHYalW4UEj/YF3l+3/cdskImlvr/F
	 FMADeZJBueAMtZ/xstlR8FHSq9q7n513NaTjvf+rXZ8TrWn8GJYTr7uwnGfjiY/FPH
	 upeU7Qhc5/EXSY1x+es23Teho7cZ1qPKzHnNJNEcU/pKrOV6a0u6d63DRwyoZz5Q0x
	 5bRug+Ge5//XADOMUOPvyrkdZZkNf4N8izuoisvcvCDm8C02pLgwptkbUwqm/OJ17C
	 0LhTukkY533PBS0oMquQjqcctgkAfEX58zakfpL2Gbmm4JwpStxC3u52pEnCmWnUnD
	 6M3xlWHNhFjWg==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 701833E69268;
	Thu, 24 Dec 2026 23:37:10 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 linux-kernel@vger.kernel.org, Lee Jones <lee@kernel.org>
Cc: stable@vger.kernel.org
In-Reply-To: <20261213174555.3591943-1-lee@kernel.org>
References: <20261213174555.3591943-1-lee@kernel.org>
Subject: Re: [PATCH v3] regulator: core: Respect is_locked when disabling
 supply on enable failure
Message-Id: <179811924492.962067.13673545620457801662.b4-ty@b4>
Date: Thu, 24 Dec 2026 13:34:04 +0000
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

On Sun, 13 Dec 2026 17:45:44 +0000, Lee Jones wrote:
> regulator: core: Respect is_locked when disabling supply on enable failure

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/regulator.git for-7.5

Thanks!

[1/1] regulator: core: Respect is_locked when disabling supply on enable failure
      https://git.kernel.org/broonie/regulator/c/25fb50b66bcc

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

