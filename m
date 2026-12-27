Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798499145;
	b=GZvE6SJqA5JoxNkII3cj2T4Wc2cB/tVWVqfVPzshY5MlpZBWxjPX4kKldwaLsXxnfksQ
	 /Y0NeXEPm0hQvahNO62VcrCN0uBC5rWdMKv7N+JlMFK1adZnZqnNKYlk+t5L6UyFgiFaj
	 tjAejnvgYlCoKCE8T2knhzOizejEbhmWYQ77H1ZrJCjIUfeFLyl3o7INq6U2QxbfvgJw5
	 iDrxwLuelydD++tLVMVxssHRnfG0lyXXaZa64YylvfFTSmBgSOBIViFEt8DYKe7dyzDNP
	 UeH0wG3cdlVXUzAjo0cMl7LUug3k/kzQ6IJiTADK/HujIaf9qzwvCqzfJJIujBWJQzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798499145;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=RANHzv96ND+2o8bLrK/vXVa1qrlwWmb8QDCnO7uIPEE=;
	b=EumUK6ciwBpPoGBDZZsp74sLxx7Pk6+gaVpEHZOD9MW8dSYGaMEONMd8mdBSqgmDHAI+
	 fDXb55tvzM6u2rNsyz4Tp2sEACJO9sqGk1FhPe37af5XscNedKKtLZ65dzeWqj7eI3Rtu
	 1corO+QTMG6mpSBCDmI+LmJDnfyVxOBKAZZ/2MW8exzQA5AROM9G+zRCUIE3V0mMWy/xL
	 Ak9h1LkTmkA7UQ+l0ZpCGEjz60CnmV8DIs2TrTQ1vAgfUT/J6GrVh6aG0qrNp0q6naFoh
	 qXc35tCsMZuvt01pl8QGScS3jnebkq8zXTJ0rsWjNdbFANHylEityDv4lPJZYq2RAbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f+OYWN97;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2EDA606A682;
	Mon, 28 Dec 2026 23:05:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f+OYWN97
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6208E1F000DB;
	Mon, 28 Dec 2026 23:05:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798499145;
	bh=RANHzv96ND+2o8bLrK/vXVa1qrlwWmb8QDCnO7uIPEE=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=f+OYWN97ywfHT3G0TNK6EWPt3caL+0/W80E63tjpj+zetMC34kMON3nay5y/O0Ry8
	 pHTXgHv8wCtyUyS9STYJUZGzYesB+PY8O+U9xQ459M7sAg5ZAqSsZVq/uH3xVaOyky
	 83nJNfCVQo0on7Z5QTrhUx1bScdspg6Xy/Pm5zq0CNPy1ee/Osm4T+pkXjKvVNKJ6A
	 sTdduF3tmoFKsqpWhnu5sfhDp4n8In4Xl/eu3EhZaQeIGGslC25wS8mhEuraNF7Ncv
	 B6GUE00icALk0gaGjVgEhG9iIDeTnMeYUtv8yl9eA7J/ihloWI4omC7IE6DimwnonZ
	 Vn3yqNOCh42xA==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 6DF884363673;
	Mon, 28 Dec 2026 23:05:43 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Stefan Ghetu <stefan.ghetu@nxp.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, 
 Peter Ujfalusi <peter.ujfalusi@linux.intel.com>, 
 Bard Liao <yung-chuan.liao@linux.intel.com>, 
 Daniel Baluta <daniel.baluta@nxp.com>, 
 Kai Vehmanen <kai.vehmanen@linux.intel.com>, 
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, 
 Jyri Sarha <jyri.sarha@linux.intel.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, sound-open-firmware@alsa-project.org, 
 linux-sound@vger.kernel.org, imx@lists.linux.dev, LnxRevLi@nxp.com, 
 stable@vger.kernel.org
In-Reply-To: <20261218074006.2955435-1-stefan.ghetu@nxp.com>
References: <20261218074006.2955435-1-stefan.ghetu@nxp.com>
Subject: Re: [PATCH] ASoC: SOF: sof-client-probes: Fix probe_points debugfs
 leak on unbind
Message-Id: <179833393084.962067.3817160891829805283.b4-ty@b4>
Date: Sun, 27 Dec 2026 01:12:10 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1156; i=broonie@kernel.org;
 h=from:subject:message-id; bh=diy4MRbVF5A/CySCtNKa7O31OaVQLlBnBKe7LivbfpE=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKNXrvvX+WbH2+xOSHtmrXm2UX/VrwWzrwr7/JSRtbKJ
 aP3/tmVHaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZiIQggjw8JA9VUS/6bsPdnv
 tFfh6Ez51NV1h2xkJnFOs7yZUDbbLIKR4XL1Sz2r0okvTv9fpbKc4Vzqj3T9wpkf6j9r6tczMoU
 k8wMA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Fri, 18 Dec 2026 09:40:06 +0200, Stefan Ghetu wrote:
> ASoC: SOF: sof-client-probes: Fix probe_points debugfs leak on unbind

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: SOF: sof-client-probes: Fix probe_points debugfs leak on unbind
      https://git.kernel.org/broonie/sound/c/b691bae6b136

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

