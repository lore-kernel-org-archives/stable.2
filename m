Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641860;
	b=l7+hGi7YhAmGCblj0YqWST/41mD++lAqgh0GqG5hDh4vPy6fmu4Y/UfKGwuwUAMngjhb
	 6PV6241GUM+3PnsRWIZGHk9Xjb8oLb0kui3Wi761I39FL6855tFXqN84j9YEi4w5Gr+W8
	 dWVeg7dgTCiIxV/BJc+tssW7HNgSnUYweyiS+U8/G+bj5Qfn4C0ESLeHo6yFI1UtFViRn
	 NfSUT9AsiBEf1ZXEHdsP1LkKKQmbv9d+7IQYeevezkYY50EBXfz4nC/QKor02mC+9rk8m
	 5wCOoxyk0LJvAiLa6CXzpVqBzjc48jgVXVd+1jMT+RIWU+HZMMR/cxazDxyTowOTudA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641860;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=OEboVo+i08Sx6G8S4BENQr9vWZZqTmv1AJ4paeFiVCY=;
	b=leUZqmfjyDdW8ybtkqBnmsw2T3hxnQ49Vf2MULOYvwZLWPvRqv7IR10oPK4F94QrYRJn
	 qWnTlia5DZSeULbFcWxuMQOdVa/wtWKbd7rtd1K5/wfoRnXAUaUlwWqH81E4Vcu11NCQB
	 45RuxMS7/GB2aYp+1vY0387qnmdHwxLMJnSsnp3oZA1X3V7AH5yXWzhbatqKCBG5eiJY+
	 ngMQnWtzBG8xguFvUaSGz+24Dzx1nA+nQ3G87H3xxQeyAmLatv8GZNcl8Q0U222KKacbj
	 ZgTEJljxHmBtwEhepq9MdFEMIphZoYj15n1sxeddAPAqhd8bvLo/QiaHITcxvD/6ryA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TTWxT+cF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8D83606A31D;
	Mon,  7 Dec 2026 11:11:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TTWxT+cF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EE961F00A07;
	Mon,  7 Dec 2026 11:10:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796641860;
	bh=OEboVo+i08Sx6G8S4BENQr9vWZZqTmv1AJ4paeFiVCY=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=TTWxT+cFQKdbxXJgiZ42iiKRSmobcteSUxhFhysUlPJNxFGLAmg2D4c7FHDVTFk9B
	 rGfFae95Ft+WM1xMJQf4vKV7bIF347YTFlQiQHY/yomv9338E59iZkutEMpQxVG5kB
	 /gRt0K8QYf1pQ/gzqOK9StkY0/urgg56oiBYvyhRRgpGjogFHY/JqR3h0Jw6WBSmcw
	 DKJDfb1DSnfv5YmNd/gf5aI3PaB+GMbHfhYyQJWr5p6uTgdd4kblRBRGUnYUZ3YoEM
	 a7YVLZtgveSO5GsIrB05v/Y64fKlV2PzfQVTilQ719OTJQbyI7js0T6RBLemZGLL5z
	 EoTKSNr0jRD1Q==
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, 
 Peter Ujfalusi <peter.ujfalusi@linux.intel.com>, 
 Bard Liao <yung-chuan.liao@linux.intel.com>, 
 Daniel Baluta <daniel.baluta@nxp.com>, Yuansheng Yang <0xbeac@gmail.com>
Cc: Kai Vehmanen <kai.vehmanen@linux.intel.com>, 
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, 
 Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 sound-open-firmware@alsa-project.org, linux-sound@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261204064717.851431-1-0xbeac@gmail.com>
References: <20261204064717.851431-1-0xbeac@gmail.com>
Subject: Re: [PATCH v2] ASoC: SOF: Intel: hda-codec: fix double
 put_device() on registration error
Message-Id: <179639816948.164407.1540824099642874134.b4-ty@b4>
Date: Fri, 04 Dec 2026 15:29:29 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1168; i=broonie@kernel.org;
 h=from:subject:message-id; bh=Q6xQEpwcLqZOGkJm9KNUWnnn6cRKdh5eKSKNjgoZSG0=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLFptgz7V/+OuYwxxy71QskDBNX6rIeTvHd5jmD8aTV3
 ybudSfFO0pZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjCR3A8M/8MuxnrdvKCYL7D8
 bMePvTcXde98F3s2PvLagx08C6Uv3bBk+GfXODGOrfQa89Kthw+XH42aK9K76NvrB47X2Y7yr+B
 oKeIEAA==
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Fri, 04 Dec 2026 14:47:17 +0800, Yuansheng Yang wrote:
> ASoC: SOF: Intel: hda-codec: fix double put_device() on registration error

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: SOF: Intel: hda-codec: fix double put_device() on registration error
      https://git.kernel.org/broonie/sound/c/8bac3ed52d62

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

