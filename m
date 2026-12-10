Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898031;
	b=mhGVLcioN7+GkBsFvfeeHHcuSxl7JiUGDJfo/4jn1NiXZYXa75Mf1p4fPIYXvRSKJDST
	 +LR21Z71aeH/t1pE2nNxOrozrhjFgkt7QrovJLuoAmYM+c8ImvlvXf2cA3LWezkLQAyon
	 aXNuSRusAqaY7BefF754rHRg92TcHAcq886daj7xoZXVfiCKLNxFj1LK5x8OUZ1GKslN3
	 nFWFOSpYlLJOq6sCJ5fWoqBnypG3BFZyAj2o01Jtmfz0oUHhi0bGwB/oEPjMpQ+AFUeBt
	 BYhqNW1BhgTWw2XOJmQ8HGsR/N/EejHRW/cv7kSfWyeKpYXi87maicx4tpB4wJNOo7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898031;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=C5/tJT5ql8yeJNCMPZvyd9JH7wxXVUhQt62aAh+xO1A=;
	b=GdolYEeBHvviB6qoX3SKbiXqvqe0pboJdq4s4KbFJ1S24lgHgu8DQX9uqKZnCGfCyyet
	 YAhSKXu7Zufc2VIjNI4Y1/2J00Dl2ovCG1y8FhoCAFXHWngGsP+sspLH3bJNM2Ylf9zH1
	 WPqsdl2IXQ5/9wWnivwEwviOFLixeEsI8FUKDxcZRyCEhpiRjpzHBul+5ZZFww+LMC4Dp
	 +Vm3Ryi7yXU7498Eh6LcLbndln2gdllh55a8hoDdL+nnr1z9rqoatALygQepttRgMAqs/
	 ztU2cHnp1POyDg3o+SIFkhRtcLRFy//PY6doL6zYuEOolWKIjeKxKcMW4RWhDlLvBvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eiRMT93m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26406606A33F
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 10:20:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eiRMT93m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 794E41F0092B;
	Thu, 10 Dec 2026 10:20:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796898031;
	bh=C5/tJT5ql8yeJNCMPZvyd9JH7wxXVUhQt62aAh+xO1A=;
	h=Subject:To:Cc:From:Date;
	b=eiRMT93m4V4B6P4utAVchWQZkadmjS9fapCZA0q7cuAsnlDZyroq15R2hwjXfQPwz
	 rB/s3+kmH6HZ7H2LZ/3SF5YeXyKUjcfIDE+WFxk1wgln/pz+Hk4M3tBLQaoDQUkTPM
	 1GSjnwvmZ9yExAmeEcvlJR/6Y1bemrgSFuzKo1d4=
Subject: FAILED: patch "[PATCH] usb: dwc2: fix fifo reinit in" failed to apply to 6.6-stable tree
To: fabrice.gasnier@foss.st.com,Thinh.Nguyen@synopsys.com,gregkh@linuxfoundation.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Thu, 10 Dec 2026 11:20:28 +0100
Message-ID: <2026121028-trembling-dreaded-204e@gregkh>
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


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x 3424a1e60694124595926538bf04a4e127671538
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121028-trembling-dreaded-204e@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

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
 

