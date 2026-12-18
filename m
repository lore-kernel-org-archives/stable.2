Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797571743;
	b=jzRehb/eQzMthyfNwE0902VWWLaGZ2hiYYmnOhl3R1JMAYBOeW1ZLBwr2SjKML1QouSQ
	 eNnY2jtOA5tdMSiIJJK7A9GLjBU+a2D/xJ0LAjTaalPfE1jJtWyDG+8QLiaxsqNOhjzCj
	 +zs7d2OOn3SsW/t9DJgXl5nk9TEq3BNMytLzsti/UFQNNaOdV2Lf8R0TpL2X7Ajp4Ujsr
	 W8qKs6lOQ1dkx5BviNMxpCkV/LpN1i+ZZLzXcg71aUM6Bbmw1reRpbDfgCvY+lna7ugVS
	 dsk2CiTJ84xhCkuJdHvsRVR95Duadu9gsGku++OXDlPx2Zw/nR/TnfeEjIfUOQRXicA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797571743;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zRw8bzQKgRhapzPyPgEzAYVFp8Lm7uzLnfiX8dzNGvA=;
	b=uduo6zDoRtUVGeErNZDQvFZWltd61XjKLG5KWHpmDF3wt3G6aFQeFyH2HyEaHxUbsNph
	 KgFRZI3VssytOz4V8J8feSJVnX6n3eGFn6RragB4312JYhOQoiJojYQhVALGnR7Tfjb3w
	 I3yGmdwvEfrhtPeMREUNr0uwSKqcCixC0SH6rYuMVxrFoh5CCy1tMRdRqzwe8P/WLD+Sv
	 TkXSbUvSZXrNO+myMG+5lI1Epr8GVD4R4LJLQFmwGucK2o/gZr8NAHHkbiTLvYcN4xm1w
	 nD4iPT9dfoEy275lIaGGYumpS3ddBUsiJZvbcgDTDR6IqBxsUp7PFf3iGKtiZLNvzjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="dWELy/D2";
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B765606A689
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 05:29:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B765606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dWELy/D2
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso2125466c88.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 21:29:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797571743; x=1798176543; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zRw8bzQKgRhapzPyPgEzAYVFp8Lm7uzLnfiX8dzNGvA=;
        b=dWELy/D2cwyvZ8hyBz0bTFYcyL9tofuobt7umVTK5KUy2Dpe/efK8H+oewxXGbOXaX
         Qk3T93pzxf2exWCnKhuhsZervnUJg+l04LNpUWw/9A6qWfhQ4mW/mYSDy7FBeBkehTr1
         w4mdRqrJ09yIJQYPbG4nhM/GuSwl4/ckAhL6jLOgoi94zJCqqn1g1NLpRxlIZO4rLr7h
         lP1BK+cGK9cbzNQ+50LkEhGcTNWp6EtkACWWA4jkxK1dLhfKx3IjmKrXOr/EZOh70CGx
         32kEKEB3qVp+eEGSc/K2VJsX4w0hpd9MUN5C3jmJUvp2YL5u5pUd0o0iqNo76ixTBO85
         7qWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797571743; x=1798176543;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zRw8bzQKgRhapzPyPgEzAYVFp8Lm7uzLnfiX8dzNGvA=;
        b=rUeWgRLuxT4CQw0/iMhDueogiVVAaIjQJJqOsVB523ZwSOUJvmJsHkcfs9NAl13CAo
         FFQqsehMV1u8AjlNtBCOqxl0l7Vdc9I2o0c1u9NOLBj+TSxSSyToM3lL07LqQTbWwHm7
         evZMoAYW9YrO0RYmffeJzWqxQQYiFt3ipXyKNrkD0ofs1VI0ef9ZofuaL2q1FjhGOvtQ
         H9NTedqzkI+AncKDmkVrsbBqV+qOL5dJMvSQfHWRcDWzhYTe2mbntUpoMXwxvMbtkzvX
         xw4kaCUAndXL9nroTFE6+A8P8S32Squoqw4bAblaG7b0Bq6KWhkZUOzwus2GqggYx3aj
         VTew==
X-Forwarded-Encrypted: i=1; AL+hErFgUsH3O2w9OkNBXeRRRhyiiWdPF2zgJHu6tO8+0AyLosoM8p/efzrtDoD8IAvQXh1gqGlu4iY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+S0n2TnzsKJqYm8FZFpPtq+8bYmH7Iugns72/DILA2Yggy/hc
	j0hbkQ7E7MMEwg5OL0W98N8NcYLl54E1QrCe/r0hOsSireUTnbj02A+n
