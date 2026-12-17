Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797548684;
	b=b7CJN9aMpWufyv41SsAVMsap1tYyK1VYJckhFy9r6qfKsgYPWHWXCWl2dBgSmYNczuUL
	 xb8O+0yZIPhBnDL9eTr0caeXYTTbRruwGG6QymSS9R5mxs/dkBLIqY5DLYA1iyys4CDMb
	 aKF9csTjaPCwm2pO9KH9ZBKQzVbmYOKT+ZA2TSXEX6I/f2rhuo0B8F58aQj/vMHCTMWZ6
	 3KpjPt5SKoGzml+QtzeGsFjliV8OAQb+eZ5QIlJcwIFT3GJ391zkBtlB1Q57g6Tep17dS
	 ct8y6suRA6MMCdeQz1txt9iJj6OqxcbRPB9AilP37AyxzjsfL/0H2i0xe/XT5CWkk/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=0EMR+ZQhvOCwShdT8fPGWhSbrz05e0qKv1HMhozNZgo=;
	b=NaQuKGL6GBiFwCXNM6Yz8lV7JvpKHsjAxYzAyNx42szFDT3S7qYc8tK5bXn6OLxDIw82
	 EtMATf3+pYMnBdBw8H7O36Z68Iy6Nx+ZgXRoJ8C5dxcCvG6gSuhqTxLbsZxeZ0EAVoUpe
	 ej2tSuAx3GLIc31G/K83q8VT2mHAHPIDp2QAQAqa/Z4CvAiNYctGol+3rV2B+U2eVlpQ/
	 sBCd6KDRuPvnC+nmA9b+kml92KYc1jNyerpBSC6CYfI6RvQyp3U1NctKk4dQtd7/M2kDF
	 Ccuc0aLMDE8GD+dy3rYhawL5lJTEI7CTM8s/qprwCs2m2txg2IllrKG1A5cRgWu4Www==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zjqj2D95;
	arc=none smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F96B606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 23:04:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F96B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zjqj2D95
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3b023d545d6so11124021fa.3
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 15:04:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797548682; x=1798153482; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0EMR+ZQhvOCwShdT8fPGWhSbrz05e0qKv1HMhozNZgo=;
        b=zjqj2D954gsI9h0kpqIJnF9zFqzFiA1aKOWx3KI3Vohx4P1UrOFRlbPNLA8EdPbrY5
         U377GHm8SDQgKPg7VU3nWSokO6CXpB/4lJCbCSkNPY2nVokD9SVIRDffDAqKFG4pksSX
         2TipKCYnlAQyoX3USFOm5ChrEvYCQJHUA4d+nVH6Z7UOVCUTfF8QCAxHZjtRQOIJCC6t
         8LBdQAT7W3LsBTFa2rX2K4yPJ8J99IQfkyMBECzLG1kXxA8j1NNPxfZDvT1KHBOMtvao
         xercjo+QK+6RAho1b7VMPEmR+9kPm6GG/aYWzdNAsdMqIdM44i3LHMS/Vi4gKNGReGk9
         BmJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548682; x=1798153482;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0EMR+ZQhvOCwShdT8fPGWhSbrz05e0qKv1HMhozNZgo=;
        b=RKzGXOt4fuipEDSQPYfa2opBHdOzHRCXzMGKF278vy3jNYkwDHRS2QePUnnnxhigQc
         rAF/F+ZnQ/IUKemrpcz/nm5QxGQJYh0safMwQYVhtUrovcrml0Folv7b+DTDtDjHtAuL
         CRWlAr29sF+aZPEPGDLkOkdmXoyvlTPHv1PKivr3oKWMe5FfmiPDpOorgd6pbJkfiBi5
         92PhMu2j0wKBmKRvQ3R1Q463XNZeNYcFBzpQFJedSKuXhm1QvhPplrINKWsUrH8mTd4H
         g9wO1IPxjm5kjjDCXWmK4/rnTIcyDGASWJOfvdJ/PPVkaDf3K3UdaeBJkoq0xlSiASwV
         z6vQ==
