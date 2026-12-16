Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447045;
	b=USIgmdVRx3j1o8nZclYrtg/Ev0/zAzOPCCCwpiuelCancSmUKycxKDKvq26E/Dvcp9wU
	 fbdYLaArl2RwI0KH+ZtnZwaI6yeH8DUI7F6VkpIXHcEONOY//qDQWaFkhu/WPu1u+CN2O
	 lwfutfwwuhfqM46Y6x9VNLCCzcpE4hR+bJNtrPciOfO5kHH0QK9NGOwdcKSnjpMGLLBxN
	 B7Tk0ZHLPNsOLL0sVuWBz+AqWMpZnHzLBiVfE4tkpe6WVnbE0N7iFI7tUdc9ZYmgwO4kM
	 UR7IniCN1Vc2PKj9mj4J6lvalcoPkUSMlrGxHuZqAN7NS2zmb/Zj6SB7zgPNGXxBfvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Z9QdGV0l0uBRjfHPm5164ugiYA99ptT9hP75rdB0rWg=;
	b=iqUajnC2hwHZV8IRLFSNSKoV59Yq8qJgJVGCgm5WIE8m2Bt1F3og2MVXFvlLOVnSDFml
	 EG+uEdfX6vPSynVY2/yiz1NXlROkwQs8IzhPS2YJPW2hUPhCr7ojrmYIuvQpnWysji+2Y
	 8xHBTexqdpGAfsqNt0OCmvkOIcX/JougEVOYgJfqnMG0dmXiphkWu8qdlWu8hUHF1tb8c
	 fJZuVYVlV9e28XdZ7F+KAwivohY3kvJHsZyN55SyHliq+IRuH5ifGNqWJzJlINwBuiSKn
	 idkrqD50MhuEe/TBh7r7+Dcb/q7tm5sKSUt9dvVy+KehoDsunYG3lircMbwFJGik/Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BT8w8Aor;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FC42606A33F
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 18:50:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FC42606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BT8w8Aor
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-387486ad5abso4181011eec.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 10:50:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797447043; x=1798051843; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z9QdGV0l0uBRjfHPm5164ugiYA99ptT9hP75rdB0rWg=;
        b=BT8w8Aorxug8yqtGFI2aawjhlisyzkoylnCU5mnc8AZALcxDHOWsoxboFcguV5cdxj
         Yzy9awAwFDvJy4X4LP3Ugf++QxqWqHAFa2v5Yub5Hz5vuB4837x2I4oeKogTFyJ29VPM
         +O8kv/UPUUAYLya/BKNqnchEDmZ3kQrijKoapJo6LMs8jFUwQMk50+TbC+VtFjZLqJBa
         ts5xQBDf2GdnlghV76r57GLp1PcRNLc9PXkbdY/8wSHCPNsKJ3WM8HgBquZ1oK0Hs1fg
         hN9+KbOLDzm+yTNCWsCCbr6a3mea5eqnHPj+EfS98TuXEtrDYbaGaZtBxxIkWIR0pXxd
         6NXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447043; x=1798051843;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z9QdGV0l0uBRjfHPm5164ugiYA99ptT9hP75rdB0rWg=;
        b=JCApm8ecWM4SCMGUbHNqDG32jesln04/Pf0ZTAYLkRuIRtcbZu3/uXmDyiDuWFhW/m
         3NlqK8KGtUJz99t/B09YsKBYmewzMhO9ONVyRtNB2DinYmZ4/H7dhLAq9xhX8sva0woU
         c0KAEQUjJVexvsegBPA4qKWuhsJ5Yx1un1wXzHXS0tPWQiYQ5UWxLk9grepg/W0B91A+
         X4sia2abacoKLN1qo91dUfowkSG5MU1/9tyV2FFsbE1By2AwyeXVlxlrwr5e5/q78fhD
         qKQ19ikdXbOqp2irEDjkfSSvK7x8Buo2haw97hQtkwtdmTVjZvb1ctMA8uQTAhh5BuyK
         lfQA==
