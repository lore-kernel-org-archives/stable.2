Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796361493;
	b=Oy/SAE5Shfxbj/mtde5lliNvf+MALmR6Pk6+eLY+IxTFY7QbbZ60zvldhc/HqgzR4nSA
	 m5/4WoKf6e2wl/8LfWjYVyRIHmT7nqm5VwXtRzu/ND38Ylwz5sOyfN9uoO10KeIbU9xwk
	 695g/KcUCg137Hp5SV1QAbnLov6lvAoGL6mphq0g2dAIOa2ygUsjfdBorWeu1bCEKUMpv
	 55Px7UbI25EhA0Udc0szZA1cNC1SRw9Ah5G1zsb9/HiWUdfqkwNoCJ3HTIBwvYNPoQhF5
	 SSNJvJRCjyRA6OGsNWvEOFAITyMteWHdy12+vebe1gFXYNQDQzd8m14lPfpexsm6mAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796361493;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=3SKM7R7No3mBFLEN3ckjtFxbo6Dn8T9U22FHRlVLl88=;
	b=r4YD9nS5xHYQU/gJ+KKPQbmY+tWYUmq/sUQVNDcJUBXbPlCsbeoz2PpARgYbwJDRHOpQ
	 EClrawjluvFPpuctpdq/3i0hDijGMbJmXfXztKI6DYPuFJEKOcGggnZpcFerxMN2Ajorw
	 /n0NoJCoqGD9ZfnvbTH7cQ2RzCtOawzmE181PL0D0MtRSTyeN/bQDKlIMNehbsteNknae
	 FJH1O15bESX6rvi7+OF93g5rYsLjzWmtmJ7mEjlBvnmfcUcnbAElEkKBIFJG4d9CkP4bc
	 zDvl+NM2DFiA8CiOtuOECmx9xjulGcS0Y/lMJywEwQohaINwRkSJ3RvcuMoWngpkMpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WV2GIH1q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27990606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 05:18:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WV2GIH1q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CBF41F000C2;
	Fri,  4 Dec 2026 05:18:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796361493;
	bh=3SKM7R7No3mBFLEN3ckjtFxbo6Dn8T9U22FHRlVLl88=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WV2GIH1qBB8rpJTdrfiZ81/t5wfriOuWUH8PI0TkQ6nqv8jQ7bnJbXJzVtK5OchVc
	 6NkD88iyL3t2sZrB56SBjnYvtfEJD8X7Y0iiVCSc4IG5n4TKHCwHC4j6l7/spkdnxh
	 fSFfRTmcjCfzi9/Vs3tR248RkMQaFNN8/CyPZI30HRIOsAjpUrJfC/KEAUYRY5cEZQ
	 wR87bmRpaw1KfFRjXD3Va+MO6CI+z939Rog/36CTxec8/Oz5B1vZ0DfLsK3sGajejV
	 UcjDIVsLlFNE8Rjcj8qwNv8dxP0M8GcrKAsicmeYR5oA8/LhPUMi2zwXbGTVaqxgYv
	 Yhg00RE+nIzwQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Stanley Jhu <stanleyjhu@google.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Peter Wang <peter.wang@mediatek.com>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] scsi: ufs: core: Introduce ufshcd_rpm_resume_and_get() helper
Date: Fri,  4 Dec 2026 00:18:11 -0500
Message-ID: <20261204051743.2749711-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120213-scapegoat-fidgety-cb7e@gregkh>
References: <2026120213-scapegoat-fidgety-cb7e@gregkh>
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

From: Stanley Jhu <stanleyjhu@google.com>

[ Upstream commit cbab12e5b4a7f49d5add4301de275351269cd431 ]

ufshcd_clkscale_enable_store() and ufshcd_auto_hibern8_update() resume the
UFS device W-LUN with ufshcd_rpm_get_sync() and ignore its return value.

