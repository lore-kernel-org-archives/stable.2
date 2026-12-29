Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798586116;
	b=bKSGgEgpNHJACfpHfrBwiteUA6NZc/xrGReR1V8/kRmg+Y184K8IZUfDMNeF2ju4PkQx
	 hVJq+t4Sd7kIPmn0oqaG6ThbkUlND0hrAlt4CSboiiZARPy7SKR9Zl+6XHo29N57LWHBm
	 L50ItoCDnrz6R6vsYP4kPyYO5Kl1V85ZkF88Tz800ZR3YhawXWEgETDzX/OWXqMqJthod
	 dZM1u6REXdX24Rhk13zhNUoeEfoljVmvR8UCVGmPTcA19u5ljAkOwhlsnnUiqmRElBn43
	 hT380/MUz2GrUVjlkwzdiF9lxuNRnNq0RMotL17fFRA7Nc/m0wZfQmzJEKMEl+loKKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798586116;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VlYZQaQZHkcEHPzwokyrGOdCT9LCsssiLcwqJdaXySU=;
	b=hq9kc/lABsYrSNu+vfVl+a181gFeTbmH0WMA2q1jmy2e0CFNYhB04OljFtiA6cW4PsJX
	 UCXVpReeb84s3HtIFCcIvIrzZekNS5L3m9+xCcpgBl2f3sHj96Vp8RNWA43rkDqkHfYt9
	 QKVIxp+tdQfQzPgFE17Q06x88sBEODVWlr+gMwaj0dk/u8rqKNaH2QmVnGhz24dyFMU3R
	 iIQvZWuWJD12Hv/Yz2VMluptxoqq/ov1QOMma4mLh918HgdLQx1Z5m8ZXqKcCktbmk9xh
	 H054xcwUo3zKO92PIkpkp8cIqf+OAg533nhejUhzimZDSk62TGk+RgsT7CDSYL8f3Ew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DeNLR1RH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33D0D606A692;
	Tue, 29 Dec 2026 23:15:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DeNLR1RH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798586115;
	b=X81QbOiWhb39TivG0IUq+LrQ8M1gBuAn6iPhzvNOk/bIgGHua7onJJKZJVOYK/PN41Qv
	 qkk3vXMlfQGfV5mj90R5J/uqKq3P7Ix+TdDAfu3Z9uMDrTbq03SxV8UC2W5vIcLqfQzyZ
	 q8BdL3Y9EkzkRrPPY6AZUW7GoP2ayvJVwFxFvu1kI5dg55CrqZXTfmlIMMK8w3ctzsddI
	 nFN/BTJfcSzavoGMT041C3/YNrZH7PZUaDCmkN1ism0t6w2H8BwBL0Jfazf13HeMQPiiP
	 vrKkt5VGu3A2lDRe7EBwyU4Fc7Oe0WOWdMl/RqBta2b2Q+2p0I/xCYTe+BLVrJG1D6Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798586115;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VlYZQaQZHkcEHPzwokyrGOdCT9LCsssiLcwqJdaXySU=;
	b=H/JaoypKJ3bHc/LbO41DBm0c+7rWFhlcTEgykFTnCIiPMYidJYnsfV2REaAOGHlR4kyr
	 2sksMMilA5wPY6Hjnz64munOnzINH+WIq8vWi9HCIMVKgp2qkf1aTmvTWESVqGI1KByTg
	 SYNcRTW82Ow6PMgbmGvcEblEdgLuE2S5fNXtONuedsNx+2c5pjVngBrUsn1gFmGwkZt/o
	 JsPLItEHeToIU/MAVbIyuNiPvOdhtVGwWloHQDh4g+EFB+r7aEPEbAbK55+CROTfosKN2
	 X7sTdTiCxLXlViqf2qMrMdJoczxjWx1fxm0GIbvGzQJb60Ef6GbHv45JvJt6cUmIB6w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7BCB71F000DD;
	Tue, 29 Dec 2026 23:15:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798586115;
	bh=VlYZQaQZHkcEHPzwokyrGOdCT9LCsssiLcwqJdaXySU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DeNLR1RHtpblKekh8r7CT/xG2y2actAH90H0h4jJ4JgL6P4IfSAhorKNBRKWbHXT/
	 RNU7RiHMt+Pnz39VUrmk8s+UBrjBPPvkdWLYZFg7VcEv2aMWk0HIVGQtwFF4m/o0/C
	 zQZ9VKXAhUDCE1BY4Suh0DD+lcHNY5XpkD7G71yeKZDiUJtMWs31zH3k5Llybp6Bmu
	 QwoN0RcXblVDnUCSuIvyqIzS9gfa7KEYuY53jn7CU1AidfjFgvhGsQibUafMNia2tb
	 7OmPAKkfnt5QwTHyNIRYSA/JBI2P97NcDxv+CFyAZ3DAEbpnK6oRuH8hH5Zo/vjcyq
	 tT53rPJXOaU6Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 08C3E58910;
	Tue, 29 Dec 2026 23:15:14 +0000 (UTC)
