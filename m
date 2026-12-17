Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797466123;
	b=dzpT07d5J5JaYIfo1cHTYC+Pmw14byjWekJkqnpGXmMjwh2D3e6svZmld4Ft/ss7qKEn
	 Mu/dVgrg8ggc/emJB0GP/ybB8XaE6oJ/fLHxvvCvWvfxOIOAX2MZX2lsQVJu0ZfbNKNZ9
	 G0n0h07VHflnKJDHOQ/le6axSNkkIYXMpzlysV08S3XJnLJq1alXdF7Ok1sPQkCpwvaT9
	 TFETXo1iHXGqJ6WGsJEUR9PUWs9KcMhvsIhzq91faUDFs9wnTFUbhJBq4U0O6xXU0wkym
	 Ja1dqMq+QjuLefo2Ji5ffTIAKAwKr30I/If5OgtrM5BSpZLeQd0MxpOAaybVe7Z3rPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466123;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=g9ja4IVb8XWZFB6M/cSuAQGH+b+Sh70jal3JJaoUNok=;
	b=BwNMFS0jwj7/eq/4K9EUHT1qN3atVhlAMmANBUvw25Z0T+RrJJtAGLf3CrQWNuisswGl
	 3gmTHco2Nk7WGltJ3E9+aHztjJ3hYl/mIi3AuKyVXLTbjVN+8hUotN7DqoKRsTDFFzuXp
	 mQLAMho2mCiYJDaPhezhIe8CzlMP6BsZuxDSkNLxRbMwZaX/AXhee/RPC4rUv1vPOWZsJ
	 BbxlntbznKNfBJzFlHZHixr97J9448o+63V5sg7nEEm+/NrFNO5CEcwsRelWp6zNjdEUm
	 xAdl5qqN5t2Vbd+iR5fNdXaxm0QPkG8oAECMsVlntvgl7hQnXfUm4wRz9ZnicpI6z6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lmd93A4b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B59B3606A31D;
	Thu, 17 Dec 2026 00:08:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lmd93A4b
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797466123;
	b=0AUJTAAWz5ED45SlcH+BoINutBOjnkxqMh2yVF/iztAZO+iirB8+iG6QvkU+wLkejAVT
	 WCmvQ5XL7KzR1HXN9XDVTX9ZzBcKgHNnWYXa6YA5zGwuGsN4Bjx++CXDJkl0zhhXmAOeV
	 C0WBJLCZ9nCsL8J2sLbT2i2ds9iWXwCwhdHHymkdx6e3AX20fzUOLyd7iwSqbGbRPqDUX
	 oi2pErhf9G9Ot7fMf6Nv+sjB02EvQY9tetHSH0eDk/0xcbhMVO7SZvUWrkqaF/+rzeeni
	 rkUWPMSnLajKDSVS7aBzrgMmmyYZYmhlp9rOXb40+UXqc/q4t2CII4TS2KR85tgT6Gw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797466123;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=g9ja4IVb8XWZFB6M/cSuAQGH+b+Sh70jal3JJaoUNok=;
	b=FosnJYBew4PMwZIZmQMccSpoNMYC6OOp0U1l/Jhq/iZm6jOsYPCM845pFdYHSn7Yladl
	 gFUTVHqcq3t+GalEmw6be7DyudKCq7cME70bWwRjKCvb/2zmAY10qXvwMZdrtptHqg6A7
	 xygSKvwbBG0CVCGLhQXftiH+ryQP/FrMFs0pMiN9wgmNDh9CGpeXy1iKsvn+B2Hchzw0R
	 2Umsgi+6/OV5fXF6kddjtuc4picFajjr+Mr7tbgXGgqp9tNWMvzsT3rVJeATx98vF7CFy
	 n74XNEgwOiDmjiG9ARkynRoyDv+vmoBKJl7+73zghh7MobJnEE3UH7xFRAinxxIhj0g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A5C831F01566;
	Thu, 17 Dec 2026 00:08:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797466123;
	bh=g9ja4IVb8XWZFB6M/cSuAQGH+b+Sh70jal3JJaoUNok=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=Lmd93A4bhOfsPlWbACUVc9ziSYIXYcU4UT82KgMEXoELBPJWufU0wztSa2ZunzTAV
	 sPEXVuY1AMqWnio2Je2PtvI6Y6QAms1XCKiVQPsWsrN0GKw8YjkHZFxShjii8cU406
	 323yJltsIAUYPJgjYrESeVy2KlxSDdjWc3kUbuz9RWHs+6/1bXTdv3dOrLADlGjisW
	 GWk8ljEuGX37G0QkSyRbII+RG9TLLugLH7soW2kZZX07P05mMpXle8Kk74CIwZeKqu
	 GS1F/FGfEzf+7nQ9GhLSAjUDSKKAPxsIUTEs0KqwFRrZD8wwH9toEnBJpYfu1liczP
	 p/QdCGU3fRWXw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 05646549A3;
	Thu, 17 Dec 2026 00:08:42 +0000 (UTC)
