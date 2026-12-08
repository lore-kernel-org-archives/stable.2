Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758610;
	b=MrjPEcQ9NNrtto/g4BNak1nA+Siw60kHbxNsVxATdroFHz2f0YHXES9VgZNXM9hBE14G
	 h4QoFFiXB/neRHXzEeBAzAdEzZiSII5FJmGsrLyLnnThOaOvYULrGAnJACFv4sQGLLxD6
	 9PYh9BSFdwSvNQRsKP6dudAG0oEG2tVR32wO16AVkD1HbL5e1Sou+U35sG9W+hIepxd9R
	 An465+ADVAjMELslV2TQNrU1oG8H0YuBp28UCdUcdATIrueZEXc+GbHWcDWZ5pCOUmLrV
	 lMP2gPB1lupFzkUUlIW45OUfWFzWrV9LNMg1gzScfpSaC9I0Th5dQl9TiyWgnYPEmag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758610;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=L+f2N+lvvyLLF5IGUJVcJJH/4B9cwf7P7+KNUm4GJCg=;
	b=AQo73ElWHAo5JzVI0ow5B4PWsRBa77BljSINmLWcl21b6dtVEDWP7NUzAt5taWTbI3Aa
	 ztW2n/hETcePHgtbQ5X8KJvlfUO13Dt4yhtFHCMXyLvRQ+0DvFI5G8WXH+DXu56fRFzeQ
	 nCMEPl/RdJ+zbsfCBuKzoMG0SuwKQAp1pkVNHZuSeiWlxCkqRguJyTOCf5guDWfqd046G
	 T2jMIj+UwhHBtvl9nJeaCf4OgltI0cWaRWJMCTMqYiRIIBKV1EC/dx3iN2UeeCMR9nnNX
	 8QVJBfcgy02kHNbHtDRu4ZemcH5ncnauKWaqjvUFtzY1MoAdJjynhxiVwJH9YpjtklQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=It4aFY0v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CBCA606A31D;
	Tue,  8 Dec 2026 19:36:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=It4aFY0v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 224B41F00A10;
	Tue,  8 Dec 2026 19:36:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796758609;
	bh=L+f2N+lvvyLLF5IGUJVcJJH/4B9cwf7P7+KNUm4GJCg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=It4aFY0vQPEEpfoLM2dId/hsvtjjoQFGRBKqs933tYME4L58sPtwTLSx9M72Bmp+T
	 kLV51kHKESG65UBzSdFZUOJwldA7i51c5g27+bhzSEudOAZfMlmunDMAbNr37O1aWB
	 Kis7Gz6ZJkfB+qaA+IDQHh2OsqEH05Xb4comCxjmzfVHsAsSr28r4ZyzzdoEBv/+tx
	 NPTNy9JeXpr6mda4HwV2cFxTAF8YjKQ2dLt+ZGIEW4tl94yj1bem6ONXYD7eoCrZM9
	 i4rMaGMj4PbgIXW7VDDDXTNX1n8x8CeaULDymg31bJhB7DHIzWyMJMCAFxOi3atC8n
	 7Vg28yTPXxJ7w==
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, 
 Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <B7A4643B-E9A1-492A-90BB-8C731F6CB9B1@stu.pku.edu.cn>
References: <B7A4643B-E9A1-492A-90BB-8C731F6CB9B1@stu.pku.edu.cn>
Subject: Re: [PATCH] regulator: rpi-panel-attiny: set regmap before
 registering regulator
Message-Id: <179674810630.6344.8996736034353633929.b4-ty@b4>
Date: Tue, 08 Dec 2026 16:41:46 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1160; i=broonie@kernel.org;
 h=from:subject:message-id; bh=yW2ZSgLEm78oSPV3IXS8z3+CqhDNBJuQW/KYm/Bgj0I=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIlYvwrVqlm6BT87OpIKl6UeFva5NuXmaK2885MP/to5
 kInK6ejHaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZjIlM0M/137lGzmGzuk/F+k
 6Z0qK3uz75tD7s3UNxPOLfnmfv/2fFtGhq4PPc3zbOYHXki4PL/QP6FSV+9xdszjpEOLtFW/val
 o5QUA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Tue, 08 Dec 2026 02:48:18 +0800, Yuanfu Xie wrote:
> regulator: rpi-panel-attiny: set regmap before registering regulator

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/regulator.git for-7.5

Thanks!

[1/1] regulator: rpi-panel-attiny: set regmap before registering regulator
      https://git.kernel.org/broonie/regulator/c/589234706544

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

