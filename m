Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927509;
	b=SogwzF9CahTrqQU86rTPNvdiPSQML0s/Ub/nfiQWOT3nUybZ1EudaF9npzaZyHqwuPOI
	 Tn1ieCooBVZiCVjcI1PgN0G641vgpJKYdTAuJBQR7Z8tGGyO4c5oyZ5qTmn8gFytGSXWn
	 h+OhcbGMGaanCCrKshsVlcdsT9iddYo4+UhKpbsXinL/pmnPv5YD/sb1Tps7T8tRlLQS4
	 8zyBNLUb0b0XrCA9hx495LnON4w4YmSzbhCSwV87JsEt+rUPdcf7+b1/emYFeQaaW3fBa
	 Y0bcZQiBjYzLKCtiLX4L62mA9VNC/6MSkvVMZtgmTYt21Nqgj9Q2TH+HveVOn1fPn+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927509;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=KtpkMEFvSkCEnYBPsicFdk0BadEWWZNM7Fpguz1au30=;
	b=Blm6PGBDhJD7iT1a1Z+/hl0nShygxGraxcbBCr0kHlTg2UFypDeVCghHumzOp+XEt6wu
	 g3swT7Io7eWt+Eoq0vQTdLZApJaHMu8foPedoDH5OwY7bGEWv+DhlV/TdH486bCRZeXF7
	 svQ3EJHJbsoSvpf2gV/rb1ZAn5ur0C7BcdQtw9NnCFigvKTxi1yLD4ruNxjS420om7UE4
	 T/DxHwCfza03Z1wG0RiwNQyou8w4yTPZPl6QmMmBkyUTnrGAXY0Js1bh8kd/EhaOMGzp0
	 vOXkAxoIe5Zn8P49rLcg4ASUgCuVCg+60Zu/S8RGf2OuiAsAuW7mjnuef0OyhV7Cumg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uns61E6a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7384D606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 18:31:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uns61E6a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EA471F0092B;
	Thu, 10 Dec 2026 18:31:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796927509;
	bh=KtpkMEFvSkCEnYBPsicFdk0BadEWWZNM7Fpguz1au30=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Uns61E6aKtp6yxvWz7/0XhzT3D71eHRxe/JPaNZbX/YEH5scBq46qLree4rUloWg7
	 vz0wwQnkSs62Vl6GtIB7ZjzgEBQbxA4Wnl1flevdD3aXlunf/9c/vVL/3u4OwGkwMN
	 RR+CK/n/PJH3u73Yw0gWz/g44b0nzXbVK45lhf8IB5gjEmfZFy7TFEWPncMgv9H/71
	 4wR2nzOL37JJAKuyS30v4Y89fwURArT58nrnSZTeJvMSVxLLvkPhLHzcbLn3w48X9n
	 I23EzgBsY/tTtvH7oE/dfFJi0zgWg4RGcixha2Nm1LEgyB59wqL2N99T/aiVKDWP7p
	 PgtdAkZoNpdVA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Fabrice Gasnier <fabrice.gasnier@foss.st.com>,
	stable@kernel.org,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 3/3] usb: dwc2: fix fifo reinit in dwc2_hsotg_core_init_disconnected
Date: Thu, 10 Dec 2026 13:31:45 -0500
Message-ID: <20261210183126.4045930-3-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210183126.4045930-1-sashal@kernel.org>
References: <2026121028-handful-stood-a072@gregkh>
 <20261210183126.4045930-1-sashal@kernel.org>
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

From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>

[ Upstream commit 3424a1e60694124595926538bf04a4e127671538 ]

Currently, the fifo gets re-init, with a running DMA, e.g. when
using_desc_dma():
- dwc2_hsotg_init_fifo -> Flushes the FIFO, DMA may run in parallel
- DCFG_DESCDMA_EN gets cleared (e.g. disables dma desc)
- then DCFG_DESCDMA_EN gets set back again.

So move the dwc2_hsotg_init_fifo() call after DCFG_DESCDMA_EN gets
cleared e.g. DCFG write. Then the FIFO can be flushed safely, before
DCFG_DESCDMA_EN is set back on.

A BNA interrupt may happen on EP0, before this change. When it happens
we can't recover to a working device.

Fixes: a5c18f113150 ("usb: dwc2: gadget: Enable descriptor DMA mode")
Cc: stable@kernel.org
Acked-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Signed-off-by: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Link: https://patch.msgid.link/20261104-dwc2-fifo-fixes-v2-v2-1-2bb13820f662@foss.st.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
[ sashal: Adjusted the context to match the single-statement if (!is_usb_reset) branch without the eusb2_disc check. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/dwc2/gadget.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/dwc2/gadget.c b/drivers/usb/dwc2/gadget.c
index f0565e6908f5d..2ecf120f7e9b5 100644
--- a/drivers/usb/dwc2/gadget.c
+++ b/drivers/usb/dwc2/gadget.c
@@ -3423,8 +3423,6 @@ void dwc2_hsotg_core_init_disconnected(struct dwc2_hsotg *hsotg,
 
 	dwc2_phy_init(hsotg, true);
 
-	dwc2_hsotg_init_fifo(hsotg);
-
 	if (!is_usb_reset)
 		dwc2_set_bit(hsotg, DCTL, DCTL_SFTDISCON);
 
@@ -3464,6 +3462,8 @@ void dwc2_hsotg_core_init_disconnected(struct dwc2_hsotg *hsotg,
 
 	dwc2_writel(hsotg, dcfg,  DCFG);
 
+	dwc2_hsotg_init_fifo(hsotg);
+
 	/* Clear any pending OTG interrupts */
 	dwc2_writel(hsotg, 0xffffffff, GOTGINT);
 
-- 
2.53.0