X-Gm-Message-State: AB4q+uGHCrpD4oJ9YxIM5jX3CwG8WV+ZunnIQzSRa1bKHznMcjphvQgO
	6k3r0Pzo0iD4GlLj32PT2kHiFZjAx4duVWk8RNeP0SDxHVaKkMVb2DBWqqW8FcsV
X-Gm-Gg: AZFdTZcsl3PDxJlctF1hKVaUNwZ5yqop2j4nDjCIvDGsQDBn9uH04IbSSYOBN6PxAup
	JcKB6gppIBZqzAAOs2s/1+E5wDDJsx6tWA/XZpj6Je4aj5C2b0xzGTSH5fJHF37KoaLQFSVorXl
	QEG7EbZJMFuAooKfUjczR6Jw1w3u754SXqwbuCh4Oa57d6oe9IdleywNnv2SHY1FfCCVs6NxQbj
	WLgezbUSvewr33mSuFr33Og6gntyJb0rjQwSKuP6eOw1bY/iSfZKCvhiEMsov1PWmyJOhA4wlYi
	NwELO2jIlG7rk1tRjloA9zzYLbCZ1YGJZBrGan29G9R95kUbgHTjrf0PvQAd1kUxs0j2tBe6vwY
	iWybGi/A1wf17XgELVj26cvsqc85o9S/lMaIv8L50OxUQUfg5vnrHmianXdbGsLLR57jy4zCM0v
	pEzXA9jhcdPAyzQqVGOh1Szd8bL1OZCk25cIa/NlzBiKf9i2AiRm7v0TtVOnI8h7dxUPemDJpnm
	jlm+DW1f71NqPy0fZs1OhCZ7J2zl4XFvQLCNJdxWNGWob2RjfZsrwx+qh0Nng1dtUYGm+uah9uB
	1pU2mIIj/5fojrQCGIQg8et3k3TK52QiMB+9GvEL6W6SZHgsar0J7LWEeGWJwY9J
X-Received: by 2002:a05:6512:65dc:20b0:5c1:44ea:cfa8 with SMTP id 2adb3069b0e04-5c55af0a82dmr721542e87.47.1797548682010;
        Thu, 17 Dec 2026 15:04:42 -0800 (PST)
Received: from sc-mac-012 ([188.191.29.26])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54d8b541dsm1308145e87.71.2026.12.17.15.04.39
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 15:04:40 -0800 (PST)
From: Dmitry Kandybka <d.kandybka@gmail.com>
To: stable@vger.kernel.org
Cc: linux-nvme@lists.infradead.org,
	lvc-patches@linuxtesting.org,
	Dmitry Kandybka <d.kandybka@gmail.com>
Subject: [PATCH v4 6.1] nvme: fix command effects log lifetime for multipath heads
Date: Fri, 18 Dec 2026 02:04:36 +0300
Message-ID: <20261217230438.70398-1-d.kandybka@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210180830.55685-1-d.kandybka@gmail.com>
References: <20261210180830.55685-1-d.kandybka@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
Signed-off-by: Sasha Levin <sashal@kernel.org>
[Dmitry:
 - Dropped __guarded_by() usage (not available in this branch).
 - Removed changes to nvme_check_ctrl_fabric_info() - is not present
   in this version.
 - Removed the call to nvme_init_known_nvm_effects() from
   within nvme_init_effects() - is not present
   in this version.]
Suggested-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Dmitry Kandybka <d.kandybka@gmail.com>
---
Changes in v4:
- Added nvme_init_effects() and nvme_init_effects_log() functions.
  Initializes `ctrl->effects` with zero values ​​stored in `subsys->cels` 
  when the `nvme_get_effects_log()` call fails during the initial 
  invocation of `nvme_init_identify()`.
- Removed nvme_init_known_nvm_effects() call from nvme_init_effects() 
  function, as this function does not exist in the 6.1 release.
