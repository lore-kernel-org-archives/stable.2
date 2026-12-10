Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861856;
	b=taKjnLpk6TNRPecd7hD+SbucEKmyryUM11ov4BiC0gWNdx+zOQkEc66J65jnB85b8wIV
	 m5tCRynQCrnHljRJ6w17DcXYGTr1z3pOtYCNo2kMGoSwMj8pZmd2xzDUBqhErYrcWF3zH
	 ZO/Vj50A1qCPZuKxokTLjJdTkjco0AlZOCABCd+XUAmsr8SwviD9/dmy03xqSD/JnG3O5
	 gnd9BpQMt0SpnZubPDBgexUSrVO923FObhj8evuCsFvZrbGJVLwZsx59ake/Zffn9cpJP
	 QfSGqu8ztbbW4Bf7aGQEJntAsld5jzE0mJKvKH4OwrJnmS2SCfgLOcgmIpK+P5fVzCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861856;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0lLBIHKUDO0s7BUQqJof2xMWstgvSoqQYAwUnvQ6XeE=;
	b=IpP9fpAPIfre8LEzq1+31FFsbhQwd1bYAvfFFfKkOG4PTKiRyvCbpmu7QRBqxElK8Rl5
	 eM5+dLL9tw8IQj6pKKkrbOL1BvzpB/zdhejNkcjzG+9rtRCj6iFnSCCqqkeiWtMF2P1bB
	 fGVbxwjX/hD4CN5pJRMWiOlurGfz+yVuMuIpn/jAz+aHaHkKqQ8xtuBhw97SlZ6O7aGoi
	 9Kxmqi6WdJYkZFB+rcv2b54K34ID3pRuXjKvuULz56iR+ycURXq0fyonQuarE976hTyXj
	 cdUr+0jmuN0JKE43nEyyTHw20MjADb/yUOIQRyoV5jG7bP92obH3DvPafg4CO5ZZLOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=06k927Ch;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2884C606A689
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 00:17:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2884C606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=06k927Ch
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-387609bc451so389215eec.1
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 16:17:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861855; x=1797466655; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0lLBIHKUDO0s7BUQqJof2xMWstgvSoqQYAwUnvQ6XeE=;
        b=06k927Chd8kCB3r1pvx7L97ri1VbCOvZGqvt4D7FqkuNiQ0uiBjHKTI05wQi63/QAl
         Jh+KzBRDEX4kb3mihGAAoK+OQrJYJBsdmvlgg88lcO4DerUphX9uEFgIR7iJZg0b07PJ
         SNa43njgyP/YsicD2qs7kxT1a36RWNWUA0TJ/3zP1b6qq5xIPOGqElLJyRkNP9VY/Lbq
         9/8XcLjzOAREx8l9YCXk/VY4GgC8YEhRCLLd7iNo32gwchgzVT7/x8pouim4pwzP+Er2
         LWeX3XR/afITmSD3QQkzTfKjy5Ae5skV7fZm0aastA1XUWYTYKnERDIXgxikjmEHbwK7
         ZoIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861855; x=1797466655;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0lLBIHKUDO0s7BUQqJof2xMWstgvSoqQYAwUnvQ6XeE=;
        b=U2T7Lv5SvJD2fsFX1eeW2Ys2R85wrnO2k7Vy8GvHYwS//XIGMqWKgq/oXS1Muob3sk
         J83+gXh7p6Pz7Wkt/JGeJIO3A0WaXpnxSZEqCE/v98QKM7gzPsmTtiAuGj0mmQqpo4c1
         sQSJmPfv2xuZa4V1uvzIXQ+/593p8/7nobek6Y+/PWBoMQZDxs1FQlt6AOXalc+jrW6d
         M4scGX6wyNa9H1h2mTx7Syt0pMjvT+/Z2IoVLGLrWjNXLGpdaGEvKH/RfzqJwJ7NXcsM
         WAxNfltstEesAc9wbj12UKQXq8JBo/d08b8d5wBkeYtDNmUwNrwzgfF+rOJ9tAoSMOCZ
         rmXA==
X-Forwarded-Encrypted: i=1; AL+hErEjHXielMjQsvw/LkSRbxRXFpWk+PUHRTXKmmupWW/1zkYfkxpUnvWjIoAx2qQYC0xwd+Z7J3o=@vger.kernel.org
X-Gm-Message-State: AB4q+uERewRq7tACC6ENjNMfJNJeOeka5mjtJYMfLuqZUZHxWCv9xSc1
	IHJBvfhV3HoUbHmSk2Q6xIfhnsedpL1ixpaX0zr75GfgXUonfzD2xQqL