From: Lewis Lakerink via B4 Relay <devnull+lewis.retsim.com@kernel.org>
Date: Wed, 30 Dec 2026 10:14:38 +1100
Subject: [PATCH 2/2] mailbox: mtk-gpueb: request IRQ with IRQF_NO_SUSPEND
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
Message-Id: <20261230-upstream-mtk-gpueb-mbox-v1-2-e451d8ded5b2@retsim.com>
References: <20261230-upstream-mtk-gpueb-mbox-v1-0-e451d8ded5b2@retsim.com>
In-Reply-To: <20261230-upstream-mtk-gpueb-mbox-v1-0-e451d8ded5b2@retsim.com>
To: Jassi Brar <jassisinghbrar@gmail.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, 
 Venkat Yadlapati <venkat.yadlapati@gmail.com>, 
 linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Lewis Lakerink <lewis@retsim.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798586112; l=3116;
 i=lewis@retsim.com; s=default; h=from:subject:message-id;
 bh=5kh5Qd1/OkHRwm1DDKLHi0a4Z07cU5rnkGOeiGnaPD8=;
 b=3L+bwhzLS7AIfOAYcyHocuI/sWwTJl/nbizARcgA25GNHdVW25KJos74MhOJk7w9xOp1g0/05
 apePnhKzTBiC/pBrj7aKKFXomSvIzemBJdmd81fdSSt4zjXChwlDFiI
X-Developer-Key: i=lewis@retsim.com; a=ed25519;
 pk=CexlkDNYh7/WrDMRbcGAlwteGmxj/CqQNuMsW1iGNOs=
X-Endpoint-Received: by B4 Relay for lewis@retsim.com/default with
 auth_id=2048
X-Original-From: Lewis Lakerink <lewis@retsim.com>
Reply-To: lewis@retsim.com
Content-Transfer-Encoding: 7bit

From: Lewis Lakerink <lewis@retsim.com>

mtk-mfg-pmdomain registers a generic_pm_domain whose power_off() and
power_on() callbacks send synchronous GPUEB IPIs and wait up to 500 ms
for an RX IRQ reply.

During system suspend, genpd_prepare() increments genpd->prepared_count,
which prevents runtime genpd_power_off() from powering down an active
domain and defers power_off() to genpd_suspend_noirq(), after
suspend_device_irqs() has disabled regular device IRQs. On resume,
genpd_resume_noirq() calls power_on() before resume_device_irqs().

Because mtk_gpueb_mbox_startup() requests the mailbox IRQ without
IRQF_NO_SUSPEND, the IRQ is masked during noirq suspend and resume.
mtk_mfg_power_control(mfg, false) then times out inside noirq suspend
and leaves the GPUEB mailbox wedged across resume:

  PM: late suspend of devices complete after 4.821 msecs
  mtk-mfg-pmdomain 4b09fd00.performance-controller: power_control failed: -ETIMEDOUT
  PM: noirq suspend of devices complete after 602.521 msecs
  ...
  PM: suspend exit
  mtk-mfg-pmdomain 4b09fd00.performance-controller: Cannot send sleep command: -ETIME
  mtk-mfg-pmdomain 4b09fd00.performance-controller: eb_off failed: -ETIME
  mtk-mfg-pmdomain 4b09fd00.performance-controller: Failed to set OPP 51: -ETIMEDOUT
  panthor 48000000.gpu: [drm] *ERROR* Soft reset timeout
  ...
  mtk-gpueb-mbox 4b09fd80.mailbox: Try increasing MBOX_TX_QUEUE_LEN
  mtk-mfg-pmdomain 4b09fd00.performance-controller: Cannot send GPUFreq IPI command: -ENOBUFS

Request the IRQ with IRQF_NO_SUSPEND so GPUEB mailbox replies keep
working through noirq suspend and resume. Although IRQF_SHARED is set,
the hardware IRQ (GIC_SPI 608 on MT8196) is dedicated to this mailbox
controller and only shared internally across channels opened in
mtk_gpueb_mbox_startup(), so every action on the line passes
IRQF_NO_SUSPEND (matching drivers/mailbox/mailbox-th1520.c and
drivers/mailbox/imx-mailbox.c).

Tested on a Lenovo Chromebook Plus 14 (google,navi-sku5, MT8196)
running v7.4 with the cabochon/linux rauru-7.3 patches and local
mtk-mfg-pmdomain GHPM/clock fixes: 16/16 s2idle cycles passed with no
mailbox or panthor errors.

Fixes: dbca0eabb821 ("mailbox: add MediaTek GPUEB IPI mailbox")
Cc: stable@vger.kernel.org
Signed-off-by: Lewis Lakerink <lewis@retsim.com>
---
 drivers/mailbox/mtk-gpueb-mailbox.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/mailbox/mtk-gpueb-mailbox.c b/drivers/mailbox/mtk-gpueb-mailbox.c
index 6640ae33bc..c445bcbac7 100644
--- a/drivers/mailbox/mtk-gpueb-mailbox.c
+++ b/drivers/mailbox/mtk-gpueb-mailbox.c
@@ -164,7 +164,8 @@ static int mtk_gpueb_mbox_startup(struct mbox_chan *chan)
 	writel(BIT(ch->num), ch->ebm->mbox_ctl + GPUEB_MBOX_CTL_IRQ_CLR);
 
 	ret = devm_request_threaded_irq(ch->ebm->dev, ch->ebm->irq, mtk_gpueb_mbox_isr,
-					mtk_gpueb_mbox_thread, IRQF_SHARED | IRQF_ONESHOT,
+					mtk_gpueb_mbox_thread,
+					IRQF_SHARED | IRQF_ONESHOT | IRQF_NO_SUSPEND,
 					ch->full_name, ch);
 	if (ret) {
 		dev_err(ch->ebm->dev, "Failed to request IRQ: %pe\n",

-- 
2.53.0.697.g625c4fb2daa


