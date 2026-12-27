Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798499150;
	b=x83TyZ3eqiSu11thHfSNHgi+I8Q2zcuPvCzH4rV8mNu4FLEsPNt1yORzvQUiVhTUbq9x
	 UZoWLZ1fLn7DT3VYG59lcxpsZ6UgRWIGhNvmg40p+KNRXsTCSFwiEt3NuIehgJBStAMo6
	 ThJTU7G59EO4tEFLzea97LyimxNNcWr14QctX8xOFiHjf2B1q58NFolg4o17FadNlwjFY
	 Un6V332Ae46xSlw/aUEL5pbBBtQeNPTViWpDequ+YS4G+2jmJY4r1rP4bFnGp0R/uAvk2
	 8HV/npo5xCv9HzrKHFyZianfNh5+KyZ0uUV3/7bkICwdGDe9sqRNS1Y7MPD9J/x/alQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798499150;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=s5c/AQboVv0MXdTi3kbxFkrJ4GR7/oj2s777CZtBFlg=;
	b=LotK05wPwZ4GQOuuhfWul8TtM21ZgnhyhTvoGtMi0M0wukJmUR0kx8v1LIgySdrjdjz8
	 tCrhj0Kvy08Qg9Fy8wHvajyGKB6CoXbq5rc6ocM1biCiLaauVdyAVfvjd/3tcMF1H7hlv
	 YCh2ymoQ5BNFDEHfg1UDUAdVxK/rIIkXdM9PSXzzaDqNS2xUfAGHGem4At3uiF4b1Oejt
	 y4gnLtmpbFmqtWZClVdePIckqq2hmIfAmFaxzp+hOUmmMQ2W06Y1QY806qGuN0V097o68
	 sJuD1MtMb+/+Ws4JoDJjkvUeR8ePVfVwjTC8aHU92WYqMSpTgMEoZAtyKC2uNp3FuMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oJgdYgud;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AF2D606A31F;
	Mon, 28 Dec 2026 23:05:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oJgdYgud
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16C681F000DD;
	Mon, 28 Dec 2026 23:05:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798499150;
	bh=s5c/AQboVv0MXdTi3kbxFkrJ4GR7/oj2s777CZtBFlg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=oJgdYgudc0S+jwUicHu3Gx5H4lPCOEpBSMpd9k2FaWiM6P6aatbqt8LyDFUOXhi/+
	 0MevYXvHv8Ye6JpCGZlvqz3qRK2NsuM5hl8AoXJ+7zWbGhWCGXj0IYMXnFRI7An29R
	 K6ro7To3ZxmBEPNZ1EuQmQaCAn/QCwG97eOOsu1wWALZ3DPPP75d6l2uGBVXzCgToz
	 fOqr7K6hBbKfbuFwuzke1YK1j2btnAYKUDsyzzIGKCGfVTA8k90lza3n4oUNHUeG+5
	 HbSiqts+3ayKPPxR6TVjNdyV+O+gnDynAWoesoJcDwkIZ4cXwlU3GU5fr5Np5FHtLI
	 qDiRH9ctTOJqg==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 5B8E943636D3;
	Mon, 28 Dec 2026 23:05:48 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Rich Drewes <drewes@interstice.com>
Cc: lgirdwood@gmail.com, Vijendar.Mukunda@amd.com, 
 venkataprasad.potturu@amd.com, perex@perex.cz, tiwai@suse.com, 
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261226211214.35257-1-drewes@interstice.com>
References: <20261226211214.35257-1-drewes@interstice.com>
Subject: Re: [PATCH] ASoC: amd: yc: Add DMI quirk for Acer Swift SFE16-42
Message-Id: <179833488957.962067.15959467184646159765.b4-ty@b4>
Date: Sun, 27 Dec 2026 01:28:09 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1121; i=broonie@kernel.org;
 h=from:subject:message-id; bh=9uzIYVdVC4+ubI2bLb1lEBSwsD0ZkwKVXLR8uYC+AsI=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKNXvvkh61ke2o9q6zy1sLF7xeURr69KrY6Y8qNdarTW
 WR/XatV6yhlYRDjYpAVU2SJy+J+WV/yeg3fwYVtMHNYmUCGMHBxCsBElBsY/qeY1Rxa7+LC6nyY
 VWq17qTygNhqTa7asL5nLetuuxhP+MPIMFsuuFC0/Ws1n+CmR+dkz1v4veONPlBmHj3Bp1DgilA
 YEwA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sat, 26 Dec 2026 13:12:14 -0800, Rich Drewes wrote:
> ASoC: amd: yc: Add DMI quirk for Acer Swift SFE16-42

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: amd: yc: Add DMI quirk for Acer Swift SFE16-42
      https://git.kernel.org/broonie/sound/c/06005d80fd29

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

