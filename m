Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797362728;
	b=vXZuWej8wkmPvtvEFCQ5Ge0vPPNkEnxhhsxzzSiHcEczjY4du58fKU9dEAdUyA5lWL1J
	 57uhxWva3XOWEBL9Sf/JKI9+7Z7jwLlE7ots0YSMTpIhVZ1xvqi+XJ/3GW8QeBAiyLgE+
	 akuRB4u46VPHaMjqjRtgf+/oOiT9EFh/ZPMEiFfdkwVxXJ/2JlxTLfs/z5VXk7qwgJjCe
	 PGCH8vGhtGOueU6N/Ez75LTZWYEEs8I4GG6L6DZU3KXRnctH/ljfVuAteP+qHffR5VGdI
	 eLnBwhVc3p0D2XU2ng4zLaCMc0jKM+bwmUMuez6YVIsjk5SfY97mfzeDGFDYgwQZH2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362728;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Ne/8zhKb2N95/DaQPacuAutEm+26PUlbfEsinZGfGTo=;
	b=d1JeEVc/+6TsjotkmZgR1w4Cfasd+M6ZJoUrIiWw2WB7stR0V4Yr4+Bz9HVAmdaRgl7z
	 2EiVW0ootyNN1YIX1J7A3sd2QBuCwX1fBdbwlnA1SVIrX50W5tWpPLvsZ8VQjxmOEL1i0
	 qb3OE9k6JRhsNtZNbYVKvsTQ5kfR0EC8zLH+i5kywYsMQsjdYl32FlRqmiZ1MwwABr/X0
	 c05RVKsUGST8IDONdQFvEogXHbrTH34TZGXo5fDlCXaPnuDYCHqzKwWtAF84B58Cixo+T
	 MfcKs3lAAjz7CnemmOVMSOuH4lqPkbEW/kGw9AEvl86Q6xVR0CyyLvdjtTS1ZOipZMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HYGNO1Ez;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FFCD606A32D;
	Tue, 15 Dec 2026 19:25:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HYGNO1Ez
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70A251F00936;
	Tue, 15 Dec 2026 19:25:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797362728;
	bh=Ne/8zhKb2N95/DaQPacuAutEm+26PUlbfEsinZGfGTo=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=HYGNO1EzUxWQ6Mni/JRfA25eCWbQaPzxc45opAEP3IoFdOYgOoieC8mLQDZMkGiGf
	 XKvp1DqVF0htlDClbrgcD6UDhY2KmKpuf1uNkI4pqITVNmVt5/1OS7unJYL6HuNLHp
	 Bl9rI1RT64FIgCWipxWRxnwd4O15j2KnyKJ0yeDj46S3TRNGVQ7KGUiGNQYph3c3N1
	 ESxBVawB3vY8ZICGVuBJT+Y6SOmLikaR9OJrUhL7vbaLIt09xeCMJCfmws4LXLvVb2
	 bSFZz/G6yyiBsRHMOcjFoyn6B3AzK1V0Fi9BzOHp2TWFFfk8LsxQgjd5opsM+aDrU+
	 q53Xj6nwMteCA==
From: Mark Brown <broonie@kernel.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Ziheng Wei <zihengw03@163.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261214132900.228033-1-zihengw03@163.com>
References: <20261214132900.228033-1-zihengw03@163.com>
Subject: Re: [PATCH] ASoC: codecs: pm4125: use request_threaded_irq() for
 watchdog IRQs
Message-Id: <179733549735.5619.2665132865889196692.b4-ty@b4>
Date: Tue, 15 Dec 2026 11:51:37 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1148; i=broonie@kernel.org;
 h=from:subject:message-id; bh=PeTcXD9XoNEDQM7XZ44xGYkbZyFDa/iZRhKaG/zHlMo=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIVp6i4KZcY5W1NYv9vKsJydaFg18RlluWCbr+rpq4pF
 eJq8DLuKGVhEONikBVTZInL4n5ZX/J6Dd/BhW0wc1iZQIYwcHEKwET65BkZptQYXFAOsmX98tq8
 5NCO7lWzuVr7V/TEha9/bXHY+iJ/HiPDuthDcnXbvyq2Vd7waitlPpM5a1nx8kveor8nSV/OufG
 CAQA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Mon, 14 Dec 2026 21:29:00 +0800, Ziheng Wei wrote:
> ASoC: codecs: pm4125: use request_threaded_irq() for watchdog IRQs

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: codecs: pm4125: use request_threaded_irq() for watchdog IRQs
      https://git.kernel.org/broonie/sound/c/243a6b62524d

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

