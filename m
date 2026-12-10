Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938643;
	b=S1BZGVUuiAvCA5lIk00J3Z3Mts+RXyj/qxAIwzNdLd0P7NEOgQwPxZxEAaHADO7H3vOd
	 anylaf9+2m3TnFQf1lUQVvpbJ7VYzVPRjfs/Bs+zbdw5zaAWaJq5oVaJPdUrGhmvQAA8D
	 ILmnJFwSBOLFQGLkoPHcWO+7KJsegKROGzQdkI1LzuS7dVY2V9BAOD4DFoNe90dyLn3SZ
	 tqIJHQNd1YUH0ZMITWHlh/ZLY34ze8kx/2JEX/6DdeDGRWl6rM7MdBIngxdycgT/ZnKPv
	 67qEx0jM3ptVGOTakFrPXpDr7AnGqqiBM0C7favcIS1UZOY1nwDSCTWhbo1BxLRIwwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=+cdfM2DJ3Y8ms7Dqq50kR/S+ER5TdBf43apcT4jFucM=;
	b=FGtRHjDJTVJqFgmq1rLey5WrlMAu503CySxsin+fzIgW/CVe/7SApTVtt8ci14PV1X4t
	 lLEpxNw3cQgYiyaqQtQ8UNEEPkcGnyzMjXsJPrGSh78KjWkNDFBJLD9TeYasUZElzzNLP
	 XXpaBTeNGMNrlbtO5tGZV2Av+GlxQfF/aIFBG3/hKu+LyWUWYMEXJkjPEaG7ahqKTnqZR
	 kAe/nK/6q1xU+CQ+kR4i73xtYpsb3Ha1+524Z5RZk4zrPt8bhT62VN6+P6dfMLYiCwdYl
	 SjR4sVQyIuiD5RMZszh6GfFf8IBl9anliI5zM6umWtvlupQZGDZAXR/8Uvo9z2zFotw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l1eibiRz;
	arc=none smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A58E606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 21:37:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A58E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l1eibiRz
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c39f13dde3so149556e87.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 13:37:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796938641; x=1797543441; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+cdfM2DJ3Y8ms7Dqq50kR/S+ER5TdBf43apcT4jFucM=;
        b=l1eibiRz7UQwlucMQw6W5ksnCkzcXavLdQs0IdY7CP3BB3AaLnxJHIFFKRkj50y5mr
         4uszkj9fpnpT/l+53EYKxRl22gMVTKbb33d7VYMc7mMwsMhXmZAAbpaQ5X+cQq2K7Qil
         kGNtBVbEP9QhD9psGKtITBIyAQRP6mqApjDygHQzn97x8n/rX2X6/Mj8hjaqQyFdY5qH
         J3En/0bzqQ4xCfwln3WRBdWxF9BgIdjhyb6+YjTsmlmJ9Wr5TkEiMxNQTw2NQkH1VtN4
         0ZQtokYao+6oL0DRE+qr0XSpmFLyoVpc7P26f8N4B4UdMFJ9OAZ/jsklROrLK2AwUNe5
         XZ/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938641; x=1797543441;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+cdfM2DJ3Y8ms7Dqq50kR/S+ER5TdBf43apcT4jFucM=;
        b=ripLj8vV5ZuMhYLDL3nvXwtfosh++bF0FInFZAa5q5Ba16j8+hrQUy8GBLqLX4yD7O
         sjA63p0E9rjQ7Zj872COVzkQ1JaFARmK0Emt0zbdpRWGkNeE/YL9AAqmaxqWZHrkq6Av
         Wov6YYbKok0TzfUIczxR1YXAUCF6p5/8kRzZrAw5jQELEeTYDCxAlWbDTEubwqM+WX/P
         /J59vw4vXlJo1AToK5qPHrukUZDPUUcZ0wej9v+0yWS6W6n3h2YwUJY7Ve1JV3dcMuSc
         2iBZtolMdUkyg7TKrn37nvfzYzXn+adiD9nznXaYD6p/GS7+GDOpxxNlWZxi1Hm950q9
         FTnQ==
X-Gm-Message-State: AB4q+uEEHP0dS8GLcOf4WUfgLilMmIoC/7p5Di8r8MQdbkbEpcZ0AdKi
	JyiAoPP4qmVXRxWZuTgD0XvO9G4mY5LSpV3GZinSJsIo7R2sVZzZW0fOHlH2XXtHX1c=
X-Gm-Gg: AZFdTZfyRnC+lKW0VpScgDnLcW7oq9+gPvMrY6/a/L7E7/xp+/FYgl9WLfieHmiR3/k
	uCpqjeBU6XTdwPNnVhHt77d75nQJ1yAx0dFb/1d2q6Ru8z46/Q8xjwtwfgBteEuZoq8jrKxbKMF
	jn3RGu5VVPdeziRmWibeLwVX3vCin5uzOgm0yCsJne3R0Ib5pztktc5AicPNIeEhJj89hPIaHYm
	AfSkngO8kVJTUBWtTwTywdwnTWtyyhwlN79Ee9PyZydXg2V9ITvvwavuOUL99hhRsQYkiiHSFU3
	KfQttRZ0vfuFnXC7aAPPNyuZcSzRYVtlg+2joaJwXGWueuTtpcPVZq/AGYEgpX1C8hoig2iC3Rf
	RN/qNP/l1vL1OMefGJr1O+l+ui3TexZQj8KWK4DyHC5uL6++lr1f+C8vxdbpaDxvzCE+4Ee7npt
	ju6S3arme9aIWaJ+QKDwT1lQAkG424/L4yM3LDp8D0Q6rgTsjlfJKE56tMIGx+uV+7GAn6YGoIm
	gQA8tYBQ7AV+IFAeQA+/gs0NvL3lkcSxdrNViZOurKBxsPY1Om0RHbZbdMPgsEQMez9tm/OQO0G
	WZ9k39YU3zUAh3+qUK8b90uvIdEs7kQFCITTbAEjPAU=
