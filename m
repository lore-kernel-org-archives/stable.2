Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343534;
	b=ziP5cWSeYSKBy4paitQxa2HKWwWyoV+zsX3bCArVkw9Nbv+FDAfDzeCTcHAwqXkxSUh+
	 EeMoA6RDrrVXmaYYB7s5FPAMxUrGl9bg167kYCZ0HEzrt5pV2uMEfFn0IZvTYZDw0hWlu
	 s4lsqfKxF4CuQtilNw3wT1ZjR+2MPOeRpCWdDhMXLiqj9LA/aUj2vEnq++lDmD6cCbpIE
	 fOIj9Oas+8/4Ber01DI5rwrN2z/FZk+ngKk8f0eW+rnqFt4qM0rbqvQ86biLeP2WH9Yon
	 IQvMFvT2Ai7qjl0A9bqLGTkghJOyyOu7FVIxVF+MT9xg20jcWNaWFT/g7dQHdAX9CjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Z8cmOowuXk2+Nt85HwfEEASL2qPEct2l/2723etEObQ=;
	b=EmiOIU3zLW1fX02zXJPc9FwXLXnwBlKZT2lHJddWaK4FfBW6B0rtHyVesENVCiPjE8EK
	 SQeB+xCH5gplq/K0Jh+hTZ0dVMzCAgwPk3tEsLMwxi7S9ZNtX/fVpZEQa6lFLTICwND1Y
	 o7J8yR6A3M4YIKl7i+tNAK48rFRdpN1L+cj82Qs5XoN9VBNQgc+YfWD0t/65HqgJKB9vd
	 8dCLEPM5L4Y9quVkyOwv9JhvhE3vgVWLliQD9ndjAZN5mD41k8dwTIZWne2/m8MfWjfBj
	 GSWEReDS0HiY/UfQ5St966dUj8fWVR9PupXQ67yY4ydPnwHowI5CYlgP6MkEu3XF+gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="JGp35bE/";
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B056C606A696
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 00:18:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B056C606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JGp35bE/
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-33fb4680717so690649eec.1
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 16:18:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796343533; x=1796948333; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z8cmOowuXk2+Nt85HwfEEASL2qPEct2l/2723etEObQ=;
        b=JGp35bE/eXy3CWYsk71JViMyzwByOOYAczZT6KHdlsUOuvEMY1nmq8zuSc07Z7Q9kl
         traxJoV29ruHCVRdqo/XZ+TUzvpt/7i7LBWBRQeAXmaK1ritBVgpqZCnSMJtGscT425Z
         YB2oUmIXieETieTdAoBNRvi//dKSkhQ8JSgik33EuYyf0jS9wa/c4RwgnqAkk7BVzzp/
         4DuSlZgss9LTjTj84KuXtZltv4FIstX1o3n26BEkSIxiGIzvwPio4sAn6l2erQfF7Lin
         f5PukR/exDLbXVVhVzRFXDCPbvekJ9CPCjB3IMJdEOVjS+D9hHWbZuIXahjZLeU5Hn3C
         Aqrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796343533; x=1796948333;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z8cmOowuXk2+Nt85HwfEEASL2qPEct2l/2723etEObQ=;
        b=TkGpLmzihYhz7nrAbWNcHtcaNbpXmCutMXhaSJbjSuMfSTZF/vaQ9hml0Szs5TQ5dh
         LWJUhZWzgVcazpYby2NlAqb6RZJ+eCRqhBdaUU0G0BR1yxghozyJ2qwofu+S4+1S+X1i
         gNvo1MXGRz4rfUFoQzABiT9mmAPJBIe7vESI3snsyw0J+AitMPnbAIuVd4XzcSYYMuH/
         X5vBP4oc72yWNjPltRmPOL38w7AOavDfoRRti1U9Hub3ehaH7HEA2/c+f8sYCGLWO8NK
         0KmxtrFa6QFKWEdz/CQFDh0isxrQQcegwJKFRCXuSduW/jlh+uYUCZOAEXUJsgtlfqot
         wAew==
