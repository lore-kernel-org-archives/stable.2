Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798519296;
	b=hIepLRdPTTLruNLM6TvAuFo3TvbNa9Gfm1fczZstNMkeBizz10TUuA1g6k5j6W4OgkSX
	 eiYE0eWnKWk0NJOKb9BmZFvNevZn86E4MK6sfeuwJxcLD5F0xsSxOb8ewyno6TtAXc+t7
	 TFrmgUsmSy2Tn3ecfrl1ZGesISfgVvRiJFbIvBZHBzeDHDSt9MdWIzwG8K21j6bj/zuRx
	 M3dW6GQU7shBPkI0s9VZfsWg9Ef/IyfnMyGlUrdfBBF5GWUJQZI7uRGVLoD1RjIQNC9Cd
	 eVjz/RxFVupPhb00HkrFCsW9y27Ka4KgMFOzsQgOxrZtP5zx7euq0EgJ+CYdunmxQqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798519296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=djLZrS6PLJNzt6wemcTkt98x1CUyjVd0ScyA4Ibrssc=;
	b=Z+3nj85c5jDwFmxXpbwcRuGk8Xk9Xi8AP8wlDQffQGgGhJKLziXkyqJ54Xfj/MRtuUZu
	 dDTwD/fDt3+6ZnGqIiKIV6sDWI9JZWjEDa1DO4lxGkNVuJFgV0XnVl+K8erP2Pi/i8Q7j
	 iFLfEVzCz06hPuQikwCNWbZKLFyJwWlz87x1NSVVFKOQPEn2E0gy+MN8CQrp+a39UPXUC
	 e3rwsGG2UyD8xW1qgGvHpDF4xEdDHaCBMwbiZWotoS03IXkqqdZ7XggKp+vynK0K/V3Em
	 ZBP0yO6+XoAwWjX1RNjEsBiEvmWoN/R1AqnLbeGM5fly9u0jpsZ3CJzG8HimM8AdmRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=APXTbYIK;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DFF7606A335
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 04:41:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DFF7606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=APXTbYIK
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38d1f92f073so2966110eec.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 20:41:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798519294; x=1799124094; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=djLZrS6PLJNzt6wemcTkt98x1CUyjVd0ScyA4Ibrssc=;
        b=APXTbYIKrhNdaRVae98BgMUiHk5qtyOOVbgzYhdxe1zmlXvLf+Yr8OpP5fSWBsWjTh
         2XvH4QRqCd59CZ9p+SVnbgYP7TAklmnOTgCcMFi05JfsqNuXZvmgwm6bKVnN0bVGv8nb
         UqSAAC68l8F3/oMzlSmx3n5l+RJFxH2H0f6Nqvp388fq/T4/FzjzEAff1kE+CjXhCBjC
         4sglK9lG0CDa89suy6qGZJql/R+4vyngYW6jRove38d+F59CekE7r0dqEP0bdKvlZuK5
         fsORX+U+BqF2M0QAeHuXf1HufJi0sy6lF5ZBQ5rNpEuwZB3msiC/CXHuh0oPZGpDq3Dr
         Q/GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798519294; x=1799124094;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=djLZrS6PLJNzt6wemcTkt98x1CUyjVd0ScyA4Ibrssc=;
        b=0KKMagwDEP5JaM2MfdWc8kRvra5J9o5sr6zbBDtKnNPvrz4x6OicVyRIjAw9wcrfEe
         PMq6+VG4Ue4Yw4RLuolsnD/VH799un54lYu8iA4yWhpBP7wZS9LD63xLrujMBa69zR3i
         oLRcP4wT14oI7GvM4Jw9r5LJc9l6r1xIOp+hwVgBYEBmISwAX3mnjpSBGU4ancYHX+13
         BRkE5VBh3xUmXsfVjVB6sVO3i1QrxxnbOTbBZrxgQk9QOmr/zqCfz28IqlvqhGLe5V8F
         OwtszV5Ky17rpq5b8YSPHXKYEecpwbCwp9QX+sbMAT2JbXP/Z3zFyxwXvFgiCgion5h3
         BsWQ==
