Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942144;
	b=zL96pT7W21Amd6/yqg0vPoirXaoTdunyTUNeJmJT2/Hgf9TQXBtCtvIXTGmtoRMBVCMI
	 bdgr/2+m8HeHnnW2F3AVx3QSsYH1O5sNnMoRcRgFWbL4GM4S3a+7/pBMk6/KCUHSM5/Bw
	 jfJT4cUUmJ/f02N+MK3x+8cGq26nSotnNNCCimDD6RJMOnkrKSJMpr1VMmN9KAF/uVdbZ
	 CclK8YePWHHOskz348fJLhFwFfmuyV2Vp4kBiz+oVcMX0YeLWt96fG2lH5K8nWWDTeGRI
	 1kvcXqyRQACgNAlu/ar6LYWz1Dhmo2MfF0tlpAJtajKMwruOh+CqLtC/96EJI9h9KHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942144;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=tiGnZt8IuhEyBixAVKTI3rmfvBAh/u6HKiSpRudgFes=;
	b=pNXXZQU4+EB6ttw82q6bSp+ACigEe42LukRGz53UTzkFe1ys9cbuakYn9pKd7iR3sTCa
	 WXLBt31nHUF3DNrPNN+BUprNZCMdfrp9tmVM65xYJcaUZgMiDR3nIfBQ0RxAzeegEKq3F
	 A+0OLyBHs1+W74jP8bWuq1RzhVVgMNbqmpjqzgxucjODUH9+O9/mEQUmRl4lf+q7L9ZKR
	 o6P3mt3NP6GQAjkhMf6gDxS6jMZS846eLqpUMpbkweiRLmXHYzHVhpf6HRdhzPg4Hc/SR
	 Jcx4tyGghk8yGs73XeCstlWXaNj9VdFF0zGtAZ/YMIP2fBQoUFuWHNRO4+Li+3cVlww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Stk//3QF";
	arc=none smtp.remote-ip=209.85.161.70
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD605606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 12:22:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD605606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Stk//3QF
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-7312fe81c66so811624eaf.1
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 04:22:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797942143; x=1798546943; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tiGnZt8IuhEyBixAVKTI3rmfvBAh/u6HKiSpRudgFes=;
        b=Stk//3QF73xGwNeRIpw6IHPARzac08IvJGrafQ2dfbJO0Y8xJl4rVBlD1NjSVooxc2
         n2UvG6I1zbe7SF42u9kPC8MsckCfZscuBm0f2roIRUH8ODYfortRFWQ4Mc9ZUsuAGHq5
         Z+7SQrY+b7lD9NHLztVx48FSaeqxOtWH+DJ3vHdCDiaUiSfB8DTbfC8NLdAYXGgV0pyj
         P1TN06FRs5zcHvmsKwKgf3LVEyPA3Z33GTOtrQAECWp/12Luh0Kn4ZMLYlRs10xHmsKk
         WodsqRzPe5hFi8Cy52DWdzAevc6JTfvuX/wdm/2onM05dMHQ6VBXIWU4PSps2AACs81g
         CnmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942143; x=1798546943;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tiGnZt8IuhEyBixAVKTI3rmfvBAh/u6HKiSpRudgFes=;
        b=Stb4cgx3/6DJz0TrrfmfIeLEaaQpS0mAlihUz+PpRuAy1bultQtCo+PUY1MmbFHQsj
         wBRBuFb1eKlmNSc9Cu5G8BQL2x/KXJKyntLj7dl0EJlVRvaQ5hW5bgPQPF/GL7w3B/tq
         CHSSiEmURqmJcdhpHQ+qNuULPxkHnzZnzMedOlu+P/3JceiAeDUc6uHyjCoxddcwdeW1
         p/59OVOgvcb8L2WReBSaQKPILU+ZV3VuzrmZv2M/H4eYNOrWXSoJM+Pv9hFlXO1KDGPa
         sZVtxvH+Xn3JuP840kq1QrKIYHsdRHrmLJ8xIHaJj3jh6aY0LzpQcVgH7n321cAF66IT
         Eo1A==
X-Forwarded-Encrypted: i=1; AL+hErHetJFX1jKClCCurFD9/QehonnQnqm3x7gNOBY+zrh9Gijdx+vU304n/rE9L/HaXmm4cpV69tE=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7XtitntXgKX/7Vk0m2V/glRa1AC+nfi6HJ3927m4htMz/7Pxg
	8pssnU9vAgnuuPDihraGJXoO06aUSnnAT9irnnl7vXy64AnMMrl8BR407SYvttR1ViN527Ejzon
	7SFCNTKgAwACz+g==
