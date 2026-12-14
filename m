Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343776;
	b=O69MoXhf4omiMXCk7fK8aKQqKxPLjQ5z30fpovgCyvWgKmZepi7hRxfbUcnNDEFq5zrp
	 MH8tX8C6QQUXxZLZ9M5U/1Zighj8rHElD0AlqqCf512ISkfPud8mlwCbXTdjmv4G/XPgk
	 J+m4Qsx0TRpwTOkpM4O6eRO/5A9hf5oyPdInAt0WNtsUt9zn5q6dZAD4g70vyO/LtHhK1
	 b3eYhqmg2NCW9+HiC98Ej6ZSI1JRRi+eF+UIS1oC2A5dWWHjlgQhQc6oBzflC3AW8jlqc
	 BgoS9kaoy2tfEan/9Aj0AlWD1ZGs7WH4ltww8iTXN8mXUC4dDQiBUq8B9eSuWdwHRiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343776;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Lw5PRCRdL9CFGO5OaxmgGuZXk4QeuSL583wW/fKOZpQ=;
	b=J0CoW45vDBWI9WKX+DB/DotXrx5rHp5oWJoZT34PTKOZYzdYm1R5wqKtQXTbsivyqqQu
	 T5Y114dYgE9ea6tLV4X1MsO8fdNzBSeGq+8EfQChlu1L7lhmEBz2OLRBH3c/PGIzKE5cH
	 vZmr+h7EL5TmhesY8dKw/p6qo6E27gFa9PXCG5BXAA07NiihBgOZh55eDXMd4DYGL53nL
	 4SJgGMkVBMRNw47Q7wRcfBMkSehr3aa9wzz8gxejplkAqwaZsFYxpQunmKyWF33Z5tDFC
	 4oMA4k6Qai3KauEn8k/+3x2Ddd8gvbzKuq4Fdg3rfoEczbwfsHlxQxXyZh5G2x6uF5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HnX1p+Pa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61614606A31D;
	Tue, 15 Dec 2026 14:09:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HnX1p+Pa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C73E91F01565;
	Tue, 15 Dec 2026 14:09:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797343776;
	bh=Lw5PRCRdL9CFGO5OaxmgGuZXk4QeuSL583wW/fKOZpQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=HnX1p+PajMEl26Yk2YQjdT60WYUaKapbhaMCe3ReCS+qgSI3NK92mlQXG8Wyx/C4N
	 gjRkNPYEOBlFoiDFYwK3d1SYVwPTvME7GzAYcSo0IV9LJu4jWKiF6PvTtQonAGtG4T
	 IwSQfUVGzsis9ipInFUQiCat/tqvZke3fb4a6jyxxZqRo0zHpjqzpjtC81z0yCCjH4
	 ZsOwt8WV/yPFcn6U3qI8oTxo9XVxaXL+Vz2bo3pO4vF/SCsOxVZW242X2hIeC2SM7I
	 2BvdAtsya/KcfBmbpiZsWRP+Us5stFg0hNqvaL24rz90wdnTMu83LCSRUQXfIfwT9Z
	 nfNWeyWZpMhEA==
From: Mark Brown <broonie@kernel.org>
To: Shenghao Ding <shenghao-ding@ti.com>, Kevin Lu <kevin-lu@ti.com>, 
 Baojun Xu <baojun.xu@ti.com>, Sen Wang <sen@ti.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Ian Rogers <irogers@google.com>
Cc: Annaliese McDermond <nh6z@nh6z.net>, llvm@lists.linux.dev, 
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261214181211.524793-1-irogers@google.com>
References: <20261214181211.524793-1-irogers@google.com>
Subject: Re: [PATCH] ASoC: tlv320aic32x4: Avoid storing stack pointers in
 static clock descriptor table
Message-Id: <179727884153.34690.3045918608416227185.b4-ty@b4>
Date: Mon, 14 Dec 2026 20:07:21 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1180; i=broonie@kernel.org;
 h=from:subject:message-id; bh=WXTrVVu8U4eM5ncetnxseA6is/9w21XqK2G9rW2cBYY=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIVvWSkbeR+vFLb2B0vXewn2sTyqH5F9y9DK8lLR/72L
 in+cCWmo5SFQYyLQVZMkSUui/tlfcnrNXwHF7bBzGFlAhnCwMUpABOpWMLI8N3mwuXccmcf7wam
 I2EJoqkZqo9Uyjacap5/LWFG4venxUAVKYeE7d/xnvkuU8Ul39K1xftabdJXxqRj8QdupZ2Yk8A
 LAA==
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Mon, 14 Dec 2026 10:12:11 -0800, Ian Rogers wrote:
> ASoC: tlv320aic32x4: Avoid storing stack pointers in static clock descriptor table

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: tlv320aic32x4: Avoid storing stack pointers in static clock descriptor table
      https://git.kernel.org/broonie/sound/c/a1035c895f6c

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