X-Gm-Gg: AZFdTZfriLtHgXqXMU9uwIGosGUF1i8uYHRQ6dS/kqcih0w03RxbZaZqnbTOd0ACuLR
	9e0Fm6gClRRVg+/JNwPU61ll5WuHCF9Y5GQZBv8qlbGaHYYwtGYy4NT8ajKHXTYAEAst9CM2a6c
	jHE+xB1L3LuOYNAiGs7ebyOu9DzCNv+atHFv3v3eFkpBwwDUeg9sX3GFG3mED76irEDFrKf+97F
	ZwcmSBmna+bN9VasNdaqJiipR4Gc8j8oiXP7eef05SmoQcjFch6UCHNd94LW/qSe9BUkWvG/cfV
	vt7UvI4hQHrJCYOCjO+3z+BxJYEgkDWHY/VtkkBIfZJISbqqJcnSo8UD5Gt2wdhuAp+jj9J4jiU
	D5woE1ajoIAUcogzieBQrKIymeHV0soT2hbMRb/OvE95fvaddNgLQJgET10D4OegfFy3QWmo4iZ
	Cz2PKMBJyegD/+tkO3+9cQjpoWyy/MN/9A2hl3Sm5YPp6qbcPdG+l3BxBty06Lh973mahWvc9dn
	bw++JBMEp3CTtpn3RdIp9aNLXC1C4+7W6cPYjqqv39/uexrx3hmaDj4cyJB2myEI8IqXrKOwR5Z
	cKvc+VxZKDuDJ29M0EWtnNhPJBHSxN0GYtiGsbB31AYMSSJkSpbW7YIbTMmp/IuOgUXgBOe/eAR
	pZswqEYR1NMqmeRgk3aHvXNACya47HIZ+gdstiZaynVWaLnRqJxk=
X-Received: by 2002:a05:701b:45:10b0:1ba:bafc:89a2 with SMTP id a92af1059eb24-1bc0501f7c0mr5001961c88.3.1797571742511;
        Thu, 17 Dec 2026 21:29:02 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm22618881c88.3.2026.12.17.21.29.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:29:02 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v5 7/9] HID: hid-msi: Drain in-flight MCU traffic before suspend
Date: Thu, 17 Dec 2026 21:28:48 -0800
Message-ID: <20261218052854.3224704-7-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797555152.git.derekjohn.clark@gmail.com>
References: <20261215181251.742256-1-derekjohn.clark@gmail.com>
 <cover.1797555152.git.derekjohn.clark@gmail.com>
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

Suspend only cancelled work items, so a store could arm a command that
waited out its full reply timeout and cut a profile sequence between two
reports. Gate commands on a suspended flag held under rom_mutex, drain
the resume work before closing the gate, and report -ETIMEDOUT for a
missing reply instead of -EBUSY, which now means suspended.

Fixes: a9517958e828 ("HID: hid-msi: Add MSI Claw configuration driver")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-msi.c | 63 +++++++++++++++++++++++++++++++++++++++----
 1 file changed, 58 insertions(+), 5 deletions(-)

diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index 2de8488ca723..2daf47c19eb0 100644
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
@@ -588,6 +589,9 @@ static int __claw_hw_output_report(struct hid_device *hdev, u8 index, u8 *data,
 
 	lockdep_assert_held(&drvdata->cfg_mutex);
 
+	if (READ_ONCE(drvdata->suspended))
+		return -EBUSY;
+
 	/* If expecting an orphan ack, hold next event until MCU has time to clear it */
 	scoped_guard(spinlock_irqsave, &drvdata->cmd_lock)
 		orphaned = drvdata->orphan_ack_pending;
@@ -639,7 +643,7 @@ static int __claw_hw_output_report(struct hid_device *hdev, u8 index, u8 *data,
 								msecs_to_jiffies(timeout));
 
 		dev_dbg(&hdev->dev, "Remaining timeout: %u\n", ret);
-		ret = ret > 0 ? drvdata->cmd_status : ret ?: -EBUSY;
+		ret = ret > 0 ? drvdata->cmd_status : ret ?: -ETIMEDOUT;
 		if (ret)
 			goto err;
 	}