X-Forwarded-Encrypted: i=1; AL+hErG7mEZ/RlAw93sxP/8Zfwhv3L50VH0ug9aVgyexMlZzm8hoEITHO0h6CJ6EjBCVG4vWeIh3ufk=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0QxHRAeoSgo2anPCAmUX684J05tqftwOhcLMs8X3pMZMy3xau
	JVz2Cd5/mdXYJez65cvayPUKkyfiyk/V04SugZRQ044aVGqySzTmuU/9
X-Gm-Gg: AZFdTZdff6jZ3C8oL8XISuxvCcPtoWlfmJqyraXDTHpc7k6HpGo7pHF1llrK8FUjqSY
	JujKSd5exmUa3HKWCZ7aN6WD4UgQ48zXZo4AOqGqtXEgVSrnDUlrdUDmUgqKCPKZTTmjQL6v+Zp
	mAL7cy4aB7DbuDzZsHIDuJLf7ybKAgswlGFiSUbcvomsZyIRohW5TDntxmLovNylQSlehRcItjN
	rl65jBpE5GamxN1fl6FYtLG04ruVZ1vMLm/PC3bGRdtKfz0SvW5CXJVgzPqwD6zI/+sNNX9AQT+
	UGyjHhk11sctMnexzk6oCcOHH0qiT68eG3pSPDA6W+6mbDskQsjekk7mtjNH2fb7B9isEviqt7G
	bmv3tf+xQAQYj4JPzE5OstYIaiVT7hY5SYjG9b43TxaNfSxSxv8hGpiCEIp4AamBVqPyAmvVt6L
	je57rlbtrsi1mgISh9nvnu8kc9mZdkHPuZPD04Y9OQ/39obMdzCOC/TdVxSjii/lcuvcXCrfv6v
	lFIDJtIjxzQIKSlD2ot/qpx7OGSYH454v/tyZ4fIGT/K1XpvtXnuBQFnBMcKVtCZPXPNJvLrPY5
	hPpbXwHDjbBoh0N7apqpKpHdEeKKtXGjCnfpZRGT8qA11IlSbzEdKNrjKLemK5OzvrdfsXQEfBG
	8ERt+5xRFG6FN9TO2Ver4OuKbWzJgYt6o7alOUIPeSUfEfZI72bloUU8csur0TFh4V8MnBPRrPZ
	8=
X-Received: by 2002:a05:7300:f409:b0:38b:7ca7:3a33 with SMTP id 5a478bee46e88-38b7ca7480emr23789416eec.14.1798519294346;
        Mon, 28 Dec 2026 20:41:34 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c3397f5sm33102586eec.6.2026.12.28.20.41.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:41:34 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	kenhou@kenhou.net,
	green.koala2979@fastmail.com,
	stable@vger.kernel.org
Subject: [PATCH v6 7/9] HID: hid-msi: Drain in-flight MCU traffic before suspend
Date: Mon, 28 Dec 2026 20:40:54 -0800
Message-ID: <20261229044056.600035-8-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229044056.600035-1-derekjohn.clark@gmail.com>
References: <20261229044056.600035-1-derekjohn.clark@gmail.com>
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
 drivers/hid/hid-msi.c | 84 +++++++++++++++++++++++++++++++++++++------
 1 file changed, 74 insertions(+), 10 deletions(-)

diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index 05c5b24192e04..559824f8a64bb 100644
--- a/drivers/hid/hid-msi.c
+++ b/drivers/hid/hid-msi.c
@@ -347,6 +347,7 @@ struct claw_drvdata {
 	u8 resync_retries;
 	u8 waiting_cmd;
 	int cmd_status;
+	bool suspended;
 	u16 bcd_device;
 	u32 resync_seq; /* Bumped under frame_lock on each reset, guards the resync flag */
 	bool resync; /* Re-read MCU state, set on resume after a device reset */
@@ -591,6 +592,9 @@ static int __claw_hw_output_report(struct hid_device *hdev, u8 index, u8 *data,
 
 	lockdep_assert_held(&drvdata->cfg_mutex);
 
+	if (READ_ONCE(drvdata->suspended))
+		return -EBUSY;
+
 	/* If expecting an orphan ack, hold next event until MCU has time to clear it */
 	scoped_guard(spinlock_irqsave, &drvdata->cmd_lock)
 		orphaned = drvdata->orphan_ack_pending;
@@ -642,7 +646,7 @@ static int __claw_hw_output_report(struct hid_device *hdev, u8 index, u8 *data,
 								msecs_to_jiffies(timeout));
 
 		dev_dbg(&hdev->dev, "Remaining timeout: %u\n", ret);
-		ret = ret > 0 ? drvdata->cmd_status : ret ?: -EBUSY;
+		ret = ret > 0 ? drvdata->cmd_status : ret ?: -ETIMEDOUT;
 		if (ret)
 			goto err;
 	}
@@ -926,6 +930,8 @@ static ssize_t commit_store(struct device *dev, struct device_attribute *attr,
 	flush_delayed_work(&drvdata->rgb_queue);
 
 	guard(mutex)(&drvdata->rom_mutex);
+	if (READ_ONCE(drvdata->suspended))
+		return -EBUSY;
 
 	/* Pairs with smp_store_release from claw_resume */
 	if (smp_load_acquire(&drvdata->resync))
@@ -1013,6 +1019,9 @@ static int claw_mkey_store(struct device *dev, const char *buf, u8 mkey)
 
 set_buttons:
 	scoped_guard(mutex, &drvdata->rom_mutex) {
+		if (READ_ONCE(drvdata->suspended))
+			return -EBUSY;
+
 		ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_WRITE_PROFILE_DATA,
 					    (u8 *)&report, sizeof(report), 25);
 		if (ret)
@@ -1150,6 +1159,9 @@ static ssize_t rumble_intensity_left_store(struct device *dev,
 	report.intensity = val;
 
 	guard(mutex)(&drvdata->rom_mutex);
+	if (READ_ONCE(drvdata->suspended))
+		return -EBUSY;
+
 	ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_WRITE_PROFILE_DATA,
 				    (u8 *)&report, sizeof(report), 25);
 	if (ret)
@@ -1223,6 +1235,9 @@ static ssize_t rumble_intensity_right_store(struct device *dev,
 	report.intensity = val;
 
 	guard(mutex)(&drvdata->rom_mutex);
+	if (READ_ONCE(drvdata->suspended))
+		return -EBUSY;
+
 	ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_WRITE_PROFILE_DATA,
 				    (u8 *)&report, sizeof(report), 25);
 	if (ret)
@@ -1389,7 +1404,10 @@ static int claw_write_rgb_state(struct claw_drvdata *drvdata, u32 seq)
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
@@ -1583,6 +1601,10 @@ static int claw_apply_rgb_state(struct claw_drvdata *drvdata)
 	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
 		seq = drvdata->rgb_seq;
 
+	guard(mutex)(&drvdata->rom_mutex);
+	if (READ_ONCE(drvdata->suspended))
+		return -EBUSY;
+
 	claw_rgb_snapshot_color(drvdata);
 
 	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
@@ -1626,6 +1648,8 @@ static void claw_rgb_queue_fn(struct work_struct *work)
 	}
 
 	ret = claw_apply_rgb_state(drvdata);
+	if (ret == -EBUSY)
+		return; /* claw_resume_fn re-arms the queue on resume */
 	if (ret)
 		dev_err(&drvdata->hdev->dev, "Failed to apply RGB state: %d\n", ret);
 
@@ -1936,8 +1960,10 @@ static void cfg_setup_fn(struct work_struct *work)
 	ret = claw_hw_output_report(drvdata->hdev, CLAW_COMMAND_TYPE_READ_GAMEPAD_MODE,
 				    NULL, 0, 25);
 	if (ret) {
-		dev_err(&drvdata->hdev->dev,
-			"Failed to read gamepad mode: %d\n", ret);
+		/* A suspend race returns EBUSY and is not a device fault */
+		if (ret != -EBUSY)
+			dev_err(&drvdata->hdev->dev,
+				"Failed to read gamepad mode: %d\n", ret);
 		goto prep_rgb;
 	}
 	gamepad_ready = true;
@@ -1952,8 +1978,9 @@ static void cfg_setup_fn(struct work_struct *work)
 
 	ret = claw_read_rgb_config(drvdata->hdev);
 	if (ret) {
-		dev_err(&drvdata->hdev->dev,
-			"Failed to read RGB config: %d\n", ret);
+		if (ret != -EBUSY)
+			dev_err(&drvdata->hdev->dev,
+				"Failed to read RGB config: %d\n", ret);
 		goto try_gamepad;
 	}
 	rgb_ready = true;
@@ -1962,8 +1989,14 @@ static void cfg_setup_fn(struct work_struct *work)
 	/* Add sysfs attributes after we get the device state */
 try_gamepad:
 	if (rgb_ready || !drvdata->rgb_addr) {
-		if (gamepad_ready)
+		if (gamepad_ready) {
+			if (was_resync) {
+				/* Profile ACKs die with the MCU reset */
+				scoped_guard(spinlock_irqsave, &drvdata->profile_lock)
+					drvdata->profile_pending = CLAW_NO_PENDING;
+			}
 			clear_resync = true;
+		}
 	}
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock)
@@ -2056,6 +2089,9 @@ static void cfg_setup_fn(struct work_struct *work)
 	    READ_ONCE(drvdata->resync_seq) != resync_seen) {
 		bool retry;
 
+		if (READ_ONCE(drvdata->suspended))
+			return;
+
 		/* frame_lock pairs with the budget reset in claw_resume */
 		scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
 			retry = drvdata->resync_retries <
@@ -2116,6 +2152,11 @@ static void cfg_resume_fn(struct work_struct *work)
 	struct claw_drvdata *drvdata = container_of(dwork, struct claw_drvdata, cfg_resume);
 	bool gp_registered, rgb_registered, commit_registered, resync, rgb_dirty;
 
+	scoped_guard(mutex, &drvdata->rom_mutex)
+		scoped_guard(mutex, &drvdata->cfg_mutex)
+			/* Pairs with the READ_ONCE readers */
+			WRITE_ONCE(drvdata->suspended, false);
+
 	/* Pairs with smp_store_release from claw_resume in process context */
 	resync = smp_load_acquire(&drvdata->resync);
 
@@ -2278,8 +2319,8 @@ static void claw_remove(struct hid_device *hdev)
 	if (!drvdata)
 		return;
 
-	cancel_delayed_work_sync(&drvdata->cfg_resume);
-	cancel_delayed_work_sync(&drvdata->cfg_setup);
+	disable_delayed_work_sync(&drvdata->cfg_resume);
+	disable_delayed_work_sync(&drvdata->cfg_setup);
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
 		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
@@ -2355,7 +2396,7 @@ static int claw_resume(struct hid_device *hdev, bool resync)
 			}
 	}
 
-	/* MCU can take up to 500ms to be ready after resume */
+	/* Give the MCU time to come back, cfg_resume_fn clears the gate */
 	schedule_delayed_work(&drvdata->cfg_resume, msecs_to_jiffies(500));
 	return 0;
 }
@@ -2390,14 +2431,37 @@ static int msi_reset_resume(struct hid_device *hdev)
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

