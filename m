Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958531;
	b=Uva3f8K1HOJVX5Lh9Hltw8FWBz0LkKQPx/AqVyKj/r5mmZPlAJVPJOWCoY6bvOm/XiTk
	 t0OLRB2p8L7MIVMH5LmrXpUnFLMcxgnDd0o31KsWbF053u2jxntx+Pcy37XTsv25Tm3vk
	 lkmN64iEW+9pUqsB0Bpf+m9MILI4sTxd92rSroGpdNDklsVHP3xe9jSB8UNzgooY9lF6r
	 dYUPONjvrTK7EXPS2QCnxFQoHnlzPr4p4eCZ5RQitepZZUwKrwWGRDX9IbG570Yo6rRiq
	 KieuNXSZttLCd64r5D7fAvzHF95AYXCEcEh81SX5G8QmlL4ywKN+RQmDwD/kUskXgFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eUpAn0PfHAbm5oICi03h40QHMA7w1N8r0iCP+UY9AAU=;
	b=VfxDvFY26m7DfnRbM03AE/+jI0zkmgLPQi0LlId0F8O8GZNlSQ09meiV31pGvuhsh32D
	 HjyF/hsXLUE6Y1hdT3z1Gb4Kpk0Lvfi+Na0gnKFbkqPqFpoMKkwZh9UirpABM0JXQWJbD
	 gArBEjOHCEjA1k1yvqG/+cyrxT3ED1UXzw705ncJ2CNRnEKuVXhyse6po2YI8cImyWjAZ
	 eUhISVSRcU1y9BgycpwUhAzwiCMndIo9nmbQxlZjL48230PM8BGoHNP4oAnHvuF3l5ITu
	 0iYHHuAzb9d1/6qyo6L0mipSGCYoVr4UoK98KcEIOWJ5Olam6EKQ0+FDwIGBte+1xdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r1MHynYe;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9448606A32D
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 03:08:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9448606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r1MHynYe
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-389b2887035so461601eec.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 19:08:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796958530; x=1797563330; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eUpAn0PfHAbm5oICi03h40QHMA7w1N8r0iCP+UY9AAU=;
        b=r1MHynYejIDrBlG9RVazLpb12yhuT5wXO3AQiVIoxSAjd++p69KKgUQBKmWe5bMBc3
         Z7WZrPafala38lq001wkjkoV/uJTfNY5BVsOCwU4yaIGYZZAsstrLfGpOQovbklZclhr
         oQnLzidOy/KWqpPQ6XrMFujOZF9wZO1lSUctQfW+lXnIRty/3IobXdVpKKFCTqypvvmI
         Kiw3+gQZb3OrNnRbotgZbLXKAfkBRawW8jQKnKqV6q8eD3kuCf5fWbO3txKIEr7bNeTx
         wm73uj3/mOo4iYDCvyn5I/+k63qk6qIbbgGgkWx9biei9HLGMsSgzDQxj5KxxSS5e675
         XDBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958530; x=1797563330;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eUpAn0PfHAbm5oICi03h40QHMA7w1N8r0iCP+UY9AAU=;
        b=mBOPv3m7e4dk72WL1aVDa/zUh84vjVnpm3KdatQeku51CPa28h7qSahTU0d1IaKf1w
         sTVVltnGWihzqglGlQc7g4F2l/V2E5oRjlyu1hUefD0huWOa6uWvoH/0nfeisqvooFUN
         QKhTSaLdCZfnum7vew+tqV5cj7aR8e57ZHGqCP4xv3X0EPNcgByHrYEiSJnizwoWQYwe
         xT+n/dvsDhK9sdCd5UL9sxqfmRrK30keuohQnWBKvgYIM3k68Oh4lu3sM2ADPV68fWY7
         zkqFBAfEDSC0d+QrPKJMfwYim5neRlUnItBY+8Ax5hY9hrohbn1VJ3Opw2M+XWGYG2Dn
         /HVA==
