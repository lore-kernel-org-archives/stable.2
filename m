Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798792842;
	b=EWzy2ixUm9Dm+v9fEMurrSqzwZgQNWUopQIx2K0WJOuAnktk5KwcyWW8Hnr1ywRH646S
	 bLt7+yNT3HEaNKvnfpp5R6pvy2kwEVOPSzTd1eIHmWd2qO1Z0xvK2WrP3YF/VCWss+FXP
	 6Jvdvw8zbV1igUiGhNMXcU6qW8Es9bklsBvjv4je4pt8tPw5+VsCNP9wZWvf4ZjkoXgqX
	 7WuRfAcLHWgbF5BFhVgotHIMhCEelMzs4UXMaMZruAaVK5YklLectDUiLhERLSOiEXEm/
	 uezrWV67/hZuDRX5mNHPBzIy5b3k/y2IZ2BddqljUf/lmNsr5yV1v+3oYFB7pgS7fLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798792842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cUvYHmHwrnGmhjjLqI1mA6sJN5FL4rpIi11f/NzpJRA=;
	b=EhWXiNQ8A21RQqxDvGFD4UnBtoQwfeRoGpcqVdKpzMGHYcfTrJ9PtW861p9zMb+CPnPn
	 +QAx43aN/2/lKMv5mCBqqaMEYx3QYqN68IFmtWjIUn/uF2n3/nZ8M5jgCtWhBFbQYyBfc
	 n80M4iyv1qMc3tM45bjje25R/4ONSd2D7KZzkqpaBSTWW1Y8DZpSl4O5ZZUviC0nK7vdf
	 mCGx58UPzLuueEBsT9f5OtKwSCqBrNnsM+D5/rfKGytw8bkrCr66BUr2WSLf4TWjhY+dT
	 HkGltBJCJRsbR7YKvY0Ht7w/a9ubL7XwiHTZjQSsN84568Q+pobvp4lJ1wGG3agfpkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eOl4oH8d;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AFA1606A693
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 08:40:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AFA1606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eOl4oH8d
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38ab58f2d41so20239806eec.0
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 00:40:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798792841; x=1799397641; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cUvYHmHwrnGmhjjLqI1mA6sJN5FL4rpIi11f/NzpJRA=;
        b=eOl4oH8d9699PnkNlpiu5Q3fGvrL/o5PnO+QKxIbzSIHKZaYSaTnL5zdhhSGtDJojL
         OnzWFFbVdsjR1HBOzPungwPTp1JAT2FmzP+6v3/Y07PoZlnUvGORFxIQ/E7+tHXneUBT
         MSs4qsCI3msIdoO4DO54bBgHvAOF2rOdCvhDEWXBGzuNobVl9LbR+jng8gTVxNkjGlhQ
         Ta4M7CIx6xGF//WVwivoPuLv81SRe44tGR0JCq+f34P76FDmI6rDilTBJ9+DnaUPtmzt
         wHEJ2DaXWxPHcGakS6gtgF3b57BO/OW6HWwVWfO+sslG10IF0mvn5HAn8Aw8I/oPCsKy
         06BQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798792841; x=1799397641;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cUvYHmHwrnGmhjjLqI1mA6sJN5FL4rpIi11f/NzpJRA=;
        b=D3N5ZqQd48kNaqXTUZxBWD7us80sGOGdp3gItnDQKgPBoUD5IokpYFBIrpH5YcOdE8
         q7OQtKgVzqCE8yFS05M7JsJ01L8ibDks+6FenzlplSkNzWZ3Qr/m5JxEBV6oWgHUpJBA
         OSoLtQdi1tRdAnwJHJw9jkzDjUMFWz/jNerW+peOskWphiR1IVNShBvdmkDO50nd2aYD
         PETVW3WhG/xZF8XhwkASh683adcaLwgKAvH6T9EIvHR9xz+qJqXP+sft/x0Q8cpC48ZC
         P0uogoVYfkBLVUuxlldbjnI/4dSyVFeCqFB7wvh9unCFISk25M8LkEL5jVxExSy3kB3p
         dqyg==
