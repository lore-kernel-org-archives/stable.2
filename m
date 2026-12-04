Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343534;
	b=ZrkO0gk7Mv4xW/m3zUHzHa1dgFHB3XA1b14n+K1pwtULVCQXzA8mqM8i/K2qtQ5DkVmY
	 gGY+iN4SWlUWzBWoG0cy2JYHfkiTXHCBiNzaSOynmchk3ShZvSVAOEyk7epn98QVsuNIS
	 3B9wcYLzDlH2d7aZ1HFvI+tdopVtjjXlXlDbhBruTtaMCVRNNaKFf5hM7dSOFYGf5UBRH
	 1Hjsih6JssTSfj/vEvwGP2Zgl6FpmdvzfaOWe9rHqFJ25FypL2EV+3xHkS4yr0MLMM4Q2
	 a05itP7ZZPDre1ng2Vc4nBpJPYuPMdWwZx52VVqOCwxySrHRbLqlsFhv2vwD7mEvkdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tnWL/YSWBzw2ccsfga7clg2/+W9Qo/8rlEDeRVYi7Cg=;
	b=xWDDMNzWSq2Zfmb66xwamOnxjcER0s1t7TO0l0b3M+m3izyYgL122p30NBjRHhW1hsqX
	 e5bwEJplgsQnO70ATpY682qfQsuv2T7byN4jMBCp6N5TMeSr84hZye5tvcVgjSesUW7CR
	 0/UI/62c7Zvzk1iAT6K9ja8Hf4YSeSCuzD2NJXFbSioI5hoeYOh+87pCiT0L7MoC2dHym
	 XodDfgiXc7iMWvoIeJA6Wgb4jwSwjKepGNcG0u6n5RE9t5e6Sh8EhdidDAWKFffIoMzGA
	 NAwvJ5NuzLv482fPU56jUKy8pw5bA7JNBxu2h5zhFmr5F0dGu5i8UxCLJgoytvyHE9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gZ8lPNqF;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A054606A69E
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 00:18:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A054606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gZ8lPNqF
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-3866a784546so484489eec.0
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 16:18:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796343533; x=1796948333; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tnWL/YSWBzw2ccsfga7clg2/+W9Qo/8rlEDeRVYi7Cg=;
        b=gZ8lPNqFhRwOEj9GlQhH6zBJqT1Ux+l5PEFfEytTpDMdr/+9xVuhmAoNMdSTu/0Ur+
         5DUSdHrr07kCpUQGAjMd1LXfc88+yM4Kp9iZ0tQP0CmWNJYkL2crcGeIls0rk6Q4+eKe
         cYwDSSiWRm4KnLhUvio1B9fLwpsbfiEB4q2/f9i9BWTpCN8BX3gIXcQQZwYSCT6jMELx
         fKCyZ6USf1rykpYI3nfvCfBG9AcFlniL/L/Hb22w+aaNVDBQSI3keoMW6uj7rLgGTFN9
         ipnQQLK26O5Mmss72S2U8ahap0pffpIntPMSoSs8VTA2m4/oE0yqZLphWcgPwD/Ojcb7
         yt5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796343533; x=1796948333;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tnWL/YSWBzw2ccsfga7clg2/+W9Qo/8rlEDeRVYi7Cg=;
        b=kXC7foCG8SgoCxYGd8QwVVmBqWOBt91rnFTNwuay93J9spgdc6C0wuR+78c9ZIYynG
         sEpVCnDuLaVV5ai4XZFKgc/rL5+RzNUhR5pihk+YXSX5Qf3DGqNb0zKG6bND306dagZg
         /8s0djbv4bJKKyht2/TrodkYTJkLPqdQp0iQoJIDglcKebRXy0jAengY6nSrrokzYAnm
         PBP7h+RbKL2RJUxQoDZyELlS/MhPu+LT11AGYoA6KU/HBh59DzYNcCpEIUBxV0OZiTln
         OIezY4XdbDvQiP3vz/Q7n8e26Pff1dixUZDBqy0s9XR5MN+4GN+0EBDrD6UqCyIM+jZs
         gkhw==
X-Forwarded-Encrypted: i=1; AL+hErELSdUY0zgB5uWA9wF5z6bxtj2iuugc9ts6qKZYsehicm8RzGWXDpZ6iLJF0FL8n5DHXK8+eZI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Nonhur4u1z6W6fyueqTsz7Bimh8Yh1XAvc+mo5RWF5/7TypfR
	UGikGeIQS9I3v9UURQPnu7XGRLdyYnM8b52hC/zeqiGpiqXP1d4XoJdw
