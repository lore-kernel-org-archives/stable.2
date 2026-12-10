Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861854;
	b=v4GOhKQ+Lt6B87+f4ELI/GOZIEfq7wjRRpGxiackWLR6Uqhh3UZyg1/B59W9bji5nH/a
	 fw4ftd5DKZjUcnTHXdRN0WxWio5vTIg7dnuKjyHKNzUXwYP7VYp1NMjMPZZ5MgtwTMKSU
	 FxqkW7DhEvnXPaybBZ2QgkHZEoWX2s4qy4DWrRAvkhHrBTFes5c3sUgxlJ9s6FztmjBzn
	 7lOqICCeTIrNIUSgvkpU0ZWWYR3PRrcG/hr4kr/LnFWRICniZF4zX6+TY6G1MTJr6uLrK
	 WEbQjgMTFUmowUqEW9VjzAdz3+4pFSLsQlMg0CVsajNOZ9a50zF9utVMSJ8fht9sYLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KyvajPRu1xC0xyrEUekOKJf11JQev7zOld9lkGi2I2o=;
	b=ui9tRITdhWje99PdNnv6P0TrRoEhO+3+usCw9bIw95Bsml3RIlxjLeYIBvCxz6C4uW3W
	 AwgIMZ3mUD3kYKmLQ0xvcDfEtIT2VClUnYA68EUSoj4zG7N0kgy01Hf42Ihdr/K6lCprY
	 F5HEA4mypHV4VAtFAgD723Bs/Pqj9YTooqwBaWoNLqPm8V04NomHkaIHb/ZXhRwKRmsVj
	 UW6sOa+bcZy74HEGZLQKM4wJlk+cv0DIo/PJD3xax1rxaoBAWIE2VWPCedr4Vd+GaisGE
	 P2RHrz/MvKrvkajdwovys0WteNO5kwIlbJ5tuDjEbToH1c6jDvvJIawSowsAf0z7cBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="eOcqp/X6";
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C606D606A335
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 00:17:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C606D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eOcqp/X6
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386ab9ab619so2645336eec.1
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 16:17:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861853; x=1797466653; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KyvajPRu1xC0xyrEUekOKJf11JQev7zOld9lkGi2I2o=;
        b=eOcqp/X6tMnkfG01LJBm7DczU/a966gZlDZTRC8ECacNmi3DTVMYSF4H+ZkZV2GEgv
         1cW60a4wVq13YA4GQk73u6y9S32FHt+wCFJHqrCpebkFTPQz+z/vppHaKQc9kOGdCig2
         1uwW8J24Y1VyjR9U4Gi1pXhhnGrVRnJZ2R4oY7ORnkRmEL0fwk5J4dq0eH1elO4OLHpz
         IM3uULsJWArahL982dg26bamioMWDh3nmUi1FNgDComGzB05good7Xtwul/NLKnZTVW0
         V8MIZ6Xs45zOa+GwmQtZOCUSflXBpnRf+bSL0QnZ3VaVT+5ruJlkkOAbM28ZCvx5OZJ2
         yvYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861853; x=1797466653;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KyvajPRu1xC0xyrEUekOKJf11JQev7zOld9lkGi2I2o=;
        b=EkHSr7tAm21wJN/icxZDkEES3h93+Zn+I6+W/WRp5vNAb8du0QfcSIwWEL2owLK3u1
         yNsO5VWCUOYTSBZd1YSmuyN/skpUnLS9QHoCgaUrGAgzTHzkugKHp4dNLC6q6EjRC4nq
         78qDXlbB4rYSoWO0RDnHNRHKiKfweXiiUCoRYBNab/EJzwZDfoJDbj8NF6F/UyM4MirI
         2M3IQG9ugEhmIWJhyNz9PirroVgCQIJx9I3ylx0ejnBs2rxHAFNESY5VlXKkNdtc47pY
         PQfPw04KwSgwxX9ttbtr7lle5eV6aYAyEAR89iL5LxU3VeUdVO7U/OToE28NnpeeDZye
         Kp2g==
X-Forwarded-Encrypted: i=1; AL+hErHg0YZHcfSX28hu9AXuGdTXVwWx2DOxN3I3Z7KS8jYjvr17DnXT/5xHulpWvBmdYTBvPEn76b8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFptIwr+BrfBBkObJzrTl5YCM62SRbGRYDN/ftPxaD6aOwXvYMU
	NUQia8qLbhUWhUxvgmsOuKTRO7RjouKbvopPfnGS9UwlU2kCAjbgPEQf