X-Forwarded-Encrypted: i=1; AL+hErFAgfzIYX8zYn7+1fEs8QhZjxPOpr8DZnqn/IpAKd9iVdvvvQCov9khMuHc4ktZj1mNJ+8dfBA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/0QmNFISbLQWCd1qHTyug2c8/B252jdCJV7UwlfLaHV7Q09n0
	pwZ4R2UAa7AGqLOHnkUrXD/Qp6GNSG5AgU0Hef4S5OdR68wIRyvVbJbPZiSXso6n
X-Gm-Gg: AZFdTZdz0AjyE/2Vg6H7FE6V59c6VVZUP0yFiUV3TV9F10fVUvlmODyc251HY4msd89
	U8j5gWqX5HTBE3eqJvMswWipqqO9Pf5MUnWm/80p9SxZY80U95+1sBxrFmSNdNIdsC99LmyB9zB
	05rfAdOyZByBy+/+h5rVgL/JkkDkZegHjrBMvscEO5BHE+AxtO+HIEyI/L5ZE2VwbgXrL7W/a0Y
	QeWD41bytgZIxUVSEzF9ZexsDf4Px1SwJ1HudBhl6B+zNZKgyzhEvD7EP/tXAchrBYFVGvQps83
	7m1l4RtAgge5eCwICm9jX5jsOrkRmb2nck5HoUrvnm3s86FUdOfJe8UGenpuvrs9JatlMdSQ2HO
	30mKyGbo7ZQN/9KPqwAETHxSjVNDqXohcQF2knXOO80P+VrBIzef2eT6zz6UUDuK5Kfa+SEvxzo
	BlHesGNZyYh/IVEqdZQHnBzb+V5EuAHYd4/mbSkq6zMal/hEbVpnolabwg7JIKeAZKZ5j2TXnwD
	h8Knk3dcHlvnDfCJ0I+PKEbtj1NUOWd8VgEB5IHA/8mzBjquDICRTv86j6JpW3dUeSBFpWsO7Aq
	Vnpz4zGBEmS+FViBbPLLaVThkGoIgxCQ71elTXIMA4uiZBOVnRn63AXRHcvZ6HooRF9ebUazZ9y
	hfgl25frKNleGpZZg+66hfBKNok2qe/nObMVbjqSLOTJAXNupbReG8g==
X-Received: by 2002:a05:7300:7244:b0:389:9758:295f with SMTP id 5a478bee46e88-38b27967f12mr45118064eec.29.1798792841412;
        Fri, 01 Jan 2027 00:40:41 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm93538038eec.11.2027.01.01.00.40.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:40:41 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	mpearson-lenovo@squebb.ca,
	stable@vger.kernel.org
Subject: [PATCH v4 7/8] HID: hid-lenovo-go-s: Retry the device query when setup fails
Date: Fri,  1 Jan 2027 00:40:31 -0800
Message-ID: <20270101084032.2345285-8-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270101084032.2345285-1-derekjohn.clark@gmail.com>
References: <20270101084032.2345285-1-derekjohn.clark@gmail.com>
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
and let cfg_setup() re-queue the work item up to GO_S_MAX_SETUP_RETRIES
times with a growing delay. A successful sequence clears the count,
and a resume clears it too while retries remain. A give-up while the
device is awake holds until a device reset starts the count over.
Retries are charged only to the session that started the pass, so a
reset arriving mid-flight cannot steal an attempt from the new
session.