X-Forwarded-Encrypted: i=1; AL+hErHwRXT6Q7nbpwcRCF9P2u8BkC3likUagu238Q+YavP0lQsfpdr3RrIiVr7/uBjXe9+J59IjZVo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCNUXBJKPJQgSpWmdhj3JdTF1phleS645zeTWEnhhbKPxD6rMN
	MqS+xHbkoAuJk3CNYiqWtBQaQsWD+BYzG016oY56nxUhe3aKtFxJ3vTz7FrGC7r2
X-Gm-Gg: AZFdTZfEuDMyPLsUTOzskqwtAFML4hTbQdqgC96Zz/NSIYEG0wKNlZ8yyHug4FjG9Va
	zcwu90tL7CPBbBjkxELr9DXQX4cQE4nRUenwnUtwpX8MGsFD6yz8yZGxwfTpXeoXYXC+K7OsgyT
	4IarSEL2q62cCDozB0zxj+bjGyrktQcpE60VZ2JSfH4pLYNMPdYG6KFU0x3rCem4sqrcxu6gJLG
	8t+kCSn0YSeouGS3Oa7Iyz3qkRywUd2IqtDWS78Te2/kX6hLuSaJB4HDfcLQY/yCTn15x07/D7H
	5BJvFqCHy/9gK2d38wiI5merixVtvG7YZve3ltB7megmjnHCbOpoeHREOOIqzKddIxjH2gv4yU7
	ICQukhnOWFyVcJSqh7YH9LSyWsvepw+BCW18oqKiGp5bOG/ZsIiNxhk9hhzh9RE7QMCcinrlXAY
	uJdgTgZ1neA8KYrHTAt5p0JFJHFbN8H2ICpkrc7MXbFn6EnNz/vAmUOemihRz9m6Qq2xhBnOFwp
	1YbXutoqrslDIoWrMaOF/umIDRx+ZpqqeckUTqvN262ytf3ccPYMYv4TZjZ+V4M4MXvdK/b7B77
	f9v67GvBero8tgwhuuj+CyqHHBEkchmevRjNvpaTU2SMwMkWkOHs4fukax36+XIBJ7dxg5qH6sP
	JprI8c4pctfnq+jjnIN8HhFDEVlJZEY+KbBjHmmk+UY141FFvI8Q=
X-Received: by 2002:a05:7300:8189:b0:385:4c54:3c8c with SMTP id 5a478bee46e88-38a53e6cb71mr5001937eec.1.1797447043236;
        Wed, 16 Dec 2026 10:50:43 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a51211590sm8686567eec.19.2026.12.16.10.50.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:50:43 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v3 4/6] HID: hid-lenovo-go-s: Re-queue setup on a resume without a reset
Date: Wed, 16 Dec 2026 10:50:34 -0800
Message-ID: <20261216185036.4054918-5-derekjohn.clark@gmail.com>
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

The driver cancels gos_cfg_setup in .suspend but has no .resume
callback. gos_cfg_setup is only re-queued from
hid_gos_cfg_reset_resume(), and USB calls .reset_resume only when the
interface was reset while resuming. On a suspend that keeps the bus
powered, which includes s2idle and runtime autosuspend, the work item
stays cancelled.

A device that suspends before cfg_setup() finished then never completes
registration. The gamepad configuration attributes and the RGB LED stay
absent until the next reset or reconnect.

Add a resume callback that re-queues gos_cfg_setup when either
registration flag is still clear. When registration completed, the
callback sends nothing to the MCU. A resume without a reset leaves the
MCU configured, so restoring the OS mode remains a job for
.reset_resume.

hid_gos_cfg_reset_resume() opens with the same decision as
hid_gos_cfg_resume(). A second check after queueing could see a setup
that finished in between and restore the OS mode from a stale value,
so the flag is checked once. The registration check moves to
cfg_registered() because both paths need it.

