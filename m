Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798792840;
	b=CFAv+1ab9Kcb87QmgKD9OoAWlbSK7iNhWKSyDW9mNnbS4citWfmDtyA/vbUCExA5VSdr
	 M5DCFw5Ekx3z6CJYIvalxU9iiaMaXIv1r/F7pP7zyQRXiB4X6gWR4xmOaYxDdzNwir2B4
	 yMVbmi9esNcrOP96Sz5Yp/hAx3pg8YqJ+PpNsOJShwCV3a2M1+qqD/eapt5L8U+f5EF3B
	 5CF2U16RPtJWT0hc4C1QpsRFUJWIr4skg6rH0Ibb4+vlToiFr6TlhBd61/XJLKFMvOsgX
	 dy8gw0ULBUmweg9q25DoMesjb1TpY27XM3ZSJYW+WZZi78vYPOn7YZQvNCd+QVNlH/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798792840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Xy6guzW9jyp7PP97GWBVn/LwpD2EIpwYlnIxoVX+KXo=;
	b=nwxZrUoBsXdCS8IVuGF2cR8eqAWKYaa6kAw/+0D4LmbVVR2A9ROWQFJckq3xT2eaYFBL
	 bHcuFKvcNiN/bqJffK1K517Fq6iCun+YZxGgKEjzQcRLgtqRVSkfbZHIN+byucZBCAVtR
	 f71EwkZ3M1xvVNyUWndqZRidQHlDi0/Nc931xWpURsG1RKKSLqYie52uO4vSOKr6HLNws
	 GDRhAMjUuH1I9toH7uJCgKa+92Wu+MjyaBGUiObOHIiqtmmuRQDjpcJFOpYJwWs6cFVtL
	 aQ65PVslqE3qDNd3YiYkKFhQuwxrM56HFPA8G4QscFQ7BhsHEd/TM2SFm5DmEIOXMAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CGV141K3;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1078606A689
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 08:40:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1078606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CGV141K3
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38acbc73b74so8300393eec.0
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 00:40:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798792839; x=1799397639; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xy6guzW9jyp7PP97GWBVn/LwpD2EIpwYlnIxoVX+KXo=;
        b=CGV141K3mnAY1leNzONX5xh8SBxp8S2SVFwEOTb1lwmZ3C9qasVjQ4QstF/63ENufb
         YqMUIcEl4HI2uJLGV6K4KCIhx4Iqg/7MCPMCZU1DNPwYOzhX0QOUkwUdEWCueY2c/XiV
         02vsFP3jBV8vABQt1FwDOZEIUaYYxR0MAzUfgHJ4ut4+a++jv7WSiaJTOapTrKsCj1lo
         4GX9f+Qo8V0ZUnkn/SE1gkHWmGQbymUUfCbIXWvn3XLUXR0EHERTZtEHL9BVrkJS2pLE
         L3qhJ4uorbWxSdzFZmd/RbNmRze8waO60SkaW8Kvz5OaSe5nHC3blT3zQDZDQ4u0qlgR
         2Vfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798792839; x=1799397639;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xy6guzW9jyp7PP97GWBVn/LwpD2EIpwYlnIxoVX+KXo=;
        b=Rovvm78QOa2qaSta9jmc81uYcJSZe2vp3DG03CevrUNy5C/DEDJVzKLywnnKvhKJiI
         akNWEEkj9mNbQiG4D8xihxif16fSJz+mknNsiS6ZyxOPRx3D/FNEmSFprtdJwczceZIJ
         Lo9nUqb7Q1oVCU6lQ39hRZGf7iqx+YdC/c9Jip8LL5/T8WKsFdKs7gTmXYHEUiE8JTpI
         BaUMoAfe+s9338im1Zpou6NSojlywpfWO0fVZWbFm4K+8wb+NAEX3+qwrLds/lhA8mt8
         nVfpXuW8S93za8cll2iIDKc1SwfiWV71UVq8zKNpcwKsIqA82U5I72w55cbhW+WJWMw6
         bnxw==
X-Forwarded-Encrypted: i=1; AL+hErEiiWmjgrA0fCIHnl1Z+gQfQZzKsQmDl2oG/cDf76HsNFgDkQcS+IOM3BF07p73tgxagrWihkQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtESbkk9qo9gc+pDkgehvJVYtUQJdNEzFOymdXv1gqZ5zB/r7Q
	zLopEKilhu628UZfJaymF077q5DbXxnIPztrdUjbZZsG/vTWNCyg1g8Z
X-Gm-Gg: AZFdTZe6yFjw/Mc9X2Y2stff/dHmT7rHjHlnwlLTGFi7BeOLry2rUpb/U8hkePodhJl
	B27icGkes1rJGauwPtSJtxMArCKE8V/3939fvOt+CcINpQWpQ/+IS+cvz/VwFfYADa/SbI3Je67
	cdqpsQNQ/FL+rj6txKGtZaeRySuelMpqYkE2tpU10XWVgZXyY9FKFuiAvo5wSy8//vx43vG9eP0
	Sjy4QyqakryDNNAVZwbhD9fJl7YfI2qDYHbjfni+o1oClJETrGaXw6bEw72MtdWfU8YpqT+p+K2
	GiRfBTi+4WOd3S/NnXUjmP/ePfQGetLMIO0PX6KkVYnidWUtkEHJ8YZUykiQU2FptLvjHsa4MsF
	o174Cp8gGXmNzr0GJUZ8KH7l81jHopXCkdoHZprbePlSYO9qtLDj0CGnaJ1eEhLuB1jD/nmtU52
	awEhGM0tQ63sQa1iWVJtg8gOkb9vgnOyQmpeSoyga20S8O5OQvFUNPVvadhS+ntOmAUqpAHnGBc
	q/G33reuI6Sh+700neMzFPasIwuuhn4yXQyaDt+P3GXfeQBNx/L7x17E6xQPOIkQDFTu+5TqCE4
	yGSl1GQfyNM+G+XidMaVHqz/X/m/E7tbQKA2pIrk1epHsPOYcn36ljEIphnnfV1HMZECPKEK1fU
	s5Zj89C/YGmhlmPkId616PEcP5Ao/iLzuSJzi2jbf8jG1CnHbmLBSdg==
X-Received: by 2002:a05:7301:607:b0:36d:be15:2dd6 with SMTP id 5a478bee46e88-38b27a6d4e2mr51559643eec.11.1798792838965;
        Fri, 01 Jan 2027 00:40:38 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm93538038eec.11.2027.01.01.00.40.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:40:38 -0800 (PST)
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
Subject: [PATCH v4 4/8] HID: hid-lenovo-go-s: Re-queue setup on a resume without a reset
Date: Fri,  1 Jan 2027 00:40:28 -0800
Message-ID: <20270101084032.2345285-5-derekjohn.clark@gmail.com>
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

Fixes: e69b64d3d75e ("HID: hid-lenovo-go-s: Add suspend function and gate access under bool.")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-lenovo-go-s.c | 55 ++++++++++++++++++++++++++---------
 1 file changed, 41 insertions(+), 14 deletions(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index fae871031896c..da9d89f863dfc 100644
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

