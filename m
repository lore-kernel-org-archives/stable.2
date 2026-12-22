Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942127;
	b=bcQy+BdG9vtbUf3QkcnRSRNxmmlMMjg7dt3xAW5bQuNK6+4PC87pjrkWrVV1vboF6Ajo
	 BDVJzhjr6NVyqFlyRfyqQvJuQshMeBj+Af5jU4/RaEF9RIgdcjjOQkMf23kPdaJtayrHH
	 XYl001+hmr7OxRbJ/6l/sRxEMZGbXKCMtyG1DHyyaJIMPmhZicCZYlbpM5BEsDaIupMHh
	 7msgNTtmjf6ox2IEw0F4KsfQLJSVzay10pmLbaTT7gztZLsIBIsaoISRZ1WzpSUeSuzb0
	 dBPKjz7nkky9j2c5ejOrlbXwvpgZ/PMMcQZYUzrlq093XJ05q93JAb6AV59cLStLDzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=xFXVZD0MaBamXvL4n2Px1olicCOmDHSuqzmVsaNCDOY=;
	b=THfGyhSnDkOGkyOYWM7AaMCxWoeQ5P5yb93OJZTdxp8Bg/LDIEnBoqZ1OpQGYXkL7ky2
	 nvOAEurwT5vfmXoOuTYNSnsKDPUyum7SfWMTETyJkEmW0wh6i7LOuFtlDm1VDesoyDtk0
	 LlG2GXbRWFMsINuWDcKJwUJLBUKFT99uC8O4J6Fn3zpLuG7MQ2Pi1MwUnTUcFhLbx4ZoB
	 Ufj9j/TS/pa6MatMdoalDqu8FaGlazi1vVDglBNr7EpFHLrgQg5MvCrd6RnN5isg5SGaQ
	 gYAayIdTSt2d0lew/MnoKxm6JFMirSHPhEv9PYkMBcl8BWcXU5Q1Rzmi+kBsNokNLFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F8ZuYJtT;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD6FD606A337
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 12:22:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD6FD606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F8ZuYJtT
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4e778acdbc6so733509b6e.3
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 04:22:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797942126; x=1798546926; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xFXVZD0MaBamXvL4n2Px1olicCOmDHSuqzmVsaNCDOY=;
        b=F8ZuYJtTfoG8EBZ693y/eVp7ctVEIfgsvjLgbFjrSQBooDm4c2koexIa439nn8zAS8
         l+rLBek53VOW37b3SVXlINhhk+i0QFYpCpV7dcuH6JsgYsaVSNom2nAc3Xt2OwTeIKqS
         uh8xWYEFv6GCMqEt4CMALILUPCEoJwtsADEVFpo1gus6zklX+xLTNQizY+VgqeVNNzXO
         TSx88C2GoYQqZtzjKPXIHjMQjSRPLEyq87R8UujBDwTGMQHU7PReF3USCuHXeEQYvMeP
         Yp/iMMZuJCafRV6nz5mRxtCmwYcIqCzz6mRYk3gGQI9ayRwsKdLHKGG2LbXIESXGbyzE
         Inbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942126; x=1798546926;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xFXVZD0MaBamXvL4n2Px1olicCOmDHSuqzmVsaNCDOY=;
        b=khMwllDt9MDWpEwMbBv/nIg5mHk5Ns+aP5nVkA72IXHsqFr4ijJcUgy6wzh6laZrlb
         t5e9tJ3x00GuIUPznxPWr7VIjtvadiRos8+NrWoWbqFqe9tpANPZI49Ky3Sa0U0RmcM6
         8+iUpvE1YjnZPFR3g2hnd8Hv0gMSetn78Y2qksvj5npEKt8yxr+dN09akciqUoCSkp0F
         1O7+unDyHhmHVKTEJvdvzks6HV1vaLD132IYKFW2baa5rh5OD4/ComqwdhroXBBmk0D1
         VWgS4yQ0PzqXajgOc4CUIt35QOqIHJgu9MuaGooQ9cio0VbKR5jMqlbJrOByJ8Fi2S4J
         qpEQ==
X-Forwarded-Encrypted: i=1; AL+hErHtzQaCDAKSdXMzAvReG5uFnUi6z4G7F6tcBliv8MSguJ0qugNniAUyVZiR0uYkEVVgG/AjP68=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHeZLJjGkfpZEOM85/QCvy+qJzvNauMLxP8u+e/P2Rcogf/9sm
	nqekDvHWu+5XolqtBcfI05nrbHlNKTF8wrGsQZb6i6mPy4xnwIX7fa8EbjHt7+usWC+498cPicr
	CSolv/YPMfAPi1A==