For clkscale_enable:

 1. The W-LUN is runtime suspended and clock scaling is disabled.
 2. User space writes 1 to clkscale_enable.
 3. ufshcd_clkscale_enable_store() calls ufshcd_rpm_get_sync().
 4. The W-LUN runtime resume fails and the W-LUN stays suspended.
 5. ufshcd_rpm_get_sync() returns a negative errno, which is ignored.
 6. ufshcd_clkscale_enable_store() enables clock scaling and resumes
    devfreq while the W-LUN is still suspended.

For auto_hibern8:

 1. The W-LUN starts a runtime suspend.
 2. User space writes a new value to auto_hibern8.
 3. ufshcd_auto_hibern8_update() sees that the W-LUN is not yet
    suspended and calls ufshcd_rpm_get_sync().
 4. ufshcd_rpm_get_sync() waits for the runtime suspend to finish and
    then runs the W-LUN runtime resume.
 5. The W-LUN runtime resume fails and the W-LUN stays suspended.
 6. ufshcd_rpm_get_sync() returns a negative errno, which is ignored.
 7. ufshcd_auto_hibern8_update() writes REG_AUTO_HIBERNATE_IDLE_TIMER
    while the W-LUN is still suspended.

Add ufshcd_rpm_resume_and_get() wrapping pm_runtime_resume_and_get() so
failed resumes drop the usage reference automatically, and return early in
ufshcd_clkscale_enable_store() and ufshcd_auto_hibern8_update() when it
fails.

Fixes: b294ff3e3449 ("scsi: ufs: core: Enable power management for wlun")
Cc: stable@vger.kernel.org
Signed-off-by: Stanley Jhu <stanleyjhu@google.com>
Reviewed-by: Bart Van Assche <bvanassche@acm.org>
Reviewed-by: Peter Wang <peter.wang@mediatek.com>
Link: https://patch.msgid.link/20261029040003.2100003-3-stanleyjhu@google.com
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
[ sashal: Replaced ufshcd_rpm_get_sync() with ufshcd_rpm_resume_and_get() in the older ufshcd_auto_hibern8_update() in place, since the newer ahit_mutex/WRITE_ONCE version the commit expects is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/ufs/core/ufshcd-priv.h | 5 +++++
 drivers/ufs/core/ufshcd.c      | 7 +++++--
 2 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/ufs/core/ufshcd-priv.h b/drivers/ufs/core/ufshcd-priv.h
index 29153629f001c..6b2d465411523 100644
--- a/drivers/ufs/core/ufshcd-priv.h
+++ b/drivers/ufs/core/ufshcd-priv.h
@@ -330,6 +330,11 @@ static inline int ufshcd_rpm_get_sync(struct ufs_hba *hba)
 	return pm_runtime_get_sync(&hba->ufs_device_wlun->sdev_gendev);
 }
 
+static inline int ufshcd_rpm_resume_and_get(struct ufs_hba *hba)
+{
+	return pm_runtime_resume_and_get(&hba->ufs_device_wlun->sdev_gendev);
+}
+
 static inline int ufshcd_rpm_get_if_active(struct ufs_hba *hba)
 {
 	return pm_runtime_get_if_active(&hba->ufs_device_wlun->sdev_gendev);
diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index c70ffdd299a2c..2d454b88d3da0 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -1688,7 +1688,9 @@ static ssize_t ufshcd_clkscale_enable_store(struct device *dev,
 	if (value == hba->clk_scaling.is_enabled)
 		goto out;
 
-	ufshcd_rpm_get_sync(hba);
+	err = ufshcd_rpm_resume_and_get(hba);
+	if (err)
+		goto out;
 	ufshcd_hold(hba);
 
 	hba->clk_scaling.is_enabled = value;
@@ -4475,7 +4477,8 @@ void ufshcd_auto_hibern8_update(struct ufs_hba *hba, u32 ahit)
 
 	if (update &&
 	    !pm_runtime_suspended(&hba->ufs_device_wlun->sdev_gendev)) {
-		ufshcd_rpm_get_sync(hba);
+		if (ufshcd_rpm_resume_and_get(hba))
+			return;
 		ufshcd_hold(hba);
 		ufshcd_auto_hibern8_enable(hba);
 		ufshcd_release(hba);
-- 
2.53.0

