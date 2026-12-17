Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497299;
	b=0Lo8PJ3odgSBkg4Ds0VnNL91jnJMklpbL2/U46sEtKUK83jQ24Y72iakcHfMdxp2xOwP
	 LO0jr0vWyLu5VKc3kcmvByphzXR5YudM6HdcftdMKsjI9i0uVGRi1i4EUIMnXd5WvFvFj
	 AY3nYaYB1nGnG6uT7gggbR/stdFJFtofibl1ie+EAWbGnLwjuOJw93HIsM+UWMmdgTj3O
	 vZhbzwDs4gAvxg+MbimyDqQgYleT/vlskVaWiRjZAoWlNxlr4K+JNLS6c0uz2EpIIu39+
	 8OznPQ6sTvvVldSQQ0rRGcSRywGSasWtrC7KTV7RAigLPjGa20QFYZ/tuRPmt4EHd3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=nv5TE+ctdrqx4MRUTjqid9WO3P8NpOpnK5+3jZveuwI=;
	b=KLrNUoB7hcVZjW/O81CbD4DDasXXC2dL2pmYCIIk7Z5iNdLwlloKNKPuhG0gt+q5ScqB
	 RcWgbDDugoQy9HRpm3KHM2CGnQACi3U2uU4P4RKl+1ovLq/u2FlbXqrMyNbaijBrED5qo
	 Dy0hlpCztCp5UxDjk53YyIEhp4jb5G8CrCsRhttgg/bYxTDm4/E0RT/z56c5dyq/9q/LB
	 sljciW3GiDUewjwfJ7pq9Uyz0ULVJO3PJ9pD0AETZQshnNZwR5Op1arWCVwRRtNq9ASLc
	 dLg7iieFjyYRbDyJ4z25RZw5Uapwi5L2wun2HaPyPVZOtyHIWXchrYEWuhBAL1C4nxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Y2f7x14R;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34757606A681
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 08:48:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34757606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Y2f7x14R
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso572686a91.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 00:48:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797497297; x=1798102097; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nv5TE+ctdrqx4MRUTjqid9WO3P8NpOpnK5+3jZveuwI=;
        b=Y2f7x14Rm/0Z5vbQXwfWnh4PAFS7YGl8TcnV/Yzy7vuftJpbSNWusNciFPCq2HsqRO
         E3mZFtoEA55nDua/ugrcr+ZN/+PWB17i16Fc6qrZyeQFR35l+QJYcW1ViekfGQBXRNxQ
         VbWiqB5oe+uQGB/6P9R8B+UnY55ppljMeCs5+gBd2r4xiRe+mKHm4hhvSPdVDuweTxUm
         zjXzQNxhmNb/Nr1hh/NVux60VHK2RJXY4cgXm2nsOEfTTuDBCoTz9rpnmhzORIjLrTFr
         omYWopbZgaVer40LucAQywtjFW5xgg3KS+Sz2Pb9LCzOIONm3KWkkRnt/ir5unZhk4vC
         mCUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797497297; x=1798102097;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nv5TE+ctdrqx4MRUTjqid9WO3P8NpOpnK5+3jZveuwI=;
        b=KoDpVPAseOtDR3aZRFk3NAaYKJ1oRZo4Yqhqe3OEu4cYmehTAZERyC8DX3VoD8HTgY
         ZgcjXV6H/vz1/nBawvr55BFXMfjPZGMu6JGpxgSQEkry9wnhYy4dB7/AFJygHOInzDf6
         cgwMfp84w1iQm2NuUc0n429nypnGiNJf+m32gERr9ToM868W96oaU1270eJQ3XtTMI83
         s3mrio6IpBRCPLF/DEbGnYrMRf3wO5Lz5GB5bbpStcnZD0kKwLQgw8g8EsOayRwCX46f
         9gCS8cEyVA6OluU3u680hIiu5JHrVy3x8N4l6Xrqfo4vuJNB+i2g2Cud6rLKSlIjAHBh
         CSrA==