X-Received: from oapj2-n1.prod.google.com ([2002:a05:6871:8702:10b0:4b9:cb61:8167])
 (user=powenkao job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:200a:b0:733:a369:981d with SMTP id 006d021491bc7-73ac6678e23mr1338421eaf.56.1797942142425;
 Tue, 22 Dec 2026 04:22:22 -0800 (PST)
Date: Tue, 22 Dec 2026 20:19:58 +0800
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
Message-ID: <20261222122110.689729-7-powenkao@google.com>
Subject: [PATCH v2 6/9] scsi: ufs: core: Stop EH work during ufshcd_remove()
From: Po-Wen Kao <powenkao@google.com>
To: linux-scsi@vger.kernel.org
Cc: Konstantin Vyshetsky <vkon@google.com>, Randall Huang <huangrandall@google.com>, 
	Bart Van Assche <bvanassche@acm.org>, Brian Kao <powenkao@google.com>, stable@vger.kernel.org, 
	Alim Akhtar <alim.akhtar@samsung.com>, Bean Huo <beanhuo@micron.com>, 
	Stanley Jhu <stanleyjhu@google.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, Peter Wang <peter.wang@mediatek.com>, 
	Can Guo <can.guo@oss.qualcomm.com>, "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, 
	Chanwoo Lee <cw9316.lee@samsung.com>, John Garry <john.garry@linux.dev>, 
	Hyeoncheol Jeong <hyenc.jeong@samsung.com>, Avri Altman <avri.altman@sandisk.com>, 
	Stanley Chu <stanley.chu@mediatek.com>, open list <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

From: Brian Kao <powenkao@google.com>

While ufshcd_wl_shutdown() sets hba->shutting_down to block
ufshcd_err_handler() during shutdown, ufshcd_remove() leaves it clear
and does not stop eh_work until destroy_workqueue(hba->eh_wq) in
ufshcd_hba_exit(). Error handling queued before or during
ufshcd_remove() can therefore race with teardown of tmf_queue, sysfs,
and the SCSI host.

Gate ufshcd_schedule_eh_work() on !hba->shutting_down under host_lock,
write hba->shutting_down via WRITE_ONCE() under host_lock in both
ufshcd_wl_shutdown() and ufshcd_remove() (paired with READ_ONCE() in
unlocked core readers), and cancel eh_work synchronously at the start
of ufshcd_remove(). Also cancel rpm_dev_flush_recheck_work alongside
ufs_rtc_update_work so a pending flush recheck cannot outlive teardown
if ufshcd_rpm_get_sync() fails.

After cancel_work_sync(&hba->eh_work), transition any remaining
UFSHCD_STATE_EH_SCHEDULED_FATAL to UFSHCD_STATE_ERROR so commands
issued during scsi_remove_host() fail instead of livelocking on
SCSI_MLQUEUE_HOST_BUSY, and clear UFSHCD_STATE_EH_SCHEDULED_NON_FATAL
back to UFSHCD_STATE_OPERATIONAL. Return FAILED from
ufshcd_eh_host_reset_handler() once hba->shutting_down is set so SCSI
EH does not observe a false SUCCESS when scheduling eh_work is a no-op.

Avoid taking host_sem in ufshcd_remove(): host_sem is held across
system sleep while PCIe hot-remove holds device_lock(hba->dev), which
would invert the lock order against system resume.

Fixes: 9cd20d3f4736 ("scsi: ufs: Protect PM ops and err_handler from user access through sysfs")
Cc: stable@vger.kernel.org # v5.12+
Signed-off-by: Brian Kao <powenkao@google.com>
---
 drivers/ufs/core/ufshcd-priv.h |  2 +-
 drivers/ufs/core/ufshcd.c      | 28 ++++++++++++++++++++++++----
 2 files changed, 25 insertions(+), 5 deletions(-)

diff --git a/drivers/ufs/core/ufshcd-priv.h b/drivers/ufs/core/ufshcd-priv.h
index 99f654b79035..d05ee05d9db4 100644
--- a/drivers/ufs/core/ufshcd-priv.h
+++ b/drivers/ufs/core/ufshcd-priv.h
@@ -10,7 +10,7 @@ void ufshcd_enable_intr(struct ufs_hba *hba, u32 intrs);
 
 static inline bool ufshcd_is_user_access_allowed(struct ufs_hba *hba)
 {
-	return !hba->shutting_down;
+	return !READ_ONCE(hba->shutting_down);
 }
 
 void ufshcd_schedule_eh_work(struct ufs_hba *hba);
diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index 3d4b73039475..dbebe78e3163 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -6847,7 +6847,7 @@ void ufshcd_schedule_eh_work(struct ufs_hba *hba)
 	lockdep_assert_held(&hba->host->host_lock);
 
 	/* handle fatal errors only when link is not in error state */
-	if (hba->ufshcd_state != UFSHCD_STATE_ERROR) {
+	if (hba->ufshcd_state != UFSHCD_STATE_ERROR && !hba->shutting_down) {
 		if (hba->force_reset || ufshcd_is_link_broken(hba) ||
 		    ufshcd_is_saved_err_fatal(hba))
 			hba->ufshcd_state = UFSHCD_STATE_EH_SCHEDULED_FATAL;
@@ -7114,7 +7114,7 @@ static void ufshcd_err_handler(struct work_struct *work)
 	dev_info(hba->dev,
 		 "%s started; HBA state %s; powered %d; shutting down %d; saved_err = 0x%x; saved_uic_err = 0x%x; force_reset = %d%s\n",
 		 __func__, ufshcd_state_name[hba->ufshcd_state],
-		 hba->is_powered, hba->shutting_down, hba->saved_err,
+		 hba->is_powered, READ_ONCE(hba->shutting_down), hba->saved_err,
 		 hba->saved_uic_err, hba->force_reset,
 		 ufshcd_is_link_broken(hba) ? "; link is broken" : "");
 
@@ -8472,7 +8472,7 @@ static int ufshcd_eh_host_reset_handler(struct scsi_cmnd *cmd)
 	flush_work(&hba->eh_work);
 
 	spin_lock_irqsave(&hba->host->host_lock, flags);
-	if (hba->ufshcd_state == UFSHCD_STATE_ERROR)
+	if (hba->ufshcd_state == UFSHCD_STATE_ERROR || hba->shutting_down)
 		err = FAILED;
 	spin_unlock_irqrestore(&hba->host->host_lock, flags);
 
@@ -11017,7 +11017,9 @@ static void ufshcd_wl_shutdown(struct scsi_device *sdev)
 	struct ufs_hba *hba = shost_priv(sdev->host);
 
 	down(&hba->host_sem);
-	hba->shutting_down = true;
+	spin_lock_irq(&hba->host->host_lock);
+	WRITE_ONCE(hba->shutting_down, true);
+	spin_unlock_irq(&hba->host->host_lock);
 	up(&hba->host_sem);
 
 	/* Turn on everything while shutting down */
@@ -11052,6 +11054,23 @@ static void ufshcd_wl_shutdown(struct scsi_device *sdev)
  */
 void ufshcd_remove(struct ufs_hba *hba)
 {
+	spin_lock_irq(&hba->host->host_lock);
+	WRITE_ONCE(hba->shutting_down, true);
+	spin_unlock_irq(&hba->host->host_lock);
+	cancel_work_sync(&hba->eh_work);
+
+	/*
+	 * Clear any scheduled-EH state left by a cancelled eh_work so
+	 * scsi_remove_host() commands do not loop on SCSI_MLQUEUE_HOST_BUSY
+	 * in ufshcd_queuecommand().
+	 */
+	spin_lock_irq(&hba->host->host_lock);
+	if (hba->ufshcd_state == UFSHCD_STATE_EH_SCHEDULED_FATAL)
+		hba->ufshcd_state = UFSHCD_STATE_ERROR;
+	else if (hba->ufshcd_state == UFSHCD_STATE_EH_SCHEDULED_NON_FATAL)
+		hba->ufshcd_state = UFSHCD_STATE_OPERATIONAL;
+	spin_unlock_irq(&hba->host->host_lock);
+
 	if (hba->ufs_device_wlun)
 		ufshcd_rpm_get_sync(hba);
 	ufs_hwmon_remove(hba);
@@ -11059,6 +11078,7 @@ void ufshcd_remove(struct ufs_hba *hba)
 	ufs_rpmb_remove(hba);
 	ufs_sysfs_remove_nodes(hba->dev);
 	ufs_debugfs_hba_exit(hba);
+	cancel_delayed_work_sync(&hba->rpm_dev_flush_recheck_work);
 	cancel_delayed_work_sync(&hba->ufs_rtc_update_work);
 	blk_mq_destroy_queue(hba->tmf_queue);
 	blk_put_queue(hba->tmf_queue);
-- 
2.98.0.rc2.307.g244b56dba8-goog

