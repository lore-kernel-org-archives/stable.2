Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958529;
	b=TwXO5JvAlogRvGcvBXZXUgfz9EMI+Fv8sMExS6beqA4Zd9hDuhsVyW0wufNXvnr9bZgo
	 FfcBG2AabxJdGCQ1rJECoQzNrbJL1VboHKkoCZIJAiNygwmC31x6TALqNlSTW9UAptX7s
	 +HeksmOtK+/5QnF+5u7Cbkc50CoGpoJQmpOraN675Vjldmqipb4+qhnTnvqmVgsSINOMz
	 /xtL3zm56oj1P9tQgn4GVDozHfT1QVwLCzYWlBabN4EbXwnPfJD6wjr/SFuRVI9T51JPe
	 W245C/3DbMfkv11lzHh/gFs9LMGnM471nKlqz2BJ5KOvSZR/AqURLkLRJO1/VluNS+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KyvajPRu1xC0xyrEUekOKJf11JQev7zOld9lkGi2I2o=;
	b=jrpzoZCmM3zf7XTO8mp72ju4x5wy5wGFcNjngitIc88cjpzfK/JPz0IlbnIRi1wXxCP2
	 RyV4GIBFu7d3hCtQx9pqOidA6xbBowBd+Fmp2uEgfKevx1o00yjniRDzrNuwdMe6aAKWP
	 R09Bf+RRdsrNsswn1JgCTlrB2rLQynqV3N8b+IGeXF46PLtGUVD+g3EhGMSMKIKNA7mxy
	 x0KEOyRUerCI5CTswMazVfmIyi4IJBI3T1AqtWkrDOMo2YjXnN67xte4xv5fTlgmZ5E1N
	 QxlskTfeXGPDleUPzt8u5HdFapJya4P4O9wvFbd6KOOYzQffKrpJ5sm55rdttttgZXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ekXdod/M";
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A288F606A33E
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 03:08:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A288F606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ekXdod/M
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-385d8a00598so607708eec.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 19:08:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796958528; x=1797563328; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KyvajPRu1xC0xyrEUekOKJf11JQev7zOld9lkGi2I2o=;
        b=ekXdod/MQ20Exd24GO0HY0BCOfgZUyMD4t+XzeeUxLDn3bP8YB8EmLNTLn1KKomRY3
         KXl+eJuHsAM2N5arbaC7LRQTMFM4/T1L2QMXVIbNnGqMh5+BEXFkPPHjwFy9IGrVQO4L
         fvybzyMB/xicqZUtXu/YUe64WibxGFjqrEbj+FY32zC/m3B5xU7ksAWooz/LnkyoMod+
         lXPln4mIc3dNTiz6nbdcDvdapt8veUrhjd/J4R+XcayEMLVbk+/RvtQlcK0aNwx0IEhU
         t75eGpF9RdMIR0pcBEXPRoZjdXPB38bdjZqTTw//vu0LLz3Wurjgh2SZO3idoSyhGogQ
         Yzaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958528; x=1797563328;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KyvajPRu1xC0xyrEUekOKJf11JQev7zOld9lkGi2I2o=;
        b=oUGCwDzaeRzRapZng/+6TAIpc1g4qrZuAmXD3Ov4PvLCqn8BMS+V9iYJ7jgtCSNdzA
         z41HZ7JJLrshK7H1nGqps3BvS8uUnWOKCM/4ov62/v53DMyM0B6qJIh4r6KRo2gsNKwm
         orWsgLSark3PVSDg1O6CZDdEHn5BWKSSe90WZT64o3wwitLLfgSkbzvUNcfokq8MW2oF
         1ZadKS8OZJJc4SGAmkYK/xFf3jwvq+tnhwY4C7wKSgGXZIZsurz2oGunPzydP1VZBl5G
         mzQx8oGiTE7x/q+D8R7AU+Bl6iL1zE0zTFxDJBp7HZHVVInnEOpAVXzFf/FEbTvajg0J
         4Jeg==
X-Forwarded-Encrypted: i=1; AL+hErGUR4g0N5tVbjlm7hhjW7O+kncELQ0Nek9+MkfsIHDhu3khinkmvnQvFqx3Kti4NTWMuGGnJ+k=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSHRWTPBWwtdW/GuP9v5o4rELthL55xmrU0AkBUvwYDGTeSe87
	727LvNfRIPppbPYuUM/QGLD34utIRGoLhAopBqnzD5f3J4yZvcGsGU+G
X-Gm-Gg: AZFdTZfOtwZa8RDqCBQN26UwHOAUfJzOjl+f1G8O73U8pgaOhyZYJZ16FCE+XbTqv8V
	j5GKQBpu6W7QE9HcU4prXXVi364d4tTT+8ggVxlIAcyN4/gkoP615CLMbIoEUfR2bphG/ww/K1r
	ULu6MiAwFoLnO0xqvTfACw5HepBVKU08gWGSNkQt9sWPn/3rvum2FM/60xZQEm4l7a2drJfAvvQ
	eASXhX0qHeD3ekucrs+JoBdF3nP50JTIdSLf6l+XhoO1azx0eASR5RpbIuhrpTHTf8kMET8hZm4
	5yYom09VaqILl/0Y7UtG89TBDAF7J3+4dz+PK/iwKHQUHu/w/CI2MGgXq1HEYu42IY/wWo9MvbP
	sytWbv8Gr7I8BX/pSKlH4LF87AFXwcWD9VHxL1gvwdAGkhLqE5Ddv2qPLN14fGcTm3OC3OsG08C
	b0MNf67uazN5qMPKcq9eYJihzQUJzjS2grm1W2BeFC1oTrvpLq737nI/PJ8r3eWOuyDiNysBVPh
	Ydh+sZWTQKZdp+SmVmjNsEElfU7S14T9nd6hYqhW51XYFQ7zF7O1rB3vFnJ6RIgrfiafzqsqRZS
	FgRf31wnvH0I2rlStX6bEGL2nOwQ4CaPzanhd/PDNdISDeTR0Qz1YHPqFR+v70RA+2o9KMCQflT
	/+CDKzvGhhSbWqPyaraDkSY29dff49Q==
X-Received: by 2002:a05:7300:6c84:b0:387:db0:ed7d with SMTP id 5a478bee46e88-389e361240amr1185382eec.15.1796958527498;
        Thu, 10 Dec 2026 19:08:47 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7797929sm920007eec.19.2026.12.10.19.08.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:08:47 -0800 (PST)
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
Subject: [PATCH v3 2/9] HID: hid-msi: Add a commit attribute for MCU settings
Date: Thu, 10 Dec 2026 19:08:37 -0800
Message-ID: <20261211030844.1379480-3-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211030844.1379480-1-derekjohn.clark@gmail.com>
References: <20261211030844.1379480-1-derekjohn.clark@gmail.com>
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

