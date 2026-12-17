Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507511;
	b=4LyWuI4jdXiAKJxC0QIpvqOvlG2entbt1vuZIRkEunZ9mC+ZqvhTw1uN7SRBOiq6YDix
	 7Az7KGQ79lXQLuS/e4agqbpzincFi4a2khHCAGjmA0vxDhqtMRNZsEN4T6++NfJ+J4Yyi
	 ZpLqjSQIW+tltqQrmYXo2IlD7Kg1cwvtA1Y2c/QkTM9Js0+XVziuU2f+ppU3134skFkPe
	 Mf3LNqJjP9maPHN4OTBEcH0kNFP+5ILcTv/GFUFw8h3NZlJEEMloV7CgjM7khAWEeXWLy
	 cAcwxBlFbi10n3jZWEQYKUECJgmqk/Z3wbcXK3o6Aurs74aflGwleni1Cik3u6vNauQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507511;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=02lsGl1WQGxpGv2KsjylM6rrUPEdHOnYersStYoriAs=;
	b=T10oDxLunX+m+cl/KGnSUl7G5KYri3y+8NkQc0M5xtgk2mTHshGlzpRquMwBxCpsm7L7
	 08oGgmsezIrl6yEmCCCgLIIqtPYCuif4/lJBadZuLw+zAgH7mese0daCC4TCNdlsL352z
	 2d7dghnh6SsWf1HWmGlLQUxATA8y0R5w6kTIi4dqmWghHt6bApK2xfFTy4/xjRw8HjBeJ
	 rD3du1/6szJeZA8JPw0z4P1IcB7DBbm5KYPTb3E1P7xNcR4DvYPX/XCvGxRCBUM7LJ7Ro
	 BKrUhpHOOnopk1EiKNlfNwn8t+yk88GH034rgDBLK1FqkJuPWmTu6J2eA2YkY2rCtXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P04xIFvI;
	arc=none smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF7E5606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 11:38:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF7E5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P04xIFvI
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3afdc36f3abso6283011fa.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 03:38:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797507509; x=1798112309; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=02lsGl1WQGxpGv2KsjylM6rrUPEdHOnYersStYoriAs=;
        b=P04xIFvIJjgKKzuD+wo56qGjR1L9wwCL809ty6WjJJQcNNmOJkrgcfJ5e9ErDnxpWa
         fgxe0Azm12rmRz+NYSm7ouYXiOg8Rxv21moGPZuqe1AaMhKkM66uu16V32G4uuWRIXkB
         S6XwYI7QywHPZUGn2a+BnToMmESaUzEjVTY9cgOFTCtzMpa4rCEPYen33+vajfV8HRXE
         YiGPfWh2eW8+pMeER9HW1zuGpVHIIzcRaCpHVd7l/ZXrOn6Mbl69xWL8MgTZP5FiAxuq
         eCI63rAG7xzjNnjZZG1jCPu+9w85kwDgIlK6q1DWnX6pNX+6sMNkESxHxBoBxAzVHIbf
         TnDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797507509; x=1798112309;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=02lsGl1WQGxpGv2KsjylM6rrUPEdHOnYersStYoriAs=;
        b=i1P1VsiV7pDnSXKnBhbGNaIHXbvxBP3bGv0fOE/AiENxOfsX0xNFU0VboEIHKAZvp5
         MvTpCBU3o6HLHr0IGR5jZ6+FfncjCxBf1V3+1AwOIRJ8i+z2AEonuwrWLDseFGUW7uD1
         qiB4i4uHvVCGX5iEt7SWDR+C0zImxi1SXmeG2vlFzl59lTnOgvF/3zKf+zO2nY4HshMo
         J7uPboKPRdubUlvEymk73LmYC2RyqDJS+aTz/8ER5UX9OC8qygtPNl/zTYCAhk6oLl3e
         K5/S2ISF+DMlq1D+XkUmnz103ku6sTf6neHvcOMACgMZCRJQBct/8MPA0xa3wdZVIFjK
         0/PA==
X-Gm-Message-State: AB4q+uFq5vrd6G6nHH5MFgFqXSKRKf0Ztikze+e1ouwE5QpI4pZunDkx
	rbrV0GQZWfSBuoeTu7IbonOX9CQ43DGHiHfy5//hT43JTa+d2DzogePFe04aru2Y
