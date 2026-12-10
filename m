Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796940495;
	b=UpIlgcTOahArIeaQKg36oloSIOw1r4AxhTW47EG5Qz7Zdv0VIBf9xqr/zv2PdrVSLdL+
	 t2pFrtIVsb6URlOHBS9hqviX22BCzkl8UNaOSyKe1ueLuyQhYKZLAB+40uP8m69k9cRtd
	 9qAy4Fo64m5CFn4KEJDNXle46Ky6zYOvDXf0zOYij13Vs1NCja8NCWkmP2cYLJzMjMoq3
	 Ryv9SLn4lvUjvZy8+wYPYOY5XduLv9ii2B5x4kokWeDY1uJEkCeb7VICSEYFmr1KjkDTD
	 0AUQLYxHlGWFvtfSyhuwg4kity6ETw7zFKWNdS0N0FG5LtLYaVzlHfemC4BfSFGVcng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796940495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=OmC13N5F/xKONGUcEYhMaGhame74LuEtUanetr+gJXQ=;
	b=MFzf+ZtkM5mE7cY2Dx8qqyrhl8l8o8OIEm9MG+0lIZOc5SFs7R3nz8RTLxd6JYSpTXak
	 9dyoqCVHjxpgCGMofSzQ3nmT75Izpny5Be7pH3gsCBS6k5FEnDcGtiNMt0pvhO7PUC9pK
	 wJYodDYQ7swQoYxqJOZNARzjX1hS5/D/uafmJuVVdrgWksdgbRL2S4EnnRrn4U7PhL+EN
	 VDLOmrl/w2OZI7OdyRJiTheG9dKbr96BSLvvMegK6wLdlw/R9fEcZPQjM1sEVdLpDIkDk
	 F1MjrYUWKu4JTKdyHt90uueLQVeFLCrK2xoHs59P++sTwwZMs7sSNkfkhmjT/jHrruw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jLrTI5Xc;
	arc=none smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E640A606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 22:08:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E640A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jLrTI5Xc
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3b0310a1be0so1091571fa.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 14:08:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796940493; x=1797545293; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OmC13N5F/xKONGUcEYhMaGhame74LuEtUanetr+gJXQ=;
        b=jLrTI5Xcmz1XJkVf//3QTdt59P2mM929peJPuBdUmlSGIZeb9MlYDNiPP7EB0c82r7
         mXwwWpRtk2AB1yFOEuRHpLs1MqmbuXftpn3z1cSfWBlfuDX+rtyXSg+qhRodDUEfP7Rg
         r8buLoTCraoFI/gYp7E6ZcGF0AMPsze3Eta5EALKYR0s+NcmiC1lr2Rni5ULXzVP5cft
         2iEZSb5WJeo/rpjV3v1InfCzfYZ3HN931K75O8irpK9AH0xHYyuawgF73Ww6QTfEU5MU
         Tl+P6GBKkZiaHSTUnuqcFUZ9NLHlYULFxIGecERFvLkIHIjDSEcckHcZiAvmeLIjMO7k
         /J7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796940493; x=1797545293;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OmC13N5F/xKONGUcEYhMaGhame74LuEtUanetr+gJXQ=;
        b=POwMa/IOomD1wNU0/165EhQZsrrmtsyBsLTk3tmZ3BAughu29BN03rVCm2N5xjBMSC
         /lMc214L9o01Ag5QHpuEjoGWlOcDLeqg4tGbGVuTM0dgcfhU83ybKNMGnZ8FI4t0Lynv
         2m0i3PYVCPo1rHeQCCToy9AbLWzoQbcRnxKXINDZMQs8FoW915kEMYGcCm3vVbmkdQgo
         lxMNm619U55C2zTpaUoMBIS/iZJMolq2uSf0I0dlj1vSAR1Xf3t8zook6ySzq8GxzYAP
         KwSOmoiYODMZCo3YlFmUKqQSxtfoNAqqjZjihtv7WLlI9Y8QxiPXiCUlvuNG1OPfiqPd
         AQyA==
X-Gm-Message-State: AB4q+uGU0eAB1GrNbLDOxQpYATzxg+73pLRmv7+M++kqq7zVziGxV/4D
	Q0E/JLlrcB22z33l/g6QDXDN8i86Y82TmrOd20b0iZ/WiYWD6TEAgqjg5K1sJb2Gn0E=