X-Forwarded-Encrypted: i=1; AL+hErERSU/EtAol571nRtO14oz0VWdTTe0zP8QioUM/vy9ult6myIBWdIkm4SAaoe2Ozz20GcBqBRc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHB5B6Fk+iwQfMcq+TGjoMkVLovLWKmEnQ7rlL6P2BukvygUBgR
	GbFgE1b2484S3+dGCgJzMBhjtRaDo+sqxRTPZBPV7WP1AwTIIf71rv0/
X-Gm-Gg: AZFdTZd1RiLfPJOfKno7uZcXdoe8BeafC6UwYhGABv5KWQJfWKFGKuE0tLJBoNZgdiT
	h5kIK5zSM1PXQoiFm4ePRuVEfvF7FmJ397vavxYUi0mcVuey0sDiUJfI+uJ+6CPpb61ZpoTXKXb
	Ha7sHLdQgef+1DsNVNWv04NFOuEPPt4InTwAAVth/2v/B31xCG+t88/lDKL6gwPdNtzlXvobUzt
	f34pj5AunCOpZapWtXQh0Zdf2XpDs9FlvnmOe9cz/UdVZkOiA1O5iZCTNNMQ6sb02kEjtqEfV4i
	b71IvOXDgQrx6CR8Zr9uBKSum8J1W0gKfF5q7q2Soe/zFRmZPJDT2AZJEJsOqANvQawOhCrgpqh
	DfTGAJxdTaxINAk15kzXYwyhPOBCpmQ3GqcdqODRXPF9Zh2YhWSITZPyLYjsfO5ymvjn6kjIGwp
	kbPJN8/n+K/3MANd1q2rMpwWklXv9ROoKfNnglktSEcSSavt9htqn94SuOQnJw3/gaUrNeLeGOL
	0Mb3wokpMFFLAis5A+kKMnjxQxep7328k3zHyd8z754wxRtLkaApQiuAw7iy8afB2BaM1/gJN6V
	33kTWfjt+tG0Ky3h/15D2dkRAmRRcXXp3HA3OzJ4UEM95HRl7Lgwk6r8+5Bz31zwcXni3Wc1xi2
	YgHBwLVj2C3pcMMxV8ify1Llb/wP6Ug==
X-Received: by 2002:a05:7300:1894:b0:386:c4bd:7ff0 with SMTP id 5a478bee46e88-389e35d8795mr1064977eec.13.1796958529790;
        Thu, 10 Dec 2026 19:08:49 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7797929sm920007eec.19.2026.12.10.19.08.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:08:49 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	gregkh@linuxfoundation.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v3 6/9] HID: hid-msi: Drain in-flight MCU traffic before suspend
Date: Thu, 10 Dec 2026 19:08:41 -0800
Message-ID: <20261211030844.1379480-7-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211030844.1379480-1-derekjohn.clark@gmail.com>
References: <20261211030844.1379480-1-derekjohn.clark@gmail.com>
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

The commit that commit_store sends goes out with no reply timeout, so the
MCU can still owe an ACK at any moment. Suspend only cancelled its work
items. A store issued against the suspending interface armed a command,
waited out the full reply timeout and returned -EBUSY, the same code a
missing reply used. A profile sequence could be cut between two reports,
leaving the MCU working copy and the driver cache describing different
profiles.

Gate commands on a suspended flag. Suspend and resume take rom_mutex
with it, so a write sequence is indivisible with respect to the
transition, and the delay the driver already documents for the MCU to
come back is enforced. Commands fail until cfg_resume_fn opens the gate.
A missing reply now reports -ETIMEDOUT, since -EBUSY means suspended.

