Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797983878;
	b=asrPI2mB2xIqvCWDUTdYQVxtQmNG5B2GqUUIxDEHEZzKvMe1cFvTsOC+3PperLWqcWTd
	 mq7ccC0PrwdET6cb2hnKA4Iv8StlUtRmOVlMzgttSrIftELtxTQmTcGq7CI3+TOVbcJlv
	 0vOs4zoPuB42MnuInoDnY9vRCsY9tNVxiSignHLD+xHYRBXO5FLxxQXJd/TT74PdiWVef
	 xjukI3oiGG6lJ8ksoaPsS5F6LEJIbbHFMbaju8o9JFPQeE7NlSIY14SSwNYyML5RqxanE
	 EmHxoCHpKRbaxNhx1GmSWRxBMB6eqUC8ogGprdh2FCZasOA8cR1bf6Yq3l01KwLKMEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983878;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:X-Mailer:Content-Type:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DNtmqzcBW+Vho4nGPuwcJJYYVPIKw8jcsDiDyGLs+aw=;
	b=ed3/RClK2/Pm8k9UrBARB596EwOiiNexg3vGARScBHtOhSoKawskQTi3qObhKkyjpPvH
	 oR5AnPst31M1Kqmn9/uf8RSmOD5f6XOgG7OLuzBf0quNfAhe8AL/Hf3Fdguq4QWHXP3KC
	 Dv9FrY6pGn8cPz7vX2x44JR4IP9C4beH7IHdqAlp8rQbDE4a+6blrQmQ98hjSgzE54vQL
	 b3ENz5wJiWmLa66ZvSQiQrC0IzZC/Ca07hmok/mtdz8wLHcnA/QBS/LPvwW3tcCrJcacg
	 lo/NlE2HMe10NVz1ndvZPVnpoVt0EZe36N1khNCJ6vuG0e94sij9ui/uS7xdCRgJpRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jcUb6fgs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79D74606A336;
	Tue, 22 Dec 2026 23:57:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jcUb6fgs
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797983878;
	b=FzYBjxNuddUL5XcPGJlrKBS+THJ0/HBE8s6JO98zqzeKtTJUZwNATN5iwfAD9dCW4DVC
	 Yy3byQdGhc2YudrWk6mBtJyMgWBXnhcTTLmTjwSyQpHdiM5jO1Rhf2d19UQ7LxDDIlLVg
	 u2Vl17Ed3s5iXfPDNDxn+bpsQOm927c5xvukJ2kkTOXwC0BBj6mSXPfjwso2zWE1pv53v
	 Nh1LptZLSjFimL6ii/nIiWHW8X0nGXWeX9D8QC9yy4eNorjzIfWW4okW+04BVpG6uays2
	 6qYv+SWxEZ/ezDDca2lUWONNkP0Qv3i+UvgH5aA1YUydeQFSZJuNMzO3a/0lI0XYs3g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797983878;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:X-Mailer:Content-Type:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DNtmqzcBW+Vho4nGPuwcJJYYVPIKw8jcsDiDyGLs+aw=;
	b=oVKBpJzqBrSyLg3n2w1FyUpCm0LYd8IzZe4mF7JflrptcDUlCZLje/KYvD7LYqVbfzza
	 JmdIyOeAuX8fs13R9MEaDEWYKoGebDRXN9MWbtlufU9W0y0t+WqeGD076tqVJbCLSxPQb
	 cAtEnM6mHYKLiaTHdsr0d9Cd8VOXNbOWhPhpQe80t+6wDDhBSvQM2cmlNZmucCm/5RZmx
	 kDGXYqwrztSAD1Mh21Bbnff1X56xBClCQErsk2yUrY+iYnEh5ETblzaO5jK6Uicg0wLPj
	 M4l4PUUXiuEeIaCQoOnfReakYe4aeqV8wvhrrrJ5wGNM2yV9ak5rw0eMlKHpUeRZMtA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B6AEC1F000DB;
	Tue, 22 Dec 2026 23:57:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797983878;
	bh=DNtmqzcBW+Vho4nGPuwcJJYYVPIKw8jcsDiDyGLs+aw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=jcUb6fgsrXWRiV4R5uP2brsK0zZorke3vDczYRA3sLn3yUWB7smeKZjVro+U3JtDI
	 Frj8TM4/Pv2Ia6PNNW0Rn1Z3SR8n2nyyyKySaIx82brtPxKj+MTxT4/dEmTZ/LbRce
	 W9r2Bhic/yf9z361TQ6paM2OM5IErlUuh3J/YdWsXhspz6ivqtxcpysnHqbLK/xfd7
	 VNHy2kBBsexL7elq4TUuRKRqISEkf+UovPUF6f5N1jINSpexxJgden8XikbZUSqmTs
	 ld2k6MulPfUy8HfeMRLJRbG5IM/3NWFBFNbIhiq1xYVNb7xtpAhcEI7Ys5aTSypJAe
	 +r12aGWbdAzkA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 47ACF56C27;
	Tue, 22 Dec 2026 23:57:57 +0000 (UTC)
