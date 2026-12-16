Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447046;
	b=n4fLhQnP8HYqNOHpo3NHAWsnzKY3D2gESOecIj12yHr5ARhGx2Hb5RrpR+hhn+hxezO0
	 HBgzdbrulPVL7mFYsJFvOqZUqAK5U1t2epWotQVNJXp2xa5lOiexKJrI1lr85HHxRL48a
	 RDluQ9cZckqlrKFgHC53bzVwCY3qzO1jaYH6YUKpihZp5H8KVDnahXnNRI3kezMch9EkI
	 DVDvwrw5IvQt3Ngem1EV2b6lwTMOQYYjO3+UyA2Isz6vQSEmR6Np3NWSNhTxrdfwqFrTg
	 OUJdPsbBVDdobXVO+rh3wCuPp8RYGsV7SHI+DKtt5WiDbD5Edv6sG4DPn/4rF8Jokxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=o+Ja3VspavVOioyFKCowpDsIwwfvAYCkgrV1v9/lU8I=;
	b=ixj5CjTVkeVjE0UeJxz+ccUERLIyTAsW0jsiIpDo84qR/MIiaILp5U1b7eV6JHOuhaHm
	 HRQyxa/BTchdIg/2puZAfaB5te9Qfwnh+1fsEY7oOIF9E7lCYH4Y4p/sBHERdGieWs6/0
	 bSaH4o8HT0nJkljLNzDO1O/S6NI830Rz6x1NPxRiZ9cmirwl5F4l88t67TsaLvLWFDqD/
	 DvG/yiW11CpMtOYdm/CsJGOAtjqaN1nfs+XcuOF7AolkelMTAWCvBQQm9uv962OX3mbu0
	 dn27kLBbkO3ELn5e4u/qiIwK5Vf7stz2WUgZxu6V+wnp6W0h6qhYv7AgZI9rud9nJ/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gXPZ8Ykb;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD764606A337
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 18:50:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD764606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gXPZ8Ykb
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-33fb4680717so5720851eec.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 10:50:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797447045; x=1798051845; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o+Ja3VspavVOioyFKCowpDsIwwfvAYCkgrV1v9/lU8I=;
        b=gXPZ8Ykb27SHSWftqvq4ZWf3L2qh+n3uAGeOe6QaqATfHnOamoNlUA/BcTadbRbpKm
         2JaOdnKmRO4ZpYNOyfAUA3NwxlXIG1mx/zX1M2FJcaRGXIqLy/qcSSusrBDsA8vrBZeb
         wAFe5hCENCzYUHECOgzspJ8KVfnIMi9YrrjIMQTksJkbIKriTh4tJQlQoFz2mc0vlzch
         7veTu/tTchpL4YjqQH5V4iIIfIl4dkrM7bUn0DwOkwwUx2lXP432wLcjPFshZqY86f//
         SXJXMM92vrW1oMxKkdt6FXEmUdg6qFrJoML/XEi2bEJHpiO5zxM5bnBvMFiI3SXgyjTb
         H4eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447045; x=1798051845;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o+Ja3VspavVOioyFKCowpDsIwwfvAYCkgrV1v9/lU8I=;
        b=CAdBAsWSgy4cZ+QyTJ79q4UlBTsaqTkdGpr+y/xiC46DtJFhnSaMlOcKlFFmvNFjkm
         EAgPDeqIiinI+8rTq5PRmxsJoiglSQzP1VsbDPcA01BLFS4h65++iN9cvAiJNV7xOTTN
         pUwl2KUDgNeII+RVfRY13qwG5B6AyzpGPZRm6dXmlcua+A0DV0+M9NlS0YHG75DgnO9G
         XZkoJWXRTTNuJZgYFE7g3iMCv4RVmNPVgiq6BDDp43aQeeAudHc9tk8XNB16Judxdkc4
         sJWRC05nTRfhfNytR4rLWo/o3ujPRksJaiCbHNHNtZ3DqVJOLARNvfAsf2y3n9yfAWPs
         i+iA==
X-Forwarded-Encrypted: i=1; AL+hErFPgXy2Y1a1ivb1D6pJr8gMnbobfQ+0cl2vspb4DZtOU3uzT88hvF7i86cg+CdhYroF0t5E7fI=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2ZLOLCiN+BMgl2pr+wANf13gL2NHMHk2G4gkabWorhwjuP3Ny
	0hTqVREblEH65nyj0IwDtTnf8FtTgIXErQ6mDFbHLLKxZJ7f4SBz5+8T