From: Ilia Snezhkov via B4 Relay <devnull+iasnezhkov.gmail.com@kernel.org>
To: lgirdwood@gmail.com, broonie@kernel.org
Cc: perex@perex.cz, tiwai@suse.com, matthias.bgg@gmail.com, 
 angelogioacchino.delregno@collabora.com, linux-sound@vger.kernel.org, 
 linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org, 
 stable@vger.kernel.org
Subject: [PATCH 0/2] ASoC: mediatek: mtk-btcvsd: fix NULL dma_area deref
 and close IRQ race
Date: Thu, 17 Dec 2026 00:08:41 +0000
Message-Id: <20261217000841.23794-1-iasnezhkov@gmail.com>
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
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797466121; l=1407;
 i=iasnezhkov@gmail.com; s=mindone2026; h=from:subject:message-id;
 bh=RAXfm6Z6VL9hsaGK4T26034sm0Dkr7HG3EvodJ4vCuI=;
 b=f252dRW6ZU59HzSaaYOiiUvcoBSf1ilWYccLpteJvxh/D/233fuO+6zCLxBgZYJH9qBAtey6e
 51K2ZWHiUf2Dw++glQKv5DdcCROW6Tp/uoXzEiboeCb0sShIgpLNJmg
X-Developer-Key: i=iasnezhkov@gmail.com; a=ed25519;
 pk=hQgXfiWi4ukk2jh4BHu1vRVhg9BUivo//AFp50AKMag=
X-Endpoint-Received: by B4 Relay for iasnezhkov@gmail.com/mindone2026 with
 auth_id=1643
X-Original-From: Ilia Snezhkov <iasnezhkov@gmail.com>
Reply-To: iasnezhkov@gmail.com

This two-patch series fixes two kernel crash bugs in
sound/soc/mediatek/common/mtk-btcvsd.c encountered during live Bluetooth
SCO voice calls on MediaTek MT6789:

1. Back the PCM runtime with a managed SNDRV_DMA_TYPE_VMALLOC buffer via
   .pcm_construct and drop the misleading SNDRV_PCM_INFO_MMAP flag so
   ALSA core's fill_silence() no longer dereferences a NULL
   runtime->dma_area when userspace configures silence_size > 0 or
   submits a NULL writei buffer.
2. Call synchronize_irq(bt->irq_id) in mtk_pcm_btcvsd_close() before
   clearing bt_stream->substream so closing one stream while the peer
   stream remains active cannot race with an in-flight ISR calling
   snd_pcm_period_elapsed().

Testing note: Reproduced the NULL pointer dereference panic during live
Bluetooth SCO voice calls on MT6789 (Linux 6.18 GKI with out-of-tree
mtk_btcvsd derived from mainline mtk-btcvsd.c), then verified full
duplex BT SCO voice calls and call teardown with both fixes applied.

Found and drafted with an AI coding assistant while bringing up MT6789.

Ilia Snezhkov (2):
  ASoC: mediatek: mtk-btcvsd: back PCM runtime with managed vmalloc
    buffer
  ASoC: mediatek: mtk-btcvsd: synchronize IRQ before clearing substream
    on close

 sound/soc/mediatek/common/mtk-btcvsd.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

-- 
2.54.0 (Apple Git-157)