From: Jialin Yang via B4 Relay <devnull+zeshimengxin71453.gmail.com@kernel.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org
Cc: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, 
 Arnd Bergmann <arnd@arndb.de>, Jianping Li <jianping.li@oss.qualcomm.com>, 
 Markus Elfring <Markus.Elfring@web.de>, 
 Jialin Yang <zeshimengxin71453@gmail.com>, stable@vger.kernel.org
Subject: [PATCH v4 2/2] misc: fastrpc: release unused remote heap on
 shutdown
Date: Wed, 23 Dec 2026 07:57:57 +0800
Message-Id: <20261222-fastrpc-reusable-cma-v4-2-061ab02e6c56@gmail.com>
In-Reply-To: <20261222-fastrpc-reusable-cma-v4-0-061ab02e6c56@gmail.com>
References: <20261222-fastrpc-reusable-cma-v4-0-061ab02e6c56@gmail.com>
X-Mailer: b4 0.16.0
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797983875; l=5918;
 i=zeshimengxin71453@gmail.com; s=20261218; h=from:subject:message-id;
 bh=mD3UkGHzI7Ss5kSvxS7kFlgDK+n/4CtwyFqo3DHkGnY=;
 b=NipWoEie3c7zCz2EH4l5V9mVGCP3rmAPrpN3sY2RMnh0I4oIaAy4EjtumAMaNwB3bu2HPDc/2
 +l+PhQpOsGmBuDORxpTl/UxGtpPdxXw7dlylGf5FcMa+EIZmTZhAeWx
X-Developer-Key: i=zeshimengxin71453@gmail.com; a=ed25519;
 pk=xGA/zC6CKBm/ULj4hGbl9eLGeKlmdx5kfHaEtEOCjVI=
X-Endpoint-Received: by B4 Relay for zeshimengxin71453@gmail.com/20261218
 with auth_id=1923
X-Original-From: Jialin Yang <zeshimengxin71453@gmail.com>
Reply-To: zeshimengxin71453@gmail.com
Content-Transfer-Encoding: 7bit

From: Jialin Yang <zeshimengxin71453@gmail.com>

fastrpc_init_reserved_mem() assigns the Audio PD reserved-memory region
to the DSP during rpmsg probe, but driver remove does not run on reboot
or power-off.  If the Audio PD never received the heap address, a warm
reset leaves the XPU assignment in place, so the next boot can hang when
the HLOS accesses pages still owned by the DSP.

Implement fastrpc_driver.drv.shutdown to return the unused Audio PD
reserved-memory region to the HLOS and free the coherent CMA allocation
for ADSP_DOMAIN_ID channels.  Because rpmsg_bus defines no bus-level
.shutdown callback, device_shutdown() waits for pending probes, blocks
new probes, acquires device_lock(dev) (serializing against probe and
remove) and invokes dev->driver->shutdown(dev).  This avoids adding a
reboot notifier to struct fastrpc_channel_ctx and closes the
probe-vs-reboot window where an asynchronous probe could miss the reboot
notifier chain.

Track whether the Audio PD ever received the heap with a monotonic
remote_heap_sent latch placed in the existing padding after
audio_init_mem (no struct size growth), set under cctx->lock when
fastrpc_init_create_static_process() first prepares to pass the heap and
never cleared on invoke failure: if fastrpc_internal_invoke() fails
after delivering the address (e.g. -ETIMEDOUT), shutdown must not revoke
XPU permissions from a potentially active Audio PD, while userspace can
still retry via audio_init_mem.  Both fastrpc_release_reserved_mem() and
fastrpc_init_create_static_process() serialize under cctx->lock so a
concurrent shutdown either detaches the heap before static init sends it
or leaves it assigned.

Fixes: 9e47ad9c562e ("misc: fastrpc: Allocate entire reserved memory for Audio PD in probe")
Cc: stable@vger.kernel.org
Signed-off-by: Jialin Yang <zeshimengxin71453@gmail.com>
---
Changes in v4:
- Replaced the reboot notifier (reboot_nb + register/unregister_reboot_notifier)
  with fastrpc_driver.drv.shutdown (fastrpc_rpmsg_shutdown()), closing
  the probe-vs-reboot race under device_shutdown() + device_lock(dev)
  and dropping reboot_nb from struct fastrpc_channel_ctx.
- v3: https://lore.kernel.org/r/20261220-fastrpc-reusable-cma-v3-0-7eae4da1d12b@gmail.com/