X-Gm-Gg: AZFdTZe+7SZ7K1rzbSvTiKIIvZmByRYTzEk8vPwY2cv2R3lCYjstrEyDejDwCslCoJe
	oM6LkwuAYLn8QaSTz9GkfJ0wabTtUEk/QthMOd4Bj1Jqc55l+NHMi8LN+aC4NBO87iNaVyYxhFd
	friqYkVIj7LRWqIFeNg3e2S2AyG7lxdu0lQIU2puDsBD6IHfoPwpg+aTgyCxZz8CIMxqthEGk9l
	kG3IjeHiROZu7PJfN7TQI2nNMscIUFNX5tInyHJ565NPIRnY2EHq4EILjHCO2my98ZfGHxH8UtV
	NC9E1LnpN4FxZ1ImoVc2Uck8oVKVAoOIjq7yepAOCRjRxhwjpS+726JDVpFUNbeahDGPvG12C1c
	O3bzLKta8x5S+btDEsxSR3D+272gGBWZhuEIsgIReZIV1XQHcbakCgAQG7tjbyzAsGmIp2ZRCQ+
	j7eUWhq3KfayIWYdJA57Q/1oIdoTte+5XSel/GHq/NdPOtD1LbwNpZ9xj5Lpg5eUqw6v8gts0ve
	SrqhTLmDE6qKRqpPwwLaoRYpHQceWcjwRlX5XhnuTUgR+7AebeSLkgGbIOtQYlJydJWRhGP4X3+
	V4mS9Nsmwa8k5ZIA+1UcoUdF8xrYaKKROpDswcvE85Yfh8MYx7ZuXQmA9vDKL9uBDWBglTEo0Sz
	SybbPhevvoACDoORZp131hLJtpany6aw4DNdW4GgSfEKdwBBlvJk=
X-Received: by 2002:a05:7301:19ad:b0:38a:45de:f6d6 with SMTP id 5a478bee46e88-38a576a31a5mr3998834eec.19.1797447044674;
        Wed, 16 Dec 2026 10:50:44 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a51211590sm8686567eec.19.2026.12.16.10.50.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:50:44 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v3 6/6] HID: hid-lenovo-go-s: Retry the device query when setup fails
Date: Wed, 16 Dec 2026 10:50:36 -0800
Message-ID: <20261216185036.4054918-7-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216185036.4054918-1-derekjohn.clark@gmail.com>
References: <20261216185036.4054918-1-derekjohn.clark@gmail.com>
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

# Conflicts:
#	drivers/hid/hid-lenovo-go-s.c
---
 drivers/hid/hid-lenovo-go-s.c | 58 ++++++++++++++++++++++++++---------
 1 file changed, 43 insertions(+), 15 deletions(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index a197fdd45ada..3183f2db68d5 100644
--- a/drivers/hid/hid-lenovo-go-s.c
+++ b/drivers/hid/hid-lenovo-go-s.c
@@ -32,6 +32,7 @@
 
 #define GO_S_CFG_INTF_IN	0x84
 #define GO_S_PACKET_SIZE	64
+#define GO_S_MAX_SETUP_RETRIES	5
 
 struct gos_cfg_drvdata {
 	/* MCU General Variables */
@@ -41,6 +42,7 @@ struct gos_cfg_drvdata {
 	struct hid_device *hdev;
 	bool orphan_ack_pending;
 	struct mutex cfg_mutex; /*ensure single synchronous output report*/
+	int setup_attempts;
 	int cmd_status;
 	bool suspended; /* protected by cfg_mutex */
 
@@ -1526,50 +1528,43 @@ static struct mc_subled gos_rgb_subled_info[] = {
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
@@ -1577,9 +1572,40 @@ static void cfg_setup(struct work_struct *work)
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
@@ -1711,8 +1737,10 @@ static int hid_gos_cfg_resume(struct hid_device *hdev)
 	if (!drvdata)
 		return -ENODEV;
 
-	guard(mutex)(&drvdata->cfg_mutex);
-	drvdata->suspended = false;
+	scoped_guard(mutex, &drvdata->cfg_mutex)
+		drvdata->suspended = false;
+
+	drvdata->setup_attempts = 0;
 
 	if (cfg_registered(drvdata))
 		return 0;
-- 
2.56.1