X-Gm-Gg: AZFdTZeylE+RZuhZWcdhwyP3F9A9P8nYK5e67cy8wdCpjF+puF6A0bU7zxX/KZwObM0
	5h8860QIvOXkhP6T2pitRE6hikoLL+K7cd44ePz/hKjQffJH1Jq9ysOz3H/MjLPjo3JOmIKQtXY
	ww9FTzk7awjreMSyOOYfyuVrvxSA9TZhXlj7Uqdle65oSY+BfchXTZpG8f3kGO11zuKDCwavG9e
	EPxqA3U0muBaaiCGv3BwoMn/B/5uiXTtkRii7xPmQaoNwIguqeE3JpPnOXJ8kA/xiku+ARyUss0
	lfAiRAi3kdNDjmEFwWu/L7ltJMSe0dpqnG7ZfnV7f1/ptcOJlcwae9tZdjUP1+uLqQd02zmqavx
	2g27N2cg3UtI5Ql/VSsLo6EXa9B9MeKx+ORuoVi+svlNZeag+Pj5gWaiyZLTx4M6OUohRjxLfmf
	R9e39EV20MuMJ6Rbil35ZVoE3HnI5JzMglY27mjXYRyzcgcKsD2oGxPt0zlSncmfLE6a34CkP2X
	C0CBEUTwwNkbY8kMy8BDrwyQsrOc0jjEmYV30EZpr5KIugpsFT97y+QMaGB/p7HIGp+hn6RPj0Y
	rolU0eFE59ueFgOx6rIVv+uilNZQpWVYhth6CFXZ7bjFhUynsS3Yvp8UdFibaCJj1EFZC8gcDHx
	y+66K/6U1DE/bMMXb1uJc5TKU0oqWsQ==
X-Received: by 2002:a05:7301:2a0d:b0:36d:be15:2dd6 with SMTP id 5a478bee46e88-389ccb165b0mr1567206eec.11.1796861855334;
        Wed, 09 Dec 2026 16:17:35 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befeb416sm15328572eec.29.2026.12.09.16.17.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:17:35 -0800 (PST)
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
Subject: [PATCH v2 6/9] HID: hid-msi: Drain in-flight MCU traffic before suspend
Date: Wed,  9 Dec 2026 16:17:25 -0800
Message-ID: <a2050dfbed8600e51bb80fef282d4546ee383046.1796595081.git.derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796595081.git.derekjohn.clark@gmail.com>
References: <cover.1796595081.git.derekjohn.clark@gmail.com>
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

Set the gate before the work items are cancelled and release it before
the cancels run. commit_store holds rom_mutex across a commit, so
cancelling first leaves a window where a store still reaches the MCU.
claw_write_rgb_state() also holds rom_mutex, so the locks cannot be held
across cancel_delayed_work_sync().

Suspend waits out an outstanding orphan ACK so that no reply expectation
is carried across the transition. That wait covers an ACK the MCU gives
straight away. A device that answers a commit only once its flash write
finishes runs past it.

Fixes: a9517958e828 ("HID: hid-msi: Add MSI Claw configuration driver")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-msi.c | 51 +++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 49 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index ecfb179e05f4..7490d8f4f192 100644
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
@@ -1300,6 +1315,9 @@ static int claw_write_rgb_state(struct claw_drvdata *drvdata)
 	}
 
 	guard(mutex)(&drvdata->rom_mutex);
+	if (drvdata->suspended)
+		return -EBUSY;
+
 	/* Loop through (up to) 8 pages of RGB data */
 	for (f = 0; f < drvdata->rgb_frame_count; f++) {
 		scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
@@ -1884,6 +1902,10 @@ static void cfg_resume_fn(struct work_struct *work)
 	struct claw_drvdata *drvdata = container_of(dwork, struct claw_drvdata, cfg_resume);
 	bool gp_registered, rgb_registered, resync;
 
+	scoped_guard(mutex, &drvdata->rom_mutex)
+		scoped_guard(mutex, &drvdata->cfg_mutex)
+			drvdata->suspended = false;
+
 	/* Pairs with smp_store_release from claw_resume in process context */
 	resync = smp_load_acquire(&drvdata->resync);
 
@@ -2096,7 +2118,7 @@ static int claw_resume(struct hid_device *hdev, bool resync)
 		smp_store_release(&drvdata->resync, true);
 	}
 
-	/* MCU can take up to 500ms to be ready after resume */
+	/* Give the MCU time to come back, cfg_resume_fn clears the gate */
 	schedule_delayed_work(&drvdata->cfg_resume, msecs_to_jiffies(500));
 	return 0;
 }
@@ -2131,14 +2153,39 @@ static int msi_reset_resume(struct hid_device *hdev)
 static int claw_suspend(struct hid_device *hdev)
 {
 	struct claw_drvdata *drvdata = hid_get_drvdata(hdev);
+	bool orphaned;
 
 	if (!drvdata)
 		return -ENODEV;
 
+	/* Close the gate before the cancels. claw_write_rgb_state() holds
+	 * rom_mutex, so the locks must be dropped before the cancels.
+	 */
+	{
+		guard(mutex)(&drvdata->rom_mutex);
+		guard(mutex)(&drvdata->cfg_mutex);
+		drvdata->suspended = true;
+	}
+
 	cancel_delayed_work_sync(&drvdata->cfg_resume);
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

