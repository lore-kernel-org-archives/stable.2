Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796290297;
	b=tx9BOzc/N0MaWV04R3+EQ/K1Ls83Xl5yluHSZuB0UzXsWURdjFqWPvPwskRudZ21eGpt
	 Oz1YrpqGK4yDmQ8GwNwlhDe6j1xV5Xb535+65GkOum2g5nxvWvp3B9+O6HRp+et6d03xB
	 6po0Bd9rviXDuJxB95kHsVMjuOqrVuEWhgt9XsPkBc1pvN/+kVxt/uuYlU2O41/HiEgGR
	 7cXbbj12u5H8qsRtUJ2u5ZfLS/12b1Vqjl+QZXbjBUSHNeMlhhkAOh6Rwi60CUCeDiZ9Q
	 CMsWMXqgs0clBkIkS2INBw0e49T8b69ClvJNh1FrkQ1ozJEN9Pgs6BbLgEX6FE21E8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290297;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=GhB6d05jb9YVje0E36YXWhSHFl1UHanmiykJJSnEzQ0=;
	b=by0BydjW1x1Ru/qQCg2Htf1oqAAZlwZL4aXrEOb9BmSOB+YrSUkov0uBaK9JCexNUfsw
	 E1mOgV8CqD+Jru0oVeFE9MvxjUu7d2zbed6mmV+0FancA8qpubYiLst/7TmPjNJmQmqQN
	 fwvvZcSHDfYOieRGyJ1yUEJChnbx/C927jDzJsUK8+z8Q1Wqc94bF7/d/MvNAKwTzn3Vp
	 mo8qKoXx+MsvVNMiY3G1ZiAi+SfxyYf6pPOMJkmHOqDqZaXiPqDk2Dgmdj+UCgmoKGTNV
	 09IiTjca1uj/NIvxCoFA6DePYiDyYcceKtz2nzfNb2ooolaGaP6Pff7xRoVTFOUNrbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="HeCjHgp/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A149E606A322;
	Thu,  3 Dec 2026 09:31:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HeCjHgp/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 384311F000C1;
	Thu,  3 Dec 2026 09:31:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796290297;
	bh=GhB6d05jb9YVje0E36YXWhSHFl1UHanmiykJJSnEzQ0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=HeCjHgp/jBRjd2zNW9OVY6MLn3jjRAYC44RX5clkX2qpBBLT4kP/8e9x9TFn+I/eV
	 0cY/Nybz2UmTlyPUxQWEBj3clVhrZpXtc1ZQIFD72Czv1a9JeXohRubkTS6HoJZ7b3
	 4qaB1hKHBBtYrAfTCZ8QwY637hDS3zjWvrfn4/6ldtJlpPZsKWeXY6OxRpmPXE6Y8t
	 ufxqmaVWDvfWFQChAddYnLIBGABtjvu3uywGMY7enwdVDkVFuFpHpy5XXz4FSOWG0T
	 H0ble/KPKDsV+iu68rUhZhwPqSCwfH6XEL6s2ujc+5M4LlLdQuorzkofyu5AV5jpuk
	 ak5o11QJuGzpQ==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id B340C35707E2;
	Thu, 03 Dec 2026 09:31:33 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: lgirdwood@gmail.com, raoxu <raoxu@uniontech.com>
Cc: jonas.andreasson@axis.com, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <132236D9B1D977C5+20261109091705.3768527-1-raoxu@uniontech.com>
References: <132236D9B1D977C5+20261109091705.3768527-1-raoxu@uniontech.com>
Subject: Re: [PATCH] regulator: tps6287x: Supply range data during
 registration
Message-Id: <179476461016.140154.10192189944625498820.b4-ty@b4>
Date: Sun, 15 Nov 2026 17:43:30 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1135; i=broonie@kernel.org;
 h=from:subject:message-id; bh=A6tIoS/oKXmp1Uv6WO0PrUEWQahTG8ypMD2ou9hVbvs=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIFzV5L/J3xRapjzU7pHR3KE7bUOnu7iPOrTnW+ITdl2
 q76/rfrOkpZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjCR4xYM/x3s1l9Pynrqcftc
 t69exq+z/npsovfyv2wXlFstp8KSlc/I8Jln75mrbab979Nf5F1cKs860e0Ll/RtBYkzd07cu3j
 yKzsA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Mon, 09 Nov 2026 17:17:05 +0800, raoxu wrote:
> regulator: tps6287x: Supply range data during registration

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/regulator.git for-7.5

Thanks!

[1/1] regulator: tps6287x: Supply range data during registration
      https://git.kernel.org/broonie/regulator/c/0ea68eed40d3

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

