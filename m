Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796950756;
	b=Z6mgtSEBZ6MXT9N70xoiytDwKScp0v5xIUQP4PTJSkTwxivBzx+wOYictaVU479+vU/8
	 Bw2q+XwJZRI+QoXis/4YhzoubA1+DLJRyhiJcqJTNp+rXD7KH5q0+4ut9P9sxJ9kI3w6s
	 /le2oZSkBcbD1vunGCngbu16E7CCMArUdl2q0HLa+xUsekp/izNcymUkz9LukFy/Ix8JJ
	 imOAmZPlAB6NKkxi8WfyaPKuyCRZpyHX1QnFuCycFOqrQLTimHyy7cz+LeFEzWsXMuHt9
	 xWUzILcqJBGhh0/p2X95LEmNHKxJ5w+EUKDcB3NXgxZqmgR1a9x2u4A/nI30qRdjTkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VhUah5ppSWybIXd9Wkq7WlKwjAcI5VtqvjZ0/kj/Lww=;
	b=WHz+r9NvD9LE4mFLMU0QZxwJjzBFA1GV91u0+6Jxwx1IRYw+n32vyZnFMmwoiIZayFtM
	 BemOWPSTsKmJ7ZpASTK7B+J+uwGk6bZg4n6XXyECjeNBfQOFluxj1+7ogpKLH91vCKJzi
	 WhC5JqfE8DpV0qbCPkunxV3UPKCt8RPoLBE1Nk1ze2r/ncCHP5+x5xnGOoub/KrZnkKFR
	 VcHm8FC60DVS4/8xBayfZDxNL460Uv97+vwCE0QYSKwSk8qBHTgS+NjnYovpZBRuSmuWq
	 6PcDxO8wlE81mD6dg3NZXTIg0Td86ALdGg+Ud6Ymy7cGv0mNN16No1I7Fm4JxYoTQAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xtT2Q/mr";
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70BF1606A331
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 00:59:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70BF1606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xtT2Q/mr
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-386ab9ab619so497324eec.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 16:59:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796950755; x=1797555555; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VhUah5ppSWybIXd9Wkq7WlKwjAcI5VtqvjZ0/kj/Lww=;
        b=xtT2Q/mrZaOQXjAEE7uoNQqqGEIn8/2uJb8IvX+DVpIec6blFwXQpit2GIEbyzIxVF
         PR/1NofoJsOHaurp4CyY2mnzdID8UMQnbFjf3DlSInmOvPH42KpAa9NbPBkPN/rU+tog
         J2CFbKoWTlTAtNtx/81mpo3Vhc0euhKpOcf3xlRfl4vMBWQTa4VEt1ONR0X3BFcrDxGS
         JCVKHH+ISS1cwF8POnoqWBba6YSIIFx8N+ATXlUsjFatsi3xlqd5LN9OF/tD12+csFWJ
         Ax/JIy6K+t/WvIX0hAFAKHE4wv9CV/154mq+91I181CGUN8jwVLE2imeT+IvOPOnKEl1
         GoiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796950755; x=1797555555;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VhUah5ppSWybIXd9Wkq7WlKwjAcI5VtqvjZ0/kj/Lww=;
        b=oiCFA2gmdlW8rOaLqNrwVvSZA5dYZucdFJ2Wol29an6U4DkVoZ9zWmW7zq6E9EiwJB
         9s3Uwz8tvK83Te4mpiNZfWZ9i5bTFB9gaESITD3bpRwsvfoEIGi3pBrBzAX8U3ife1cN
         XxjAKvuldoPxQriKYUadP7bUFwn63DfEgAjLp+Y/iJL2d50lY7pcCd5+lcgKna4uKwia
         SvTQnmPfTw2KkPbVPwCDla7hmxZC2Yre/Ra6B0hIgXWtSmTeWQhV57ppiaZ+5abo4D2q
         ZG0vwnuto52p/PstRfKzhK1hb42s4X2UZiIsYing7CNtA/jn8zT7oUVBMxUT6A0sk+2M
         5KPQ==
X-Forwarded-Encrypted: i=1; AL+hErHvNnfrvs0/wPs1D6JilkLQ1tEHjCItlqyVdr4gHT1gudXEXmO6O7Bpk3OBVM+0HK3TH/mJJWw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZBkLIK1UwUQJ9MpTiBZV6uI+E4uFMT4wJIKLV8Llw1akn8mre
	WWi0ySfCSSSyojCuYCzxcWPQa/2OrVMy/f2sCw/bUwkAgc78WauSHIKu