X-Forwarded-Encrypted: i=1; AL+hErFWH+y1ZRY38/GBTY+BtDau5JAHo+7T3O3KQqxRMJ2FFXr4FFn7tldbtB4BRywmpWDwkybLpBQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0n6zay7shhP3x/R2DBcsrfPtcxOwtQuN0+RYWuD6UG6929/F9
	UdCUIHtNzhJwXkMYFQEygT5IHihAHs93bKzAWVwqY7DBcMMKncO0+vkAly9Sl60NhRuH/ze40V0
	HzXHmMNcdkzmgxw==
X-Received: from pfbey18.prod.google.com ([2002:a05:6a00:38d2:b0:8ef:336:d14f])
 (user=powenkao job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:4a4d:b0:3b9:6188:403 with SMTP id 98e67ed59e1d1-3b9701f6b2cmr866737a91.13.1797497297322;
 Thu, 17 Dec 2026 00:48:17 -0800 (PST)
Date: Thu, 17 Dec 2026 16:47:04 +0800
In-Reply-To: <cover.1797408126.git.powenkao@google.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1797408126.git.powenkao@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <e689d3854ffcda0c2cb4bf905ef707d73a69ce05.1797408126.git.powenkao@google.com>
Subject: [PATCH 4/5] scsi: ufs: core: Fix clock gating suspend hold accounting
From: Po-Wen Kao <powenkao@google.com>
To: linux-scsi@vger.kernel.org
Cc: Konstantin Vyshetsky <vkon@google.com>, Randall Huang <huangrandall@google.com>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
	Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, Brian Kao <powenkao@google.com>, stable@vger.kernel.org, 
	Peter Wang <peter.wang@mediatek.com>, Can Guo <can.guo@oss.qualcomm.com>, 
	John Garry <john.garry@linux.dev>, Hyeoncheol Jeong <hyenc.jeong@samsung.com>, 
	Brian Norris <briannorris@chromium.org>, open list <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

From: Brian Kao <powenkao@google.com>

Two bugs break clk_gating.is_suspended and active_reqs accounting:

- Commit 6da1bc55c060 ("scsi: ufs: core: Keep clock-gating hold on
  failed W-LUN runtime resume") retains is_suspended and the suspend
  hold on failed runtime resume, but ufshcd_recover_pm_error() never
  releases it when activating the W-LUN, permanently leaking
  active_reqs. Meanwhile, a failed system resume still drops the hold
  even if the link stays in hibern8.
- ufshcd_ungate_work() still toggles is_suspended without
  clk_gating.lock around hibern8 exit. Since commit 078f4f4b34d6
  ("scsi: ufs: Ungate the clock synchronously"), ufshcd_hold() keeps
  active_reqs non-zero across flush_work(), so the toggle is obsolete
  and clears a PM-owned is_suspended flag when EH ungates.

Drop the toggle from ufshcd_ungate_work() and add idempotent
ufshcd_clk_gating_suspend() and ufshcd_clk_gating_resume() helpers under
clk_gating.lock. Pair ufshcd_hold() and ufshcd_release() across
__ufshcd_wl_suspend(), commit the suspend hold only on success, and call
ufshcd_clk_gating_resume() only on successful __ufshcd_wl_resume() or in
ufshcd_recover_pm_error() once the W-LUN is active.

Fixes: 6da1bc55c060 ("scsi: ufs: core: Keep clock-gating hold on failed W-LUN runtime resume")
Cc: stable@vger.kernel.org # v7.3+
Signed-off-by: Brian Kao <powenkao@google.com>
---
 drivers/ufs/core/ufshcd.c | 70 +++++++++++++++++++++++++--------------
 1 file changed, 46 insertions(+), 24 deletions(-)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index 5b3f7004dac3..5ebfb43ab467 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -1961,18 +1961,14 @@ static void ufshcd_ungate_work(struct work_struct *work)
 	ufshcd_enable_irq(hba);
 
 	/* Exit from hibern8 */
-	if (ufshcd_can_hibern8_during_gating(hba)) {
-		/* Prevent gating in this path */
-		hba->clk_gating.is_suspended = true;
-		if (ufshcd_is_link_hibern8(hba)) {
-			ret = ufshcd_uic_hibern8_exit(hba);
-			if (ret)
-				dev_err(hba->dev, "%s: hibern8 exit failed %d\n",
-					__func__, ret);
-			else
-				ufshcd_set_link_active(hba);
-		}
-		hba->clk_gating.is_suspended = false;
+	if (ufshcd_can_hibern8_during_gating(hba) &&
+	    ufshcd_is_link_hibern8(hba)) {
+		ret = ufshcd_uic_hibern8_exit(hba);
+		if (ret)
+			dev_err(hba->dev, "%s: hibern8 exit failed %d\n",
+				__func__, ret);
+		else
+			ufshcd_set_link_active(hba);
 	}
 }
 
@@ -2150,6 +2146,34 @@ void ufshcd_release(struct ufs_hba *hba)
 }
 EXPORT_SYMBOL_GPL(ufshcd_release);
 
+static void ufshcd_clk_gating_suspend(struct ufs_hba *hba)
+{
+	if (!ufshcd_is_clkgating_allowed(hba) ||
+	    !hba->clk_gating.is_initialized)
+		return;
+
+	guard(spinlock_irqsave)(&hba->clk_gating.lock);
+	if (hba->clk_gating.is_suspended)
+		return;
+	hba->clk_gating.is_suspended = true;
+	hba->clk_gating.active_reqs++;
+}
+
+#ifdef CONFIG_PM
+static void ufshcd_clk_gating_resume(struct ufs_hba *hba)
+{
+	if (!ufshcd_is_clkgating_allowed(hba) ||
+	    !hba->clk_gating.is_initialized)
+		return;
+
+	guard(spinlock_irqsave)(&hba->clk_gating.lock);
+	if (!hba->clk_gating.is_suspended)
+		return;
+	hba->clk_gating.is_suspended = false;
+	__ufshcd_release(hba);
+}
+#endif /* CONFIG_PM */
+
 static ssize_t ufshcd_clkgate_delay_show(struct device *dev,
 		struct device_attribute *attr, char *buf)
 {
@@ -6960,6 +6984,7 @@ static void ufshcd_recover_pm_error(struct ufs_hba *hba)
 			hba->dev_info.b_rpm_dev_flush_capable = false;
 			cancel_delayed_work(&hba->rpm_dev_flush_recheck_work);
 		}
+		ufshcd_clk_gating_resume(hba);
 	}
 
 	/*
@@ -10416,7 +10441,6 @@ static int __ufshcd_wl_suspend(struct ufs_hba *hba, enum ufs_pm_op pm_op)
 	 * just gate the clocks.
 	 */
 	ufshcd_hold(hba);