X-Gm-Gg: AZFdTZfQVwrl2rU70p1W5E9LAPWHXGTwvOsFNCoSavA7+bLtZI1gyWdyKsjQKxrjwcz
	cX26PYXtQLjRynNUz4Bm3qKNVsGgtqT6BnKnyF20qyrzzsaGSpW4oOoYV32+tBLwKlbRUFdTR0C
	FqAMoaHz3DY6CVQirhCwj/SKSS/XzCzGxKRVqXycheOViLisMeUt2IbvbLERX0PXYAgv1qpr90d
	TV1zrvbJzhUqGvJ8hzNJE4H7zvhWJ2lTCogSFs5Y0jj4kVmaeeTHuhK4phru7X+cW8fti5VtRY5
	n6tWfufl1XeWF3w0ew5Et6XtoQOVhmScnH+3KlVgPUzec1kBLmCdSC6SCEK8SKvM0N+eVN8x4/+
	f3BJHvrRGeZD58lfUA8cfKtdVM3cIM3udgiFOqfTo2b80TBmr+/i1Sfz9zl7qtz0IiKdl7O45DV
	GTODmPTWefhnW13ccJ+aE4+4sSvgn/dbfIbeCyReusp0ysujFC4tvg/aCWpLo9qScBJ9lhlv3Jt
	EU2wfiny8Si0T563T9xe1oXbTj9iBapKJMhddKaFY5Snw70JJl+bffQMmv1I4O/N9GePNlSsY7Y
	D+a+xuE/E3hJiedUZgzOVyeHaDK+K2zTkgvWoiXDEFgfodmBVfRDqda+cuZQ4x7iUa0vjYhY+B+
	ABeG+y7rUMXdMkdDIEg2PsTJqEEpUAw==
X-Received: by 2002:a05:693c:8942:10b0:386:b827:de97 with SMTP id 5a478bee46e88-389bc3a2495mr4305376eec.34.1796861852966;
        Wed, 09 Dec 2026 16:17:32 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befeb416sm15328572eec.29.2026.12.09.16.17.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:17:32 -0800 (PST)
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
Subject: [PATCH v2 2/9] HID: hid-msi: Add a commit attribute for MCU settings
Date: Wed,  9 Dec 2026 16:17:21 -0800
Message-ID: <a4748131653bce9a31bc999a117510d35904b8ac.1796595081.git.derekjohn.clark@gmail.com>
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

Four write paths end with SYNC_TO_ROM, the command that copies the MCU
working copy to its internal flash. They are the M-key store behind
button_m1 and button_m2, rumble_intensity_left/right and the RGB state
write behind effect, speed and enabled.

Changes to settings without SYNC_TO_ROM survive until the MCU is power
cycled, so a write on every change adds unnecessary wear on the internal
flash. Add a write-only attribute, commit, that issues SYNC_TO_ROM on
demand and drop it from those four paths. The name matches the write-only
commit attributes documented upstream, qat_svn/commit in 7.1 and
/sys/bus/cxl/devices/regionZ/commit in v6.0.

This changes how userspace interacts, though it isn't a critical
difference. Users who want the changes to persist will need to do an
additional step, but most users are using userspace tools that set the
last configured state on startup already. Every store currently reaches
the flash, causing excess wear, and the life of the chip outweighs
userspace ABI stability in this case.

Fixes: 93ff13ed1c4b ("HID: hid-msi: Add M-key mapping attributes")
Fixes: 95547c53f1c6 ("HID: hid-msi: Add Rumble Intensity Attributes")
Fixes: f27e2e3c80ed ("HID: hid-msi: Add RGB control interface")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-msi.c | 72 +++++++++++++++++++++++--------------------
 1 file changed, 38 insertions(+), 34 deletions(-)

diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index d4128955e463..48ce986a056e 100644
--- a/drivers/hid/hid-msi.c
+++ b/drivers/hid/hid-msi.c
@@ -340,7 +340,7 @@ struct claw_drvdata {
 	struct hid_device *hdev;
 	bool orphan_ack_pending;
 	struct mutex cfg_mutex; /* mutex for synchronous data */
-	struct mutex rom_mutex; /* mutex for SYNC_TO_ROM calls */
+	struct mutex rom_mutex; /* Serialises profile writes and the ROM commit */
 	spinlock_t cmd_lock; /* Lock for cmd data read/write */
 	u8 waiting_cmd;
 	int cmd_status;
@@ -852,6 +852,39 @@ static ssize_t reset_store(struct device *dev, struct device_attribute *attr,
 }
 static DEVICE_ATTR_WO(reset);
 
+static ssize_t commit_store(struct device *dev, struct device_attribute *attr,
+			    const char *buf, size_t count)
+{
+	struct hid_device *hdev = to_hid_device(dev);
+	struct claw_drvdata *drvdata = hid_get_drvdata(hdev);
+	bool val;
+	int ret;
+
+	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
+		if (!smp_load_acquire(&drvdata->gp_registered))
+			return -ENODEV;
+	}
+
+	ret = kstrtobool(buf, &val);
+	if (ret)
+		return ret;
+
+	if (!val)
+		return -EINVAL;
+
+	flush_delayed_work(&drvdata->rgb_queue);
+
+	guard(mutex)(&drvdata->rom_mutex);
+
+	ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_SYNC_TO_ROM, NULL, 0, 0);
+	if (ret)
+		return ret;
+
+	return count;
+}
+static DEVICE_ATTR_WO(commit);
+
 static int mkey_mapping_name_to_code(const char *name)
 {
 	int i;
@@ -918,12 +951,6 @@ static int claw_mkey_store(struct device *dev, const char *buf, u8 mkey)
 					    (u8 *)&report, sizeof(report), 25);
 		if (ret)
 			return ret;
-		/* MCU will not send ACK until the USB transaction completes. ACK is sent
-		 * immediately after and will hit the stale state machine, before the next
-		 * command re-arms the state machine. Timeout 0 ensures no deadlock waiting
-		 * for ACK that ill never come.
-		 */
-		ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_SYNC_TO_ROM, NULL, 0, 0);
 	}
 
 	return ret;
@@ -1054,15 +1081,6 @@ static ssize_t rumble_intensity_left_store(struct device *dev,
 	if (ret)
 		return ret;
 
-	/* MCU will not send ACK until the USB transaction completes. ACK is sent
-	 * immediately after and will hit the stale state machine, before the next
-	 * command re-arms the state machine. Timeout 0 ensures no deadlock waiting
-	 * for ACK that ill never come.
-	 */
-	ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_SYNC_TO_ROM, NULL, 0, 0);
-	if (ret)
-		return ret;
-
 	return count;
 }
 
@@ -1128,15 +1146,6 @@ static ssize_t rumble_intensity_right_store(struct device *dev,
 	if (ret)
 		return ret;
 
-	/* MCU will not send ACK until the USB transaction completes. ACK is sent
-	 * immediately after and will hit the stale state machine, before the next
-	 * command re-arms the state machine. Timeout 0 ensures no deadlock waiting
-	 * for ACK that ill never come.
-	 */
-	ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_SYNC_TO_ROM, NULL, 0, 0);
-	if (ret)
-		return ret;
-
 	return count;
 }
 
@@ -1196,7 +1205,8 @@ static umode_t claw_gamepad_attr_is_visible(struct kobject *kobj, struct attribu
 	    attr == &dev_attr_gamepad_mode_index.attr ||
 	    attr == &dev_attr_mkeys_function.attr ||
 	    attr == &dev_attr_mkeys_function_index.attr ||
-	    attr == &dev_attr_reset.attr)
+	    attr == &dev_attr_reset.attr ||
+	    attr == &dev_attr_commit.attr)
 		return attr->mode;
 
 	/* Hide rumble attrs if not supported */
@@ -1218,6 +1228,7 @@ static struct attribute *claw_gamepad_attrs[] = {
 	&dev_attr_mkeys_function.attr,
 	&dev_attr_mkeys_function_index.attr,
 	&dev_attr_reset.attr,
+	&dev_attr_commit.attr,
 	&dev_attr_rumble_intensity_left.attr,
 	&dev_attr_rumble_intensity_right.attr,
 	&dev_attr_rumble_intensity_range.attr,
@@ -1292,14 +1303,7 @@ static int claw_write_rgb_state(struct claw_drvdata *drvdata)
 		write_addr += CLAW_RGB_FRAME_OFFSET;
 	}
 
-	/* MCU will not send ACK until the USB transaction completes. ACK is sent
-	 * immediately after and will hit the stale state machine, before the next
-	 * command re-arms the state machine. Timeout 0 ensures no deadlock waiting
-	 * for ACK that ill never come.
-	 */
-	ret = claw_hw_output_report(drvdata->hdev, CLAW_COMMAND_TYPE_SYNC_TO_ROM, NULL, 0, 0);
-
-	return ret;
+	return 0;
 }
 
 /* Fill all zones with the same color */
-- 
2.56.1

