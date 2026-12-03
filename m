Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796328682;
	b=sXcEQjXhUmAqEVBF/J7eAqRuJKQZcWA1G/JfyE27MlNZqg/Xn2s1FlpWSRGK6LUAG3uh
	 6fp0eil7ZCT5EU7MLLUlebwyrbyWGSTSHmVc9ntRBFZt/W9a25bFOD8eLL4QB4duKQkDt
	 0OpOhcDeyozH7DkkdHgUqc7PLQTi0isFo3IcpXucrt46Enj4DosXpjK+AFuKDrDLsUuBi
	 Y7wpTFcwOu64UolS3eO/3AGarYlofDzBDIz1BlDyKMmJ/KrBVdO6TSJNx+p/agl+4cPgF
	 tH437WWKAU9396qHHfWAH5JOLRcCoo/IUf4mBFkBEPPFTq4z36AVDfdqjVUcFi2IA8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796328682;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=GmuhK5VICzMM4cABb7qPe2s40iqzkRk9d9Q/y8UuP8w=;
	b=29kHXdmGeQ76B/aSX+yvJXMFS9Xa+fy0eK2+T0DbVgWqMAjjLK5afLm3sf6F27AhwWgW
	 Yb/KO5GB9lqKNs3c12+u8svOJJ6EHME5QucgPZ7WYBW5DCn7KWzkh4uA5uRxcNeqA1/p9
	 BFbAbayXevcr9YxZeZBWj6d8bvcCuKOEopyC2fIm187X9x6kIHo++YTVIh48flI/OTn5I
	 En/to8lRpXf5Q3EWXS+5R70to1cKMllh10L3pCXu/NYhWWUWzd7Xsw+kx/zacQAIP8Qjl
	 IVyPPDDbwDzVBjThs5ouBAr1NEbXf6JH5+nnk5fnaZ4ypOAZgHcstEhOsDdD3Wvp/hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iyk9Ukrs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDB75606A322;
	Thu,  3 Dec 2026 20:11:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iyk9Ukrs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FDCD1F0092B;
	Thu,  3 Dec 2026 20:11:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796328682;
	bh=GmuhK5VICzMM4cABb7qPe2s40iqzkRk9d9Q/y8UuP8w=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Iyk9Ukrsz3rQjnVeGBEm3mKazaEPhpVpY50ahrKNijVvcGyyg3tCkbZxApHp6WyOe
	 v4tejWqIx/RYDwh5RrrV4ewkIPIJXwYHZ0Bq4Fk7r0aW4MTuB+hkCqi6oWg+q6Liv7
	 XKt5eOlVQtrbXiCHoKBF9YADMrPa/y6FDfSBMlSCkNmprGM7RYFJNpevh9v281QlXU
	 S9rJLBTY4E2HeDTZTmYikWY54rKyofJmkyqkpnSOfCj8BQZTbReKkjJyhsWyVAH4Do
	 Frx/R1WvYd5b0adT41iYmG5Qo/RvzAavoz60N3w2SvPHRUL/4I44rq+qf3jtHaZvGO
	 kwggf++y/3e3A==
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Elkin Cruz <elkin@google.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 llvm@lists.linux.dev, irogers@google.com, stable@vger.kernel.org
In-Reply-To: <20261125222536.1447211-1-elkin@google.com>
References: <20261125222536.1447211-1-elkin@google.com>
Subject: Re: [PATCH] ASoC: zl38060: use bounce-buffered spi_write_then_read
 in bus write
Message-Id: <179631288224.72655.9829586750890031143.b4-ty@b4>
Date: Thu, 03 Dec 2026 15:48:02 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1150; i=broonie@kernel.org;
 h=from:subject:message-id; bh=QmxxpJD6MVdpHyTlahYAGR4x5HMx5UGXMoZGEC1XwPY=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIFzzxhzFyx5HGte/mubmfZhVNj/qQfLtB2/Cyh63GM+
 8LRKQkyHaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZhIuSzD/2L2/5tEdPbeePF4
 j1v5CpaMhFUlOvYdVxu/1D27dZH3TzjD/yAJ/82vZVnbHb7qP37zyyI595adHmu88IUJOo9vZiR
 VsAMA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Wed, 25 Nov 2026 22:25:36 +0000, Elkin Cruz wrote:
> ASoC: zl38060: use bounce-buffered spi_write_then_read in bus write

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: zl38060: use bounce-buffered spi_write_then_read in bus write
      https://git.kernel.org/broonie/sound/c/66bf63d2fbff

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

