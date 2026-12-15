Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358380;
	b=xA2qbcd8JNlz0fLsbhQ/S7loJWCBRX6CZP7WpL0wzr5jceki3rT5DRzNqMWWmUPgGYp8
	 9CV6v9gt6+rdaI1aeINwdcN7PncGjssnK6SvBTRT89C0GCzyN5Ko69UjVTc7xwYJ2nzg5
	 /elEDME5ludEaG+zE1CcxhHrABq3hQA2bXzsoPe4pT+LQZAaQCent+uJTH1Qu3YlZCSMy
	 chlB3PMgjdo+/0HP6GJqcd+0t62jDJOJGFOLRUIIZRSnsUk/WcuLtCcrkfCbAUzmOfRwV
	 K6ePXqV59YJAhnO2V8p70TcUfI1e6EGENnuSHd1rPs6g/3cAC8XQdHWhrnhJoT32tRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358380;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uH+j1VTgDhXXdENpFRaeEJn5X29dlB2DZHlyNSBgjSI=;
	b=tJrx1+2Pvi53NHEvRk5htU8zJs6xT8tCbryBJfBCndsIVV5J6mjGFI7AJ35vlnZIsN7K
	 sjikIyEM85XZiVpwCnQf1g8BrCmj8rc2vMVCaNEh+sKeSi1iFgRwja/hEi9HTyb1eWjUr
	 YQKWAjSOUFbr4NbPdP+2LOx/Vvf0YGp+0gHv9/xZJdLT83mLkz1f563iYf7Pi5x7GV/qR
	 nD25d/720A+8Gu7QVHJ3iVjM5q+3RlYshn++Ns19bXbPZ17xd7KC5zXSQuXxzp2yWqM/M
	 QPZCzoFquXwsmZwimyusFNQ2x1CN7ArUup9pZ18DXVBPEEMAs9ZeG+R69XfKUNuKYew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U7a0H1du;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5056606A693
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 18:12:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5056606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U7a0H1du
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5ffcf160dso1050816c88.1
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 10:12:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797358379; x=1797963179; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uH+j1VTgDhXXdENpFRaeEJn5X29dlB2DZHlyNSBgjSI=;
        b=U7a0H1duaqYd/EhepDZShzLPcTaKSkMSlVeaFjC2TwHMhuZyczRtZASTlfTMxmwSGR
         NiGEKCaliDv1U5u5cvpafpSbh2SEWFPswxu0+U1r+kl22saVCMnzQo1vt0RHToPdV4VD
         CxWYiYWupP7+Tu8EV6FsWHtJ/7SxhND1hyu1aoQLBzgRPf5NK75DJsPcU5fzCZiPGH1R
         XJLQFHs5qbmK+d3Xe9E2PiITI5J0A3lJ2c4dDLaIvS7mROB4QLpeLFPXXwtPepZ7cEs2
         dkfoU6gkCBkd4323rHQn9C9dGr4vjU9kRSDXQXZIVr4DxRzDI+2XwcFzYPeKJRrXgRUW
         tplA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797358379; x=1797963179;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uH+j1VTgDhXXdENpFRaeEJn5X29dlB2DZHlyNSBgjSI=;
        b=tmQ9ThBSrpVRxhGfrHhDIWx0caVN0u0SQWpnVJ+s70VDugbyjsWdko6PutpL25yK8Y
         SHYuAOrYLH4JKxd0CugcfNcfjtCMQmygpJLPtwqW+NbGUEiRTnBlXvHGb7faYKo0wn+5
         hbAOBrk1YwX/47QaEibD1SggWI4RBE/ydl5K2eENOYdzuSa/GtFG2V1hSkWeoIK09e4h
         e6U1hTAKsOUGpa8st9pGr3K6hM8I52lLXH/52hB8+gk04xsZyLyOSwZXeK76ZLlNh310
         ay5N6ms/I7CHxy2KJz/LEF8STzQ0e8jvZ3YbIDX5b2+LrH65MvV599em/JDtciXs3IhN
         hKYg==
X-Forwarded-Encrypted: i=1; AL+hErF3ui/m6cjXhkrrJ1H4nIDUomTsrgL/cDDevtJ0V7W9T/GsTjVPb6xxFK5joFj3gxTxry3Iqss=@vger.kernel.org
X-Gm-Message-State: AB4q+uHs+dwMVjJHesxog9lyUIPkRwjTHOiF5BJRJQN/yZcoxnG18bdU
	kp4YACtwYKodh+6tGMHmU4HuwEVYOiYXwu8bsWxYoVAcOJkrTbrlCGiItEwb9ywN
X-Gm-Gg: AZFdTZfIm6aKRssFzV4mFan7DK/bqfJLD8hi27fUwv0npQ59u6LjnjbQQFIHnhXO1j5
	b6MAEFkMOYzOSUvMVhbYrbbyK2zZpvtB1NcoDofXv/aiKbB3EYQqmgy8UeyAiDykk7TnQCELZxp
	T6f5dcm+ll+s05p1DUKweMlDOnETUYuwtndlp1qM7EFJrEFuIdcNHlbYJfjyOy2FHuoMTfFZgu9
	GQK25kOnoGSkNT9vqXcINBgnUgpJTdSRKksP15a6TgPvy1LVFBW1YOvuIdDYHmXEyUud/a/9vaY
	SekgX1AtkuS8cwEP2LobkF54bTRbgVPx/mL4JCkRpF2P4o48WFAtu3PrivP22bb1B/Y1aLj+K7l
	877Ddbq2s9ki2dtanh0K+37QBljqwqon73IYu3pvxjGf31bxu426G3sTPGNLDxbGjXjwfIymfSE
	IcTB/LUv05aoNKCry9FHrwBLrobl5D8ycFTbSoH214vVNBm3vZj0NpyWaDiXyhHdoE0r7mMA4RR
	ZAyV+VLI39XJPCBTjJinErmEphyC0aIUfRXCE42vYht7SvTfIIL1JIoSPtFZ/woQcWIBcIs4csa
	B0aPQ8rms6OgMLUHIe+ToBevXnyfvNqdjDG1/DPzH2XYYOcrNjTluKXKRcPBL+XAniQsEeHpc3h
	EpixgdBX/kZJ79be3TnhY7/3lkpCB+Q==