Fixes: 8f456881ba40 ("HID: hid-lenovo-go-s: Move attribute init to after device query")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-lenovo-go-s.c | 79 ++++++++++++++++++++++++++++-------
 1 file changed, 64 insertions(+), 15 deletions(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index 9798960487c70..ecfec0aff40cc 100644
--- a/drivers/hid/hid-lenovo-go-s.c
+++ b/drivers/hid/hid-lenovo-go-s.c
@@ -33,6 +33,8 @@
 #define GO_S_CFG_INTF_IN	0x84
 #define GO_S_PACKET_SIZE	64
 
+#define GO_S_MAX_SETUP_RETRIES	5
+
 struct gos_cfg_drvdata {
 	/* MCU General Variables */
 	struct completion send_cmd_complete;
@@ -41,9 +43,11 @@ struct gos_cfg_drvdata {
 	struct hid_device *hdev;
 	bool orphan_ack_pending;
 	struct mutex cfg_mutex; /*ensure single synchronous output report*/
+	int setup_retries; /* consecutive failed setup attempts */
 	bool suspending; /* suspend drain in flight */
 	int cmd_status;
 	bool suspended; /* protected by cfg_mutex */
+	int setup_gen;
 
 	/* Gamepad Variables */
 	u8 gp_auto_sleep_time;
@@ -1551,50 +1555,43 @@ static struct mc_subled gos_rgb_subled_info[] = {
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
@@ -1602,9 +1599,53 @@ static void cfg_setup(struct work_struct *work)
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
+	int gen, ret;
+
+	if (!drvdata)
+		return;
+
+	scoped_guard(mutex, &drvdata->cfg_mutex)
+		gen = drvdata->setup_gen;
+
+	ret = cfg_query_device(drvdata);
+	if (ret) {
+		unsigned long delay;
+		bool requeue;
+
+		/* The MCU may answer late right after enumeration. */
+		scoped_guard(mutex, &drvdata->cfg_mutex) {
+			requeue = drvdata->setup_gen == gen &&
+				  drvdata->setup_retries < GO_S_MAX_SETUP_RETRIES &&
+				  !drvdata->suspended;
+			if (requeue) {
+				drvdata->setup_retries++;
+				delay = msecs_to_jiffies(75 * drvdata->setup_retries);
+				schedule_delayed_work(&drvdata->gos_cfg_setup, delay);
+			} else if (drvdata->setup_gen == gen && !drvdata->suspended) {
+				dev_err(&drvdata->hdev->dev,
+					"Giving up on device setup after %d retries\n",
+					drvdata->setup_retries);
+			}
+		}
+
 		return;
 	}
 
+	scoped_guard(mutex, &drvdata->cfg_mutex)
+		drvdata->setup_retries = 0;
+
 /* Pairs with smp_store_release from below */
 	gp_registered = smp_load_acquire(&drvdata->gp_registered);
 	if (gp_registered)
@@ -1734,6 +1775,7 @@ static bool cfg_registered(struct gos_cfg_drvdata *drvdata)
 static int hid_gos_cfg_resume(struct hid_device *hdev)
 {
 	struct gos_cfg_drvdata *drvdata = hid_get_drvdata(hdev);
+	bool rearm;
 
 	if (!drvdata)
 		return -ENODEV;
@@ -1743,9 +1785,13 @@ static int hid_gos_cfg_resume(struct hid_device *hdev)
 		if (drvdata->suspending)
 			return 0;
 		drvdata->suspended = false;
+		rearm = drvdata->setup_retries < GO_S_MAX_SETUP_RETRIES &&
+			!cfg_registered(drvdata);
+		if (rearm)
+			drvdata->setup_retries = 0;
 	}
 
-	if (cfg_registered(drvdata))
+	if (!rearm)
 		return 0;
 
 	mod_delayed_work(system_wq, &drvdata->gos_cfg_setup, msecs_to_jiffies(2));
@@ -1761,8 +1807,11 @@ static int hid_gos_cfg_reset_resume(struct hid_device *hdev)
 	if (!drvdata)
 		return -ENODEV;
 
-	scoped_guard(mutex, &drvdata->cfg_mutex)
+	scoped_guard(mutex, &drvdata->cfg_mutex) {
 		drvdata->suspended = false;
+		drvdata->setup_retries = 0;
+		drvdata->setup_gen++;
+	}
 
 	if (!cfg_registered(drvdata)) {
 		schedule_delayed_work(&drvdata->gos_cfg_setup, msecs_to_jiffies(2));
-- 
2.56.1