X-Gm-Gg: AZFdTZe3eJxV1gKj5NucrFWdI5c2wfG6JpAGMI/UAgADyQsjVFjnUBQnZkCJbAzwEwd
	Rw+TETT9FRHhJiDRJ7gqPWbK1W5tXZJinZLPuDWT8bsPCDBMVsrFYJxLRYV8OoUrmR2snEtEGCt
	NHDHDkSfEattB8zktgyezAnxK3inCTloDOw6hhENVwhWjwdfD4fnq3z3E9/bYEi90xgrCgrU/x2
	8HNzdZaisW+JGhsqHsRuBNaFZb/Gn4m1Vly+LGM3hZq+RqeNi0Pd9Pg15DsuDsrFC2HTeh2Boz0
	w32XsfwGVlXypI6ARsU/kFl62u53/JToEjW+5YTuMfQ4fsf2ektH9onVvmsCgdaDLJ6YGM6jnu7
	c3xcPb9gM/WJp4WdsCXkkPx01kE83BXveDGm8OJlY/yR8YXEKMCE0vz/SRG/cuDjIcvspCyAZiU
	NVYPlBsCDeVmVceNxQugsTETgZF4Yw14JL7u4BXMqRg+hnGWAkfL3xBqMyKIicEVjflK8V1NDsI
	j/lc4tU5iZg9YFHl51O2FuaJupc4IKGvXZ/txd2s/CekC0O9y1v/jAgk7oc68zd8M2bJyTYYs3d
	7vIXMNLMOGpqwr2RfW0MXhW3X3fUHCNT54WKyk2NHpYeCKaYF1du0GVYhm2BoE3uYjohuKPpXU1
	TExCWKkgOtGL0dtB6hw5+1OrqS1Fntpe3Fg==
X-Received: by 2002:a05:651c:996:b0:3ac:e902:f22d with SMTP id 38308e7fff4ca-3bba67a78ecmr3782241fa.27.1797507508560;
        Thu, 17 Dec 2026 03:38:28 -0800 (PST)
Received: from sc-mac-012.corp.sbercloud.ru ([188.191.29.26])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9dddb700csm12279301fa.11.2026.12.17.03.38.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 03:38:28 -0800 (PST)
From: Dmitry Kandybka <d.kandybka@gmail.com>
To: stable@vger.kernel.org
Cc: Yao Sang <sangyao@kylinos.cn>,
	linux-nvme@lists.infradead.org,
	Dmitry Kandybka <d.kandybka@gmail.com>
Subject: [PATCH v3 6.1] nvme: fix command effects log lifetime for multipath heads
Date: Thu, 17 Dec 2026 14:38:24 +0300
Message-ID: <20261217113825.48362-1-d.kandybka@gmail.com>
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
[Dmitry: dropped __guarded_by() usage (not available in this branch).
Removed changes to nvme_init_effects(), nvme_init_effects_log() and
nvme_check_ctrl_fabric_info() - these are not present in this version.
v2: moved fetch the effects log after nvme_init_subsystem()
and keeps subsys->lock;
v3: moved fetch the effects log under !ctrl->identified condition.]
Suggested-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Dmitry Kandybka <d.kandybka@gmail.com>
---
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

v1: https://lore.kernel.org/all/20261210180830.55685-1-d.kandybka@gmail.com

 drivers/nvme/host/core.c | 43 ++++++++++++++++++----------------------
 drivers/nvme/host/nvme.h |  2 +-
 2 files changed, 20 insertions(+), 25 deletions(-)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index f35165aa0bb7..c1e0b74e47b0 100644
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
@@ -3222,12 +3230,6 @@ static int nvme_init_identify(struct nvme_ctrl *ctrl)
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
 
@@ -3250,7 +3252,16 @@ static int nvme_init_identify(struct nvme_ctrl *ctrl)
 		ret = nvme_init_subsystem(ctrl, id);
 		if (ret)
 			goto out_free;
+		
+		if (id->lpa & NVME_CTRL_LPA_CMD_EFFECTS_LOG) {
+			mutex_lock(&ctrl->subsys->lock);
+			ret = nvme_get_effects_log(ctrl, NVME_CSI_NVM, &ctrl->effects);
+			mutex_unlock(&ctrl->subsys->lock);
+			if (ret < 0)
+				goto out_free;
+		}
 	}
+
 	memcpy(ctrl->subsys->firmware_rev, id->fr,
 	       sizeof(ctrl->subsys->firmware_rev));
 
@@ -5193,19 +5204,6 @@ void nvme_uninit_ctrl(struct nvme_ctrl *ctrl)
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
@@ -5218,8 +5216,6 @@ static void nvme_free_ctrl(struct device *dev)
 		blk_put_queue(ctrl->fabrics_q);
 	if (!subsys || ctrl->instance != subsys->instance)
 		ida_free(&nvme_instance_ida, ctrl->instance);
-
-	nvme_free_cels(ctrl);
 	nvme_mpath_uninit(ctrl);
 	nvme_auth_stop(ctrl);
 	nvme_auth_free(ctrl);
@@ -5253,7 +5249,6 @@ int nvme_init_ctrl(struct nvme_ctrl *ctrl, struct device *dev,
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

