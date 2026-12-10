Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926117;
	b=PWUsbwtK7jnzK/8uDMq96WkB4hscwjNGciuC41EF1bD/1nv9Jg0X7jZeGJxBwVIGgA7T
	 aJECO8Hc7eZp6hCsEquqpKUgit12AW9jiBu9jNX5RkRE46W2m/dDA+r7/E/hyNEK5pqJw
	 2MBqm1lauwymTtJc+9EdGjHjCKh/uH7W33T+PU/QvsZ9HJX2/sovwCeAICSjOkmXtwxEt
	 NeFE2bxWopHv+pQgGbAgzUdVm5eNCe6Ai89dN31TItosjF4sRhtojGSXL0y+T9ZMC2YK9
	 9HgBSpz4qWhuu7aX0vYZAoCOn54LbcUbC1JN+90lGn4YbGRNYrvRbiWR94/L8tKi8jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926117;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=80DzNUTLurvQvVA6r4eRwftBIAkUuS7KaydiDilUamw=;
	b=vgb7eRx0uJzYO4cKpal0LWy9NpMFSQZIpgo5SgGauOvCL2wNTuuycyRNQRq+YQBMKmi0
	 teYMndwfIbXzvPMUTqNE4oyNwwqdFqZqyTBZmTemKCSAJ1Z5KFdQHtr3sgHI+nZdnZxA8
	 lpo01+NqXS/Mkf14oQLC3RNw2Mj1Xyih+OAx2r22G8ejWKDIO/T/daKj7JkyUaRKKo9bo
	 Q/y8Mu5TMGgAvMVVBg8z2pmUJetJjmTIyxsPmakzogoX1Vfkh+EXPx7fzxyHXTaUrmbC6
	 mc0kh/knPyJEvprOoEGW0cyIPAhTHD1nCyPLveV+0KKtjHvFLZ/uG6os6aceWMpUJQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oxSeD0zB;
	arc=none smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8539606A68E
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 18:08:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8539606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oxSeD0zB
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c39fd557d5so1897909e87.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 10:08:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796926114; x=1797530914; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=80DzNUTLurvQvVA6r4eRwftBIAkUuS7KaydiDilUamw=;
        b=oxSeD0zBdK5rgtd7w5NIdlrNUzJDjtcu7opfXE6AIGBzdHLFPDma8BVpORppOH/x62
         Jx84y5I0lLyNyTd8QiqJa79jcxsnQQJ5czYYqLoEsMrcsPaBeEOGuE3vjIeJ6Go3wj1Y
         Try/gRGvHShtw3j4SrKNgwhPei2fEtBf3wZOsi/dSxbE/7vX8FJNiQ8Bs9F/86zwMKSi
         FRrrnCa8cvkYaMdEX3ckqi21CKP00jWO81gBCWubCQWT87HcUHwKoKsdtHrQJNPG+sW8
         yScwZ98ePSyivTidlQ+d8MJVABEIaExuSM0wgfJFs8PFw9lWLQuOFwK8nLH/dt+PRtf+
         1mLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796926114; x=1797530914;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=80DzNUTLurvQvVA6r4eRwftBIAkUuS7KaydiDilUamw=;
        b=h6ZfHiDwthMqSR+NrWoaDbdB6MTQKLb8GPnYzKYntkqVSGBHk5QYtkeralgBX2veO2
         eGeYRfN2tP3FjvR0Zod1L+/1w14guHLt2XsMk3X0ApXvoGKLEFHpnSiFPOy0fxdEUDZk
         KMehASJRmF/35Zzg+z/xMl/MgZ17AK5wspQfk3kfwRRLfFIMOwE90ValKda/+5uf6ajB
         VWLFBzoGYiVR2KJgC4165xM2N3Yjh4NDsXvu/5Ytscs6sIgpSgU2KffHXOBiWrc02Pef
         yaaw8gDs6h9nSyQCjwz8h+wq7x7vqyFyBOTMdn62eZJ0NPIWPlNRXhFsfmQaw3j6sdOm
         VNMA==