X-Gm-Gg: AZFdTZeMvQ3ACy91uNvRokn3EjhbwcozVzFKtCQqYqLYnDYNhyJLd2P7jdYp2TxP4eX
	5Vzv6tlQ5ScSF/aT8pd+seXh8Qe9IMxCrCLlZx3sR27if0hNfivQfxrmik0KVAP8wgCPvXysj9b
	UAMtWo79khT2C1X1qtUuVLLT7EJ7iQIhqg7akkPmdJmVVtyj2bA0/ON9gI4CUr9LZxWNCpTCYE5
	5lVlQLf7f5IRtpdR7nRWhD8pXhxorMB7oPj3htcG8H4NWVtJNsQcf5N1PdnD7AgJWc/B/tdqVHO
	02ze4rlrYUVgLN6uW01Q1xVuc+pvhKPxcZ7c7x79Q+COIiOd9nLrgJEiQ7q9chraI1O4EZuCECy
	4hQPi/z/lNxGLEHteipMGxFU+TCpCe/gshh3D8v4ez6yCNr32Cq4zzJm5t0HWPIyJuFwWDxMVEX
	8EYbLlG91YTn1wINsMbujLKn3AG0YTjA1TpphLMvUPrs98w2z1n9eTVwqs4KaFuqGDbRYdV3ojX
	7RGpXT8RPqaPldYo2LSicrRVt69bWPnyR+5G6EvMv3u7YgTZ4zezC4TtFEBV+1h/XUxILjReQfS
	Dpm5lOJPutdTxJc5rvsJfOnVykmce1D7vHH6b+1iGosOvqY6A4XwK3UTkXqZZF1nNTxOilJAVo1
	BXbfwqTAC/MlxnV+S9Xcl19CBzmEL9A==
X-Received: by 2002:a05:7301:9f06:b0:387:3dd4:e79 with SMTP id 5a478bee46e88-3875212fef3mr583812eec.26.1796343533038;
        Thu, 03 Dec 2026 16:18:53 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm1130836eec.12.2026.12.03.16.18.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 16:18:52 -0800 (PST)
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
Subject: [PATCH 5/8] HID: hid-msi: Drain in-flight MCU traffic before suspend
Date: Thu,  3 Dec 2026 16:18:43 -0800
Message-ID: <20261204001846.3801336-6-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261204001846.3801336-1-derekjohn.clark@gmail.com>
References: <20261204001846.3801336-1-derekjohn.clark@gmail.com>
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

Four write paths upstream end with SYNC_TO_ROM, a command sent with no
timeout, so the MCU can still owe an ACK at any moment. Suspend only
cancelled work items. A store issued against the suspending interface
armed a command, waited its full 25 ms and returned -EBUSY, the same
code a missing reply used, and a profile sequence could be cut between
two reports, leaving the MCU working copy and the driver cache
describing different profiles.

Gate commands on a suspended flag. Suspend and resume take rom_mutex
along with it, so a write sequence is indivisible with respect to the
transition, and the 500 ms the driver already documents for the MCU to
come back is now enforced. Commands fail until cfg_resume_fn opens the
gate. A missing reply reports -ETIMEDOUT, since -EBUSY now means
suspended. Suspend waits out an outstanding orphan ACK so no reply
expectation is carried across the transition. That wait covers an ACK
the MCU gives straight away. A device that answers a commit only when
the flash write finishes runs past it.