-	hba->clk_gating.is_suspended = true;
 
 	if (ufshcd_is_clkscaling_supported(hba))
 		ufshcd_clk_scaling_suspend(hba, true);
@@ -10568,11 +10592,11 @@ static int __ufshcd_wl_suspend(struct ufs_hba *hba, enum ufs_pm_op pm_op)
 			msecs_to_jiffies(RPM_DEV_FLUSH_RECHECK_WORK_DELAY_MS));
 	}
 
-	if (ret) {
+	if (ret)
 		ufshcd_update_evt_hist(hba, UFS_EVT_WL_SUSP_ERR, (u32)ret);
-		hba->clk_gating.is_suspended = false;
-		ufshcd_release(hba);
-	}
+	else
+		ufshcd_clk_gating_suspend(hba);
+	ufshcd_release(hba);
 	WRITE_ONCE(hba->pm_op_in_progress, false);
 	return ret;
 }
@@ -10673,15 +10697,13 @@ static int __ufshcd_wl_resume(struct ufs_hba *hba, enum ufs_pm_op pm_op)
 	if (ret)
 		ufshcd_update_evt_hist(hba, UFS_EVT_WL_RES_ERR, (u32)ret);
 	/*
-	 * A failed runtime resume leaves the W-LUN RPM_SUSPENDED, so keep
-	 * is_suspended and the suspend hold for the next resume.
+	 * Keep clock gating suspended (and the suspend hold paired with the
+	 * suspended W-LUN) across any failed resume (both runtime and system
+	 * PM) until the next successful resume or ufshcd_recover_pm_error().
 	 */
-	if (!ret || pm_op != UFS_RUNTIME_PM) {
-		hba->clk_gating.is_suspended = false;
-		ufshcd_release(hba);
-	}
+	if (!ret)
+		ufshcd_clk_gating_resume(hba);
 	WRITE_ONCE(hba->pm_op_in_progress, false);
-
 	return ret;
 }
 
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

