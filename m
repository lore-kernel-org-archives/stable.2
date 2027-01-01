Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798792843;
	b=0C9sPBzE+j9n0n1trD1RP838ZLdkCLGwpUiMW0pWKkOGHUSr7P2iAhU2KaJGGJrUbL5e
	 HRfVvnRspW1Ev2+m4FguMGW+JElL7U3Io+GJ7KLeGTS9bnDRu4QFZLO8oF9up3pWaGQGp
	 H2H0k5N7u6Mk+4rSL/tBL6zkv8CKLS3/3b8depu3TIcQo4zFh5MyTjEyCPf0R+2RwcRz4
	 0mdYT7uNhDprptLzT5D7Y2+wVnrdsdaPs4H1itCJ/ddkcUNL3glTeFi+q8AR9Fh+rqhSG
	 +c7VBFUyW+C5Vn4g4AsAiD993DqNkElAtHYYQbSr4H68Rtfc1ahfIupvi9qOa30BDew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798792843;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PCyh1MUqfSkFFNvbajKVbDI1eh7LYCzNaHUov/h2hGQ=;
	b=xl/TECvbmKP7UmDyZ+K5y3l8KPaI4TLc2DfZUmTi0UgcYgstEVsRiNabWTE4tpCU1b3F
	 U24I7FzMYkSjm6iVCLvqXKUgg6avuxtZ6AwyOFhk8EHWAIyfTl0xqDivut5BBaSmvzuhH
	 ZJSwZ/20L6tfN6JotoKQuYBYXJMUwORsIbOYbq5mLhzXLlkgS1LzzvGXnruMVr/tFjjtN
	 Rmzvo2zeL/VHBpU0n1tXdrEG/bxUWvuq747MpFraiHNnrzNPZlTKv9pZxQLZcto+A0boB
	 rrJQg/yAZtyUN3WBVb255VanJkNMqh4/pfJhCFOuqlaySGrJNr6YXUFiGFBfy+6Lqiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dMPL3H+k;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D8BC606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 08:40:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D8BC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dMPL3H+k
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1e1a25c75d3so2091426c88.1
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 00:40:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798792842; x=1799397642; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PCyh1MUqfSkFFNvbajKVbDI1eh7LYCzNaHUov/h2hGQ=;
        b=dMPL3H+ksASLpGAYLcozL37p+yIvQDYD/+tlSMOxPZuJ2nNA9Se0wV1WAvje/qMY1i
         4TDE1Kdsw5FO/abID6/4Ay81FZbQlhtXhr9kZBOxTTVJzejiPQkZhaOZdHmCxTrlRAoI
         QujuQA75oX4WIFl0ckbvJhcjKDjk8AZO9E0MUKFwXdNtjx2zt9czIDSWk4B9h2EdX8l3
         Krai0aTuLphC0cVod7f2FzWgMwq+n6JdoJWxh7KQwsFkBZwlb7rnM6yW3f2hjkbyMX40
         w9aI3bDbR3fvkU3vy+dHq/XYUBQydUWUQ7r/qmZt8SuhT6doLBoGEE3HEqypzq0dRzWk
         cFnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798792842; x=1799397642;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PCyh1MUqfSkFFNvbajKVbDI1eh7LYCzNaHUov/h2hGQ=;
        b=ONbLpg2okmkmnXmtj44NDgDMdiIF/Z395xaDawP9a1movOe4h/SCQLokeS2L3Uv69Q
         8Nl3MJdHaE1cokzG/YY1YgNJkedzFl4pSoNOgAkh7IDVJg76mYoKqQUvBmtOmU926U9V
         NxL1xem+ObU/4AmyINZnJOUeas4cqa+PTokad0gOI+jlAiRg2gKsIToT1Oy9bVCsdLg+
         Gq77FRH0c5MLU12pmEvpmh6Ejua/OxW43BacTBdEUPyXQqSwHgKL8uI15YQ2o0omBG2v
         53u7l/kvrfZ8ROHj+o5x8r5/HEqcO9gzqIdWAxRMMtLjdAJHpiYeU7uka9QvtPn29Qb8
         8E6A==