Changes in v3:
- Restricted reboot release to ADSP_DOMAIN_ID; added monotonic
  remote_heap_sent latch in existing padding; adopted scoped_guard.
- v2: https://lore.kernel.org/r/20261218-fastrpc-reusable-cma-v2-0-e7a1a8d46eef@gmail.com/

Changes in v2:
- Appended reboot_nb at end of struct fastrpc_channel_ctx; single-line
  Fixes tag.
- v1: https://lore.kernel.org/r/CAJ5MVFLC4jO_y3jLg2GEfLiUfBrrajr1hdxc_zKnzdx+v8UNPA@mail.gmail.com/

 drivers/misc/fastrpc.c | 28 ++++++++++++++++++++++++----
 1 file changed, 24 insertions(+), 4 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index fa63c68..3858cd7 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -322,6 +322,8 @@ struct fastrpc_channel_ctx {
 	bool valid_attributes;
 	/* Flag if audio PD init mem was allocated */
 	bool audio_init_mem;
+	/* Flag if the remote heap was ever passed to an Audio PD invoke */
+	bool remote_heap_sent;
 	/* Audio PD reserved remote heap region */
 	phys_addr_t remote_heap_addr;
 	u64 remote_heap_size;
@@ -1642,6 +1644,7 @@ static int fastrpc_init_create_static_process(struct fastrpc_user *fl,
 			pages[0].addr = cctx->remote_heap_addr;
 			pages[0].size = cctx->remote_heap_size;
 			cctx->audio_init_mem = true;
+			cctx->remote_heap_sent = true;
 			inbuf.pageslen = 1;
 			sent_heap = true;
 		} else {
@@ -2641,13 +2644,16 @@ static const struct of_device_id fastrpc_poll_supported_machines[] __maybe_unuse
 };
 
 static void fastrpc_release_reserved_mem(struct fastrpc_channel_ctx *cctx,
-					 struct device *rdev)
+					 struct device *rdev,
+					 bool skip_if_used)
 {
 	void *virt;
 	phys_addr_t addr;
 	u64 size;
 
 	scoped_guard(spinlock_irqsave, &cctx->lock) {
+		if (skip_if_used && cctx->remote_heap_sent)
+			return;
 		addr = cctx->remote_heap_addr;
 		size = cctx->remote_heap_size;
 		virt = cctx->remote_heap_virt;
@@ -2926,13 +2932,13 @@ err_depopulate:
 	spin_unlock_irqrestore(&data->lock, flags);
 
 	of_platform_depopulate(rdev);
-	fastrpc_release_reserved_mem(data, rdev);
+	fastrpc_release_reserved_mem(data, rdev, false);
 	rdev->dma_mask = NULL;
 	fastrpc_channel_ctx_put(data);
 	return err;
 
 err_free_data:
-	fastrpc_release_reserved_mem(data, rdev);
+	fastrpc_release_reserved_mem(data, rdev, false);
 	rdev->dma_mask = NULL;
 	dev_set_drvdata(&rpdev->dev, NULL);
 	kfree(data);
@@ -2958,7 +2964,7 @@ static void fastrpc_rpmsg_remove(struct rpmsg_device *rpdev)
 		fastrpc_notify_users(user);
 	spin_unlock_irqrestore(&cctx->lock, flags);
 
-	fastrpc_release_reserved_mem(cctx, &rpdev->dev);
+	fastrpc_release_reserved_mem(cctx, &rpdev->dev, false);
 
 	of_platform_depopulate(&rpdev->dev);
 
@@ -3037,6 +3043,19 @@ static const struct of_device_id fastrpc_rpmsg_of_match[] = {
 };
 MODULE_DEVICE_TABLE(of, fastrpc_rpmsg_of_match);
 
+static void fastrpc_rpmsg_shutdown(struct device *dev)
+{
+	struct fastrpc_channel_ctx *cctx = dev_get_drvdata(dev);
+
+	/*
+	 * Driver remove does not run on reboot or power-off. When the Audio PD
+	 * never received the remote heap address, return the region to the HLOS
+	 * so a warm reset does not leave XPU-protected pages behind.
+	 */
+	if (cctx && cctx->domain_id == ADSP_DOMAIN_ID)
+		fastrpc_release_reserved_mem(cctx, dev, true);
+}
+
 static struct rpmsg_driver fastrpc_driver = {
 	.probe = fastrpc_rpmsg_probe,
 	.remove = fastrpc_rpmsg_remove,
@@ -3044,6 +3063,7 @@ static struct rpmsg_driver fastrpc_driver = {
 	.drv = {
 		.name = "qcom,fastrpc",
 		.of_match_table = fastrpc_rpmsg_of_match,
+		.shutdown = fastrpc_rpmsg_shutdown,
 	},
 };
 
-- 
2.56.1



