Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798072059;
	b=Dkjt6jqVBlwwcGd7iSzO7rAa1ZtfOdKyevIpOcP+llqOc1jRz0N6p00tmSJ75Uul8hlt
	 kIc8mdYC4GnmzoRrDNQyUDgEopRFVm1RcT4vQroCRSRTx3X0nrthznn3CJB7OEnom9Pm7
	 mdnYvrMd8Ec6ictnRpAk8lMSYezF7it7EkOeC52ZLXzo+pYCOsgTSXoN0v18vImB88Jjh
	 SYTAl0Bf40/SO/XLAUtp7f2FjYU/KFwF3+FAXhr0ZUiAR+SS4AjQPO5XJmp0T/bmlhq/D
	 f289wO+od6yWN1oLhf3tTG8aPExyu7Vw0oz2XLds/OVFBm7ppVfqTmTvz/TWAP7zFSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798072059;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=bYIRP25Q9E9UIIiUCSk3dknv2wixcGYyFhW+dNoFClE=;
	b=HeH3O8edjXNA/oHjHapgUvHnkTTDVy9sUiTlM3exe4qjFi2Yf3H/MSCzpJ76gKivxEq5
	 k1wmMNsORMILYwCd49xysv+4fgSTQFszLgiWWHsKGO1Gujd+5rlXeOT7EGuM90tDl7I3O
	 kb61miG6C9BVtc6BSBet0q3F03blcMz+F22s4q13/+na/ICdTKRlBZwmuRUGIFljvq9eY
	 KZqBqoq1267qDjwgjHPBnF7O02qhYW7qZ5hQX7SYueuOuPmuNLe0cWadxtSrOc6sQ+829
	 1i9YNtqW8Ws9V4VBSpswnB6Rrb4Q6ZuL0RpHlYKZir0d7D6A8Z6dta+xAMVJmaBcDdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="l/A5nPkU";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D643B606A68A;
	Thu, 24 Dec 2026 00:27:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l/A5nPkU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59FBC1F000D9;
	Thu, 24 Dec 2026 00:27:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798072059;
	bh=bYIRP25Q9E9UIIiUCSk3dknv2wixcGYyFhW+dNoFClE=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=l/A5nPkUGPBKQbJ9A9in6JwAtO+HcO5ctPtYnHvCmaACA8I635v/wKUMDgFonQ1ZR
	 8J+BHEgGrTVdOGRATsA6YgYuPvf0SbW51giFLBypdxK1AW2vOZ7ynN5U9urBoKfbRg
	 JNqcSXj2uFn9T4N3Y+KtaJicp31FxUZHARBJ1W9uIFmCLhPuSHLCn9nkL2NkYfG2R1
	 uqSMcpPp9OneLxLzK7TBFcC9av4/nV1SJ98qEDSDOJQ6MvBJ83MKR9QzaCCX3vnbQy
	 bzbWgziT0tbqgfXssd53Ra5RWmV2vyRP8NwUlHYDAG5jWZ53Vk3ZzmjKfGaaXd9kvn
	 zYNsFQCtxvF1Q==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 9330F3C1C986;
	Thu, 24 Dec 2026 00:27:37 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: linux-sound@vger.kernel.org, lgirdwood@gmail.com, perex@perex.cz, 
 Quan Sun <m202672221@hust.edu.cn>
Cc: tiwai@suse.com, geert+renesas@glider.be, 
 kuninori.morimoto.gx@renesas.com, khanh.le.xr@renesas.com, 
 peter.ujfalusi@ti.com, briannorris@chromium.org, stable@vger.kernel.org
In-Reply-To: <20261221092433.3016793-1-m202672221@hust.edu.cn>
References: <20261221092433.3016793-1-m202672221@hust.edu.cn>
Subject: Re: [PATCH] ASoC: ak4613/ak4619/ak4642: use the saved regmap in
 system suspend/resume
Message-Id: <179806054413.962067.4060891144804379589.b4-ty@b4>
Date: Wed, 23 Dec 2026 21:15:44 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1160; i=broonie@kernel.org;
 h=from:subject:message-id; bh=tQirm0Xf//RmScixHMMECH5yLZ71DjY/IfmQf/CYeOA=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJ10n6u67x/UF62/LK2hv/KhZl33DZ2ztI0FN1XIHlCY
 WWyCv/3jlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAEzk3XRGhts7ws21G44Kl315
 k1h55Ebj7w+b9og//BKs+1nTy3zNwiCG/x6rMs98rejIYHTcfEztdmPvBC+llc/nKkp9inU62Dt
 XlxkA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Mon, 21 Dec 2026 17:24:33 +0800, Quan Sun wrote:
> ASoC: ak4613/ak4619/ak4642: use the saved regmap in system suspend/resume

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: ak4613/ak4619/ak4642: use the saved regmap in system suspend/resume
      https://git.kernel.org/broonie/sound/c/3e092e3b6370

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

