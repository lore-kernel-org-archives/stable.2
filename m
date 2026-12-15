Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350509;
	b=WE7KVYqAuK0FMpbTI+b4rA8A+h9oh1R6YQSpVlAxh1qUBB/IEdS7wQ7qbqh/Zk+aQNdc
	 xWUxr+pwtiVnGLhgKsuqrsbMlbWRnmyFDk7JPoBZNLIVYsdunHD057IvlOMzFTPGxUKU+
	 kkU5zIVTAl/JhEQmu1S6n2t/Hy6UqvKIoGQ5uquwER+Iisi35OUvY4frKaaNaLG9EpdtB
	 6abZ4FrlcvSRK9FvodsjE00urKtnU05KhP6hkQne2Byd8Zv8nL9q83UEpz8/1C+vWPbjo
	 detXGszw5SAb8FuNzxK6LCsPw5UtIT+5ZmilFya99MaWSfcqIE8ccs+DSvGx2sMIn4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350509;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=wrlpnf1024zWDXAOLy5ULFVarhEM69Apdf0qMDuwpiw=;
	b=BTXgy85bSXFGGwmxfv9kePUWSMKluq/VyyKdkedVOsIBAdaQf6skwYVAUHg/cNy2ZVm5
	 oF7qlK0Y1t+hnqMQPaX1QlvFteOnfZmUAU+b4kwiJQXTuhClMWdY98/he1S1oJ6nZMNmu
	 0dGwvQ9sU8jcb3VV3naoA/Rn6skNkngQRkKjtD7EpobNqEpOuOIQKDrUKd9tJCNe50rVL
	 kXZ2GqJP3VGlbA6YR+EcoiSJi5LTHBXKxKvvJnivv8Y0c0Pfg2TnyqIfR65AB96syHoeu
	 9dDJbzT1hlI7tc28mCHNhHw3IBFoUnwWtNSZae8f1cEGd518OS/aW+h/vHjj66amzEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=feOQWLhX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B281606A337
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:01:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=feOQWLhX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D67651F0156D;
	Tue, 15 Dec 2026 16:01:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797350509;
	bh=wrlpnf1024zWDXAOLy5ULFVarhEM69Apdf0qMDuwpiw=;
	h=Subject:To:Cc:From:Date;
	b=feOQWLhXU2+YVvR/EFEtxcJqjPBQDy8uS6N6Z37Z+hquhLUxPMiGCvoTOnTeKO8Pr
	 B/vLMNa9gl72rlnlKUcvffQoCceseWhsAUk19b5N0JxUXV5JUS1+gK91s0DStq9TPa
	 EETRxv23PbpJcJSXUfAEmzsC4SsUQbxBYAWKcOko=
Subject: FAILED: patch "[PATCH] spi: omap2-mcspi: lock the DMA request bit updates" failed to apply to 6.1-stable tree
To: mk@mkio.de,broonie@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 16:45:49 +0100
Message-ID: <2026121549-shading-endnote-7558@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x a8e3a6453f2a83790fa29b462cd8079667912a18
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121549-shading-endnote-7558@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From a8e3a6453f2a83790fa29b462cd8079667912a18 Mon Sep 17 00:00:00 2001
From: Markus Klotzbuecher <mk@mkio.de>
Date: Wed, 25 Nov 2026 17:13:40 +0100
Subject: [PATCH] spi: omap2-mcspi: lock the DMA request bit updates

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

diff --git a/drivers/spi/spi-omap2-mcspi.c b/drivers/spi/spi-omap2-mcspi.c
index 73b6c29cae1b..916394cd3908 100644
--- a/drivers/spi/spi-omap2-mcspi.c
+++ b/drivers/spi/spi-omap2-mcspi.c
@@ -118,6 +118,8 @@ struct omap2_mcspi_regs {
 
 struct omap2_mcspi {
 	struct completion	txdone;
+	/* serializes the DMAR/DMAW read-modify-write of the cached chconf */
+	spinlock_t		chconf_lock;
 	struct spi_controller	*ctlr;
 	/* Virtual base address of the controller */
 	void __iomem		*base;
@@ -205,8 +207,11 @@ static inline int mcspi_bytes_per_word(int word_len)
 static void omap2_mcspi_set_dma_req(const struct spi_device *spi,
 		int is_read, int enable)
 {
+	struct omap2_mcspi *mcspi = spi_controller_get_devdata(spi->controller);
+	unsigned long flags;
 	u32 l, rw;
 
+	spin_lock_irqsave(&mcspi->chconf_lock, flags);
 	l = mcspi_cached_chconf0(spi);
 
 	if (is_read) /* 1 is read, 0 write */
@@ -220,6 +225,7 @@ static void omap2_mcspi_set_dma_req(const struct spi_device *spi,
 		l &= ~rw;
 
 	mcspi_write_chconf0(spi, l);
+	spin_unlock_irqrestore(&mcspi->chconf_lock, flags);
 }
 
 static void omap2_mcspi_set_enable(const struct spi_device *spi, int enable)
@@ -1632,6 +1638,7 @@ static int omap2_mcspi_probe(struct platform_device *pdev)
 	mcspi->base += regs_offset;
 
 	mcspi->dev = &pdev->dev;
+	spin_lock_init(&mcspi->chconf_lock);
 
 	INIT_LIST_HEAD(&mcspi->ctx.cs);
 

