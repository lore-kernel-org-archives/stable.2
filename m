Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797466123;
	b=A+Z5fgrgoh7uqI6fwtnmC4LQEYnBdKgrdrd3WfjtQXXoVQniv6ZfQSAjGuvF/oaU1nyW
	 LzHzIhDoeLVz/FUny8CYafPKiTiGUnr+6JNJVe995L6SO05RknqyL7FDoijENDPJM8HHD
	 vvvxOXhaEo0z+SFvT84TbAGJHGTjwsxSpWKbgKYUewQXwqzWCYjMlfL8VR+Hbg27dgCuy
	 9uH+8joiK1HnyxWKGHOB6omkAE/x9TXNFpMZGMjQjnPcnfO7db3tStQr3MTBzxRbVamhj
	 qsdhUo4EKacgoesk34K4WMbGX0/7Aj1SIjTns0ObTZn2xowIngP6yHB3Rw2ufBxVIkA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466123;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Lf8rnW/2Z7qMCYUOw/avtr9OYDqW5P0NrI9aUHLZ0eY=;
	b=Fq/9pfu8ijtPorOXUGxaeCraAcQlz/eyeO6a3PB39mkL4dtqZoWSmc9GzNuk9FEHPLVU
	 mPGyHKLfYhqn/f13sF9guUXhOwDejPhrp+uzsT0yLdU6tMFWWOZvLtFy9P2eKA4t8P2zq
	 naHG98ERttHnP8hip+mWVgB7CCIkT8wX37gPuLrMWKevPeqmkxLi4V7YEvyniCpR+/17M
	 eI9EkxvbcnDFFC8bEKhkBLYWfwICcEQKJp4Sx2XvhkVqGX9AIcefKO/Tt/LBvlNN0XBiM
	 Mnygu75kv8mfX9zM0SJhuQthWdYTsiwjSP1iMNJlgARVsCyfFf2fuQRFB2nxn9QKEMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OjkmcJbd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEEE6606A684;
	Thu, 17 Dec 2026 00:08:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OjkmcJbd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797466123;
	b=0v4YsiAtGPexPr+ptdImpcERW8isbDM7dQcxonRYSIES7eXJqldilHCKR4CxXAYI2MrD
	 2WBsMr1VEPreP93fT43qENN27uQjCgoIUcHSZDoLFc7XYiN/eTrlUEbsSkbEyzeUh/CDa
	 MdEUWCpWUJhPTd1DUA/rx4oc2iWGQ7GpgY/TLkiRnIrHLN2/oPk3usS/sBkoIryv6xmYu
	 /xonyVlJHrWxkAgNIMzkPL+mxoTnB2tokv9+MXB68BWxMVBQ5vnp/1tnB5bWYjBukMEP9
	 oJDrQuLL4Nm3j7hVl6oo1M00/YX8V3l/DXz47ZR8kEyS0WhWTxi8eR8m9Z5k5imro3g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797466123;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Lf8rnW/2Z7qMCYUOw/avtr9OYDqW5P0NrI9aUHLZ0eY=;
	b=3ajKY5d3iovEIUxCH/RBuIoRVkxU1vivzhPao5JEzoJkRozoy7Qr6gb+hXnil3FYDDc4
	 AC281Q2sepimKtQALTEQHlyDeEbJF+00xOWKYqd6iKC6BmuGmtazsETqgQFkrxMy7KZbh
	 HLdQXrRiow4WKxrA2Ca8XFl+nTW8RYY+1Uc4DGMeS0SJ6dNYC1GRDfeec7A+3k0F4jnMV
	 u5qJV/azDcEezh90+O29kzaifC0exgj4mOkkaj5P8is+EvaHzayffcLT4YEafe9EEzfaK
	 jd/tvpsPeFXtRIJ9wW7XWvi3vliSt36zLr25QZOlu66WStftwaPXCHvXVuA6jWCrurg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2992C1F01569;
	Thu, 17 Dec 2026 00:08:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797466123;
	bh=Lf8rnW/2Z7qMCYUOw/avtr9OYDqW5P0NrI9aUHLZ0eY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=OjkmcJbdt7pbkMVn29PnX8V3+I6QefTEJoNjPfJWQgyn+CjM/bL14gOYCqRXQBuu5
	 qwNv8RbaZeqDBLTAlJLXh0le1N7iG7aSnkIMWB+U51qw+AESj7wVazAQx/12PAchb/
	 bCJQFvyGatSXPba8JI7tWbN0niEo1xoRUlU/PaArxoSVC4pUiUUZ+01O4/e9QzazIj
	 8ecd2cIuAopoglqXubYJEhOQv0CSkMJqZF3NwxvdcqA8uG6GaRNTOJKlSldzuPnYMU
	 rQGaDJIe6giKXICOMD31eZUV9tYiU7MEMOi1FgaU9ect4kUSomCdsElCQBNzcxy481
	 btlkW74HpJBLw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AA6D7549A7;
	Thu, 17 Dec 2026 00:08:42 +0000 (UTC)