Drain cfg_resume before the gate closes, then set the gate before the
remaining work items are cancelled, and release the locks before the
cancels run. cfg_resume_fn reopens the gate, so cancelling it after the
gate closes lets an in-flight resume undo it. commit_store holds rom_mutex
across a commit, so cancelling first leaves a window where a store still
reaches the MCU. claw_write_rgb_state() also holds rom_mutex, so the locks
cannot be held across cancel_delayed_work_sync().

A cfg_setup retry cut short by the closed gate leaves the resync pending
instead of burning an attempt. Resume reschedules setup and the retry
budget stays whole.

Suspend waits out an outstanding orphan ACK so that no reply expectation
is carried across the transition. That wait covers an ACK the MCU gives
straight away. A device that answers a commit only once its flash write
finishes runs past it.

Fixes: a9517958e828 ("HID: hid-msi: Add MSI Claw configuration driver")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-msi.c | 62 +++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 60 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index 94c9afeb0a28..b68415fe22ec 100644
--- a/drivers/hid/hid-msi.c
+++ b/drivers/hid/hid-msi.c
@@ -346,6 +346,7 @@ struct claw_drvdata {
 	spinlock_t cmd_lock; /* Lock for cmd data read/write */
 	u8 waiting_cmd;
 	int cmd_status;
+	bool suspended;
 	u16 bcd_device;
 	bool resync; /* Re-read MCU state, set on resume after a device reset */
 	u8 resync_attempts;
@@ -581,6 +582,9 @@ static int __claw_hw_output_report(struct hid_device *hdev, u8 index, u8 *data,
 
 	lockdep_assert_held(&drvdata->cfg_mutex);
 
+	if (drvdata->suspended)
+		return -EBUSY;
+
 	/* If expecting an orphan ack, hold next event until MCU has time to clear it */
 	scoped_guard(spinlock_irqsave, &drvdata->cmd_lock)
 		orphaned = drvdata->orphan_ack_pending;
@@ -632,7 +636,7 @@ static int __claw_hw_output_report(struct hid_device *hdev, u8 index, u8 *data,
 								msecs_to_jiffies(timeout));
 
 		dev_dbg(&hdev->dev, "Remaining timeout: %u\n", ret);
-		ret = ret > 0 ? drvdata->cmd_status : ret ?: -EBUSY;
+		ret = ret > 0 ? drvdata->cmd_status : ret ?: -ETIMEDOUT;
 		if (ret)
 			goto err;
 	}
@@ -886,6 +890,8 @@ static ssize_t commit_store(struct device *dev, struct device_attribute *attr,
 	flush_delayed_work(&drvdata->rgb_queue);
 
 	guard(mutex)(&drvdata->rom_mutex);
+	if (drvdata->suspended)
+		return -EBUSY;
 
 	ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_SYNC_TO_ROM, NULL, 0, 0);
 	if (ret)
@@ -957,6 +963,9 @@ static int claw_mkey_store(struct device *dev, const char *buf, u8 mkey)
 
 set_buttons:
 	scoped_guard(mutex, &drvdata->rom_mutex) {
+		if (drvdata->suspended)
+			return -EBUSY;
+
 		ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_WRITE_PROFILE_DATA,
 					    (u8 *)&report, sizeof(report), 25);
 		if (ret)
@@ -1086,6 +1095,9 @@ static ssize_t rumble_intensity_left_store(struct device *dev,
 	report.intensity = val;
 
 	guard(mutex)(&drvdata->rom_mutex);
+	if (drvdata->suspended)
+		return -EBUSY;
+
 	ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_WRITE_PROFILE_DATA,
 				    (u8 *)&report, sizeof(report), 25);
 	if (ret)
@@ -1151,6 +1163,9 @@ static ssize_t rumble_intensity_right_store(struct device *dev,
 	report.intensity = val;
 
 	guard(mutex)(&drvdata->rom_mutex);
+	if (drvdata->suspended)
+		return -EBUSY;
+
 	ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_WRITE_PROFILE_DATA,
 				    (u8 *)&report, sizeof(report), 25);
 	if (ret)
@@ -1304,6 +1319,9 @@ static int claw_write_rgb_state(struct claw_drvdata *drvdata)
 	}
 
 	guard(mutex)(&drvdata->rom_mutex);
