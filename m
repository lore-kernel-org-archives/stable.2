Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917122;
	b=pLTesgCJWBNIWgO4uIdwT+n3ve3B2SjvgeHvi7frtBkT5n/i5Z0S9P7HltmFchwPAe65
	 yFY2t0Kwsisr3aQSXrnVDq20yRK6f/xIgCo/6X/OMapzCJwweBFUXr6PXGwZBc+cl2+xd
	 CdhIqB9aidks2UxgRUithvVZoJzp3XAnzrqRaVentp9NIr2sdOl2uuMzXMubHjT0p5kNM
	 Ol7ray7F78TrMjSccAxLvI915lvRmwanc0egBpGXH1AqAFIkXSWy38ogPnJIYTlSqWPql
	 SCZn2Wjnj0rg7MdmJmqyUGb3+fx508M2atBd8hCfXgg1rdAUkmDMz/n3mlJJritpPkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917122;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=iQYJ53fIgJaCXnffLuIQuuJURPlQwinQHSjUPXVxVRU=;
	b=hTCpFHyZLjJB3aISR7h4p7kvmYE5+0JC0XT0GZUxoX5fW3Mi2qgWuTvzxmsSXDCd/FwQ
	 AoBoqYUyAWSxa35wTQpg/nKsOxlo1sIULnPQgLDLEpVZQ+hsKodCfenU5hHOTa0T5GB8Y
	 UDupQhzDdsrwmrAVJFi1x4C1XGeZS8GadpmACUFFoPQRAb1dPrOSH9UH6xLBrEjSyFPz4
	 y8pKlrPnxOYtxwDle8VEPqh3X2Qh1jqcY6CinAyoTn1/p0W7+VL3dZa1I36NHPZuGe6Uj
	 0xE2OkQvDjOcRkOm8DACA5gdEGxuXKVAGwZp5A4bNbuUDBGIxIT9cIAzJ1LPOieQ9kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BAEkBq0C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA31A606A325;
	Thu, 10 Dec 2026 15:38:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BAEkBq0C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A22841F00936;
	Thu, 10 Dec 2026 15:38:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796917122;
	bh=iQYJ53fIgJaCXnffLuIQuuJURPlQwinQHSjUPXVxVRU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=BAEkBq0CIZgiDpXmOCRQG4FvrmArdS2xWiczTkHXtyicUhV5pAShmH5rcUE1weuEt
	 O3Y3hXL8xe+hbciJPED8iAY2cbhzemNGf/qqXagM522YU6+cTd3GEzSQ+YWqU114UU
	 RPJ4HcFGxjcpp3zoHUaRUDyMzNMN1h82ZdkUHQU8zKVKn+rh3L8pQWCGeRsCMWGa35
	 6WUSrVxHrSUzjqif3rIn0vv8JAzQ8sJHpMisMD+vkVm6EDaPxXZUiPQi7M46b0L3bK
	 AMM66l0pltfB4jdDUNyaIHJz/aSNeKau98SXOvzmPMLcOFdP2LES1CmdpDfseJXVtn
	 9HuWuP8mL9MKg==
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, bo liu <bo.liu@senarytech.com>, 
 "qianghua.wang" <qianghua.wang@senarytech.com>, 
 Yige Jiang <yigejiang86@gmail.com>
Cc: Bard Liao <yung-chuan.liao@linux.intel.com>, 
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, 
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <rc-b1-20261110-vc-07a-7c635620fec1@gmail.com>
References: <rc-b1-20261110-vc-07a-7c635620fec1@gmail.com>
Subject: Re: [PATCH 1/2] ASoC: sdw_utils: Drop rt_sdca_jack codec device
 reference on exit
Message-Id: <179685982906.65207.3732343931243397618.b4-ty@b4>
Date: Wed, 09 Dec 2026 23:43:49 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1282; i=broonie@kernel.org;
 h=from:subject:message-id; bh=n1VMQjNRCxNG06hyb/s3aff2lUD8ziLbxmyD5kUYoKs=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKljtdfX5mWxqWwvOvIlWSesI3zz12+2Tg7fo3oxRvhJ
 fVmD0vndpSyMIhxMciKKbLEZXG/rC95vYbv4MI2mDmsTCBDGLg4BWAisosY/jvNzbm8ZbcYs7zm
 nc1cl5WTv9/7vph7drw7p1B8o5e97DGGP9yvS9/wu0mZ8IRXHln+1aJbOn2BiJbQVdbbZrvnCU7
 N4QQA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Thu, 26 Nov 2026 13:18:17 +0800, Yige Jiang wrote:
> ASoC: sdw_utils: Drop rt_sdca_jack codec device reference on exit

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/2] ASoC: sdw_utils: Drop rt_sdca_jack codec device reference on exit
      https://git.kernel.org/broonie/sound/c/88b61a701d5b
[2/2] ASoC: sdw_utils: Drop senary_sdca_jack codec device reference on exit
      https://git.kernel.org/broonie/sound/c/6c7d5d2a0556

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