From: Ilia Snezhkov via B4 Relay <devnull+iasnezhkov.gmail.com@kernel.org>
To: lgirdwood@gmail.com, broonie@kernel.org
Cc: perex@perex.cz, tiwai@suse.com, matthias.bgg@gmail.com, 
 angelogioacchino.delregno@collabora.com, linux-sound@vger.kernel.org, 
 linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org, 
 stable@vger.kernel.org
Subject: [PATCH 2/2] ASoC: mediatek: mtk-btcvsd: synchronize IRQ before
 clearing substream on close
Date: Thu, 17 Dec 2026 00:08:43 +0000
Message-Id: <20261217000841.23794-3-iasnezhkov@gmail.com>
In-Reply-To: <20261217000841.23794-1-iasnezhkov@gmail.com>
References: <20261217000841.23794-1-iasnezhkov@gmail.com>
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
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797466121; l=2130;
 i=iasnezhkov@gmail.com; s=mindone2026; h=from:subject:message-id;
 bh=lelDLpYY+xoU05MR7UR1IBgswXKA6brC+8a0sXV70qQ=;
 b=tLYR6jgDket91C5vqy34hX1MdPnaY/zHMg0TT9VhF3er2OEerrxUYESgrd6Noqf78sRnIz4z6
 7zaczk+lOnQCSoPdldLWrz7Xy92MEN8a2MeNLONUO71A+LBDu73mhcF
X-Developer-Key: i=iasnezhkov@gmail.com; a=ed25519;
 pk=hQgXfiWi4ukk2jh4BHu1vRVhg9BUivo//AFp50AKMag=
X-Endpoint-Received: by B4 Relay for iasnezhkov@gmail.com/mindone2026 with
 auth_id=1643
X-Original-From: Ilia Snezhkov <iasnezhkov@gmail.com>
Reply-To: iasnezhkov@gmail.com
Content-Transfer-Encoding: 7bit

From: Ilia Snezhkov <iasnezhkov@gmail.com>

In mtk_pcm_btcvsd_close(), mtk_btcvsd_snd_set_state() only calls
disable_irq(bt->irq_id) when both TX and RX streams have transitioned
to BT_SCO_STATE_IDLE. When one stream closes while the peer stream is
still active, the shared BTCVSD interrupt stays enabled and an in-flight
ISR can dereference bt_stream->substream after close clears it (or after
the substream is detached once close returns):

  CPU 0 (close TX, RX active)          CPU 1 (mtk_btcvsd_snd_irq_handler)
  ---------------------------          ----------------------------------
                                       if (bt->tx->state == RUNNING ||
                                           bt->tx->state == ENDING)
  mtk_btcvsd_snd_set_state(bt, tx, IDLE);
  /* rx->state != IDLE, IRQ stays on */
  bt->tx->substream = NULL;
                                         snd_pcm_period_elapsed(
                                             bt->tx->substream);
                                         /* NULL dereference / UAF */

Call synchronize_irq(bt->irq_id) in mtk_pcm_btcvsd_close() after setting
BT_SCO_STATE_IDLE and before clearing bt_stream->substream so any
in-flight handler finishes while substream is still valid, and any
subsequent handler observes BT_SCO_STATE_IDLE.

Fixes: 4bd8597dc36c ("ASoC: mediatek: add btcvsd driver")
Cc: stable@vger.kernel.org
Signed-off-by: Ilia Snezhkov <iasnezhkov@gmail.com>
---
Found and drafted with an AI coding assistant while bringing up MT6789.

 sound/soc/mediatek/common/mtk-btcvsd.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/mediatek/common/mtk-btcvsd.c b/sound/soc/mediatek/common/mtk-btcvsd.c
index f7d5988..71a9e78 100644
--- a/sound/soc/mediatek/common/mtk-btcvsd.c
+++ b/sound/soc/mediatek/common/mtk-btcvsd.c
@@ -890,6 +890,7 @@ static int mtk_pcm_btcvsd_close(struct snd_soc_component *component,
 	dev_dbg(bt->dev, "%s(), stream %d\n", __func__, substream->stream);
 
 	mtk_btcvsd_snd_set_state(bt, bt_stream, BT_SCO_STATE_IDLE);
+	synchronize_irq(bt->irq_id);
 	bt_stream->substream = NULL;
 	return 0;
 }
-- 
2.54.0 (Apple Git-157)