X-Gm-Gg: AZFdTZd3BbvD91ASyFsAASoTBDickflyh3/5e6a3xCOgH/ES5IIU+xJTYbUckZE34N3
	++DwHAo/sdH68GOjPsF38vLQod0MU2sjHK2MiArhtYmYFK+AAyPlMRq/rYolGvFpNumumT+K0EE
	wWkQdwCeqYGnShcqscFXw0nbJym4j8GLAGrHlrTvYpe0GrpYa78dCY5zWJOHZAk3QBiy6wd8ul6
	Z98w/+68nmNx5ffg3jAn7a1cNzdb+sZwBdN5ael9Q+EoMiL5QkqzoaNEmrur3AjWy4BOHw4KCd2
	ZpGJALNbReflzLorr6r2v5fVx4OUMTDxDXqpLY7n4VCclCLRCGth2nZQT/CUJlNY+D1mYvONefE
	1GnC2NoBZzLg8c9xduN4UWN7JMc3mqR6j+U4j4ipbclJ0VJnIod0bgwVrV7QHKgjfQeXI7w+jF8
	ffluW+ziLrntNTJzO6bbNHaYZcjXkyxq69k9wZSQtoEIeYS/iSU9J3ogtAU1YbPXIkhmm4JtCKC
	gXkcGh+/YZayGnQ3rv8rjr3VTJBMTmp0xO9NB8g8sYnSSd2EuTYtKciu9rTh3sesIWCbK8qw5eE
	pYCjP73Ur8W7/KSrYQeTn5tg3ngFYbnCsAZRqz0llfw=
X-Received: by 2002:a05:6512:b1d:b0:5c3:808f:8d5f with SMTP id 2adb3069b0e04-5c505575426mr128426e87.30.1796940492913;
        Thu, 10 Dec 2026 14:08:12 -0800 (PST)
Received: from sc-mac-012 ([188.191.29.26])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504a14af0sm145362e87.22.2026.12.10.14.08.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 14:08:11 -0800 (PST)
From: Dmitry Kandybka <d.kandybka@gmail.com>
To: stable@vger.kernel.org
Cc: Yao Sang <sangyao@kylinos.cn>,
	inux-nvme@lists.infradead.org,
	lvc-patches@linuxtesting.org,
	Dmitry Kandybka <d.kandybka@gmail.com>
Subject: [PATCH 6.12] nvme: fix command effects log lifetime for multipath heads (CVE-2026-98814)
Date: Fri, 11 Dec 2026 01:08:04 +0300
Message-ID: <20261210220806.89172-1-d.kandybka@gmail.com>
X-Mailer: git-send-email 2.54.0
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

From: Yao Sang <sangyao@kylinos.cn>

[ Upstream commit 72ece656abd4de8645a421fb482d7a11e6533a45 ]

KASAN reported a use-after-free when an I/O passthrough command was sent
through a multipath namespace head after the controller path that first
created the head had been removed:

  BUG: KASAN: slab-use-after-free in nvme_command_effects+0x192/0x200 [nvme_core]
  Read of size 4 at addr ffff888141b14400 by task nvme/19811
  nvme_command_effects+0x192/0x200 [nvme_core]
  nvme_cmd_allowed+0x7e/0x1b0 [nvme_core]
  nvme_user_cmd.constprop.0+0x1b5/0x450 [nvme_core]
  nvme_ns_head_chr_ioctl+0xf4/0x2a0 [nvme_core]

Move the log cache to the subsystem, with one entry per command set. Both
controllers and namespace heads hold subsystem references, keeping their
log pointers valid until subsystem release.

Fixes: be93e87e7802 ("nvme: support for multiple Command Sets Supported and Effects log pages")
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Yao Sang <sangyao@kylinos.cn>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Dmitry Kandybka <d.kandybka@gmail.com>
---
 drivers/nvme/host/core.c | 41 +++++++++++++++++++---------------------
 drivers/nvme/host/nvme.h |  2 +-
 2 files changed, 20 insertions(+), 23 deletions(-)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index 033225df1a21..a48d5f8344a8 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -2939,9 +2939,16 @@ static void nvme_release_subsystem(struct device *dev)
 {
 	struct nvme_subsystem *subsys =
 		container_of(dev, struct nvme_subsystem, dev);
+	struct nvme_effects_log *cel;
+	unsigned long i;
 
 	if (subsys->instance >= 0)
 		ida_free(&nvme_instance_ida, subsys->instance);
+	xa_for_each(&subsys->cels, i, cel) {
+		xa_erase(&subsys->cels, i);
+		kfree(cel);
+	}
+	xa_destroy(&subsys->cels);
 	kfree(subsys);
 }
 
@@ -3042,6 +3049,7 @@ static int nvme_init_subsystem(struct nvme_ctrl *ctrl, struct nvme_id_ctrl *id)
 	kref_init(&subsys->ref);
 	INIT_LIST_HEAD(&subsys->ctrls);
 	INIT_LIST_HEAD(&subsys->nsheads);
+	xa_init(&subsys->cels);
 	nvme_init_subnqn(subsys, ctrl, id);
 	memcpy(subsys->serial, id->sn, sizeof(subsys->serial));
 	memcpy(subsys->model, id->mn, sizeof(subsys->model));