X-Received: by 2002:a05:6512:308e:b0:5c3:a142:bab4 with SMTP id 2adb3069b0e04-5c505571c0amr117464e87.16.1796938641239;
        Thu, 10 Dec 2026 13:37:21 -0800 (PST)
Received: from sc-mac-012 ([188.191.29.26])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504a55b26sm126511e87.70.2026.12.10.13.37.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 13:37:20 -0800 (PST)
From: Dmitry Kandybka <d.kandybka@gmail.com>
To: stable@vger.kernel.org
Cc: Yao Sang <sangyao@kylinos.cn>,
	inux-nvme@lists.infradead.org,
	Dmitry Kandybka <d.kandybka@gmail.com>
Subject: [PATCH 6.6] nvme: fix command effects log lifetime for multipath heads (CVE-2026-98814)
Date: Fri, 11 Dec 2026 00:37:16 +0300
Message-ID: <20261210213718.92823-1-d.kandybka@gmail.com>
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
 drivers/nvme/host/core.c | 42 ++++++++++++++++++----------------------
 drivers/nvme/host/nvme.h |  2 +-
 2 files changed, 20 insertions(+), 24 deletions(-)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index 1173f6460f05..c111c28408e0 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -2666,9 +2666,16 @@ static void nvme_release_subsystem(struct device *dev)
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
 
@@ -2769,6 +2776,7 @@ static int nvme_init_subsystem(struct nvme_ctrl *ctrl, struct nvme_id_ctrl *id)
 	kref_init(&subsys->ref);
 	INIT_LIST_HEAD(&subsys->ctrls);
 	INIT_LIST_HEAD(&subsys->nsheads);
+	xa_init(&subsys->cels);
 	nvme_init_subnqn(subsys, ctrl, id);
 	memcpy(subsys->serial, id->sn, sizeof(subsys->serial));
 	memcpy(subsys->model, id->mn, sizeof(subsys->model));
@@ -2868,7 +2876,7 @@ int nvme_get_log(struct nvme_ctrl *ctrl, u32 nsid, u8 log_page, u8 lsp, u8 csi,
 static int nvme_get_effects_log(struct nvme_ctrl *ctrl, u8 csi,
 				struct nvme_effects_log **log)
 {
-	struct nvme_effects_log *old, *cel = xa_load(&ctrl->cels, csi);
+	struct nvme_effects_log *old, *cel = xa_load(&ctrl->subsys->cels, csi);
 	int ret;
 
 	if (cel)
@@ -2885,7 +2893,7 @@ static int nvme_get_effects_log(struct nvme_ctrl *ctrl, u8 csi,
 		return ret;
 	}
 
-	old = xa_store(&ctrl->cels, csi, cel, GFP_KERNEL);
+	old = xa_store(&ctrl->subsys->cels, csi, cel, GFP_KERNEL);
 	if (xa_is_err(old)) {
 		kfree(cel);
 		return xa_err(old);
@@ -2969,7 +2977,7 @@ static int nvme_init_effects_log(struct nvme_ctrl *ctrl,
 	if (!effects)
 		return -ENOMEM;
 
-	old = xa_store(&ctrl->cels, csi, effects, GFP_KERNEL);
+	old = xa_store(&ctrl->subsys->cels, csi, effects, GFP_KERNEL);
 	if (xa_is_err(old)) {
 		kfree(effects);
 		return xa_err(old);
@@ -3015,23 +3023,27 @@ static int nvme_init_effects(struct nvme_ctrl *ctrl, struct nvme_id_ctrl *id)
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
 
 static int nvme_init_identify(struct nvme_ctrl *ctrl)
@@ -4504,19 +4516,6 @@ void nvme_uninit_ctrl(struct nvme_ctrl *ctrl)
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
@@ -4529,8 +4528,6 @@ static void nvme_free_ctrl(struct device *dev)
 		blk_put_queue(ctrl->fabrics_q);
 	if (!subsys || ctrl->instance != subsys->instance)
 		ida_free(&nvme_instance_ida, ctrl->instance);
-
-	nvme_free_cels(ctrl);
 	nvme_mpath_uninit(ctrl);
 	cleanup_srcu_struct(&ctrl->srcu);
 	nvme_auth_stop(ctrl);
@@ -4572,7 +4569,6 @@ int nvme_init_ctrl(struct nvme_ctrl *ctrl, struct device *dev,
 
 	mutex_init(&ctrl->scan_lock);
 	INIT_LIST_HEAD(&ctrl->namespaces);
-	xa_init(&ctrl->cels);
 	ctrl->dev = dev;
 	ctrl->ops = ops;
 	ctrl->quirks = quirks;
diff --git a/drivers/nvme/host/nvme.h b/drivers/nvme/host/nvme.h
index 3fe62836b7f2..83c66aefa0c2 100644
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
@@ -434,6 +433,7 @@ struct nvme_subsystem {
 	struct mutex		lock;
 	struct list_head	ctrls;
 	struct list_head	nsheads;
+	struct xarray		cels;
 	char			subnqn[NVMF_NQN_SIZE];
 	char			serial[20];
 	char			model[40];
-- 
2.54.0

