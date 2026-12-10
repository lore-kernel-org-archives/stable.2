Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898039;
	b=nJIg7LfABCtVztYAadtPde+AMDeBawdvk0cvz7IB2bNDCiBduu7sV8Ugv45/YEboiif4
	 NgqiEuXxvhTcr85VKBj6Xuk/uxCr+a0SEy8UNDnFa/Fr6nvGX7AHtzN4x4PNITMUmUEXT
	 5d2diMFSNq+PxFDxAKs4u/otww2cq2gkeDISAd7Ls8EfWC0kQeFSy+8ewkd3+MPbFLw+w
	 90afK5hDEvJEk8jVRGQQ7hKupDtmQzXm26LuqUHgRH4rCabyMtQk4DEjBUeF+2oO4kGMm
	 ichwrryTMklcs49/XLkUM6eIzoC9H7Yc47QiME0qYmM37XFcunaBSyTheK1y69W5vjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898039;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=A/y2ub+0YsvtxJp6+T9/AhhdQH88Izt2jt8ep8JsECY=;
	b=P6cTW/XhgCFYBf6p0RY305qu/dKRRzc9lVjJoSxjU3WI22v6cOfFYt/zyS5BMU1bBZkP
	 trP2eWqBbPLIQf5y8UuKkVEObPCN3/D6a3L3ea0zCpu5NA7xr6qc8SWODGHKpJbpqFxrd
	 YMVUQWtaWWDtxvQXSWgTfzvROcTmRUuAcSyvq8mgWklCVPPrZyTZzD2ofDZkxjaZBYQJu
	 vtRiVCBCf5xP//NQmZ8pXixfl/K/5T9bzuCWymgtAPqboZzXFnndapmCuY6blksYoBsNI
	 5zWkB+523HqMEZ5niy7pWYp3j0jTjH0TODjRk0C5924vNHm/qGc0iPCcHSqpuHxnz4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rrLxVHva;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 879B9606A33F
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 10:20:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rrLxVHva
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6F881F0092B;
	Thu, 10 Dec 2026 10:20:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796898039;
	bh=A/y2ub+0YsvtxJp6+T9/AhhdQH88Izt2jt8ep8JsECY=;
	h=Subject:To:Cc:From:Date;
	b=rrLxVHvadO/lDMmcMdGChoNNdSe9DluP+1MwCK9FIUC0KbWYN3AWxJEOA07FnMCSH
	 SeaRWHc9h5TMpRjjBmgqpkjH3ZfpM+GmTFoaB1pm3wY4+b+Pnlx44/8GAt9B6+25ML
	 51zrBQf3fZ1IkAxTwLBQdC+ujQnbE49a3QAO+e7w=
Subject: FAILED: patch "[PATCH] usb: dwc2: fix fifo reinit in" failed to apply to 6.1-stable tree
To: fabrice.gasnier@foss.st.com,Thinh.Nguyen@synopsys.com,gregkh@linuxfoundation.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Thu, 10 Dec 2026 11:20:28 +0100
Message-ID: <2026121028-handful-stood-a072@gregkh>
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
git cherry-pick -x 3424a1e60694124595926538bf04a4e127671538
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121028-handful-stood-a072@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 3424a1e60694124595926538bf04a4e127671538 Mon Sep 17 00:00:00 2001
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Date: Wed, 4 Nov 2026 14:20:15 +0100
Subject: [PATCH] usb: dwc2: fix fifo reinit in
 dwc2_hsotg_core_init_disconnected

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

diff --git a/drivers/usb/dwc2/gadget.c b/drivers/usb/dwc2/gadget.c
index c72f02adff59..8f413d6f5ae2 100644
--- a/drivers/usb/dwc2/gadget.c
+++ b/drivers/usb/dwc2/gadget.c
@@ -3486,8 +3486,6 @@ void dwc2_hsotg_core_init_disconnected(struct dwc2_hsotg *hsotg,
 
 	dwc2_phy_init(hsotg, true);
 
-	dwc2_hsotg_init_fifo(hsotg);
-
 	if (!is_usb_reset) {
 		dwc2_set_bit(hsotg, DCTL, DCTL_SFTDISCON);
 		if (hsotg->params.eusb2_disc)
@@ -3515,6 +3513,8 @@ void dwc2_hsotg_core_init_disconnected(struct dwc2_hsotg *hsotg,
 
 	dwc2_writel(hsotg, dcfg,  DCFG);
 
+	dwc2_hsotg_init_fifo(hsotg);
+
 	/* Clear any pending OTG interrupts */
 	dwc2_writel(hsotg, 0xffffffff, GOTGINT);
 