X-Gm-Message-State: AB4q+uEoBcsLx3kOrBWHmZtBb04Qea6ahVkH9f76kZpr7/sQBKXRNxlN
	1gmaDb/PDrFCxT69NE7fc3+b31ixixiaIF+KQcYCnPm9XNYILxnaFEdzmJd4oLkIzoc=
X-Gm-Gg: AZFdTZcWLR1MDsGrSflxFly8+XwjZIRi2hOgyxuemfU6M+oohAdAPwf45Sp1JFzNBsw
	GdBmMw8Kp7/szLCJc8NZVZZUK2Y8pEEQv1eTY6z+bTegKIZOdOomJ/1/VCXP89BHUNwzAPKulyt
	RwcK/jw8CLctg9hsA2hFYolEA6cBSl6/o/tWJ2uTG/FQXYyYloRuz/qsluGF91JGKKwXVv5UJDp
	ryX65kTm7jNEvUSyocvyzRXSYaUdvbgY5Yaz464ViEXJ5VOPZtSHQWhWY0bRsSu2NkCxqkwtWQh
	oZyEp/MCfJFwlxOg/q+eaS6J/AY8RFfMleXG0boik5sB1dlh/bJdNtYkBnDfT+PshWNXQYVjoPl
	pXVJE4lCQ38gV2XrqR+UHBU3vu7O0WVsTGw0uulcFMYFucPpECTxqdRDq1citu+Bd/yebV/0py3
	hXyOmj1ZTTK6ODxxSFh+hR8vKOPKa3+HirDxKHB4oEX07Le/ChZZhhNI+v2VP94+6Y0U4kIY1fe
	YOe0tOltC1G8FcDOjiXHmKiKsdLCz+1qmVGdTTzx+VuPKr/etRxeBcudWgyWfFGy22IYr0VqIEC
	JXm/mhYjqZnflTY0q5xNNcSm2JGnE+DvDQzRQcuV+Xg=
X-Received: by 2002:a05:6512:224b:b0:5c3:9b2e:745 with SMTP id 2adb3069b0e04-5c5055a7428mr6319e87.49.1796926113722;
        Thu, 10 Dec 2026 10:08:33 -0800 (PST)
Received: from sc-mac-012 ([188.191.29.26])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504754858sm52766e87.2.2026.12.10.10.08.32
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 10:08:33 -0800 (PST)
From: Dmitry Kandybka <d.kandybka@gmail.com>
To: stable@vger.kernel.org
Cc: Yao Sang <sangyao@kylinos.cn>,
	linux-nvme@lists.infradead.org,
	Dmitry Kandybka <d.kandybka@gmail.com>
Subject: [PATCH 6.1] nvme: fix command effects log lifetime for multipath heads (CVE-2026-98814)
Date: Thu, 10 Dec 2026 21:08:29 +0300
Message-ID: <20261210180830.55685-1-d.kandybka@gmail.com>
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
Signed-off-by: Sasha Levin <sashal@kernel.org>
[Dmitry: dropped __guarded_by() usage (not available in this branch),
removed changes to nvme_init_effects(), nvme_init_effects_log() and
nvme_check_ctrl_fabric_info() - these are not present in this version.]
Signed-off-by: Dmitry Kandybka <d.kandybka@gmail.com>
---
 drivers/nvme/host/core.c | 28 ++++++++++------------------
 drivers/nvme/host/nvme.h |  2 +-
 2 files changed, 11 insertions(+), 19 deletions(-)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index f35165aa0bb7..dbcfd3c13625 100644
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
@@ -5193,19 +5201,6 @@ void nvme_uninit_ctrl(struct nvme_ctrl *ctrl)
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
@@ -5218,8 +5213,6 @@ static void nvme_free_ctrl(struct device *dev)
 		blk_put_queue(ctrl->fabrics_q);
 	if (!subsys || ctrl->instance != subsys->instance)
 		ida_free(&nvme_instance_ida, ctrl->instance);
-
-	nvme_free_cels(ctrl);
 	nvme_mpath_uninit(ctrl);
 	nvme_auth_stop(ctrl);
 	nvme_auth_free(ctrl);
@@ -5253,7 +5246,6 @@ int nvme_init_ctrl(struct nvme_ctrl *ctrl, struct device *dev,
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

