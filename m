Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377804;
	b=5DjCpZZ4azu/h5FCfSnf+sVVUP/aPcq8s+/310eCJARqIG5YOIaVDXG7SVK5gcoiPjmW
	 Meb3HrTPChw72AIYn74g3QQdwB/BUmHQ1RlqTK64E7ZA4gD6ZCo6vI4VYVCTKrBCFsS25
	 Ju4RWE0C3vGABZgekgMWzKrUDO6ALx5jaj8vrULROX7t9dsLuX2C70RTq6ICnF155WxE2
	 LrqHI8sLpM6YZ05DqbcZALlDNsH/y3LymDD4veBK3VVo0Yd7cBxbq1HUOU+iYq+4zaFV7
	 wofsHEE+SKpe3bDIIxwN0JYNCWvX6KEFt83CaxnkqKyaM6vbNpaHSKYtb+ieCnN43BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9Zf01xJyzQ54JKNt5farPT0r8cPdf7/ypHHmVGareC4=;
	b=GdBTV16DeKDMIu/g+SCEW6prtOh0xhXxnyWW4EGmLboLaZminLos69RZ4KVB2xgFWBaD
	 EqwgaiFBNSki5JrQ8mb3zTS6e8EwlWtxqwlNX8eff9mq/gBcinyOSb1p0yLAONfB+mk2v
	 ZZAiXYwZJ4RwUqS4swHvDwgXTUtNawHdzmZZiR4EWyhSbdqvvH1Pa3gGLvJe/1FWHBItq
	 jW9rmpeQYmWPelRO82ApcPznDWwp+b/AaV4VbR9d8M0A+cVwuGevGddPEfmYKQsQewvyi
	 6YdwmTp3K7lnn9V+CiBlhHdCkzeHybiOnN5kkYPRe+7YvP8eYKoh8pHLfQTcrsM/2iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n2EF0Lnd;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93653606A32E
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 23:36:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93653606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n2EF0Lnd
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b589050416so1737395c88.0
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:36:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797377802; x=1797982602; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Zf01xJyzQ54JKNt5farPT0r8cPdf7/ypHHmVGareC4=;
        b=n2EF0LndL+3XZsY8kPPrIRjxsCyI+J3HwySP/SiZgeJdv7tPAnveNvRnSxnjQVk4Ii
         367WKLqGxgyoulurRCUQI55EfqL1LCJQJ2J7Ll42BYmJ++fOtpyogSp57b9sOhGOpbcN
         LycYqvykwEc154STljRKtVUX0diH4+vJxzECdq0jul1rMR6ZGyiE0oqwtbYYuZdHoI9p
         mTNA4lSvfjuyJCn0jgKq+ubdq2SUMs96k2IxILeZdENBB496n9B5vYTDgLc1mJJ98wAL
         n8c2CHTQu3qDx8/x+Z09I7OMJKCnVB/HAEP553MUSMEPAem/pFRntItsalvhM2a1+bX9
         PFNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377802; x=1797982602;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9Zf01xJyzQ54JKNt5farPT0r8cPdf7/ypHHmVGareC4=;
        b=oh8jtclJzXNunMjzfPkoKwsGTBaUmjwP6UzO4ZnxUXWAnaXYD/MBAzzKmy3GxaYPAF
         +AXe0bTxsUebm5NwiicQxz/X9z+IUdRuMpAz89G3V+ig/adDCQ5WtOloE1005U/H2rAX
         b6E33JO2y+WdQN0CsyOXCsfDzvzJNKE2SbiYj0VARCvZ+72jzMXiGdCM3d+bnYrtBmub
         Mx2etkKQAb+GMg0pE02lXRvFocCIOTo5anA/DQyujdD/bmzUBXQbfV8/V3fYsbjwnzWm
         KAD9/G022NJsM8bO2hkNgg9bdpZcqpAgOz9+JayUt0EDo42ahyfFEyxQ48ZAS3z4tPkr
         sGMw==
