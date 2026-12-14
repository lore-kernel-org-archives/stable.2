Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343764;
	b=cTN3qPOCPn2EjlP4UQCP4qbVJaqaoVXiwflkzTqhM+R6B3/NNUjSSWiEcOdu0q2V45tw
	 JeJDHBX1ZERnJYlamH+IQ3LdSmYAyhPWRxN9sGAT7mjrZStrqTDEeUS2PmeYGtIbmYmH7
	 RtrieRgE06K6Djehr+TwOXwpq6Sm639Vh4EZUbmyk8gaEOcKmwxVYw5irRgiKHWaRkugM
	 8lrneUJuZF2HjixLVt0JPwo6+S49F7eKjaG2SfXXvKos1IAVGioF665pc9dCxcl40HNyW
	 BjKyyHOHH35I5IqAJx5zwnX+0jYgeorSiSLivninexNCOmzAOOfQ0pTcp9Y5yJ86tFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343764;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=5xzXRm0wowjEbcojW+0jXY8IBQM5OF3CG8OtkBoNgcM=;
	b=dUXBsvR5jpufk/m6irKzUXIviZQlw3CfzlkN5KrhiWPGT7bvfLpJpy+wblFimaQ5egUe
	 iSZ6jOyMmrja7z0EXL3oMNYOBQEBg3LEMUt31cZLJwBZl/qS7sxKRnLLDsiuwufw06f24
	 W4LZQ9IJQM5TEYDBOG2WTdPBGDMSz3iuN7fcS7eM4Y+3jTDSfIjkDGyOg4AevNzSnOBC+
	 KmyiUHojSIZqUe0PcZnma4cylR0PqnHi7LQ46/hMGIJjK8NM7psJ20ZAjdu0oHHhjdbe2
	 pLplMCN6qRGkvihdUCxim9yZvayE0TQI5iBd+NlnvenswFyJZ6JjXjSfT47aZVyqczQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X9nqx1Tu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CADF2606A31D;
	Tue, 15 Dec 2026 14:09:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X9nqx1Tu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E714A1F00936;
	Tue, 15 Dec 2026 14:09:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797343764;
	bh=5xzXRm0wowjEbcojW+0jXY8IBQM5OF3CG8OtkBoNgcM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=X9nqx1Tuk1GRCqkalsUg33z7HPfBybmFhaZwvJ/B4a0dj++RbVxH5WgTpyRZDXjV1
	 mj3jtic2vHL+aPNfeigqMsJz1Sxx1uJQg7DnDTyX7snUgYRLdYVnpVWqJzE1EORlSI
	 l5qoyuPkGbTTBMobOY3XcGISZnboAnXqAESakS05FOW+otAVzhfanVoV6xR5dotHg1
	 rd/OruCtG6i9DQ+z83dEBDaYjgCSDBbBT6ZEb/wNHfPo/SUMpggSjzLk6Gw+q5VMx9
	 seganoXqf1rW3ZfHqem7TqgqUzZdAccKBAtwh1jIybCK0oWDzISh3vujOO1cCwOdv0
	 bS925E0yC7Fsw==
From: Mark Brown <broonie@kernel.org>
To: srini@kernel.org, Jiekai He <i@seaslug.moe>
Cc: lgirdwood@gmail.com, perex@perex.cz, tiwai@suse.com, 
 linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <010601a2511aeb17-0f405f3a-7ff9-4b3d-afe5-b398aee9feb1-000000@ap-northeast-1.amazonses.com>
References: <010601a2511aeb17-0f405f3a-7ff9-4b3d-afe5-b398aee9feb1-000000@ap-northeast-1.amazonses.com>
Subject: Re: [PATCH 1/2] ASoC: qcom: q6afe: widen cdc_dma_cfg.sample_rate
 to u32
Message-Id: <179727510353.34690.3651233266123174139.b4-ty@b4>
Date: Mon, 14 Dec 2026 19:05:03 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1251; i=broonie@kernel.org;
 h=from:subject:message-id; bh=GL26OI5pZGCcA2nvDT1XEMgzE+ardCS1eQoOlzvVEuQ=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIVvQRYpmybbb3rzMn54r91rR+eON/3fdcBCbPc02sFf
 Fu+zcj16ShlYRDjYpAVU2SJy+J+WV/yeg3fwYVtMHNYmUCGMHBxCsBE3A4z/A/auTSA9fiJHMfM
 S+26K1vFnpgK5gmHKFW48KRsvyrs0QNU8SFnQvzH6wt5Ph1j4Cy9+KKy4WD0VNvUKqMn6ouleX5
 xAQA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Mon, 07 Dec 2026 15:24:08 +0000, Jiekai He wrote:
> ASoC: qcom: q6afe: widen cdc_dma_cfg.sample_rate to u32

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/2] ASoC: qcom: q6afe: widen cdc_dma_cfg.sample_rate to u32
      https://git.kernel.org/broonie/sound/c/54643d20a9c3
[2/2] ASoC: qcom: q6adm: mark endpoint_id_2 unused in device open
      https://git.kernel.org/broonie/sound/c/f2f2231ce41d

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