X-Received: by 2002:a05:701a:8148:10b0:1b5:aa3f:5ed6 with SMTP id a92af1059eb24-1b85c855374mr227131c88.18.1797358378610;
        Tue, 15 Dec 2026 10:12:58 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm5156393c88.3.2026.12.15.10.12.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:12:58 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v4 8/9] HID: hid-msi: Defer RGB updates while the MCU is suspended
Date: Tue, 15 Dec 2026 10:12:50 -0800
Message-ID: <20261215181251.742256-9-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215181251.742256-1-derekjohn.clark@gmail.com>
References: <20261215181251.742256-1-derekjohn.clark@gmail.com>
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

An RGB update that arrives while the MCU is suspended, or is still
coming back after resume, is rejected with -EBUSY and lost. The sysfs
store has already committed the new value, so it reports a setting the
MCU never received.

The queue worker now retries. A busy return re-arms at 500 ms unless the
device is suspended: suspend owns the drain and a re-arm would survive
its cancel, while the dirty flag replays the state on resume. A failed
write re-arms up to three times keeping the flag set, so a dead MCU does
not spin, and the retry count resets after a clean pass. A store that
raced the work item start and lost its re-arm is picked up by the same
path, which also makes the commit attribute's -EAGAIN refusal temporary
instead of permanent.

After a resync the re-read returns the MCU's ROM profile, not the user's
pending values. While state is dirty, snapshot the LED class values into
the driver instead of publishing the stale copy the re-read returned.

Fixes: f27e2e3c80ed ("HID: hid-msi: Add RGB control interface")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-msi.c | 42 ++++++++++++++++++++++++++++++++++++++----
 1 file changed, 38 insertions(+), 4 deletions(-)

diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index 33641c3a70e5..49e09f9b09b6 100644
--- a/drivers/hid/hid-msi.c
+++ b/drivers/hid/hid-msi.c
@@ -380,6 +380,7 @@ struct claw_drvdata {
 	bool rgb_enabled;
 	u32 rgb_gen; /* Bumped on every queued update, guards rgb_dirty */
 	bool rgb_dirty; /* State held by the driver that the MCU has not taken */
+	u8 rgb_retries; /* Consecutive write failures by the RGB queue worker */
 	u8 rgb_speed;
 	u16 rgb_addr;
 };
@@ -1597,9 +1598,33 @@ static void claw_rgb_queue_fn(struct work_struct *work)
 	}
 
 	ret = claw_apply_rgb_state(drvdata);
-	if (ret)
+	if (ret == -EBUSY) {
+		/* Suspend owns the drain, and re-arming here would survive
+		 * its cancel. The dirty flag replays the state on resume.
+		 * Any other busy source is transient, so try again.
+		 */
+		if (!READ_ONCE(drvdata->suspended))
+			mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue,
+					 msecs_to_jiffies(500));
+		return;
+	}
+
+	if (ret) {
 		dev_err(&drvdata->hdev->dev, "Failed to apply RGB state: %d\n", ret);
 
+		/* Keep dirty. Retry a bounded number of times so a dead MCU
+		 * does not spin; the next store or resume picks the state up.
+		 */
+		if (drvdata->rgb_retries < 3) {
+			drvdata->rgb_retries++;
+			mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue,
+					 msecs_to_jiffies(500));
+		}
+		return;
+	}
+
+	drvdata->rgb_retries = 0;
+
 	/* The write clears dirty only while the generation holds still. A
 	 * store that raced the work item start can lose its re-arm, so
 	 * close that gap here.
@@ -2037,9 +2062,18 @@ static void cfg_setup_fn(struct work_struct *work)
 	 * event already see the re-synced state.
 	 */
 	if (was_resync && rgb_ready && rgb_registered) {
-		/* led_access before frame_lock, matching claw_rgb_snapshot_color() */
-		guard(mutex)(&drvdata->led_mc.led_cdev.led_access);
-		claw_rgb_publish(drvdata);
+		/* Re-read dirty after the sync: a queued update keeps the
+		 * user's values in the driver and LED class, so snapshot
+		 * those instead of publishing the stale copy the re-read
+		 * brought back. snapshot takes led_access itself.
+		 */
+		if (smp_load_acquire(&drvdata->rgb_dirty)) {
+			claw_rgb_snapshot_color(drvdata);
+		} else {
+			/* led_access before frame_lock, matching claw_rgb_snapshot_color() */
+			guard(mutex)(&drvdata->led_mc.led_cdev.led_access);
+			claw_rgb_publish(drvdata);
+		}
 	}
 
 	if (gp_registered)
-- 
2.56.1

