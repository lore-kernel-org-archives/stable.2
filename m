Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930826;
	b=J9y3CZBD2vyymPbKC/vPnjc1HRonNrENl+Qnkoo0p0vpr+e2nuEhKmEPmJw7Dss27Bdc
	 PnWw+TrbF9b0QEa9GDc2tnchpL+RM2eEkSrCGsinUTnznZa8cKyMjXObv7GQwuO35CTTC
	 oLcxC4BKmqCRZDuxtWAWguvAEAORbS3x7BH0wYBCUe5BzQLp6p1IB3KcosOPkvjBLoUay
	 gnPzzHs026mLUxK0ofS7bS9AnGCwYBfHWDvzG4v2gaAeciwnuAs35k/hpOq3XHex20YzI
	 TgRMmQu/ZlhBXsZuqUXR3yFcX9HHUUpNMPQQJKmphJlBZF01PJo9mVkATL9Bfd80x0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=j9ox7sc5pCIRhT9pug+g+8XNFoa82+gYOcGbG/zq7FA=;
	b=rm/4SqLO3vd3GZHEZhnyUx6d0qjdyxeoVC07SP6J0MHO8iF9jw5+SMzlkSYBctPYGzUp
	 wgnRLfCG63a9OKFLbKITRIRmDY7IbUc1dZHj2jXJ40h/u2K8XR2dl3J4m6aOvlJ/2lewe
	 ugKramL+zihrSRHPG9YRIYK6bkEVb3jkTAH8NutJIj3jJ1DKc6+T458/16Sy34u1JHCad
	 hsjlBuJACZGGXYCKCzPEju6+fmm4oaStvqA+8RGTIXmHLpiC2gY72UgNCYSRSry4XSf38
	 MT+XB5E98/NxJ8JI3Z/GTlNpqHi5o2lCRZU4El/EfN2dbEOdjuxuLc9NpYTdwlTcdPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="CBnX6P/M";
	arc=none smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60930606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 19:27:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60930606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CBnX6P/M
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3ace304021eso2122161fa.2
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 11:27:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796930824; x=1797535624; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=j9ox7sc5pCIRhT9pug+g+8XNFoa82+gYOcGbG/zq7FA=;
        b=CBnX6P/MAqXHdsmwLOTfIpzGiGsAEQPTQfftFNgRprLqR85vlAL9GwQvmzla09djXC
         e+kh9/x21mSQwDNCbMhPnZ807H2tjFTYhSHdrlnTk2xqPF5JYHykxxpYd8s3emgI1B+m
         uV37qQUU0SYiB35N5pk4UmXNetEyD1iRkNc3lMiPLTgA5AE57UpsxHxf9Gwe1fl3M1Qn
         a725QJRsNKRSfkz7U7DRpz/x4aPeVUNt7SKksR/PIeLmuo5BLBQl5Deor/+ikTzpQJjS
         SF0GDzGfjXtQ2nKcnDkxjiZg0YaWEYn6TPIvW9rd+EFxWhfU6SV1orY48s8tFRzg6nOd
         FyqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930824; x=1797535624;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j9ox7sc5pCIRhT9pug+g+8XNFoa82+gYOcGbG/zq7FA=;
        b=Jgq7MXM1L5UQV8khOrbjMgw0DZZRJmTVzvGsSrec2qTFqjQiiGQBVQYZAo3AQTTCxw
         EOUNkj2LxnspEKJojpEJ+b/+fHH3msJgqwmFQ7RzcAqjTuGvFTHNt/5hvmVqT898bu+5
         BiuYGdBHtqOlsFJmQXjCMsuEAQWWNXz83R7h4NuMj6kot5UO3SK+0qbDYaQ/n0uCD7Bz
         ytw4dZ5wtyB89ePZwNlgn8nseETd4TyWCN8v4POpBEC6s24Sht8cwRkzokflk2duoeVK
         qV2OX/QeOvLd3k5emLZOVJ06Ngtu+ofxDoAfzqclbFF6AmaGrvAlmclG6QEdSbO4NndA
         gziA==
X-Gm-Message-State: AB4q+uFffrL2QEACARTtRO7DUl/DaJUI1X9WerbUdWeZFQdy/KmuyHMs
	YZT9qtwH7gzg+UreouYW/XgOzurR3hz46f4/XCt9vAnpE4eLZtLkhpKXisdjGMSjR5g=
X-Gm-Gg: AZFdTZeeNAd4Vw5N8jEshSrKfUFPJ3bXi3StfKmONkOcfvBAB+0Iw0BW76AdEmv0q7J
	Pw/shFMaugEZluj1THMwoTiI0FNJETNfVKywN4PWTCpMM/t6JpmP8UfTamr3U8a+N6s27nc2j21
	sO1CUbW8KJmtdMPvbuiEnVWoMxGRHeERTWcAtJQLtqK1YV5Wd+gGt4VQbx37LLl12QUqhB3+7gd
	5QFCbAzvV/AvM4BILLF8caZXEnuXr+J7q5q8gE2ekQcMJ8b62GELYwe1KAwBz44hcf4Y/GuyKjy
	BALjfUiC7JZAmwUZfs7BEqh/UfFeehVfRWjDouAW6v4sD+KM7qhPQaAXi2d6zo4K27C943PRI3v
	NTodXPqX5Mle6rPLdGVJMV6pQOH2mcKloZ6A+S64PUc0iUX3sfgm9DEWRNR/Qer2intzglMR6wr
	u6/pBrDB2S7TqsEyWb9nSLvPhalg51MTxiAObdDkwt7nsZ/yQD+nFDmIVXnsIlDJLGuUge+VJS5
	kd8j2vJ5uhOStFML/+fzOwpJlzrjsiFj6R3rKJR3646F72mol5GP5HaPP8WhB03DOpT4a9xTqdS
	PBMCjoYvAhSRus6PQCNEqr8FPrt0CGEBd+jIdL9yyuA=
X-Received: by 2002:ac2:4e0b:0:b0:5c3:35fb:5679 with SMTP id 2adb3069b0e04-5c50559c662mr53727e87.37.1796930824337;
        Thu, 10 Dec 2026 11:27:04 -0800 (PST)
Received: from sc-mac-012 ([188.191.29.26])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504a14d97sm75413e87.29.2026.12.10.11.27.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 11:27:03 -0800 (PST)
From: Dmitry Kandybka <d.kandybka@gmail.com>
To: stable@vger.kernel.org
Cc: Yao Sang <sangyao@kylinos.cn>,
	inux-nvme@lists.infradead.org,
	Dmitry Kandybka <d.kandybka@gmail.com>
Subject: [PATCH 6.6] nvme: fix command effects log lifetime for multipath heads (CVE-2026-98814)
Date: Thu, 10 Dec 2026 22:26:59 +0300
Message-ID: <20261210192701.92147-1-d.kandybka@gmail.com>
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
[Dmitry: dropped __guarded_by() usage (not available in this branch)]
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

