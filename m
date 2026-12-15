Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377804;
	b=bz13FOH5hpqZEVeLAQ5WQZsGG8KIdK8TaASxgFJG8hdXmj/rmBIFhw4agkSgAbsAYTXR
	 xUJZA292DA9Cll82DKu36Cg36k7fNpUnMSjlD+5oxNWCGmk56j35bHogYlPZCUsnqAjMb
	 O6UjTlPmlrIR5dI3pv0fNiNd5r21IJfq8GsoQVImRv7L34lDJYgrtGUTB5HUSZpL7jFE3
	 5ztirdJIeDZmODcSzVL6Yst9/Q1fNq+tU2EN9ZYxOmNvRiuMgwZftP+pQIi+TyHs8OH5l
	 Wik8qSDjJv3PWzySfl6t0LZjfZD8xCJ+Timzr7RTKgKKlYSeIknvzwCocuhdv2xcurQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PjpGehFGopFltB4HRC06jVxiaHGT6SQ5WFvaNHEwiHU=;
	b=IDXNSR0YRseTtK7Uq04BgXMi8yIFHq3uC2xRVqgvP/En/t9fd1XYbzsQQ4EUe6yyWi6v
	 Fl625RGNsGPdxDaePFy5B9SimkIg+AGVqVPBZo/q5dphVTjAwS48Ce+gv60mp3Kyvi3ll
	 tYgy8YQZUD9d/qhTXi2AriYSDtcL0iZiN6IEH3vUr7rWJYpdxtX+h2euY5r2vvDlGCOIU
	 T451tCyRacXoV3kloBu6Q9EyfGyzWUT72RRwVzmxrvU7hFNvx4rtHfZwIENUNHjlMQ+bt
	 PfdF58o7IPuhMf3eZjIBUMURa9A4zmj41yICA71SHPYd3ghAA8980u1IOoP3vcRFjlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wCtqhwb9;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B3BC606A326
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 23:36:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B3BC606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wCtqhwb9
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-170135e43c7so1886207c88.0
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:36:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797377803; x=1797982603; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PjpGehFGopFltB4HRC06jVxiaHGT6SQ5WFvaNHEwiHU=;
        b=wCtqhwb9WRiDpgu9OYiD2SA33NsbHs7/zfwWzYe50AxHzwnUhUgdtWNGvkT87qlPqK
         hhpJUTGUcHb66wjRb6BWDGGzHftmhMd/dWWtW1ZFdjXnpakQjuZNsb9j0b5Wriv8xJNE
         kJXcztSpcC0yqVfiKr6W3FPyipkISGW2YwSz8lxzOiqEh8G1bUrTTxQ9M9GWiKVa0KTP
         dSF7+oflNEAt3zwXViqsOtvS9pYo1IQ1Z+YNZ8DBm/EjPjSi2Icecgq8VHg/sUh4Xwro
         Gsms454koP08Uhj379KxA+/NRNTx1Pdbj8qq5PFVfzGZJSe8HiZSBQyAk+9GRg5igh/d
         /wkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377803; x=1797982603;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PjpGehFGopFltB4HRC06jVxiaHGT6SQ5WFvaNHEwiHU=;
        b=AucVqNkHPfX4+uhokoB5kDfoXoJVnB48wVq5kF8Pv3cPV7vCK5D2sDESQhAXKiJICH
         x1ETTvo7Jqh1BP7xLGLvPdB0qFEM9OG8y4jJDTj8SiwV7LT5y0A/TkSs4h9Z+/gi3HyQ
         h8xnGErz2ou9uOanMU3mJ5Mq1uc2kf6P5kj44XPndCIYUmvMcvwinRtS5LmZmwHWZvqJ
         DwkuX6iLHwZSvtP4M2NqlUXUQX/Vq/q6vLjUvbouPM9E5uszsKzVozdONqUxB4XmbaI8
         ne6c33BkPFM+QcuxEKGfLeL9T4hXmWFjfMNhxw6FgS1R6hpuyVvszGRwi4YO07w2yKz9
         XnNg==
X-Forwarded-Encrypted: i=1; AL+hErFFEq3gT7+sEj+es5L3nai0GSjoMR6IFf8ngAPO0S2+kbL9mk0bddlHqsf64JtJB3IGNxTN/NU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGj/HfTsAa8DYUKjk+EhO1c20qvMwgvo8/O/ysLt54L/bZ3IO8a
	4gWNXdkfQqs3Hskp19Z1WgMbS6FgVMVPm67dv5ifsgw3zANgoHAy8rD1