- Added lvc-patches@linuxtesting.org list to CC.

Changes in v3:
- Moved the call to nvme_get_effects_log() into the first 
  nvme_init_identify() call, as effects log configuration remains 
  unchanged while the controller is connected.
  
Changes in v2:
- Moved nvme_get_effects_log() call after nvme_init_subsystem() in
 nvme_init_identify(). (suggested by Sasha Levin)
- Added subsys->lock protection around nvme_get_effects_log() to avoid
 avoid the leak. (suggested by Sasha Levin)
- Deleted (CVE-2026-98814) label in subject.
- Added linux-nvme@lists.infradead.org list to CC.

v3: https://lore.kernel.org/all/20261217113825.48362-1-d.kandybka@gmail.com
v2: https://lore.kernel.org/all/20261217083801.23066-1-d.kandybka@gmail.com
v1: https://lore.kernel.org/all/20261210180830.55685-1-d.kandybka@gmail.com

 drivers/nvme/host/core.c | 84 ++++++++++++++++++++++++++++------------
 drivers/nvme/host/nvme.h |  2 +-
 2 files changed, 61 insertions(+), 25 deletions(-)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index f35165aa0bb7..aa192f1050d3 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -2849,9 +2849,16 @@ static void nvme_release_subsystem(struct device *dev)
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
 
@@ -3021,6 +3028,7 @@ static int nvme_init_subsystem(struct nvme_ctrl *ctrl, struct nvme_id_ctrl *id)
 	kref_init(&subsys->ref);
 	INIT_LIST_HEAD(&subsys->ctrls);
 	INIT_LIST_HEAD(&subsys->nsheads);
+	xa_init(&subsys->cels);
 	nvme_init_subnqn(subsys, ctrl, id);
 	memcpy(subsys->serial, id->sn, sizeof(subsys->serial));
 	memcpy(subsys->model, id->mn, sizeof(subsys->model));