X-Forwarded-Encrypted: i=1; AL+hErFyBDoF/2ZjH2yJZYhQSk/sV9Yl7vQGCFDrRh0nWewf37H0KbDqgDxm615JWqr2+Y9Uhh/Fh0I=@vger.kernel.org
X-Gm-Message-State: AB4q+uE646OFAXY8gd4qn8+VcRBFLS/TzFFZf2rcU8An+qwfGEznafgU
	hpODRCOOlxRQlrsLIoBKtuNA7fjvyfYJ4L6O8KMSc9iIOIv7Jo7BGWZq
X-Gm-Gg: AZFdTZc0jFXbrrLQPY9gnoQ3MrtiTg1YBvK1jrTeipo59a3djvTv5e5Gc44HosGO2a/
	aN7Pxw4jqx+cO1RmRW+wlfjMocHQkQ1YRrznf1yhitIOtWMHNTt8iqJJwhkICUzIOokMylULxoe
	nK0W5rlRRbHKOStLMq6nT7x58JPv3v/0zwGSmVOIUmICGJF9NmpgaYwh0Vn2nEKla/SiZB6ad+J
	FGxL7CZ0OsSe0Bctn/Y+PiwFVG3bTWLxPcr0GdV3lDivIebzDjlDHx16SRx9ElcQyRZHiJC9+BZ
	1I2fBimFwzq7WQQbGOyDJfkO7oFIaPg2tHfVklNxPstDNB5cRcjh6eRRyaBoL9tQb2hYhf6KUk+
	3IkQBXpHyg9Bv4Cq8ubTfsCJCLApzcNp5+CtZ5XfYxW3Ryle21Ag0zd3YsBIwZDjrjPwSchLJ2f
	J5lvPI9QYr60YhBII3K//zCFKUB3AFrCnOfkELAyPHyP8I0cop9b/+fSMjm9jqSQB2/Qgvz287N
	XdwzWK8tb54Gxt/rI3KZPD/k7w0hMpZtiOvXqk1o7dXjGa97txBroJCY6sKTeS1uUFy+5DQBwwg
	/Lf1BDUAZ8BV8g2pQMuKQDXbLzSHD/8qkRuue9KI6pb+iCk3Eu1qqbUDGwfhC0oE9FVyrziV8Kl
	G//jW0DN6gt+HL2WUwPS4qqEKBqO5iog+mYBlqUzexeQrFFgTRdw=
X-Received: by 2002:a05:701a:6951:10b0:1b7:8093:dd17 with SMTP id a92af1059eb24-1b8e7632a94mr343046c88.1.1797377801983;
        Tue, 15 Dec 2026 15:36:41 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841c23f6sm7088865c88.11.2026.12.15.15.36.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:36:41 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v2 4/6] HID: hid-lenovo-go-s: Re-queue setup on a resume without a reset
Date: Tue, 15 Dec 2026 15:36:32 -0800
Message-ID: <20261215233634.1433248-5-derekjohn.clark@gmail.com>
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
 drivers/hid/hid-lenovo-go-s.c | 56 ++++++++++++++++++++++++++---------
 1 file changed, 42 insertions(+), 14 deletions(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index 53974522783c..3692d6d5d23b 100644
--- a/drivers/hid/hid-lenovo-go-s.c
+++ b/drivers/hid/hid-lenovo-go-s.c
@@ -1678,30 +1678,43 @@ static void hid_gos_cfg_remove(struct hid_device *hdev)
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
+	/* An unconfigured device gets a setup re-queue and nothing else. */
+	if (!cfg_registered(drvdata))
+		return hid_gos_cfg_resume(hdev);
 
-		return 0;
-	}
+	os_mode = drvdata->os_mode;
 
 	ret = mcu_property_out(drvdata->hdev, SET_GAMEPAD_CFG,
 			       FEATURE_OS_MODE, &os_mode, 1);
@@ -1796,6 +1809,20 @@ static int hid_gos_reset_resume(struct hid_device *hdev)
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
@@ -1840,6 +1867,7 @@ static struct hid_driver hid_lenovo_go_s = {
 	.probe = hid_gos_probe,
 	.remove = hid_gos_remove,
 	.raw_event = hid_gos_raw_event,
+	.resume = pm_ptr(hid_gos_resume),
 	.reset_resume = pm_ptr(hid_gos_reset_resume),
 	.suspend = pm_ptr(hid_gos_suspend),
 };
-- 
2.56.1