X-Gm-Gg: AZFdTZeKLQxqCGcGOg+7KVl0ats0XU02cYqsHb5HEyU21I7wOlM40AvTKiFQ7X4z7fe
	IdI3sZj5yH4tcq53LmHl6NISE+BKKxEWbzbGLQ5wIUKhkXr7qtv1vyaaOgyPHRUJra/hVCraHhK
	WO0It790CrCsRkRKIfBlGvHFHjN6JEtUmdnNBPfPk9XXal5IU6rw7zyYHDdICLnWwkaT4oN59Ct
	SR1Xe8s++dcKTGWYw28u3hcmPsh+xnN1sqNitBFZAiE/7kh2HedAwvSNCYeDWsmnVY3W+PME6rA
	1FE0LDk6yG7QIwWk6mfCDo443Uyu7BY+rVwHHUMW1uWHq/DgXcMwyyWSfw5kn7T6kLzxC8Er6mi
	lp/ZrJ3FQgj6B4mOmFbpDVgySAC6uRUFIXKtb6mDTrZaHK1a8U35rO1BtD6kgyKSdMEDizPw59r
	kDflll1JTBwFu3z7iHbiWMt6L0gK2bXlY8if3m1Yqx/8CFMF8lNrkuc5W6iM5sMSoTiIWhwpitf
	SotbFwte2SmB2pv6Tna0xY/9Gh3iHjWaHG/sonNgg5RsXmNffLSwRqeY4WCKLTz1upS+CuEJpwI
	O6bS3KgO9dvkN0PpBAtuuivwT0mEAvEoCtVvrYVx10FhiNGguEJXT/MMrZXGeWiYOYoBlGJkukT
	wO0rnSqIxms4prhc6snthyEwuc20+XtiLpZPfoVi0VbdpC4OAMHY=
X-Received: by 2002:a05:701a:cbc7:20b0:1b5:d170:5d37 with SMTP id a92af1059eb24-1b8ec89a7damr372646c88.14.1797377803261;
        Tue, 15 Dec 2026 15:36:43 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841c23f6sm7088865c88.11.2026.12.15.15.36.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:36:43 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v2 6/6] HID: hid-lenovo-go-s: Retry the device query when setup fails
Date: Tue, 15 Dec 2026 15:36:34 -0800
Message-ID: <20261215233634.1433248-7-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215233634.1433248-1-derekjohn.clark@gmail.com>
References: <20261215233634.1433248-1-derekjohn.clark@gmail.com>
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

cfg_setup() runs six MCU queries, and any single failure skips
registration. The gamepad configuration attributes and the RGB LED then
stay missing for as long as the device is bound.

The MCU is not ready the moment probe ends. hid_gos_cfg_probe() defers
the first query for that reason, and a query can still fail on the
first attempt.

Move the queries to cfg_query_device() so they return an error code
and let cfg_setup() re-queue the work item up to
GO_S_MAX_SETUP_RETRIES times with a growing delay. A successful
sequence clears the count, and a resume clears it too, so a device
that suspended before setup finished gets a fresh set of five
attempts.

