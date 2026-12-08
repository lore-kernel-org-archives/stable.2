Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817094;
	b=BuRrQJBrcgN1MoUtxQ71qs3yzvJydHLNpDENrfB1jeJXjiUGmNLmHrgXGAopvQUeNdTu
	 fn6VtWNHhcUpxURfKf+9RVNBQYc1TtfSwyxAw0q7843m2RJ7sGL8Kk4E4a5vX0dR66pEc
	 Q0fDNAjGsNbzPS9hXeGyhtCXdiLObI+UUNO1soJAr2d9HuA4PLOw+d0T9DwOvaia87YuL
	 EHRszD4ozKh/UfA5Qdf7lJB3KZgavQbd3/3PzevL1Pgzar56897t7h4N/6GgMENFo6YKp
	 RNBjmi2ACtmbMuWT1dIxZrAt3rXoVkhqDirZdTrP0BebhU+Uj+khWXX9g8EExW6o4RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817094;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=/u+QthG/fWHOwPkbzF0YdICcd0ljgA+ZWUuPwW+1bHc=;
	b=r3PcOsbktTJvjS53HqZUhQI/u7sUDCnUDTJy3AnirVl2UEGEPZWPynT+kcoeny0fRSN8
	 Gu0QY3FzYPxMRRwwem5vU+PAca22Et01eF/oyQSQFqbCrfJzmHcBYSACxKIVeBWLEXAo6
	 hn5XB+wSZCMFvEzCzrEbMqBX2aPVSCboXXKc/lJhJuejCXNqFz/PluowLWnfUIdhbstH9
	 rTXYbNrWDSxLi/4SS5FknBCMKr6cvzOwpgbQgpf8dXQnzvLhihjm9Z2khkmor/yBIlGGb
	 hQHnghAHtP+BACeaFRPwwb3wRk2RI1W5s5kW4N9B8b6Noj2ZC7jO99ixLEPevzEc1EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MCgX8wai;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1B92606A31D;
	Wed,  9 Dec 2026 11:51:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MCgX8wai
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8625E1F0092B;
	Wed,  9 Dec 2026 11:51:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796817093;
	bh=/u+QthG/fWHOwPkbzF0YdICcd0ljgA+ZWUuPwW+1bHc=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=MCgX8waiQM2Jkglsy8/wNAToRqSBJIOhy4WSEajaoJePLoRIGAA7+Aj/ntVn+o21I
	 yTg5B8qVucmI9NyWgYEbs+v89NO1/oTSJij4otU29/dShExfbm4IFJAmIK//u22Hmq
	 zgaPdV2ovcW0LiZ7MTvRFZahTjtaNWmPC9SxiTVAv+3ulK2B3sr/eEjOaa+79K+4Ox
	 fOboBir4X+bAWqMe1M+QL2K0YDcmEGyWXdUjkuzN7+GUIRJjaUr2WYmOlrRinmwK43
	 bjE+ymMIfKHoOzJB1MQMcG+YhSKoS3UO4kKx35utEM5GZuXEence3qeMncCN44KYs1
	 X/z06wk0Fi6wQ==
From: Mark Brown <broonie@kernel.org>
To: Yuwei Chen <2522445001@qq.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Garlic Tseng <garlic.tseng@mediatek.com>, linux-sound@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, stable@vger.kernel.org
In-Reply-To: <tencent_55867AD52D9B24FAAC80724D9756142A8506@qq.com>
References: <tencent_55867AD52D9B24FAAC80724D9756142A8506@qq.com>
Subject: Re: [PATCH] ASoC: mediatek: mt2701-cs42448: fix device node leak
 in probe
Message-Id: <179675261367.6344.5167220191796210821.b4-ty@b4>
Date: Tue, 08 Dec 2026 17:56:53 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1138; i=broonie@kernel.org;
 h=from:subject:message-id; bh=y+9PQ/+b13Tw1RNQpoJSd8D5y9zwKNwJa75m1gwCCno=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIlHQ7Wnj3S8zhLUn/5kXTtdwt4t6eWGIiebvln8aWLf
 Y2649ktHaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZjIITdGhumvG9/7lkzVzWgx
 j9TqzWia9igxbvX5Igl9hvk3CmZdL2FkeJTv+kxB8PYLrntJuXImwTtrt7zy45jTMWHNmh0/2F8
 w8AMA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Mon, 30 Nov 2026 14:30:45 +0800, Yuwei Chen wrote:
> ASoC: mediatek: mt2701-cs42448: fix device node leak in probe

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: mediatek: mt2701-cs42448: fix device node leak in probe
      https://git.kernel.org/broonie/sound/c/2595e92913b0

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