X-Forwarded-Encrypted: i=1; AL+hErHx80rKiMlNzSNzNCfkLkKJ8HwnyFCn85yDz87sQSlG20q/Aodv9Td/vM0MyxGvIRVkjuxvbsg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMS6Sg3MvRPg8OKxQF81tv8MzWR9pNHECnsGTBloF0GvzXbcFz
	/pOaVYCbTl3EPuwocDf98CSLC1XrEXQmPzcIGhI70qOAPc796kKwEgr9
X-Gm-Gg: AZFdTZfJxqVh4obeWZdt7jNiQmhX0Fjd4VV82hrxZxXKBM3FtkbNiKWXSul6MIW6ASd
	JiQOZ4UE0NOHEGlXHuiI3sFQNFWyXUolX77sIToufwZQ3Je+YXThKVHURVuebWxm5gtswmwqm8G
	F1855O8/h7LJ59VyG4bOHUeOv2VjeMzkE8VAAv46aWxCVyKGCRwBswPeo5TnE5ZTOWp+RtLMrC4
	vTQnLs+iMFuOpPoYAM55pPDpWLndN+DU4EtdHWCFr7T3qOCwiDgjpeIsYP0e1a5z9KvvE0GBYlA
	WvUGXyrCNap4Z28MLphHRe9v4Zc7yGvesYTz9Cgf+PZIgfMGt5af+AiajtAm1mFFAtvJ+rpLYtM
	7E743MTHqVDOcEZpQyH3dx3jFWqwQ4U3P+xPgNBR9mbGh/bNeodF42ZcS8uRHdzQrhxx4d1656c
	oPiWcljxgkA0aTAB/Jqfgrnr5j5qV7MJTDaTrqYqph92JcAb7MU3LLHMXeA8aQ7Y719IJMXqNX6
	jbABB4uFSv4GM1mgESjKMKV3emkLB4BoZv14tsR+pap6x0XF3tW+LSiRUfysvtroMZ6aIUV0rT5
	shVae5hsupcZn5LFSUb4gJFw97DjqGQE+nCG3pEYezlvjwGMOIF58q66Z9aOj3S93G8WmOVvjkX
	SDu7J33hy4LzS/TqrGcrs/ewfSafd2yR1GLSGJXuB6vh4ZigXDuHzrg==
X-Received: by 2002:a05:7300:80d6:b0:389:d38e:935 with SMTP id 5a478bee46e88-38b24320f86mr42031103eec.29.1798792842265;
        Fri, 01 Jan 2027 00:40:42 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm93538038eec.11.2027.01.01.00.40.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:40:42 -0800 (PST)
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
Subject: [PATCH v4 8/8] HID: hid-lenovo-go-s: Fix the OS mode restore after a device reset
Date: Fri,  1 Jan 2027 00:40:32 -0800
Message-ID: <20270101084032.2345285-9-derekjohn.clark@gmail.com>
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

A device reset while suspended leaves the xinput mode cached while the
MCU defaults back to dinput, so the pad arrives out of sync with its
attributes. Reset-resume arms a mode restore and the worker writes the
cached mode back before the MCU queries run, serialised against a
concurrent store. The OS mode query at the end of setup refreshes the
cache from the device, so a mode the MCU does not accept shows up on
the attributes on the next pass instead of staying hidden.