+	if (drvdata->suspended)
+		return -EBUSY;
+
 	/* Loop through (up to) 8 pages of RGB data */
 	for (f = 0; f < drvdata->rgb_frame_count; f++) {
 		scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
@@ -1884,6 +1902,12 @@ static void cfg_setup_fn(struct work_struct *work)
 update_kobjects:
 	/* Pairs with smp_store_release from cfg_resume_fn */
 	if (smp_load_acquire(&drvdata->resync)) {
+		/* Suspend cut this pass short; resume reschedules setup,
+		 * so do not burn a retry on -EBUSY.
+		 */
+		if (READ_ONCE(drvdata->suspended))
+			return;
+
 		if (drvdata->resync_attempts < CLAW_RESYNC_MAX_ATTEMPTS) {
 			drvdata->resync_attempts++;
 			schedule_delayed_work(&drvdata->cfg_setup, msecs_to_jiffies(1000));
@@ -1912,6 +1936,10 @@ static void cfg_resume_fn(struct work_struct *work)
 	struct claw_drvdata *drvdata = container_of(dwork, struct claw_drvdata, cfg_resume);
 	bool gp_registered, rgb_registered, resync;
 
+	scoped_guard(mutex, &drvdata->rom_mutex)
+		scoped_guard(mutex, &drvdata->cfg_mutex)
+			drvdata->suspended = false;
+
 	/* Pairs with smp_store_release from claw_resume in process context */
 	resync = smp_load_acquire(&drvdata->resync);
 
@@ -2124,7 +2152,7 @@ static int claw_resume(struct hid_device *hdev, bool resync)
 		smp_store_release(&drvdata->resync, true);
 	}
 
-	/* MCU can take up to 500ms to be ready after resume */
+	/* Give the MCU time to come back, cfg_resume_fn clears the gate */
 	schedule_delayed_work(&drvdata->cfg_resume, msecs_to_jiffies(500));
 	return 0;
 }
@@ -2159,14 +2187,44 @@ static int msi_reset_resume(struct hid_device *hdev)
 static int claw_suspend(struct hid_device *hdev)
 {
 	struct claw_drvdata *drvdata = hid_get_drvdata(hdev);
+	bool orphaned;
 
 	if (!drvdata)
 		return -ENODEV;
 
+	/* cfg_resume_fn reopens the gate and sends no MCU traffic, so
+	 * drain it before the close.
+	 */
 	cancel_delayed_work_sync(&drvdata->cfg_resume);
+
+	/* Close the gate before the remaining cancels.
+	 * claw_write_rgb_state() holds rom_mutex, so the locks must be
+	 * dropped before the cancels.
+	 */
+	{
+		guard(mutex)(&drvdata->rom_mutex);
+		guard(mutex)(&drvdata->cfg_mutex);
+		drvdata->suspended = true;
+	}
+
 	cancel_delayed_work_sync(&drvdata->cfg_setup);
 	cancel_delayed_work_sync(&drvdata->rgb_queue);
 
+	guard(mutex)(&drvdata->rom_mutex);
+	guard(mutex)(&drvdata->cfg_mutex);
+
+	scoped_guard(spinlock_irqsave, &drvdata->cmd_lock)
+		orphaned = drvdata->orphan_ack_pending;
+
+	if (orphaned) {
+		if (!wait_for_completion_timeout(&drvdata->orphan_ack_complete,
+						 msecs_to_jiffies(25)))
+			dev_dbg(&hdev->dev, "Timed out waiting for orphan ACK\n");
+
+		scoped_guard(spinlock_irqsave, &drvdata->cmd_lock)
+			drvdata->orphan_ack_pending = false;
+	}
+
 	return 0;
 }
 
-- 
2.56.1