Fixes: 8f456881ba40 ("HID: hid-lenovo-go-s: Move attribute init to after device query")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-lenovo-go-s.c | 53 ++++++++++++++++++++++++++---------
 1 file changed, 40 insertions(+), 13 deletions(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index 70b94649f7db..6e0bb9b7f4d6 100644
--- a/drivers/hid/hid-lenovo-go-s.c
+++ b/drivers/hid/hid-lenovo-go-s.c
@@ -32,6 +32,7 @@
 
 #define GO_S_CFG_INTF_IN	0x84
 #define GO_S_PACKET_SIZE	64
+#define GO_S_MAX_SETUP_RETRIES	5
 
 struct gos_cfg_drvdata {
 	/* MCU General Variables */
@@ -42,6 +43,7 @@ struct gos_cfg_drvdata {
 	bool suspended;
 	struct mutex cfg_mutex; /*ensure single synchronous output report*/
 	int cmd_status;
+	int setup_attempts;
 
 	/* Gamepad Variables */
 	u8 gp_auto_sleep_time;
@@ -1533,50 +1535,43 @@ static struct mc_subled gos_rgb_subled_info[] = {
 	},
 };
 
-static void cfg_setup(struct work_struct *work)
+static int cfg_query_device(struct gos_cfg_drvdata *drvdata)
 {
-	struct delayed_work *dwork = container_of(work, struct delayed_work, work);
-	struct gos_cfg_drvdata *drvdata = container_of(dwork, struct gos_cfg_drvdata,
-						       gos_cfg_setup);
-	bool gp_registered, rgb_registered;
 	int ret;
 
-	if (!drvdata)
-		return;
-
 	/* MCU */
 	ret = mcu_property_out(drvdata->hdev, GET_MCU_ID, FEATURE_NONE, NULL, 0);
 	if (ret) {
 		dev_err(&drvdata->hdev->dev, "Failed to retrieve MCU ID: %i\n",
 			ret);
-		return;
+		return ret;
 	}
 
 	ret = mcu_property_out(drvdata->hdev, GET_VERSION, FEATURE_NONE, NULL, 0);
 	if (ret) {
 		dev_err(&drvdata->hdev->dev, "Failed to retrieve MCU Version: %i\n", ret);
-		return;
+		return ret;
 	}
 
 	ret = mcu_property_out(drvdata->hdev, GET_PL_TEST, TEST_TP_MFR, NULL, 0);
 	if (ret) {
 		dev_err(&drvdata->hdev->dev,
 			"Failed to retrieve Touchpad Manufacturer: %i\n", ret);
-		return;
+		return ret;
 	}
 
 	ret = mcu_property_out(drvdata->hdev, GET_PL_TEST, TEST_TP_VER, NULL, 0);
 	if (ret) {
 		dev_err(&drvdata->hdev->dev,
 			"Failed to retrieve Touchpad Firmware Version: %i\n", ret);
-		return;
+		return ret;
 	}
 
 	ret = mcu_property_out(drvdata->hdev, GET_PL_TEST, TEST_IMU_MFR, NULL, 0);
 	if (ret) {
 		dev_err(&drvdata->hdev->dev,
 			"Failed to retrieve IMU Manufacturer: %i\n", ret);
-		return;
+		return ret;
 	}
 
 	ret = mcu_property_out(drvdata->hdev, GET_GAMEPAD_CFG, FEATURE_OS_MODE,
@@ -1584,9 +1579,40 @@ static void cfg_setup(struct work_struct *work)
 	if (ret) {
 		dev_err(&drvdata->hdev->dev,
 			"Failed to retrieve OS Mode: %i\n", ret);
+		return ret;
+	}
+
+	return 0;
+}
+
+static void cfg_setup(struct work_struct *work)
+{
+	struct delayed_work *dwork = container_of(work, struct delayed_work, work);
+	struct gos_cfg_drvdata *drvdata = container_of(dwork, struct gos_cfg_drvdata,
+						       gos_cfg_setup);
+	bool gp_registered, rgb_registered;
+	int ret;
+
+	if (!drvdata)
+		return;
+
+	ret = cfg_query_device(drvdata);
+	if (ret) {
+		/* The MCU may answer late right after enumeration. */
+		drvdata->setup_attempts++;
+		if (drvdata->setup_attempts < GO_S_MAX_SETUP_RETRIES) {
+			schedule_delayed_work(&drvdata->gos_cfg_setup,
+					      msecs_to_jiffies(75 * drvdata->setup_attempts));
+			return;
+		}
+
+		dev_err(&drvdata->hdev->dev, "Giving up on device setup after %d attempts\n",
+			drvdata->setup_attempts);
 		return;
 	}
 
+	drvdata->setup_attempts = 0;
+
 /* Pairs with smp_store_release from below */
 	gp_registered = smp_load_acquire(&drvdata->gp_registered);
 	if (gp_registered)
@@ -1716,6 +1742,7 @@ static int hid_gos_cfg_resume(struct hid_device *hdev)
 
 	/* Pairs with smp_load_acquire from mcu_property_out */
 	smp_store_release(&drvdata->suspended, false);
+	drvdata->setup_attempts = 0;
 
 	if (cfg_registered(drvdata))
 		return 0;
-- 
2.56.1

