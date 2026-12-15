Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417307;
	b=Qiz1iyyWldGHHG6LJco8LzAqD9vHR/BKwbLI3pzJPpLMGJnKmpN4hbb5apGL5szqJa4p
	 UWyaNux3v5iJXF7UPMg7i4iWtZwikim+VVQga7WE75ueBl2FFqc6XGDTAGjvSIAlwI+Ck
	 6sPuh4nPwgYAbjB1rF+m3PTNoPoWFjgOpn/58de3EyBlcvyZeqYoav/bboTzLXG7jNlTK
	 g2KYp2NAWc7H9igH+SeF42qw3lzGihoUin8hCFtSr8iGndMm/aWpUB6ut1alPBhkj/F0g
	 R9zEUCgbYCz/Zvb4FJvsrNVG2uKaVv31naySqjWWkc2cQVpj5EgUCfXGDa4DA93Masw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417307;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ynxB6U2WvQzdva8/0OZ0Hf8BUt2MRmG7RrohaebVj5U=;
	b=iApPfXyWslBx0ZZaroMkfsxGFjVuBZUewUuHg+SNQejJzSObTrTG+3McPYqRc+9e/CPy
	 8BKjVmm6/PM/fdP9BkQqO1bmbHGS3jw6seNfV545vkwvhKobpVrVsqIPg6rcWUn+iE7OT
	 jFhhfVfVgoZQKR8YsSl+dp9txftafug5T6/vSvc/pT4A3jW3fSqsu4w2ogR0vhVUTT75n
	 BWRwGEvxAkZ9JnBEVd26VsXI3bmsoXHVoLHIMJxr3hLXsVoCaHD5+NwOSWcdFlRCrqE22
	 nqZYOka3St1g7Xi9fBZ5DvoX9CfpqEoDtge//pR5e8InJbx66MnLdGOI01xQogcoYlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hjozAQCt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1449B606A31F;
	Wed, 16 Dec 2026 10:35:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hjozAQCt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8CC01F00936;
	Wed, 16 Dec 2026 10:35:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797417306;
	bh=ynxB6U2WvQzdva8/0OZ0Hf8BUt2MRmG7RrohaebVj5U=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=hjozAQCtrSiI/aL0FiEXq42VPLRfyrA0tXPP2+JYkWLlsaq44X9Ai4NqCqBIpb72Y
	 Xxxvr1SFHHBrjeEAlrWTca7ihGdBZ481/lNj4T3GbR5IY5RGLEQ+NGbna82P22c6HA
	 1r35MPackvmVyjJQWqVn4eMNT9qrwa2J7Vid1VPmCwf6AbIs3DN3lCztjnvxYbuWJd
	 rruyW3lgTkthPUkn/DxkSaegzAaDJ8zdQ6gwwE1U3UiympSMXG+duadwzpPa3+UtDQ
	 y/kNpI12Hep1vNoRhwpAmHQ5oyWCC4owFiWHo7qvAz3NMhzdFQ1EfdQlI+kifcjXSy
	 eEsSZ+GY12ezQ==
From: Mark Brown <broonie@kernel.org>
To: Vincenzo Frascino <vincenzo.frascino@arm.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Michal Simek <michal.simek@amd.com>, 
 linux-sound@vger.kernel.org, Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261212034247.2877183-1-yuanfuxie@stu.pku.edu.cn>
References: <20261212034247.2877183-1-yuanfuxie@stu.pku.edu.cn>
Subject: Re: [PATCH] ASoC: xilinx: xlnx_spdif: init wait queue before the
 IRQ
Message-Id: <179735088005.5619.11266010481790353009.b4-ty@b4>
Date: Tue, 15 Dec 2026 16:08:00 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1128; i=broonie@kernel.org;
 h=from:subject:message-id; bh=KVZutgb2qxgxCUx+WDuYjwfsU83NZ5ZueBW9X/A6pOc=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKVMsOfHPaWczL0VCtqWC63rubOf7ui1jMctpvuPT6Uz
 qetOmNPRykLgxgXg6yYIktcFvfL+pLXa/gOLmyDmcPKBDKEgYtTACayKJCRYRqXn5X3D+XTCaJL
 /8icvRdbo8+62Oxf3q/WTY4+b2aYTWD4p6L53yBHXPyr0Q45U1bu27U3i3z/c7t/u88UdlD2C4s
 ODwA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sat, 12 Dec 2026 11:42:45 +0800, Yuanfu Xie wrote:
> ASoC: xilinx: xlnx_spdif: init wait queue before the IRQ

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: xilinx: xlnx_spdif: init wait queue before the IRQ
      https://git.kernel.org/broonie/sound/c/c0381d599a84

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

