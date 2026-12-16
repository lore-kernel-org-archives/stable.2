Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447043;
	b=s+doqhxjvjIzUlS5bmS7mDpJEL+/eRnWIfQSx73asc7HdysOpNaw//aMXus0rwFng8Av
	 wtSkxQup6eIpDjj0i1VtKMVhrYSt5xGnr8Kk5iYzepge/SFsXmko/71cMMgt5LsQTv9Jz
	 /AnKIfiJ/PGIN/hGCrHhz/bv58le06GSWUZt1HUOdgiG2rA9njcC9AHuaD9Hu7q3rKkKh
	 M4i0l3HSQkkgWUyEjR2bRQNDDnd8BdYXDhEToUGoy3YZMQHaDgjrdHlTarAYUzNPhPSwN
	 VACWxgDn8c6CZiTA5jzSnn+Rc3JWMa289pIw81qBGWRM+I5cbNyUFl0Lo+h3JvSaXGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447043;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zKCzv9dVWYtGVzEeLkVkgvK/cZGhzA1WKlBoNILJMWM=;
	b=W05h1f7NxqiYgR0kqnavPpFPXf2pDeuTCQ3R1tINVkXHN0lGLYi/6DtovgxWqCVvYaag
	 Xo9uZuSetvfZkjb8veM6YBdQi8l8N4p3RfJ885imtfUwO3iRD5Ob4G3Of5ydpdDUcJcgu
	 xrX5l62byo38zEDWWWgZnEEz9onCbw1Meae/y14F14zGcmWyqydm/7YULtjHQUdY9ryCy
	 9onDGMvKkaDu7z18VBxnITQYf+SuBY5FsqlEyYxnVBusy4/wNN++OwCaPlq/54mGYaG78
	 OjbEY1xT8FA2dXsO7KqaP4cn4WrZizCzlQMxgQG9An7YCo6ZmszTBG3RAINKWKum/cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="k1DfZ/CO";
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85F3B606A333
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 18:50:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85F3B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k1DfZ/CO
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-386bd881d39so4856763eec.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 10:50:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797447043; x=1798051843; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zKCzv9dVWYtGVzEeLkVkgvK/cZGhzA1WKlBoNILJMWM=;
        b=k1DfZ/COhhjYjxiP94lE4uGdTk2ZgHU2lBZhTFW9yCxMqCdSlCMmlm4DK69NDVhDhX
         ItZ27jRMDYe0hF0lNXd+ah3P+Im92rorlUs05jwmRjrd5n2qoGuv1kVO9kTTFeq6b+pR
         e9Qc0v0ixwgXq5pnQHHZMIo5+TnTDPOkvZHDgzLfqYuj84t+aSa0fgaA+b/rgo+5oacH
         OQm5an9z1zHcSImLxx6lyHAZITxwIuoduttXGyTP/7G4iBop3qATB4QRf2TtR0SA7qDi
         Hva65Sgx3oW0O8qPDPqZLWeZacxkg+mebhkEC5jzWnhOiiXhtPLG7oCvkFMwGcBtF8IO
         cI1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447043; x=1798051843;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zKCzv9dVWYtGVzEeLkVkgvK/cZGhzA1WKlBoNILJMWM=;
        b=MVgTy8FI6SCW84dKO7/zNpqtTpEhhOWFrAyFeya8oIE6FgZR2DgHOzs9JHbxogqjmc
         wCe90knB3HEsB/LclTUpfbLwrFpwhIpjjfFyEnHWg3uNF9A6BMYuA55qRrwomHh/2UHb
         2Wy4bzhWg3xZ1o8O4KN2uTp7qJHD8TLuqE8bDIgAkJixSW7XlFJo9L/MieD6Ub+4hzIF
         w4iACZRFhvdkboTWS7hCb7J+AgAcQ49ywlPFw4tKhWKfvciXB1xcTOJDiZgluzzdUSU7
         dH7//KcejwG9vwYK6k1cT05RZzVG00pxTlGC6AeBWeA+GWqVPmem8LXwpNaHQFwLP+Q9
         a7ng==
X-Forwarded-Encrypted: i=1; AL+hErGhhHediexI52f0jmtIMkDFN9i/GCUc/oEbalUhyd3jPhqjyih2N0Xm49BtaC1EiS6LSXpZj0M=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7qh+nObP/TnBqQ5lk27LVgc9pxTibpyvczq3/rLIE+OnVVHEG
	7AQdNXCAwdCgSI83Oyg+HBfUl54STrH9p9e49sasUE3eup48AhtGEPE1
