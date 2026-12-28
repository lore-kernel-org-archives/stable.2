Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798499141;
	b=BrK+9TgtpvgzyopTGggurj5fiWh9nFbFpJ7RAXEQkW0MNaeTsGDmpyJBiTDiXSK394xR
	 rGwmLCkcWiqrmbqoyOGCDNa8qz6rReXdBelpo69FvE0nmHlS8mcEl8pX+0WXlVmC0lyvQ
	 cph2pYaP/048usjRqQQto6oVmJs5OiF7xC/OjcUeLMEkkvBJhbEVVYjRmYAn6NnjNDnul
	 YxjxdXENk1HHNbSHIv2sNz87/UHe01Ox1zWBPkSqdl6zm1WccrmNPWdIX+XQoCc+J0rl8
	 UXeSzRASQpcjpwnOH0JDbxA9DrwMwgBuUuK/XaZyaoBeUGd/rR7eQ3vjzOsLwRsAoFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798499141;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=NGg3X6xaFh7fyy5aeU3tUrVXPfLazuz/DcZql/D8O1w=;
	b=GnGdKNyLpGtYo5C57eXf1ZUJC+HJ9MemahcdHmSKU8LLG31WE4uz8WluOnUG9hyC09Yc
	 hTgUr57RIBaFg8zx2FyiZ4bWz5XLNAjYuR9lpVE1XsRpPCRD6l3xdgP1y3i43vnCuxDta
	 zJBMpEunllbWZUFREUSQ0RvF22UYOmIataj/7izv4rxfEAl8788Ee1QG8xhOfHz0BOtif
	 xYoq7AzWd1RleKoVuCRuYnJ4CxYMpgAz8TDrR328FM2Qp5oSJ0AUspv9KGfZZo3onUMtT
	 Kayzee5sGeRB4/fG9dMgz9JIPWJujbfMfWCAZyEX/fsRw7+TUtZfkWO9KMbWQ2Wu5Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d6MUZqRW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58795606A31F;
	Mon, 28 Dec 2026 23:05:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d6MUZqRW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C11511F000D9;
	Mon, 28 Dec 2026 23:05:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798499140;
	bh=NGg3X6xaFh7fyy5aeU3tUrVXPfLazuz/DcZql/D8O1w=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=d6MUZqRWQJnD3JNrZcIF8WDnosClE5d8i4HuKY/jjI6em9w6skJGsvtDnfvGIWH6G
	 GncojDBcqeXKfsVkxCfSHVBio1CmU+r/ikrfB/Co0sDD2XSCtLzc684Pld6FKvabOp
	 ycK/fmAGKZi+RY4HLUDpiy02hmwl2i2ecRECjaMfrjXlqI52eVrpfkKhB9bIqlJVW+
	 reSQFecfM3Z2CI3YFN/4RgJ6t9VbVSdhwme1fz3L4jABRzRpj9PTEsj6c9IaFkAEYe
	 hJflVHJkG5l4ekHpY0Zlk6d3rrjDostj525LWACvXICz9rRAMExhBu6hQ1zebV/0db
	 nEbuZtsSrX5EQ==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id C66EA4363638;
	Mon, 28 Dec 2026 23:05:38 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, David Heidelberg <david@ixit.cz>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 phone-devel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261213-wcd-mbhc-no-jack-v1-0-40a3cda068d0@ixit.cz>
References: <20261213-wcd-mbhc-no-jack-v1-0-40a3cda068d0@ixit.cz>
Subject: Re: [PATCH 0/4] ASoC: qcom: Fix WCD MBHC false jack detection on
 jackless boards
Message-Id: <179847157341.962067.17481398587595936338.b4-ty@b4>
Date: Mon, 28 Dec 2026 15:26:13 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1971; i=broonie@kernel.org;
 h=from:subject:message-id; bh=42HAeGgcGfDAJJCzX7aLfxTfnTGU1C2DofxfvDDaMEg=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKNXjvFVv7y6fHZ+Wnv85Z7FzfPbHiuumOSxYHFcv+/T
 JL/NdmQs6OUhUGMi0FWTJElLov7ZX3J6zV8Bxe2wcxhZQIZwsDFKQATmbWL4b/z1ze739cIXv0+
 a+Ph+2es2dp+lkv9SAv8ZKe1gpP5/htvhv+1/J9OHq/g6Fu4ZSFfdOCFrJ2p3QfTRS6s9hKUZ8k
 QOMANAA==
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sun, 13 Dec 2026 19:38:11 +0100, David Heidelberg wrote:
> ASoC: qcom: Fix WCD MBHC false jack detection on jackless boards
> 
> On Qualcomm SDM845 boards without a 3.5mm headset jack that still use
> WCD934x for DMIC capture (such as Google Pixel 3 using only
> SLIMBUS_0_TX), sdm845_dai_init() unconditionally creates a "Headset Jack"
> and attaches it on capture-only SLIMBUS TX links. This starts WCD934x
> MBHC on unconnected headset detection pins, triggering impedance ramp
> errors, false MONO plug detection, and spurious button press interrupts.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/4] ASoC: codecs: wcd-mbhc-v2: Fix default button threshold unit
      https://git.kernel.org/broonie/sound/c/0349b9a26b7d
[2/4] ASoC: qcom: sdm845: Extract sdm845_jack_init() helper
      https://git.kernel.org/broonie/sound/c/d7e940e9b248
[3/4] ASoC: qcom: sdm845: Extract sdm845_slim_port_setup() helper
      https://git.kernel.org/broonie/sound/c/aa54e372bf38
[4/4] ASoC: qcom: sdm845: Only attach headset jack on RX DAI links
      https://git.kernel.org/broonie/sound/c/16875e99550c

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