Fixes: a23f3497bf20 ("HID: hid-lenovo-go-s: Add Lenovo Legion Go S Series HID Driver")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-lenovo-go-s.c | 90 ++++++++++++++++++++++-------------
 1 file changed, 58 insertions(+), 32 deletions(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index ecfec0aff40cc..0a37a349da3b2 100644
--- a/drivers/hid/hid-lenovo-go-s.c
+++ b/drivers/hid/hid-lenovo-go-s.c
@@ -39,10 +39,13 @@ struct gos_cfg_drvdata {
 	/* MCU General Variables */
 	struct completion send_cmd_complete;
 	struct delayed_work gos_cfg_setup;
+	struct mutex os_mode_mutex; /* guards OS mode writes and restore */
 	struct mutex rgb_cfg_lock; /* serializes RGB tuple compose and write */
 	struct hid_device *hdev;
 	bool orphan_ack_pending;
 	struct mutex cfg_mutex; /*ensure single synchronous output report*/
+	bool os_mode_valid; /* os_mode holds a value from a store or a GET reply */
+	bool mode_restore; /* reset drops the OS mode, the setup worker restores it */
 	int setup_retries; /* consecutive failed setup attempts */
 	bool suspending; /* suspend drain in flight */
 	int cmd_status;
@@ -292,7 +295,7 @@ static int hid_gos_gamepad_cfg_event(struct gos_cfg_drvdata *drvdata,
 		drvdata->tp_en = cmd_rep->data[0];
 		break;
 	case FEATURE_OS_MODE:
-		drvdata->os_mode = cmd_rep->data[0];
+		WRITE_ONCE(drvdata->os_mode, cmd_rep->data[0]);
 		break;
 	case FEATURE_POLL_RATE:
 		drvdata->gp_poll_rate = cmd_rep->data[0];
@@ -528,14 +531,14 @@ static int mcu_property_out(struct hid_device *hdev, u8 command, u8 index,
 	timeout = (command == GET_PL_TEST) ? 200 : 5;
 	t_remaining = wait_for_completion_interruptible_timeout(&drvdata->send_cmd_complete,
 								msecs_to_jiffies(timeout));
-	if (t_remaining > 0) {
-		ret = drvdata->cmd_status;
-		goto put_power;
-	}
 
-	drvdata->orphan_ack_pending = true;
+	if (t_remaining > 0)
+		ret = drvdata->cmd_status;
+	else
+		ret = t_remaining ?: -ETIMEDOUT;
 
-	ret = t_remaining ?: -ETIMEDOUT;
+	if (t_remaining <= 0)
+		drvdata->orphan_ack_pending = true;
 
 put_power:
 	hid_hw_power(hdev, PM_HINT_NORMAL);
@@ -644,6 +647,22 @@ static ssize_t gamepad_property_store(struct device *dev,
 	if (!val)
 		size = 0;
 
+	/* Serialise against the setup worker's mode restore */
+	if (index == FEATURE_OS_MODE) {
+		guard(mutex)(&drvdata->os_mode_mutex);
+
+		ret = mcu_property_out(hdev, SET_GAMEPAD_CFG, index, &val,
+				       size);
+		if (ret < 0)
+			return ret;
+
+		/* The reply is status only, so cache the value here */
+		WRITE_ONCE(drvdata->os_mode, val);
+		WRITE_ONCE(drvdata->os_mode_valid, true);
+
+		return count;
+	}
+
 	ret = mcu_property_out(hdev, SET_GAMEPAD_CFG, index, &val,
 			       size);
 	if (ret < 0)
@@ -723,7 +742,7 @@ static ssize_t gamepad_property_show(struct device *dev,
 		count = sysfs_emit(buf, "%s\n", feature_enabled_text[i]);
 		break;
 	case FEATURE_OS_MODE:
-		i = drvdata->os_mode;
+		i = READ_ONCE(drvdata->os_mode);
 		if (i >= ARRAY_SIZE(os_type_text))
 			return -EINVAL;
 		count = sysfs_emit(buf, "%s\n", os_type_text[i]);
@@ -1557,8 +1576,30 @@ static struct mc_subled gos_rgb_subled_info[] = {
 
 static int cfg_query_device(struct gos_cfg_drvdata *drvdata)
 {
+	bool restore;
+	u8 os_mode;
 	int ret;
 
+	/* Write the cached os_mode. Query during setup call will return
+	 * actual state after.
+	 */
+	scoped_guard(mutex, &drvdata->os_mode_mutex) {
+		scoped_guard(mutex, &drvdata->cfg_mutex) {
+			restore = drvdata->mode_restore;
+			os_mode = READ_ONCE(drvdata->os_mode);
+		}
+
+		if (restore) {
+			ret = mcu_property_out(drvdata->hdev, SET_GAMEPAD_CFG,
+					       FEATURE_OS_MODE, &os_mode, 1);
+			if (ret)
+				dev_warn(&drvdata->hdev->dev,
+					 "Failed to restore OS mode %d\n", os_mode);
+			else
+				drvdata->mode_restore = false;
+		}
+	}
+
 	/* MCU */
 	ret = mcu_property_out(drvdata->hdev, GET_MCU_ID, FEATURE_NONE, NULL, 0);
 	if (ret) {
@@ -1602,6 +1643,9 @@ static int cfg_query_device(struct gos_cfg_drvdata *drvdata)
 		return ret;
 	}
 
+	scoped_guard(mutex, &drvdata->cfg_mutex)
+		WRITE_ONCE(drvdata->os_mode_valid, true);
+
 	return 0;
 }
 
@@ -1715,6 +1759,7 @@ static int hid_gos_cfg_probe(struct hid_device *hdev,
 
 	mutex_init(&drvdata->cfg_mutex);
 	mutex_init(&drvdata->rgb_cfg_lock);
+	mutex_init(&drvdata->os_mode_mutex);
 	init_completion(&drvdata->send_cmd_complete);
 
 	/* Device is hardwired and name is guaranteed to be unique */
@@ -1786,7 +1831,7 @@ static int hid_gos_cfg_resume(struct hid_device *hdev)
 			return 0;
 		drvdata->suspended = false;
 		rearm = drvdata->setup_retries < GO_S_MAX_SETUP_RETRIES &&
-			!cfg_registered(drvdata);
+			(drvdata->mode_restore || !cfg_registered(drvdata));
 		if (rearm)
 			drvdata->setup_retries = 0;
 	}
@@ -1801,8 +1846,6 @@ static int hid_gos_cfg_resume(struct hid_device *hdev)
 static int hid_gos_cfg_reset_resume(struct hid_device *hdev)
 {
 	struct gos_cfg_drvdata *drvdata = hid_get_drvdata(hdev);
-	u8 os_mode;
-	int ret;
 
 	if (!drvdata)
 		return -ENODEV;
@@ -1811,29 +1854,12 @@ static int hid_gos_cfg_reset_resume(struct hid_device *hdev)
 		drvdata->suspended = false;
 		drvdata->setup_retries = 0;
 		drvdata->setup_gen++;
+		/* Only a value from a store or a GET reply is worth restoring */
+		if (READ_ONCE(drvdata->os_mode_valid))
+			drvdata->mode_restore = true;
 	}
 
-	if (!cfg_registered(drvdata)) {
-		schedule_delayed_work(&drvdata->gos_cfg_setup, msecs_to_jiffies(2));
-		return 0;
-	}
-
-	os_mode = drvdata->os_mode;
-
-	ret = mcu_property_out(drvdata->hdev, SET_GAMEPAD_CFG,
-			       FEATURE_OS_MODE, &os_mode, 1);
-	if (ret < 0)
-		return ret;
-
-	ret = mcu_property_out(drvdata->hdev, GET_GAMEPAD_CFG,
-			       FEATURE_OS_MODE, NULL, 0);
-	if (ret < 0)
-		return ret;
-
-	if (drvdata->os_mode != os_mode)
-		return -ENODEV;
-
-	kobject_uevent(&drvdata->hdev->dev.kobj, KOBJ_CHANGE);
+	mod_delayed_work(system_wq, &drvdata->gos_cfg_setup, msecs_to_jiffies(2));
 	return 0;
 }
 
-- 
2.56.1

