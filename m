Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667545;
	b=d6Lhe7UmcZ29AQhl3+/cPNLaFIb9Y0y2aa530ZqsfgdDrWydzOJcbsUsonn9O5HVcaF5
	 jEGbiQ8JIktf4/wiRbWjZnuKkvihv3dwXo/pxR6PC5xouzVrqSS2Y/CiUAY0A7UdvrqU5
	 Cd+Lkm4Q7mUgm88KPPx1N/TpAbJ1LWdve0nuCe5PsISo5EqdEdhDwJpLL2peJLawLe1Hx
	 UEstDaOw62jjuAE+HoMwFRac2JKz5WqNQhbcpF7p3oXdLYWAtL8INisRw3YG64yWfagHb
	 87HU0p+Ad0RuWonPUHd/QupDEI8JfyXzS7R/e0DYPCc161Qb5eMIbofQaf0YnyzaaYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667545;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=HFeUNXqY9e0qZFws3EmaSFUPXepeRaG6go8xhDYaLXA=;
	b=WO6EnnOmfHQTA1FW/4NJyUGaFeDFwEe2cYpgcE4CwmvRo2nmVpAz1p9CtOmfO0AVbSJ0
	 OkrWlfm3PMVSdzyWSvTFZQlJ0hozG/f6Ft/H3wKpxV+wok5elpLfw+qmD5sNyPiMeEC5H
	 +ow6cgCcYCenjsrlrildqPSXtM49/Wv/BpRj1y0CunqqYi8KPgi9hqkC3auCUn3Ulam11
	 U/sFGzWq8lUgfPk+JpZTgPBrFF9A39LDpJ8yp1XIz/lyx3iWBNMzyBjcuY22vvJKjS17H
	 J3N+CN/McyWQc3kT4scwA3Ozi/joVqTqR3bEcIikSSMYrA0EH42tTJYiwdnE+3r1Vrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iS0Q2W2M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0076606A68D;
	Mon,  7 Dec 2026 18:19:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iS0Q2W2M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA4881F00A06;
	Mon,  7 Dec 2026 18:19:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796667545;
	bh=HFeUNXqY9e0qZFws3EmaSFUPXepeRaG6go8xhDYaLXA=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=iS0Q2W2MBqlQli1QBd543G5nytjQPwxAvpUJ+4L/XsH1tGZQ17zDDdFmxrv6TkrEs
	 ST1POxZtwqoXNFSYpLPiV/LYoqo+dnBT8kIToBdudqOyOY3dw5B2/1uw9e+JYkTyXw
	 wYpS7ll1OIhOZqA7oMQEBt3r80Op/+FKDmFKDE4mgFE6RhrUbMkJeEisy6E+i6Orzh
	 1MKe3I7RVmx1x2hspYV4yuQR4VoEB+oZXXUjYtBnInmTYNQweLYqYOPBiFnYE5iYuE
	 b6yiWoYv4oIdo+sa5I3EpMGNF5QWoKbTscRv+lHlpZTPwE9jAD4F3a6xSk+LNBo2qo
	 8yPDirgLEH8nw==
From: Mark Brown <broonie@kernel.org>
To: Yuwei Chen <2522445001@qq.com>
Cc: Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Padmavathi Venna <padma.v@samsung.com>, 
 linux-sound@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <tencent_D3981478EA93B70D92D9B37ACACD5DB75108@qq.com>
References: <tencent_D3981478EA93B70D92D9B37ACACD5DB75108@qq.com>
Subject: Re: [PATCH] ASoC: samsung: smdk_wm8994: fix device node leak in
 probe
Message-Id: <179665191772.222727.11878503740160860831.b4-ty@b4>
Date: Mon, 07 Dec 2026 13:58:37 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1130; i=broonie@kernel.org;
 h=from:subject:message-id; bh=DwBm54NNhkdAhtHvLHB8GIXrGtppPDU/bA+8DLdRPvk=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLFfkxza9Tu6bviJ71A7mrfwZqpa3Z8NO/NF8iSlN03J
 c5Zo+xhRykLgxgXg6yYIktcFvfL+pLXa/gOLmyDmcPKBDKEgYtTACZircXw37G/X3p3L8Pf7dML
 X9xJWXavPF3RmHv/Gp12S6me/eHvvzAy/O9dt95/h9hh0Y+sG2p81ka6mbqEicV1BaVf9lx5Xyu
 OHQA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Tue, 01 Dec 2026 01:12:09 +0800, Yuwei Chen wrote:
> ASoC: samsung: smdk_wm8994: fix device node leak in probe

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: samsung: smdk_wm8994: fix device node leak in probe
      https://git.kernel.org/broonie/sound/c/a4c1d1dab182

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