X-Gm-Gg: AZFdTZeoJlSRRqh3PLnwRq21vHCHvn/RnUuGnIG+dAN2azy4yrQAFGjYBaWUf9PYxMx
	V1ly0qYU3+HBG6zb62iYO0D/gT53DnHA1La99zKBZDkTXM09MYnB11iXnCJAo7A9gxVLVgtH2sN
	ZV5GVuzlgHF12BeG1yBkGznUIf5j8/RcbcYbrn63Jy3Ra5r0Wo0JpSaIf6B9709Euawxp7CAvZw
	vhY52Y8lWKsiBgcXEpb4YMHbphKCPN/Ww4/xTJJAi0Vhnjkw8qmULeeYAefTl/NdP6R28dvOAM6
	/N2QfXieVRfsRCCV3S80RvicPo0BFClJFA7gx3UzkyicA5tr1QjprghTwThOhttl3nF5S/6W0Fc
	BYFVyLHq2eGv8NWxFlL1jTyc0UGw0NuguVaV4GMHKSqGlb6CIISxtXdNfJvRaCMS9yKXcbcffVN
	zyjwAKTzxKlPOgPwQasZwVDBGgOPguDen1AqvsURwOXDch/Bf5NH7lXYNjFEkK5xf+6Qzfm9dIb
	Zmr3ID/UtQA6k53cz2/943Byu7nPvx80tOdZQGR4a2JN++CtQM4p89aMypzeuMi/VUjj+FC5Bfa
	rxO9USPhkvQeOnwZvGLM33/ne5FPPtl4bH9bCNiVQOwKU19zhK2R+w7yEKYytUOyzBegQflFnUD
	VhYELUyCUOTbPtYp1LatvpJwsBJUnFpiim6ncpUDJ+Kmq4EohuWw=
X-Received: by 2002:a05:7300:f602:b0:386:b3e6:e741 with SMTP id 5a478bee46e88-38a577d5c04mr4079567eec.26.1797447042557;
        Wed, 16 Dec 2026 10:50:42 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a51211590sm8686567eec.19.2026.12.16.10.50.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:50:42 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v3 3/6] HID: hid-lenovo-go-s: Keep cfg_setup re-queueable across suspend
Date: Wed, 16 Dec 2026 10:50:33 -0800
Message-ID: <20261216185036.4054918-4-derekjohn.clark@gmail.com>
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

hid_gos_cfg_suspend() calls disable_delayed_work_sync() on gos_cfg_setup,
and the driver never re-enables it. Every later attempt to queue the
work item fails, so hid_gos_cfg_reset_resume() fails the resume with
-ENODEV when setup had not finished before a suspend, and the
configuration attributes and the RGB LED never come back.

Cancel the work item instead of disabling it. Teardown in
hid_gos_cfg_remove() keeps disable_delayed_work_sync() because that work
item is never queued again.

A re-queued setup can reach the RGB path with the classdev already
registered and the attribute group missing. It would register the
classdev a second time, corrupting the led list and re-initializing
live locks. Unregister the classdev when devm_device_add_group() fails
so the next attempt registers fresh.

led_classdev_unregister() leaves brightness at 0 and sets
LED_UNREGISTERING, and nothing resets either on a re-registration. The
cached brightness feeds multi_intensity writes, so a freshly
re-registered LED stays dark. Initialize the default brightness just
before registration and clear the flag.

Fixes: e69b64d3d75eb10177f75d3d4947e032cb46eeb9 ("HID: hid-lenovo-go-s: Add suspend function and gate access under bool.")
Fixes: 8f456881ba40a04494440663231ba773a06588f3 ("HID: hid-lenovo-go-s: Move attribute init to after device query")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-lenovo-go-s.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index 612f994d9ecd..fae871031896 100644
--- a/drivers/hid/hid-lenovo-go-s.c
+++ b/drivers/hid/hid-lenovo-go-s.c
@@ -1594,6 +1594,9 @@ static void cfg_setup(struct work_struct *work)
 	if (rgb_registered)
 		goto update_kobjects;
 
+	drvdata->led_mc.led_cdev.brightness = 0x50;
+	drvdata->led_mc.led_cdev.flags &= ~LED_UNREGISTERING;
+
 	ret = devm_led_classdev_multicolor_register(&drvdata->hdev->dev, &drvdata->led_mc);
 	if (ret) {
 		dev_err(&drvdata->hdev->dev,
@@ -1605,6 +1608,8 @@ static void cfg_setup(struct work_struct *work)
 	if (ret) {
 		dev_err(&drvdata->hdev->dev,
 			"Failed to create RGB configuration attributes: %i\n", ret);
+		devm_led_classdev_multicolor_unregister(&drvdata->hdev->dev,
+							&drvdata->led_mc);
 		goto update_kobjects;
 	}
 
@@ -1637,7 +1642,6 @@ static int hid_gos_cfg_probe(struct hid_device *hdev,
 
 	/* Device is hardwired and name is guaranteed to be unique */
 	drvdata->led_mc.led_cdev.name = "go_s:rgb:joystick_rings";
-	drvdata->led_mc.led_cdev.brightness = 0x50;
 	drvdata->led_mc.led_cdev.max_brightness = 0x64;
 	drvdata->led_mc.led_cdev.color = LED_COLOR_ID_RGB;
 	drvdata->led_mc.led_cdev.brightness_set = hid_gos_brightness_set;
@@ -1799,7 +1803,7 @@ static int hid_gos_cfg_suspend(struct hid_device *hdev)
 	if (!drvdata)
 		return -ENODEV;
 
-	disable_delayed_work_sync(&drvdata->gos_cfg_setup);
+	cancel_delayed_work_sync(&drvdata->gos_cfg_setup);
 
 	return 0;
 }
-- 
2.56.1