X-Received: from ilec15-n1.prod.google.com ([2002:a05:6e02:614f:10b0:53d:4922:80ea])
 (user=powenkao job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:130a:b0:4f4:7dda:99bb with SMTP id 5614622812f47-589a452cc76mr1848666b6e.33.1797942125452;
 Tue, 22 Dec 2026 04:22:05 -0800 (PST)
Date: Tue, 22 Dec 2026 20:19:57 +0800
In-Reply-To: <20261222122110.689729-1-powenkao@google.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261222122110.689729-1-powenkao@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222122110.689729-6-powenkao@google.com>
Subject: [PATCH v2 5/9] scsi: ufs: core: Fix clock gating suspend hold accounting
From: Po-Wen Kao <powenkao@google.com>
To: linux-scsi@vger.kernel.org
Cc: Konstantin Vyshetsky <vkon@google.com>, Randall Huang <huangrandall@google.com>, 
	Bart Van Assche <bvanassche@acm.org>, Brian Kao <powenkao@google.com>, stable@vger.kernel.org, 
	Alim Akhtar <alim.akhtar@samsung.com>, Bean Huo <beanhuo@micron.com>, 
	Stanley Jhu <stanleyjhu@google.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, Peter Wang <peter.wang@mediatek.com>, 
	Can Guo <can.guo@oss.qualcomm.com>, John Garry <john.garry@linux.dev>, 
	Hyeoncheol Jeong <hyenc.jeong@samsung.com>, Brian Norris <briannorris@chromium.org>, 
	open list <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

From: Brian Kao <powenkao@google.com>

Commit 6da1bc55c060 ("scsi: ufs: core: Keep clock-gating hold on failed
W-LUN runtime resume") kept the suspend hold on failed runtime resumes,
but two accounting gaps remain: a failed system resume still drops the
hold while the link stays in hibern8, and ufshcd_recover_pm_error()
never releases a retained hold when it activates the W-LUN, leaking
clk_gating.active_reqs.

Move suspend-hold tracking into idempotent ufshcd_clk_gating_suspend()
and ufshcd_clk_gating_resume() helpers under clk_gating.lock. Pair
ufshcd_hold() and ufshcd_release() unconditionally across
__ufshcd_wl_suspend(), take the suspend hold only on success, and
release it only on successful resume or once ufshcd_recover_pm_error()
confirms the W-LUN is not suspended.

Dropping the early clk_gating.is_suspended = true at the start of
__ufshcd_wl_suspend() depends on the preceding ufshcd_hold() livelock
fix so a vops_suspend(POST_CHANGE) callback calling ufshcd_hold() while
the link is in hibern8 cannot spin forever (see commit 93b6c5db0602
("scsi: ufs: Fix possible infinite loop in ufshcd_hold")).

Fixes: 6da1bc55c060 ("scsi: ufs: core: Keep clock-gating hold on failed W-LUN runtime resume")
Cc: stable@vger.kernel.org # v7.3+
Signed-off-by: Brian Kao <powenkao@google.com>
---
Note: Depends at runtime on Patches 3 and 4 in this series, and needs
Patch 1 to build (split from v1 Patch 4 per review feedback).

 drivers/ufs/core/ufshcd.c | 56 +++++++++++++++++++++++++++++++--------
 1 file changed, 45 insertions(+), 11 deletions(-)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index 605bff02526f..3d4b73039475 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -2146,6 +2146,39 @@ void ufshcd_release(struct ufs_hba *hba)
 }
 EXPORT_SYMBOL_GPL(ufshcd_release);
 
+/*
+ * Caller must already hold ufshcd_hold() since this records the PM suspend
+ * hold by incrementing active_reqs without ungating clocks.
+ */
+static void ufshcd_clk_gating_suspend(struct ufs_hba *hba)
+{
+	if (!ufshcd_is_clkgating_allowed(hba) ||
+	    !hba->clk_gating.is_initialized)
+		return;
+
+	guard(spinlock_irqsave)(&hba->clk_gating.lock);
+	if (hba->clk_gating.is_suspended)
+		return;
+	WARN_ON_ONCE(!hba->clk_gating.active_reqs);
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
@@ -6958,6 +6991,9 @@ static void ufshcd_recover_pm_error(struct ufs_hba *hba)
 		resume_sdev_queues = true;
 	}
 
+	if (!pm_runtime_status_suspended(wlun_dev))
+		ufshcd_clk_gating_resume(hba);
+
 	/*
 	 * If wlun device had runtime error, we also need to resume those
 	 * consumer scsi devices in case any of them has failed to be
@@ -10412,7 +10448,6 @@ static int __ufshcd_wl_suspend(struct ufs_hba *hba, enum ufs_pm_op pm_op)
 	 * just gate the clocks.
 	 */
 	ufshcd_hold(hba);
-	hba->clk_gating.is_suspended = true;
 
 	if (ufshcd_is_clkscaling_supported(hba))
 		ufshcd_clk_scaling_suspend(hba, true);
@@ -10564,11 +10599,11 @@ static int __ufshcd_wl_suspend(struct ufs_hba *hba, enum ufs_pm_op pm_op)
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
@@ -10669,13 +10704,12 @@ static int __ufshcd_wl_resume(struct ufs_hba *hba, enum ufs_pm_op pm_op)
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
 
 	return ret;
-- 
2.98.0.rc2.307.g244b56dba8-goog