@@ -3141,7 +3149,7 @@ int nvme_get_log(struct nvme_ctrl *ctrl, u32 nsid, u8 log_page, u8 lsp, u8 csi,
 static int nvme_get_effects_log(struct nvme_ctrl *ctrl, u8 csi,
 				struct nvme_effects_log **log)
 {
-	struct nvme_effects_log *old, *cel = xa_load(&ctrl->cels, csi);
+	struct nvme_effects_log *old, *cel = xa_load(&ctrl->subsys->cels, csi);
 	int ret;
 
 	if (cel)
@@ -3158,7 +3166,7 @@ static int nvme_get_effects_log(struct nvme_ctrl *ctrl, u8 csi,
 		return ret;
 	}
 
-	old = xa_store(&ctrl->cels, csi, cel, GFP_KERNEL);
+	old = xa_store(&ctrl->subsys->cels, csi, cel, GFP_KERNEL);
 	if (xa_is_err(old)) {
 		kfree(cel);
 		return xa_err(old);
@@ -3233,7 +3241,7 @@ static int nvme_init_effects_log(struct nvme_ctrl *ctrl,
 	if (!effects)
 		return -ENOMEM;
 
-	old = xa_store(&ctrl->cels, csi, effects, GFP_KERNEL);
+	old = xa_store(&ctrl->subsys->cels, csi, effects, GFP_KERNEL);
 	if (xa_is_err(old)) {
 		kfree(effects);
 		return xa_err(old);
@@ -3279,23 +3287,27 @@ static int nvme_init_effects(struct nvme_ctrl *ctrl, struct nvme_id_ctrl *id)
 {
 	int ret = 0;
 
+	mutex_lock(&ctrl->subsys->lock);
+	ctrl->effects = xa_load(&ctrl->subsys->cels, NVME_CSI_NVM);
 	if (ctrl->effects)
-		return 0;
+		goto out_unlock;
 
 	if (id->lpa & NVME_CTRL_LPA_CMD_EFFECTS_LOG) {
 		ret = nvme_get_effects_log(ctrl, NVME_CSI_NVM, &ctrl->effects);
 		if (ret < 0)
-			return ret;
+			goto out_unlock;
 	}
 
 	if (!ctrl->effects) {
 		ret = nvme_init_effects_log(ctrl, NVME_CSI_NVM, &ctrl->effects);
 		if (ret < 0)
-			return ret;
+			goto out_unlock;
 	}
 
 	nvme_init_known_nvm_effects(ctrl);
-	return 0;
+out_unlock:
+	mutex_unlock(&ctrl->subsys->lock);
+	return ret;
 }
 
 static int nvme_check_ctrl_fabric_info(struct nvme_ctrl *ctrl, struct nvme_id_ctrl *id)
@@ -4832,19 +4844,6 @@ void nvme_uninit_ctrl(struct nvme_ctrl *ctrl)
 }
 EXPORT_SYMBOL_GPL(nvme_uninit_ctrl);
 
-static void nvme_free_cels(struct nvme_ctrl *ctrl)
-{
-	struct nvme_effects_log	*cel;
-	unsigned long i;
-
-	xa_for_each(&ctrl->cels, i, cel) {
-		xa_erase(&ctrl->cels, i);
-		kfree(cel);
-	}
-
-	xa_destroy(&ctrl->cels);
-}
-
 static void nvme_free_ctrl(struct device *dev)
 {
 	struct nvme_ctrl *ctrl =
@@ -4857,7 +4856,6 @@ static void nvme_free_ctrl(struct device *dev)
 		blk_put_queue(ctrl->fabrics_q);
 	if (!subsys || ctrl->instance != subsys->instance)
 		ida_free(&nvme_instance_ida, ctrl->instance);
-	nvme_free_cels(ctrl);
 	nvme_mpath_uninit(ctrl);
 	cleanup_srcu_struct(&ctrl->srcu);
 	nvme_auth_stop(ctrl);
@@ -4903,7 +4901,6 @@ int nvme_init_ctrl(struct nvme_ctrl *ctrl, struct device *dev,
 
 	mutex_init(&ctrl->scan_lock);
 	INIT_LIST_HEAD(&ctrl->namespaces);
-	xa_init(&ctrl->cels);
 	ctrl->dev = dev;
 	ctrl->ops = ops;
 	ctrl->quirks = quirks;
diff --git a/drivers/nvme/host/nvme.h b/drivers/nvme/host/nvme.h
index 70cd76e32226..e983e53ee48c 100644
--- a/drivers/nvme/host/nvme.h
+++ b/drivers/nvme/host/nvme.h
@@ -350,7 +350,6 @@ struct nvme_ctrl {
 	unsigned long quirks;
 	struct nvme_id_power_state psd[32];
 	struct nvme_effects_log *effects;
-	struct xarray cels;
 	struct work_struct scan_work;
 	struct work_struct async_event_work;
 	struct delayed_work ka_work;
@@ -435,6 +434,7 @@ struct nvme_subsystem {
 	struct mutex		lock;
 	struct list_head	ctrls;
 	struct list_head	nsheads;
+	struct xarray		cels;
 	char			subnqn[NVMF_NQN_SIZE];
 	char			serial[20];
 	char			model[40];
-- 
2.54.0

