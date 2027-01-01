Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798792839;
	b=t8EV9BV6DLSESd4j8ws25XWjFZL577Oej9t7vhGaWAnaxC23n6Aj2hkZqnpOwVFgOwrS
	 DpIOWsM3OLtgqticXDGKwWVEdAFSguxfoiSe97kueXusCWyrT3+GNaE3HZxz7t6CQhmGQ
	 QQQI9vMVSIu9Gl6uBFEhf955Gd43gm0WpsjCbuHpmRdTWbFrCKD1NM8dCyPMdp90CtKIu
	 +Hs8YkYt1bhybvUILtenYmH4Xr0TVyiMWb8k5xOCLsQkuSOsTTgpn0S6JbpsTQi3M8T1e
	 vpzi6TfAO30YTr7NqjM7blF+Hi4Ce9qIuH93i9ChEyLzBZjD62/uWsQ5SOkiwLPUtCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798792839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t8lU0ni9LWBFxTWRCRE6TkgmcQtuO2M0KzoEyl7fs4I=;
	b=W+/3mydO2GPCBEacHggEz79RgXkiRyNuKfAEXqx553pt9qgU/G5aQmVN7xtCaqyi+CEN
	 iEM2BYQINmEIdovZQ8gQOm+LV1Eu7FXaR3nIWw87J1UtqtzTYT4Citr4vcUYfaRhfsJp1
	 No+wvCOBx83tVI5dQEhaXgBuY9u/HFr/XzkCTCZn8v5T9xJDJSVPVJgvBUjOuwmKWs1HI
	 dvXIzWN7hZy7ruYShbLRyg7iePe0IhLvLXarHYHWtlB/X8YIbfeT4S6kb6Lgcfhmc2ZnF
	 7oc8IwLAIsbUfOOxW1wLcl0L60/cr3nq1k3BoQE4Id7804xOZJSLpp2x8ToU30Bg8ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KUfsV5bD;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05598606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 08:40:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05598606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KUfsV5bD
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38d03109f4cso2199159eec.0
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 00:40:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798792838; x=1799397638; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t8lU0ni9LWBFxTWRCRE6TkgmcQtuO2M0KzoEyl7fs4I=;
        b=KUfsV5bDV98Z2aHthU0fm+Qm6d236yVivpid5wug/iwAJufD+f1+xO6N3CO/Hz1Chd
         HcFg1Qfi/tpB+ya8QtSOuC1Eu18hFGN/4sVTVcmy7+Zlb9dAX4gOLQLvuuCIVQqIhzJ+
         LRycdSk450Qd6aG4trEkKXxmGPIvSfXXW5vrreprGDikJ3/wQg4Ju8mRGQyAjhdp/TeY
         v4UOW9jrPhyV31aTBSUahxUa6f0OOBuKzfllVVAb2bol+LIq8gZ7CnaKWdbihT6aIvgY
         1KRdfisoDjUVzuZpFFF+Ty6psnqG2poT6xK5U6euJJ5R0soH5TgnkNcBgOxYdm+Xcm8B
         qrYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798792838; x=1799397638;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t8lU0ni9LWBFxTWRCRE6TkgmcQtuO2M0KzoEyl7fs4I=;
        b=TAC5aIc5oU+bl8KzWGHGYZbA08POIG/dDLH3nLwETAkWKmXuzwpq+/R/hmWNj/prmi
         vS1aMbxsUgY8ZaxqZZvL3KeYvHXcSfh85cCTjI5XL8lRg0ve1Kn4If6vokaRZO7X1NmH
         04Ld+rd3rdqg3dLeTZk4OCNI/q9JDqORvb06SBZYL8f1b2OwbetL/u78WSx/1363c4Yh
         t5EDrKNtcDXYPIqNDRWM5n7dIfQIxcKt89jJps3mn2BNs9m0HFihYG0ty7Rx5EAwams4
         z8rxF8c7W+OzKe1OEz0CVD0RnVzpWcpWj1Ir/AwTI9UYXADXxo/GCtTB+fpvIcJ52+au
         +oVQ==
X-Forwarded-Encrypted: i=1; AL+hErHU1Sk+lOPNkGiMPSvtsZgmDdwRdMeU1jEHO+YbJlKVS+um+B2flF0+WalMTToguo/2vEXPVlU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcS+/qGnfnTcAuoeXn+f1QZvT6GQip8MS/755E2JRfZOnqK1oS
	apzKGEzRoF5L09h83L0szS7N2iftQHwQUaLB92j/nCjLrPukDwXBwe45
X-Gm-Gg: AZFdTZca2woYhA/XKrIx3nXNBImB25WLO8QnwoTW5XDQCehI1Ey/J0eNz2U82F6ddX/
	61yeFdygg5yFwxjaen7SbaHaru5CrM63RU474IMWSJVOGosUvR2oWmMnYbl/NRjgWVVXofF4Fm6
	GlukT+G8SNJBNjSSdjdM9F/0xu3aFrV9EaIla4YJd0VqO4WflfBtETfK380hu97+1ydl4kdZpE2
	6GCAO2xencwEOZc/oxhB67rzv4WnuUlxrtOjAlFVJOwHbiPi6IimkQtC2YuE1yEHVUrInBriedo
	UY4KnQwdXkpsEsJ2WIL4mTw5Siu4urGyJsyg2mEgvik6fazGMupCqFzbQ6IF84nvSfbGIj+69T5
	MGiDt8MPVsyMf+8OcS8WnOrJu6xNjCFIP9fxN4E3RPM9bo2/JUx0enfeaDROZWXPXc8BvyPv77e
	eUX//MBf8eGKmrXkF7a5a6+ljB353P3C1oKiiw24/WZeP4cygXpD4cFpkRMnekZChtoRAWwBD3C
	bf0QNfFhwPVGh9/X58QCwhfoJmo4B365LZj30eMfBTzSDUZzi5DdwClm3+lE98egNqiEVNH07dd
	YPBudV/JHN3E9vzcn2OXdvu5VU0nx7b6uV4z7fHXwCwFfcG7x9iJQegWGttDzYIqTJSTJGMbivi
	aFwDU4qLj8S/Tq75badhjuqjRNdu3NB1+6SYswMJ9zJxzFnWvVRJw9Q==
X-Received: by 2002:a05:7301:4195:b0:375:50d9:474e with SMTP id 5a478bee46e88-38b148088dbmr53584806eec.4.1798792838221;
        Fri, 01 Jan 2027 00:40:38 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm93538038eec.11.2027.01.01.00.40.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:40:37 -0800 (PST)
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
Subject: [PATCH v4 3/8] HID: hid-lenovo-go-s: Keep cfg_setup re-queueable across suspend
Date: Fri,  1 Jan 2027 00:40:27 -0800
Message-ID: <20270101084032.2345285-4-derekjohn.clark@gmail.com>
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

Fixes: e69b64d3d75e ("HID: hid-lenovo-go-s: Add suspend function and gate access under bool.")
Fixes: 8f456881ba40 ("HID: hid-lenovo-go-s: Move attribute init to after device query")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-lenovo-go-s.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index 612f994d9ecdc..fae871031896c 100644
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

