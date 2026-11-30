Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126705;
	b=N3ZV/9UXFDIwfdsa4GBwXAOm9z+Gg3SRahcAfIYuyJHWlzFiQ4k1RrA+sNMkpyWveHuL
	 uKDW5e4r3T/eXjiNbpQhBotEpsd2KccpiLf4PuM5dDfSBEn9dq0a451NCNnhn7iNmbFj1
	 8udij3XOuvAjqrHfnnkiwuOUllZ1ep5xhYB58zQCsgF3OEGFWjMWOBQSC2chyi3x+40QC
	 m3UFsJgepiDnp5SGypeDfHt+4A+Ag9tTmzNJzmV4ycqU97myixX6IR3GZaMb5qNbAILQE
	 JvE7qEdFsB8jCITsx+4pc67qwEpjPh4ZgroCPT6HBf7r5S+K1Ptlt9YrxEycPHFQI1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126705;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=m88rlf2ASMgdYYaEIXUAF2EpAoCHeFONda+LCmL3Yro=;
	b=f2SeItPRgHSRsG72VaKg53Czn0lVCTFYZ4MYN2lGnFyDlXibC8XNxC+qUZ0xwntXSmES
	 swa82XqD2qdR94PLXcLF2dpmxn3iAs+gcDYxMyNzmKn1TCjojNgcFF3Blt0snhBZ40+Wt
	 y+soy8Z+GOCHyOv+ssxqMGdyMeXY29jJwAi9QpquBn1c5+31cCkBoEZbgVtYEMKMdgHF9
	 83GmeZSKypkrtB9ILv+9lcHk8s830YJBd8Pzq5OwTZNmvq6SPLxK3sw9wpNxO13VWhYju
	 b6SVeR4/jrouu9R6360L0EpBuQS7v2vfUvvkLDKKAyeYZvIZhLHpmRO4fDAx3IPWYVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VxpVBPSH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 791AC606A31A;
	Tue,  1 Dec 2026 12:05:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VxpVBPSH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE5461F00893;
	Tue,  1 Dec 2026 12:05:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796126704;
	bh=m88rlf2ASMgdYYaEIXUAF2EpAoCHeFONda+LCmL3Yro=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=VxpVBPSH3Gk4riYGv9PWESNuvHbl0+sEJ2XxRxuNHNHPBasbGsEmX9qMruzj0xn15
	 rlcmaFZdZu5MV6WB0tdgVlo4LrVztpPMRkJwqIixNBnZkaodi9fkAN02/EN6wK3f7P
	 egn9zG9HMTPy4l36223H1IZOoEEwoLvBcOEtKbFjV0t3ewswKVbgDa93TZvw8XnHW5
	 GIlkapC8eKDscoWpMmVuMV97mJ57mghn+0Rg5MpOxtqDjH1OM8gc07DaOfw06EriyI
	 K/VirLCegCgRuMVbBQMKncnVPcQh8ntHv4zweeagpMUodcwBZ8zr8BCFzeBpXNo1b8
	 cto/DIdXThd/Q==
From: Mark Brown <broonie@kernel.org>
To: Cezary Rojewski <cezary.rojewski@intel.com>, 
 Liam Girdwood <liam.r.girdwood@linux.intel.com>, 
 Peter Ujfalusi <peter.ujfalusi@linux.intel.com>, 
 Bard Liao <yung-chuan.liao@linux.intel.com>, 
 Kai Vehmanen <kai.vehmanen@linux.intel.com>, 
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 bui duc phuc <phucduc.bui@gmail.com>, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Cc: linux-sound@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261129-s2p-c01-v1-1-12c1ed41896f@mbzuai.ac.ae>
References: <20261129-s2p-c01-v1-1-12c1ed41896f@mbzuai.ac.ae>
Subject: Re: [PATCH] ASoC: Intel: atom: Fix double unlock in
 sst_register_dsp()
Message-Id: <179605227837.253439.6063532996704480959.b4-ty@b4>
Date: Mon, 30 Nov 2026 15:24:38 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1138; i=broonie@kernel.org;
 h=from:subject:message-id; bh=Xz+Vs8ajKkiHR/DinjdT/2kAGwifeAG91uQ0DbNYbVo=;
 b=kA0DAAoWL+9zsLPQOIkByyZiAGsOt+2iPVNYAXpZUtW4Ro87/I1U4gIlmjYIx3US5NQ6bkY3Q
 Ih1BAAWCgAdFiEEXmoL6X9066wOwaGGL+9zsLPQOIkFAmsOt+0ACgkQL+9zsLPQOIkGmwD/VJyq
 jP1Byk3GrXDhMV4tM0MhMT62BecjNc03NM6sUJEA/1syQWCyHcukHDMmHesbJ1RMoM/wpcijGTB
 LAP+HMr0N
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sun, 29 Nov 2026 11:27:30 +0400, Arina Kharlamova wrote:
> ASoC: Intel: atom: Fix double unlock in sst_register_dsp()

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: Intel: atom: Fix double unlock in sst_register_dsp()
      https://git.kernel.org/broonie/sound/c/507609718a06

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

