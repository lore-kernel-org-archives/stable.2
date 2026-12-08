Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816670;
	b=2SwXn+alomjMVHfa01Um2I0/hJeTxb7DQsFsZjjcIeKHTEbl83sge0ne/cAYORkbBl19
	 6NNit1ortN9uE+MAfw0CfbdsP1IalmlD5wf8LQB+flwblstGYfhwqxT3Kp+P6BfAmnf6n
	 U6xEfrRuGdb9NqU42+RNXlJzHGJUXw6nIkQr1Fdqe1Um6NdD8q+6udL4HPuQGFN4zVhph
	 Mlieh+h3a+b7Nxarh7Fb3X7ts5SUCwsHIrn/DD78z+vdY7kxVMlRQL+pQhpku8Ip5HrWR
	 qwNITP5HufcfqTc1mqsaUVKSI3jtL6M3mxkW8jNscf6yuxmtqMdm+JVZATaw3HLWfMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816670;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=uiHPfreeA7dVc9rv8DkaqRmnrczNccc+OoenRZlncSU=;
	b=x/8DyoWjX7EzY+D/WeCeuFNRjU5l/zjo2xTVaFCH/Q5djEaijYOwcqQTZ9loZi/0pm8E
	 cg5tQ23JaeEmQS6m9ZuyoVJep4Yy/GgGOaEwCaRoY43dVxlyO63d6OHxRA0un/jdljHT2
	 MSbcJgTCxffWYgWdI3+TkZFusAHH5wPwhQNKOh7+rJqPHPzgoYPUlF27vktAEQDbD4Xhw
	 3IEx9pWoM1h39O4ca/dXQTRXZeUXfp8iAWy7M49fBWrlhjEB5nvVoIvUxzTey6/+v+lVM
	 M/25YBKKLw8UZHBzs0xTt4qQzjxFClob0XwEUuXPB/DT1YTzjUjeOOsIntHai3TBaeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=li3nwONj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E599606A31D;
	Wed,  9 Dec 2026 11:44:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=li3nwONj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8BA41F00A07;
	Wed,  9 Dec 2026 11:44:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796816670;
	bh=uiHPfreeA7dVc9rv8DkaqRmnrczNccc+OoenRZlncSU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=li3nwONjGE7E1GL53bUxbulZFuF9E1P4kJiykQu25a+MSuBq4h52ke4TdZHlagYag
	 qt/0KLxOaKm9oR4lltPbT6JmMPj6cQBQ78X/epRM55/nkJbNrL826UYx0yHqw3IuxP
	 dFXlXopu2/KWyteexpmE1CIGoc5W/KnBdPJSzjVfPV43D/rX0IWfZ7Gmp8wRFvd0mE
	 Nl88CszWdloDO3k1V37tc0RzEBIIN5ZPLNrtsxXGQwvZ3pCxsXEKANnKum+IAROm5f
	 KXtDMMuQs7qZmlpXg4RRvNB27fligIRtfjRi4wxfGEKNTzmsG1r4z50JjWPnLt14Qc
	 BXTQd1YFJ03gA==
From: Mark Brown <broonie@kernel.org>
To: Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Maciej Strozek <mstrozek@opensource.cirrus.com>, 
 Yige Jiang <yigejiang86@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, 
 Bard Liao <yung-chuan.liao@linux.intel.com>, 
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 linux-sound@vger.kernel.org, patches@opensource.cirrus.com, 
 Xuanzhe Yu <xuanzheyu6@gmail.com>, stable@vger.kernel.org
In-Reply-To: <20261208051105.18560-1-yigejiang86@gmail.com>
References: <20261208051105.18560-1-yigejiang86@gmail.com>
Subject: Re: [PATCH] ASoC: SDCA: keep runtime PM balanced in
 fdl_owner_handler()
Message-Id: <179674864116.6344.13353737753176524248.b4-ty@b4>
Date: Tue, 08 Dec 2026 16:50:41 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1134; i=broonie@kernel.org;
 h=from:subject:message-id; bh=p+c77K5cjHaJBKogJB7dvud7hQazBtuk5ZYSFZXjoxA=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIl7aU2zK1Z++Dp3Z1s1w9x/lk7Q+tu9b5LRVahfoU2C
 2bPDObr6ChlYRDjYpAVU2SJy+J+WV/yeg3fwYVtMHNYmUCGMHBxCsBEdN4x/JU/1NH1KM88++i+
 vi//ymwup1lcnfA4WatcoWm3VO3JDbpAFSalT2YcPrY6yaDc1O3jBx2LHVPltpcGzz33+Fthu1A
 SBwA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Tue, 08 Dec 2026 13:11:05 +0800, Yige Jiang wrote:
> ASoC: SDCA: keep runtime PM balanced in fdl_owner_handler()

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: SDCA: keep runtime PM balanced in fdl_owner_handler()
      https://git.kernel.org/broonie/sound/c/1a21ae098d4f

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

