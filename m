Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385161;
	b=fJdkqrHQa8cahIOFWt13hDk7Ue9HlEsy/apn0kXPev609UzeO6N6JuMyoWPXtIgNSJUc
	 OWqZoHwlNJOfzS0FhsXy/AY94t5rkV9HWy6wGu39PHxioI/NGxqmOcQHYiomM8/fqTnEK
	 XBlefIRVj/wF10Nq4Y0+9cEsyjz0qhV2tyZyiakP79A5hK6sPriFcjEMEZe3mPEPuMYMC
	 nSWCvbccP74OwgVoueLrC1jkVrUvWEkSXQbX01tELySx36bWb5qOEha3P6As6eWn58P1G
	 spzXOqxm8nmjAxYvBgBXbACwJc9XiYi2l5sPA3xKt9fxntjNTK97LjoBoSoypdBAGAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385161;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=VIlt5MX0s/+incjFeqMa52AXpWYa5ImgwTh25fF/rgw=;
	b=Jl8Zeu3UCm5/E/KVCsa8spftg0o9FxKwOlAcC1lQaIrRsYPPiUGQFLQM0NwPPuKOeS/h
	 SMlIHdmKEokQxIuJN8M6Ya/bLuM9C6cWW/A9znEnMSdcTwkf+WvvxVoyHvR1xuPjznp75
	 /oMqbzvtvXkkUNceJ/lx1qpfXw6C4hxtpYEm2L0z5+sU598CTdnz7WNbRHO+WRes4pbs2
	 mpj9IRDCqY+OQL79x6bDQw9wesoo/ZPJFkVS710vQo/+xl8tCX6xfzOuJ1nxLnVEfIfou
	 2DcPKqLZPn0gqwmPtf9trqioB9W8Yyx9zxP09jL00usOLG2/Kbjm1Iw22PAD/JIi9jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O9GNdDME;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4AC5606A329
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 01:39:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O9GNdDME
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1005F1F00936;
	Wed, 16 Dec 2026 01:39:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797385160;
	bh=VIlt5MX0s/+incjFeqMa52AXpWYa5ImgwTh25fF/rgw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=O9GNdDME8gle/pPDC2CXaywYKLPC+e4D//FHdPwlrSs3mDnTraBQN+71wJC6tXAV/
	 ulNssHcrXXevN0vzE7UREUeOJqo5nn63cJZ+lBvs1lNL3FbeoLfA37EQF7t/EJPkiy
	 HygJGtQqDRRRcmMO52QK/sGBjV8a/SZc2gmToFuFJx/U1gO21fzKY3EqfqjdYvyDF0
	 z+y0ORQtPV/Sqwjzwvogb+o+OR0XqRIlrP8BjQqKGfrMguajRinF2mrhAOAppbPweK
	 gMgFrN15AeMzfEK6JA5wcnFDJ8fU5kFOAXyM8hTFv5CiT5d1Gb1oM4dBFfFmvumxaJ
	 rgOz4YW0N8dPQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Markus Klotzbuecher <mk@mkio.de>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] spi: omap2-mcspi: lock the DMA request bit updates
Date: Tue, 15 Dec 2026 20:39:19 -0500
Message-ID: <20261216013856.1399937-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121549-shading-endnote-7558@gregkh>
References: <2026121549-shading-endnote-7558@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Markus Klotzbuecher <mk@mkio.de>

[ Upstream commit a8e3a6453f2a83790fa29b462cd8079667912a18 ]

omap2_mcspi_set_dma_req() does an unlocked read-modify-write of the
cached CHCONF value to set or clear DMAR/DMAW. On full-duplex DMA
transfers the RX and TX completion callbacks both call it to clear
their own bit. The callbacks are invoked from the per-channel dmaengine
tasklets, which can run concurrently on different CPUs. One of them
can then write back a stale copy that still has the other's bit set.

DMAR or DMAW then stays set in the cached value and is written back by
every later CHCONF update. With a stale DMAR, the next PIO transfer
times out waiting for RXS and the next RX DMA completes early.

Protect the read-modify-write in omap2_mcspi_set_dma_req() with a
spinlock. All other CHCONF updates run in the transfer thread while no
DMA callback is pending, so only this helper needs the lock.

Tested on a TI AM625 with linux-stable 6.18 PREEMPT_RT, a device on
McSPI2 CS1 at 50 MHz and four spidev transfers per cycle, the larger
ones via DMA. An instrumented kernel that flags stale DMAR/DMAW on PIO
entry reported more than 720 stale bit events and DMA transfer errors
in 15 minutes without this change, and none over an 11.5 hour soak
with it.

Fixes: 53741ed8f0a3 ("spi: omap2-mcspi: add DMA engine support")
Cc: stable@vger.kernel.org
Signed-off-by: Markus Klotzbuecher <mk@mkio.de>
Link: https://patch.msgid.link/20261125161340.1218564-1-mk@mkio.de
Signed-off-by: Mark Brown <broonie@kernel.org>
[ sashal: adjusted context for the existing master field instead of ctlr ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/spi/spi-omap2-mcspi.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/spi/spi-omap2-mcspi.c b/drivers/spi/spi-omap2-mcspi.c
index aeb3628bbbd29..762123561c422 100644
--- a/drivers/spi/spi-omap2-mcspi.c
+++ b/drivers/spi/spi-omap2-mcspi.c
@@ -117,6 +117,8 @@ struct omap2_mcspi_regs {
 
 struct omap2_mcspi {
 	struct completion	txdone;
+	/* serializes the DMAR/DMAW read-modify-write of the cached chconf */
+	spinlock_t		chconf_lock;
 	struct spi_master	*master;
 	/* Virtual base address of the controller */
 	void __iomem		*base;
@@ -200,8 +202,11 @@ static inline int mcspi_bytes_per_word(int word_len)
 static void omap2_mcspi_set_dma_req(const struct spi_device *spi,
 		int is_read, int enable)
 {
+	struct omap2_mcspi *mcspi = spi_controller_get_devdata(spi->controller);
+	unsigned long flags;
 	u32 l, rw;
 
+	spin_lock_irqsave(&mcspi->chconf_lock, flags);
 	l = mcspi_cached_chconf0(spi);
 
 	if (is_read) /* 1 is read, 0 write */
@@ -215,6 +220,7 @@ static void omap2_mcspi_set_dma_req(const struct spi_device *spi,
 		l &= ~rw;
 
 	mcspi_write_chconf0(spi, l);
+	spin_unlock_irqrestore(&mcspi->chconf_lock, flags);
 }
 
 static void omap2_mcspi_set_enable(const struct spi_device *spi, int enable)
@@ -1585,6 +1591,7 @@ static int omap2_mcspi_probe(struct platform_device *pdev)
 	mcspi->base += regs_offset;
 
 	mcspi->dev = &pdev->dev;
+	spin_lock_init(&mcspi->chconf_lock);
 
 	INIT_LIST_HEAD(&mcspi->ctx.cs);
 
-- 
2.53.0