Fixes: a9517958e828 ("HID: hid-msi: Add MSI Claw configuration driver")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-msi.c | 43 +++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 41 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index 606ff7d65276..d6134ff310f3 100644
--- a/drivers/hid/hid-msi.c
+++ b/drivers/hid/hid-msi.c
@@ -344,6 +344,7 @@ struct claw_drvdata {
 	spinlock_t cmd_lock; /* Lock for cmd data read/write */
 	u8 waiting_cmd;
 	int cmd_status;
+	bool suspended;
 	u16 bcd_device;
 	bool resync; /* Re-read MCU state, set on resume after a device reset */
 	u8 ep;
@@ -576,6 +577,9 @@ static int __claw_hw_output_report(struct hid_device *hdev, u8 index, u8 *data,
 
 	lockdep_assert_held(&drvdata->cfg_mutex);
 
+	if (drvdata->suspended)
+		return -EBUSY;
+
 	/* If expecting an orphan ack, hold next event until MCU has time to clear it */
 	scoped_guard(spinlock_irqsave, &drvdata->cmd_lock)
 		orphaned = drvdata->orphan_ack_pending;
@@ -627,7 +631,7 @@ static int __claw_hw_output_report(struct hid_device *hdev, u8 index, u8 *data,
 								msecs_to_jiffies(timeout));
 
 		dev_dbg(&hdev->dev, "Remaining timeout: %u\n", ret);
-		ret = ret > 0 ? drvdata->cmd_status : ret ?: -EBUSY;
+		ret = ret > 0 ? drvdata->cmd_status : ret ?: -ETIMEDOUT;
 		if (ret)
 			goto err;
 	}
@@ -877,6 +881,8 @@ static ssize_t apply_store(struct device *dev, struct device_attribute *attr,
 	flush_delayed_work(&drvdata->rgb_queue);
 
 	guard(mutex)(&drvdata->rom_mutex);
+	if (drvdata->suspended)
+		return -EBUSY;
 
 	ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_SYNC_TO_ROM, NULL, 0, 0);
 	if (ret)
@@ -948,6 +954,9 @@ static int claw_mkey_store(struct device *dev, const char *buf, u8 mkey)
 
 set_buttons:
 	scoped_guard(mutex, &drvdata->rom_mutex) {
+		if (drvdata->suspended)
+			return -EBUSY;
+
 		ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_WRITE_PROFILE_DATA,
 					    (u8 *)&report, sizeof(report), 25);
 		if (ret)
@@ -1077,6 +1086,9 @@ static ssize_t rumble_intensity_left_store(struct device *dev,
 	report.intensity = val;
 
 	guard(mutex)(&drvdata->rom_mutex);
+	if (drvdata->suspended)
+		return -EBUSY;
+
 	ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_WRITE_PROFILE_DATA,
 				    (u8 *)&report, sizeof(report), 25);
 	if (ret)
@@ -1142,6 +1154,9 @@ static ssize_t rumble_intensity_right_store(struct device *dev,
 	report.intensity = val;
 
 	guard(mutex)(&drvdata->rom_mutex);
+	if (drvdata->suspended)
+		return -EBUSY;
+
 	ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_WRITE_PROFILE_DATA,
 				    (u8 *)&report, sizeof(report), 25);
 	if (ret)
@@ -1290,6 +1305,9 @@ static int claw_write_rgb_state(struct claw_drvdata *drvdata)
 	}
 
 	guard(mutex)(&drvdata->rom_mutex);
+	if (drvdata->suspended)
+		return -EBUSY;
+
 	/* Loop through (up to) 8 pages of RGB data */
 	for (f = 0; f < drvdata->rgb_frame_count; f++) {
 		scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
@@ -1818,6 +1836,10 @@ static void cfg_resume_fn(struct work_struct *work)
 	struct claw_drvdata *drvdata = container_of(dwork, struct claw_drvdata, cfg_resume);
 	bool gp_registered, rgb_registered, resync;
 
+	scoped_guard(mutex, &drvdata->rom_mutex)
+		scoped_guard(mutex, &drvdata->cfg_mutex)
+			drvdata->suspended = false;
+
 	/* Pairs with smp_store_release from claw_resume in process context */
 	resync = smp_load_acquire(&drvdata->resync);
 
@@ -2027,7 +2049,7 @@ static int claw_resume(struct hid_device *hdev, bool resync)
 		smp_store_release(&drvdata->resync, true);
 	}
 
-	/* MCU can take up to 500ms to be ready after resume */
+	/* Give the MCU time to come back, cfg_resume_fn clears the gate */
 	schedule_delayed_work(&drvdata->cfg_resume, msecs_to_jiffies(500));
 	return 0;
 }
@@ -2062,6 +2084,7 @@ static int msi_reset_resume(struct hid_device *hdev)
 static int claw_suspend(struct hid_device *hdev)
 {
 	struct claw_drvdata *drvdata = hid_get_drvdata(hdev);
+	bool orphaned;
 
 	if (!drvdata)
 		return -ENODEV;
@@ -2070,6 +2093,22 @@ static int claw_suspend(struct hid_device *hdev)
 	cancel_delayed_work_sync(&drvdata->cfg_setup);
 	cancel_delayed_work_sync(&drvdata->rgb_queue);
 
+	guard(mutex)(&drvdata->rom_mutex);
+	guard(mutex)(&drvdata->cfg_mutex);
+	drvdata->suspended = true;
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
2.56.0