@@ -3120,7 +3128,7 @@ int nvme_get_log(struct nvme_ctrl *ctrl, u32 nsid, u8 log_page, u8 lsp, u8 csi,
 static int nvme_get_effects_log(struct nvme_ctrl *ctrl, u8 csi,
 				struct nvme_effects_log **log)
 {
-	struct nvme_effects_log *old, *cel = xa_load(&ctrl->cels, csi);
+	struct nvme_effects_log *old, *cel = xa_load(&ctrl->subsys->cels, csi);
 	int ret;
 
 	if (cel)
@@ -3137,7 +3145,7 @@ static int nvme_get_effects_log(struct nvme_ctrl *ctrl, u8 csi,
 		return ret;
 	}
 
-	old = xa_store(&ctrl->cels, csi, cel, GFP_KERNEL);
+	old = xa_store(&ctrl->subsys->cels, csi, cel, GFP_KERNEL);
 	if (xa_is_err(old)) {
 		kfree(cel);
 		return xa_err(old);
@@ -3209,6 +3217,51 @@ static int nvme_init_non_mdts_limits(struct nvme_ctrl *ctrl)
 	return ret;
 }
 
+static int nvme_init_effects_log(struct nvme_ctrl *ctrl,
+		u8 csi, struct nvme_effects_log **log)
+{
+	struct nvme_effects_log *effects, *old;
+
+	effects = kzalloc(sizeof(*effects), GFP_KERNEL);
+	if (!effects)
+		return -ENOMEM;
+
+	old = xa_store(&ctrl->subsys->cels, csi, effects, GFP_KERNEL);
+	if (xa_is_err(old)) {
+		kfree(effects);
+		return xa_err(old);
+	}
+
+	*log = effects;
+	return 0;
+}
+
+static int nvme_init_effects(struct nvme_ctrl *ctrl, struct nvme_id_ctrl *id)
+{
+	int ret = 0;
+
+	mutex_lock(&ctrl->subsys->lock);
+	ctrl->effects = xa_load(&ctrl->subsys->cels, NVME_CSI_NVM);
+	if (ctrl->effects)
+		goto out_unlock;
+
+	if (id->lpa & NVME_CTRL_LPA_CMD_EFFECTS_LOG) {
+		ret = nvme_get_effects_log(ctrl, NVME_CSI_NVM, &ctrl->effects);
+		if (ret < 0)
+			goto out_unlock;
+	}
+
+	if (!ctrl->effects) {
+		ret = nvme_init_effects_log(ctrl, NVME_CSI_NVM, &ctrl->effects);
+		if (ret < 0)
+			goto out_unlock;
+	}
+
+out_unlock:
+	mutex_unlock(&ctrl->subsys->lock);
+	return ret;
+}
+
 static int nvme_init_identify(struct nvme_ctrl *ctrl)
 {
 	struct nvme_id_ctrl *id;
@@ -3222,12 +3275,6 @@ static int nvme_init_identify(struct nvme_ctrl *ctrl)
 		return -EIO;
 	}
 
-	if (id->lpa & NVME_CTRL_LPA_CMD_EFFECTS_LOG) {
-		ret = nvme_get_effects_log(ctrl, NVME_CSI_NVM, &ctrl->effects);
-		if (ret < 0)
-			goto out_free;
-	}
-
 	if (!(ctrl->ops->flags & NVME_F_FABRICS))
 		ctrl->cntlid = le16_to_cpu(id->cntlid);
 
@@ -3250,7 +3297,12 @@ static int nvme_init_identify(struct nvme_ctrl *ctrl)
 		ret = nvme_init_subsystem(ctrl, id);
 		if (ret)
 			goto out_free;
+		
+		ret = nvme_init_effects(ctrl, id);
+		if (ret < 0)
+			goto out_free;
 	}
+
 	memcpy(ctrl->subsys->firmware_rev, id->fr,
 	       sizeof(ctrl->subsys->firmware_rev));
 
@@ -5193,19 +5245,6 @@ void nvme_uninit_ctrl(struct nvme_ctrl *ctrl)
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
@@ -5218,8 +5257,6 @@ static void nvme_free_ctrl(struct device *dev)
 		blk_put_queue(ctrl->fabrics_q);
 	if (!subsys || ctrl->instance != subsys->instance)
 		ida_free(&nvme_instance_ida, ctrl->instance);
-
-	nvme_free_cels(ctrl);
 	nvme_mpath_uninit(ctrl);
 	nvme_auth_stop(ctrl);
 	nvme_auth_free(ctrl);
@@ -5253,7 +5290,6 @@ int nvme_init_ctrl(struct nvme_ctrl *ctrl, struct device *dev,
 	spin_lock_init(&ctrl->lock);
 	mutex_init(&ctrl->scan_lock);
 	INIT_LIST_HEAD(&ctrl->namespaces);
-	xa_init(&ctrl->cels);
 	init_rwsem(&ctrl->namespaces_rwsem);
 	ctrl->dev = dev;
 	ctrl->ops = ops;
diff --git a/drivers/nvme/host/nvme.h b/drivers/nvme/host/nvme.h
index 338f98b45c89..5592f17a1411 100644
--- a/drivers/nvme/host/nvme.h
+++ b/drivers/nvme/host/nvme.h
@@ -327,7 +327,6 @@ struct nvme_ctrl {
 	unsigned long quirks;
 	struct nvme_id_power_state psd[32];
 	struct nvme_effects_log *effects;
-	struct xarray cels;
 	struct work_struct scan_work;
 	struct work_struct async_event_work;
 	struct delayed_work ka_work;
@@ -409,6 +408,7 @@ struct nvme_subsystem {
 	struct mutex		lock;
 	struct list_head	ctrls;
 	struct list_head	nsheads;
+	struct xarray		cels;
 	char			subnqn[NVMF_NQN_SIZE];
 	char			serial[20];
 	char			model[40];
-- 
2.54.0