X-Forwarded-Encrypted: i=1; AL+hErEdcfqcDgsXmK7MOEDHSFagasXJBH8sMNBV4NtoVW++vou15XRTSeNmyB08uzBJQV0682K33uY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+lu6eRT1pw9g5Uk1X4KlwtS5BLm8XV78GAQqX9cZXqQwVNEpun
	/YRde7F3wkokPLhl65vMmjIYFKKlqvoYA52kHx6Gyeu4Y8tKo0/DqOaC
X-Gm-Gg: AZFdTZfshX3ji91RAOpySUH+F0DpDh4RoXbFKs9d//J/pMPvoAkjJz4nNMxckf/h9HZ
	gs/XMjgNTHfXS11p6S2ky6siGERtuerMxo5S/Wz1Cmk5AAp3TYkmEaq47kOxh9Cp01KX2bH65VP
	825e1o08bk5UQ2dQ9BSeDbocJkEtFMJCh+t1F0iITSNlmOVZtIbcogPUoCR3GbZ1GHjmWtpH+b1
	WAaYkK5VmtYC7tI7nKGVMudujUPsU9x1VGjzvt1uy3evCcEOSTMia8whmFtFkbR9hH9BNpEHVAS
	ROVCrnqi0vwEIYg0vxAFY2GepwzAMI9A2qPZvup8+L86d24Mt8tTSKe4CECH+IxYu/g/XV7VUfv
	bNh2xhaBDOKWlAB1bw5PDxJI1renF7j53tRvKqeph4GojEuz0c2A+/w9eVXCxtdnLd+DNBblXEX
	iRG6JqaOQ3PJj67SjXbdygCDkEfcJY+uDGJpyDWUlSA/DmCtxGgXzfVwH1DmJkmaDhndjDA53sR
	WqorHG4N5tT3t5kxlHGMILLZi/V5tnI+r0/QzZTYN5rOZgd5vVenU5f6jsWYMHuOe2dXNqC65m0
	gRXHqZfRxrAlXqlypVDuBpZGD7hv8kuv19TZ0fHQVOTxWwuZ5V6awSshaNlavRdE+wmLNLSzldr
	AXd+qxKg1JjpcB6hKuIZi4qfl7Y4tGQ==
X-Received: by 2002:a05:693c:26c9:b0:386:c990:c5a with SMTP id 5a478bee46e88-387521b159emr401391eec.40.1796343532440;
        Thu, 03 Dec 2026 16:18:52 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm1130836eec.12.2026.12.03.16.18.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 16:18:52 -0800 (PST)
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
Subject: [PATCH 4/8] HID: hid-msi: Re-init on reset during resume
Date: Thu,  3 Dec 2026 16:18:42 -0800
Message-ID: <20261204001846.3801336-5-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261204001846.3801336-1-derekjohn.clark@gmail.com>
References: <20261204001846.3801336-1-derekjohn.clark@gmail.com>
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

A resume that resets the device goes to .reset_resume, which hid-msi
does not currently implement. The driver keeps its pre-suspend view of
the MCU, so gamepad_mode reports a mode the MCU is not in and the next
write pushes the stale mkeys_function back to it.

Register msi_reset_resume and mark that resume as a resync so cfg_setup
re-reads the gamepad mode and the RGB profile. The flag clears only once
both reads complete, so a re-read cut short by another suspend is
retried.

The RGB re-read also makes claw_profile_event() a runtime writer of
rgb_speed and led_cdev.brightness. Before it, that handler reached those
fields only during probe.

Fixes: a9517958e828 ("HID: hid-msi: Add MSI Claw configuration driver")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-msi.c | 44 +++++++++++++++++++++++++++++++++++--------
 1 file changed, 36 insertions(+), 8 deletions(-)

diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index c7b7399ef930..606ff7d65276 100644
--- a/drivers/hid/hid-msi.c
+++ b/drivers/hid/hid-msi.c
@@ -345,6 +345,7 @@ struct claw_drvdata {
 	u8 waiting_cmd;
 	int cmd_status;
 	u16 bcd_device;
+	bool resync; /* Re-read MCU state, set on resume after a device reset */
 	u8 ep;
 
 	/* Gamepad Variables */
@@ -1753,6 +1754,10 @@ static void cfg_setup_fn(struct work_struct *work)
 
 	/* Add sysfs attributes after we get the device state */
 try_gamepad:
+	if (gamepad_ready && (rgb_ready || !drvdata->rgb_addr))
+		/* Pairs with smp_load_acquire from cfg_resume_fn in system_percpu_wq context */
+		smp_store_release(&drvdata->resync, false);
+
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock)
 		/* Pairs with smp_store_release from below */
 		gp_registered = smp_load_acquire(&drvdata->gp_registered);
@@ -1811,12 +1816,19 @@ static void cfg_resume_fn(struct work_struct *work)
 {
 	struct delayed_work *dwork = container_of(work, struct delayed_work, work);
 	struct claw_drvdata *drvdata = container_of(dwork, struct claw_drvdata, cfg_resume);
+	bool gp_registered, rgb_registered, resync;
+
+	/* Pairs with smp_store_release from claw_resume in process context */
+	resync = smp_load_acquire(&drvdata->resync);
+
+	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
+		gp_registered = smp_load_acquire(&drvdata->gp_registered);
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
+		rgb_registered = smp_load_acquire(&drvdata->rgb_registered);
+	}
 
-	guard(spinlock_irqsave)(&drvdata->registration_lock);
-	    /* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
-	if (!smp_load_acquire(&drvdata->gp_registered) ||
-	    /* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
-	    !smp_load_acquire(&drvdata->rgb_registered))
+	if (resync || !gp_registered || !rgb_registered)
 		schedule_delayed_work(&drvdata->cfg_setup, msecs_to_jiffies(500));
 }
 
@@ -2003,19 +2015,24 @@ static void msi_remove(struct hid_device *hdev)
 	hid_hw_stop(hdev);
 }
 
-static int claw_resume(struct hid_device *hdev)
+static int claw_resume(struct hid_device *hdev, bool resync)
 {
 	struct claw_drvdata *drvdata = hid_get_drvdata(hdev);
 
 	if (!drvdata)
 		return -ENODEV;
 
+	if (resync) {
+		/* Pairs with smp_load_acquire from cfg_resume_fn in system_percpu_wq context */
+		smp_store_release(&drvdata->resync, true);
+	}
+
 	/* MCU can take up to 500ms to be ready after resume */
 	schedule_delayed_work(&drvdata->cfg_resume, msecs_to_jiffies(500));
 	return 0;
 }
 
-static int msi_resume(struct hid_device *hdev)
+static int msi_resume_common(struct hid_device *hdev, bool resync)
 {
 	int ret;
 	u8 ep;
@@ -2027,11 +2044,21 @@ static int msi_resume(struct hid_device *hdev)
 
 	ep = ret;
 	if (ep == CLAW_XINPUT_CFG_INTF_IN || ep == CLAW_DINPUT_CFG_INTF_IN)
-		return claw_resume(hdev);
+		return claw_resume(hdev, resync);
 
 	return 0;
 }
 
+static int msi_resume(struct hid_device *hdev)
+{
+	return msi_resume_common(hdev, false);
+}
+
+static int msi_reset_resume(struct hid_device *hdev)
+{
+	return msi_resume_common(hdev, true);
+}
+
 static int claw_suspend(struct hid_device *hdev)
 {
 	struct claw_drvdata *drvdata = hid_get_drvdata(hdev);
@@ -2079,6 +2106,7 @@ static struct hid_driver msi_driver = {
 	.probe		= msi_probe,
 	.remove		= msi_remove,
 	.resume		= pm_ptr(msi_resume),
+	.reset_resume	= pm_ptr(msi_reset_resume),
 	.suspend	= pm_ptr(msi_suspend),
 };
 module_hid_driver(msi_driver);
-- 
2.56.0

