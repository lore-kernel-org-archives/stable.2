Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926655;
	b=vd2C4fD7gUPumcP5SbMMWuqY7Ey2StUk1TNEmaZ0qDMIyW6jVFezWwDgp6gQRNT0EAGF
	 HyUIcKH51zK+XAAg8FKGmnvsQx/2TSh64g0n4JBtTUtlKR2KyvYqSOahlNyOZr/+5KAV+
	 j67ZFr0lzdeks2uBgc+miYXsU7/eMbKT4a0E8jHkxI0rLsdF1ot8FGlheJ+YyRPomrm3T
	 NfC7HTkl3GIzv+pIwCX69obSTgZv6sKWUeaqZEN/rP0rdFZD6sJw4RLoaGbI8qvgMl8ag
	 k2Xkqv/FvnhgyZHe91m0RMsWtQ92egMGLjFBb6sfY/xr1A/du52Nbjve/WKoD+i1XFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926655;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=4mrF9qGNbhtQI+giORHnOTMvmnILDVYBklLYlKiqXZ8=;
	b=TexjbODrxFJjYySp/gteVS6Bs3Zlqo/iw8g9e+iZOHGKziPbpd8tAU+wyW34QMRHAcCK
	 qWNfFBLXIAHPeVrlliuVVM2+Fva9AOqaNHYmSjDTvYlGXdYv59kGbcYtwSveyzgFXuT4K
	 sV3Jb34Gwfpb5dzG/Q4lFqV5mWuEmHWmVC1P18nVfeH8uW1LLAj2Mfp43vG2/8EtjzYXM
	 msNYIkO+2vWNyPPt5xdL/DcqA7POlZlZrlIoWrU9Iq3GFhZa88gg8PfjAffmLLsPQMv9j
	 /nCYFX7Q/7qNB0RYbq2Bu8cMvbgodS5DcawkxY2pJRI5plA1kERYP8zhaTcgwMVywvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lFxIC8Sc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA06E606A336
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 18:17:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lFxIC8Sc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D70BD1F00A10;
	Thu, 10 Dec 2026 18:17:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796926654;
	bh=4mrF9qGNbhtQI+giORHnOTMvmnILDVYBklLYlKiqXZ8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lFxIC8Scj05F3ua7OF2JZyn+QS3Pubj62jI9ANgQRRERuOFDOp3sBiNk7iHaYpzr5
	 u5VVeJOd8uzxt35syGJGKMqypedOAzebiyYtwMW1e3jw7EIKwCHf28wvf0ddCwy2NT
	 QjwOo1TgH426PVkBv8g6Az7/23/3DTOc31WKrwHyL1xS9dNsiXFuLMqBAMbrGv2hrq
	 bkq5eR9bwXHsrC8iyT3s5/V5OB1fdDUHesrDw0hh+lNpfynbY43pIXp3FZY7woMbIu
	 +MZsDoAuGO5zS/WeKyFt25MpjobQul9orooK9QVea32M3IpL5F1JEAbjkkx9+uH9eK
	 seN0pHdIFJSQA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Fabrice Gasnier <fabrice.gasnier@foss.st.com>,
	stable@kernel.org,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 3/3] usb: dwc2: fix fifo reinit in dwc2_hsotg_core_init_disconnected
Date: Thu, 10 Dec 2026 13:17:31 -0500
Message-ID: <20261210181649.4013059-3-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210181649.4013059-1-sashal@kernel.org>
References: <2026121028-trembling-dreaded-204e@gregkh>
 <20261210181649.4013059-1-sashal@kernel.org>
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
[ sashal: Adjusted context around the soft-disconnect write because the eUSB2 disconnect operation is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/dwc2/gadget.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/dwc2/gadget.c b/drivers/usb/dwc2/gadget.c
index 75d59aa3fef5b..2b7a7ff68db7d 100644
--- a/drivers/usb/dwc2/gadget.c
+++ b/drivers/usb/dwc2/gadget.c
@@ -3422,8 +3422,6 @@ void dwc2_hsotg_core_init_disconnected(struct dwc2_hsotg *hsotg,
 
 	dwc2_phy_init(hsotg, true);
 
-	dwc2_hsotg_init_fifo(hsotg);
-
 	if (!is_usb_reset)
 		dwc2_set_bit(hsotg, DCTL, DCTL_SFTDISCON);
 
@@ -3463,6 +3461,8 @@ void dwc2_hsotg_core_init_disconnected(struct dwc2_hsotg *hsotg,
 
 	dwc2_writel(hsotg, dcfg,  DCFG);
 
+	dwc2_hsotg_init_fifo(hsotg);
+
 	/* Clear any pending OTG interrupts */
 	dwc2_writel(hsotg, 0xffffffff, GOTGINT);
 
-- 
2.53.0

