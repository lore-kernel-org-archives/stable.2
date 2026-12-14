Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336725;
	b=raWMUBuBFQbtmieELSU+/mFDukGpTRLjJ/qOarFRs47WJIGs061aiWmRpvTbPIyUeuei
	 Qd8fE8hkLNriq1s20T+4SAjKyRBSd1R2npeSiVujlXB3FdwsBGsLuf4neHkNEc4y1xUU6
	 wS3H38Qyojmwy1ederNU8bsQtnAyjWbXC4/XsxRZNrMnlz4WszQW8SOelTykgu8/mlyAX
	 ejN1FQrTKHinGhV//fPk80dDb4yzOjmz03Iev8dc4U7Fx3VFKi2n4CUxief0yvv8kq1+P
	 tECJTrtsfhNDMehQ/J3450re4V3lJZd2yI+q+Czc7h9AT8rOrQOPA0jGkHcVndwvjiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336725;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ZHtV7a1LWR8LTQ6+Zeq7HcDOvijlzahvu/vfmLxOdEc=;
	b=37PWj0q611Qx0kiODnBzCVaBp+AhloeBpOnJolwiVzkGP6FJc3bFyHQRLhDRCKmxnrao
	 DA+IBphp+l4kJrP2ztb+xHtdz/1BOHwYdxwxYopSkogIO5Trdv1p4KwXZ4zPpZn3i1gRd
	 O7Rj3yZJg9ieifo2qORBhrBTjjq4YNRSqYA0abFR7UZ3XdoC7NcfQWirWao2QmhqdbWPC
	 28C7swq+THuRdtdo2/QCiuA2zfYtO/u1uaQHPJe8YgmG57z5xJzVqSzAjGAV81wNJDS6j
	 AgaNLmVE85MUp2zEp6Wst42XnNhx0wYDppuhKz5glxBCJACyJ/KW7/oviqdPjdYU8NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TWwCJFQt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11E81606A322;
	Tue, 15 Dec 2026 12:12:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TWwCJFQt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EDBA1F00936;
	Tue, 15 Dec 2026 12:12:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797336724;
	bh=ZHtV7a1LWR8LTQ6+Zeq7HcDOvijlzahvu/vfmLxOdEc=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=TWwCJFQtGSERYz50FmKO37x+R9m/1ghgNlhUsNYm+Z2WR00Fn3OpmNAl6ipBwTeWr
	 rGH1cPvNp/1g3NFacvGqn6cKqupqNMUsZQS14RQb00L5IKU0gFRfLND8qNXACEHf7/
	 Dp82hyCySHyvWWwb5HnSBpogzHjVgAIBhO4UBEcgesKFwF7yT+L41d5QD+fgyv7/cg
	 tyRgU95HOpHDgPpeI2QSP2DjRGFYnQSdva48z3RZKwkQym2coAky5o5n5/Llgx3hI3
	 NT4YTqM9zhEeByNyOMR13cCZX74ZYP7y+BF20u1ITQ/Dpu9hmeZ5a7dyBKsnehZeOl
	 Pziy8BPb5mp3Q==
From: Mark Brown <broonie@kernel.org>
To: Olivier Moysan <olivier.moysan@foss.st.com>, 
 Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, linux-sound@vger.kernel.org, 
 Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261212030004.2796758-1-yuanfuxie@stu.pku.edu.cn>
References: <20261212030004.2796758-1-yuanfuxie@stu.pku.edu.cn>
Subject: Re: [PATCH] ASoC: stm32: i2s: register mclk after the regmap
Message-Id: <179727273646.34690.798272568462876918.b4-ty@b4>
Date: Mon, 14 Dec 2026 18:25:36 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1112; i=broonie@kernel.org;
 h=from:subject:message-id; bh=zzhRTIeKt17h1aHIrXDG7wL9eYamLW0/RVLxBYAG0g0=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIV9SZk/eqXmdylFGj+f5++5WSzWUefOhlsStwtZzz1k
 O780pqVHSUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZjI7T8MPx4/vt2c8SDAve8f
 r/Ozgp7f18q03N0YFD0/RzpmvWS/wPBPddLKnUbSv2fN+PDU6OL5yDO/FVYw8j5tvBR1+dd+oxc
 feQE=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sat, 12 Dec 2026 11:00:03 +0800, Yuanfu Xie wrote:
> ASoC: stm32: i2s: register mclk after the regmap

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: stm32: i2s: register mclk after the regmap
      https://git.kernel.org/broonie/sound/c/5dc5485c0f9f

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