@@ -899,6 +903,8 @@ static ssize_t commit_store(struct device *dev, struct device_attribute *attr,
 	flush_delayed_work(&drvdata->rgb_queue);
 
 	guard(mutex)(&drvdata->rom_mutex);
+	if (READ_ONCE(drvdata->suspended))
+		return -EBUSY;
 
 	/* Pairs with smp_store_release from claw_rgb_schedule_locked */
 	if (smp_load_acquire(&drvdata->rgb_dirty))
@@ -978,6 +984,9 @@ static int claw_mkey_store(struct device *dev, const char *buf, u8 mkey)
 
 set_buttons:
 	scoped_guard(mutex, &drvdata->rom_mutex) {
+		if (READ_ONCE(drvdata->suspended))
+			return -EBUSY;
+
 		ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_WRITE_PROFILE_DATA,
 					    (u8 *)&report, sizeof(report), 25);
 		if (ret)
@@ -1107,6 +1116,9 @@ static ssize_t rumble_intensity_left_store(struct device *dev,
 	report.intensity = val;
 
 	guard(mutex)(&drvdata->rom_mutex);
+	if (READ_ONCE(drvdata->suspended))
+		return -EBUSY;
+
 	ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_WRITE_PROFILE_DATA,
 				    (u8 *)&report, sizeof(report), 25);
 	if (ret)
@@ -1172,6 +1184,9 @@ static ssize_t rumble_intensity_right_store(struct device *dev,
 	report.intensity = val;
 
 	guard(mutex)(&drvdata->rom_mutex);
+	if (READ_ONCE(drvdata->suspended))
+		return -EBUSY;
+
 	ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_WRITE_PROFILE_DATA,
 				    (u8 *)&report, sizeof(report), 25);
 	if (ret)
@@ -1334,7 +1349,10 @@ static int claw_write_rgb_state(struct claw_drvdata *drvdata, u32 seq)
 		report.brightness = drvdata->rgb_brightness;
 	}
 
-	guard(mutex)(&drvdata->rom_mutex);
+	/* Pairs with smp_store_release from claw_resume */
+	if (smp_load_acquire(&drvdata->resync))
+		return -EBUSY;
+
 	/* Loop through (up to) 8 pages of RGB data */
 	for (f = 0; f < drvdata->rgb_frame_count; f++) {
 		scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
@@ -1525,6 +1543,10 @@ static int claw_apply_rgb_state(struct claw_drvdata *drvdata)
 	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
 		seq = drvdata->rgb_seq;
 
+	guard(mutex)(&drvdata->rom_mutex);
+	if (READ_ONCE(drvdata->suspended))
+		return -EBUSY;
+
 	claw_rgb_snapshot_color(drvdata);
 
 	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
@@ -1979,6 +2001,9 @@ static void cfg_setup_fn(struct work_struct *work)
 
 	/* Pairs with smp_store_release from cfg_resume_fn */
 	if (smp_load_acquire(&drvdata->resync) && !clear_resync) {
+		if (READ_ONCE(drvdata->suspended))
+			return;
+
 		if (drvdata->resync_attempts < CLAW_RESYNC_MAX_ATTEMPTS) {
 			drvdata->resync_attempts++;
 			schedule_delayed_work(&drvdata->cfg_setup, msecs_to_jiffies(1000));
@@ -2015,6 +2040,11 @@ static void cfg_resume_fn(struct work_struct *work)
 	struct claw_drvdata *drvdata = container_of(dwork, struct claw_drvdata, cfg_resume);
 	bool gp_registered, rgb_registered, commit_registered, resync, rgb_dirty;
 
+	scoped_guard(mutex, &drvdata->rom_mutex)
+		scoped_guard(mutex, &drvdata->cfg_mutex)
+			/* Pairs with the READ_ONCE readers */
+			WRITE_ONCE(drvdata->suspended, false);
+
 	/* Pairs with smp_store_release from claw_resume in process context */
 	resync = smp_load_acquire(&drvdata->resync);
 
@@ -2177,8 +2207,8 @@ static void claw_remove(struct hid_device *hdev)
 	if (!drvdata)
 		return;
 
-	cancel_delayed_work_sync(&drvdata->cfg_resume);
-	cancel_delayed_work_sync(&drvdata->cfg_setup);
+	disable_delayed_work_sync(&drvdata->cfg_resume);
+	disable_delayed_work_sync(&drvdata->cfg_setup);
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
 		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
@@ -2248,7 +2278,7 @@ static int claw_resume(struct hid_device *hdev, bool resync)
 			}
 	}
 
-	/* MCU can take up to 500ms to be ready after resume */
+	/* Give the MCU time to come back, cfg_resume_fn clears the gate */
 	schedule_delayed_work(&drvdata->cfg_resume, msecs_to_jiffies(500));
 	return 0;
 }
@@ -2283,14 +2313,37 @@ static int msi_reset_resume(struct hid_device *hdev)
 static int claw_suspend(struct hid_device *hdev)
 {
 	struct claw_drvdata *drvdata = hid_get_drvdata(hdev);
+	bool orphaned;
 
 	if (!drvdata)
 		return -ENODEV;
 
 	cancel_delayed_work_sync(&drvdata->cfg_resume);
+
+	{
+		guard(mutex)(&drvdata->rom_mutex);
+		guard(mutex)(&drvdata->cfg_mutex);
+		WRITE_ONCE(drvdata->suspended, true);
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

