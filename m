Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667533;
	b=1R15a7e/Q6HKpiXFig4O6xyfSOHyy3fckU5+Rn0ruSLUHmp0oSazzvlfXYsMF6uxQqeB
	 0J3Gy9unrtUWyjvObQ/VVhIlcaFf0hQ+4f4ciX9OClsnVkvWCvYx/oQi95nUFUydhyB5G
	 1cwQa9jrX/UGyE/ac2Z1xCavI+pmmXyWHBYbWARVvOnZ1Cfz2B9CWVrCln+NPCQJ5UOU3
	 vV5NIxFeluYgLnFeUkDdF4unl4nJliOXwovOXoV3tpI2wRiAZWMtZFNJpWfXJxsx8a3gX
	 GkzbHi8BK/x8RUasKCTqNwxn/fnLaxjAU2n6+OkVzioUA/YDzJN1KWG73bn+6AJD+SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667533;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=AhpDZnobHcqPfAefyYRI2tUGMzAyjeaaV7NdmQwfeps=;
	b=swa6vewNJ0rX1I7fRCdwovOd/TAy8E2j5jotkYtu+6egkJKnMY4lulLnCJ8hv1WJBbkB
	 T5Dkh6qbQ49IgiDaOGmhhuILKEzPy5Bq/RExmWJmWd4czC5fMeFfQbaYypNwq8SNmKzBF
	 giPz9hIHHUy4BZck8RSoIqwPAmBr8kgovNKs+i0twjo0Yz5HvvOJ7kf+QFwKiclpogcP0
	 nDe9bl1UoDr9nyDdeL4nqO9F/4NHaMZxDz9856vyi0pNSlS/YgC6ieJyntepVGxuj00PW
	 SYOC6aVV5Yp7mM5NlKvngCWc0xKBHSKVltFZgnRu/FPnyQIhfoo8VPpCUPHb1aDndbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H4uU1Ktb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C636D606A689;
	Mon,  7 Dec 2026 18:18:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H4uU1Ktb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 278AB1F0093B;
	Mon,  7 Dec 2026 18:18:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796667533;
	bh=AhpDZnobHcqPfAefyYRI2tUGMzAyjeaaV7NdmQwfeps=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=H4uU1KtbVmERIxvH2WKfXinwZDP8DXIfBYz5o/YYIY7IAma9xPzgwD2Bu8+ZmI9/g
	 u8kzdqtpw6wvUvJBFyOYpumF8tmvWQRtso0LQqGpEURokWbR1eMDGfFwsojNRd8WDl
	 h/Z7UE4Q0oGR2gSxRfE0UKT4Ry2kHIEs4xBMVf1hT7HXhEf8QD9Poi2L1TBm9U84mT
	 Em4xtz2WG7ZQ1X44bR9xDpoa7WtI8zi4D8fGM0tpURnDtDuIR3iUoe4VdtSFCKfwjw
	 rqHC8Hb1lSgPefPs2SitSyyj/4JGOGUp3HEYG2fsMmVvL6nco3JAR83Y2HILZl2ldu
	 c/8SXDHOFPZoQ==
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, 
 Peter Ujfalusi <peter.ujfalusi@linux.intel.com>, 
 Bard Liao <yung-chuan.liao@linux.intel.com>, 
 Daniel Baluta <daniel.baluta@nxp.com>, 
 Kai Vehmanen <kai.vehmanen@linux.intel.com>, 
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, 
 Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Ye Weihua <yeweihua4@huawei.com>
Cc: sound-open-firmware@alsa-project.org, linux-sound@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261130071753.1029557-1-yeweihua4@huawei.com>
References: <20261130071753.1029557-1-yeweihua4@huawei.com>
Subject: Re: [PATCH v3 0/3] ASoC: SOF: ipc4-control: fix bytes control
 restore and replay
Message-Id: <179665327251.222727.11741296424275119262.b4-ty@b4>
Date: Mon, 07 Dec 2026 14:21:12 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1916; i=broonie@kernel.org;
 h=from:subject:message-id; bh=f+i4Q10RQGfQNgheFCGiVkFXVewF9vN4mjC0qkZxe1Q=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLFfnRKdDNzuhoyr3ogqpa1ZorHvRMz9RX2TTzTp7X5y
 UHHLpmYjlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAEzk1URGhvlBXd9eHtpv4fPk
 FveLh92KL/nbgl+8CuZRWfLFnEXmzyVGhtvipUWvL+u/Lw1feqdTIOXJgYvrf715GhcsNqm88Bo
 DEz8A
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Mon, 30 Nov 2026 07:17:50 +0000, Ye Weihua wrote:
> ASoC: SOF: ipc4-control: fix bytes control restore and replay
> 
> sof_ipc4_bytes_ext_put() backed up the last known good bytes control data
> with the current payload size (scontrol->size), which can be smaller than
> the allocation and can grow beyond the backup after a later successful
> update. Restoring that backup therefore read past the end of the
> kmemdup() buffer. The backup also did not cover the ABI header and
> payload for controls loaded without initial data, and scontrol->size was
> not rolled back when copy_from_user() failed.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/3] ASoC: SOF: ipc4-control: Fix out-of-bounds backup restore in bytes ext put
      https://git.kernel.org/broonie/sound/c/b18d4df3d808
[2/3] ASoC: SOF: topology: Free bytes control backup on unload
      https://git.kernel.org/broonie/sound/c/c47d70c3d06b
[3/3] ASoC: SOF: ipc4-control: Rebuild replay message after restoring data
      https://git.kernel.org/broonie/sound/c/c79bad1b89f5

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