X-Gm-Gg: AZFdTZfyF1sXg8ZJ3ElB4DeS3kYMfQdEkkfivowuFn9oaT5cMtMV+dJKC9r0DFVmiLl
	L1uBIHoIInG59GzmbnFWyJzAACq4ceSV6j9wdUu7irTWeNRN+b1ZiHEEOKT47Yf8nXST7qeGHUN
	kmto9+ypTek5hTJM9tqos8hhFn0jWTkbCK5nDJ15t/2V//7o8bSCAnt1VZbdc3gN7dVwcLRcV5F
	89CmMqT85kx/fLuOftaQm9qsf8LRZr5h2yrFlqSOwl+67YJ5ueJHyNwYWlyVVExFThiPcRGbrOM
	FCYhaoYQFLbsQUH0R9WTTXY2DulJu703IS3Lc2iDXrzjuo/khFSL7cRickTzjZpaLo+pJPlNK2v
	rHZRet/vdo7nIBUymkoZzLJORo8mghvEj5W4WKGgWY3074xJ13IJla5IfyQaUUtQk23Y31SkEzv
	oKmcbsDwZ+aERnBIbnO/BsrLcyipCkntY0G7HOxtekBd+ZF6L2rT0GnrFH4xFQ0+SB9ZAXVhFh5
	hXROBm5jiHWKpsh15GN2qndwRtf5Rm0HFF43T9RKrEkV04CwTBukOswrk17QtXyL4AOf4axr9iH
	4wmKaV44cYledsF1rkGulTRI8cigocZlgWztsz9xiB++AKgnDULi7/NaYgsu3q5xq8JuOjhlwn0
	XmlD53shgI8c3ijoGYJ3DSGHQeBpZhA==
X-Received: by 2002:a05:7301:578b:b0:385:cbc5:7eeb with SMTP id 5a478bee46e88-389e35d8ef2mr833889eec.15.1796950754399;
        Thu, 10 Dec 2026 16:59:14 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c3c203sm99542c88.13.2026.12.10.16.59.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 16:59:14 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: "Pierre-Loup A . Griffais" <pgriffais@valvesoftware.com>,
	"Derek J . Clark" <derekjohn.clark@gmail.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	stable@vger.kernel.org
Subject: [PATCH 4/6] HID: hid-lenovo-go-s: Re-queue setup on a resume without a reset
Date: Thu, 10 Dec 2026 16:59:06 -0800
Message-ID: <20261211005908.1162868-5-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211005908.1162868-1-derekjohn.clark@gmail.com>
References: <20261211005908.1162868-1-derekjohn.clark@gmail.com>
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
hid_gos_cfg_resume(), so it calls it and then restores the OS mode. The
registration check moves to cfg_registered() because both paths need
it.

Fixes: e69b64d3d75eb10177f75d3d4947e032cb46eeb9 ("HID: hid-lenovo-go-s: Add suspend function and gate access under bool.")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-lenovo-go-s.c | 65 ++++++++++++++++++++++++++---------
 1 file changed, 49 insertions(+), 16 deletions(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index 890b37b783b2..80b5db72fce6 100644
--- a/drivers/hid/hid-lenovo-go-s.c
+++ b/drivers/hid/hid-lenovo-go-s.c
@@ -1675,31 +1675,49 @@ static void hid_gos_cfg_remove(struct hid_device *hdev)
 	hid_set_drvdata(hdev, NULL);
 }
 
-static int hid_gos_cfg_reset_resume(struct hid_device *hdev)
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
 {
 	struct gos_cfg_drvdata *drvdata = hid_get_drvdata(hdev);
-	bool gp_registered, rgb_registered;
-	u8 os_mode;
-	int ret;
 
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
-
+	if (cfg_registered(drvdata))
 		return 0;
+
+	if (!schedule_delayed_work(&drvdata->gos_cfg_setup, msecs_to_jiffies(2))) {
+		dev_err(&hdev->dev, "Failed to schedule startup delayed work\n");
+		return -ENODEV;
 	}
 
+	return 0;
+}
+
+static int hid_gos_cfg_reset_resume(struct hid_device *hdev)
+{
+	struct gos_cfg_drvdata *drvdata = hid_get_drvdata(hdev);
+	u8 os_mode;
+	int ret;
+
+	ret = hid_gos_cfg_resume(hdev);
+	if (ret)
+		return ret;
+
+	/* The setup work was re-queued, so the MCU is not configured yet. */
+	if (!cfg_registered(drvdata))
+		return 0;
+
+	os_mode = drvdata->os_mode;
+
 	ret = mcu_property_out(drvdata->hdev, SET_GAMEPAD_CFG,
 			       FEATURE_OS_MODE, &os_mode, 1);
 	if (ret < 0)
@@ -1791,6 +1809,20 @@ static int hid_gos_reset_resume(struct hid_device *hdev)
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
@@ -1835,6 +1867,7 @@ static struct hid_driver hid_lenovo_go_s = {
 	.probe = hid_gos_probe,
 	.remove = hid_gos_remove,
 	.raw_event = hid_gos_raw_event,
+	.resume = pm_ptr(hid_gos_resume),
 	.reset_resume = pm_ptr(hid_gos_reset_resume),
 	.suspend = pm_ptr(hid_gos_suspend),
 };
-- 
2.56.1