Fixes: e69b64d3d75eb10177f75d3d4947e032cb46eeb9 ("HID: hid-lenovo-go-s: Add suspend function and gate access under bool.")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-lenovo-go-s.c | 55 ++++++++++++++++++++++++++---------
 1 file changed, 41 insertions(+), 14 deletions(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index fae871031896..da9d89f863df 100644
--- a/drivers/hid/hid-lenovo-go-s.c
+++ b/drivers/hid/hid-lenovo-go-s.c
@@ -1678,30 +1678,42 @@ static void hid_gos_cfg_remove(struct hid_device *hdev)
 	hid_set_drvdata(hdev, NULL);
 }
 
+static bool cfg_registered(struct gos_cfg_drvdata *drvdata)
+{
+	/* Pairs with smp_store_release from gos_cfg_setup */
+	if (!smp_load_acquire(&drvdata->gp_registered))
+		return false;
+	/* Pairs with smp_store_release from gos_cfg_setup */
+	return smp_load_acquire(&drvdata->rgb_registered);
+}
+
+static int hid_gos_cfg_resume(struct hid_device *hdev)
+{
+	struct gos_cfg_drvdata *drvdata = hid_get_drvdata(hdev);
+
+	if (!drvdata)
+		return -ENODEV;
+
+	if (cfg_registered(drvdata))
+		return 0;
+
+	schedule_delayed_work(&drvdata->gos_cfg_setup, msecs_to_jiffies(2));
+	return 0;
+}
+
 static int hid_gos_cfg_reset_resume(struct hid_device *hdev)
 {
 	struct gos_cfg_drvdata *drvdata = hid_get_drvdata(hdev);
-	bool gp_registered, rgb_registered;
 	u8 os_mode;
 	int ret;
 
 	if (!drvdata)
 		return -ENODEV;
 
-	os_mode = drvdata->os_mode;
-/* Pairs with smp_store_release from gos_cfg_setup */
-	gp_registered = smp_load_acquire(&drvdata->gp_registered);
-/* Pairs with smp_store_release from gos_cfg_setup */
-	rgb_registered = smp_load_acquire(&drvdata->rgb_registered);
-	if (!gp_registered || !rgb_registered) {
-		ret = schedule_delayed_work(&drvdata->gos_cfg_setup, msecs_to_jiffies(2));
-		if (!ret) {
-			dev_err(&hdev->dev, "Failed to schedule startup delayed work\n");
-			return -ENODEV;
-		}
+	if (!cfg_registered(drvdata))
+		return hid_gos_cfg_resume(hdev);
 
-		return 0;
-	}
+	os_mode = drvdata->os_mode;
 
 	ret = mcu_property_out(drvdata->hdev, SET_GAMEPAD_CFG,
 			       FEATURE_OS_MODE, &os_mode, 1);
@@ -1796,6 +1808,20 @@ static int hid_gos_reset_resume(struct hid_device *hdev)
 	return 0;
 }
 
+static int hid_gos_resume(struct hid_device *hdev)
+{
+	int ep = get_endpoint_address(hdev);
+
+	switch (ep) {
+	case GO_S_CFG_INTF_IN:
+		return hid_gos_cfg_resume(hdev);
+	default:
+		break;
+	}
+
+	return 0;
+}
+
 static int hid_gos_cfg_suspend(struct hid_device *hdev)
 {
 	struct gos_cfg_drvdata *drvdata = hid_get_drvdata(hdev);
@@ -1840,6 +1866,7 @@ static struct hid_driver hid_lenovo_go_s = {
 	.probe = hid_gos_probe,
 	.remove = hid_gos_remove,
 	.raw_event = hid_gos_raw_event,
+	.resume = pm_ptr(hid_gos_resume),
 	.reset_resume = pm_ptr(hid_gos_reset_resume),
 	.suspend = pm_ptr(hid_gos_suspend),
 };
-- 
2.56.1

