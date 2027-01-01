Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798792842;
	b=5Y4DHDLOPz3yFdPJw2W5+bVSOtjYdtrS0c1ym6ZNalafudzRYTmTSgCSrtfHp9diGZtx
	 bHSiMlV/uU1uu01a/I9EwZdqD6A0h0SBvGX9hvzOADMyi/U6Kbjw6ZdqsedJ6zVIu0IF3
	 m9Vnh94T69eYf6tSiqZ4UMdeLs5FuI0JBbgNI1YZ5uGyDg4oqsfy1uKX/+FcUif4xYcYX
	 h99Uv75HswMCaDlGolfMUGrxeI2wi9FpZIBsH+7vU5VAxZddKxGSGqCKGfoOKkYcV3PXt
	 ZIOAzjwylUrA5Mus5hMUKPZJOLyg+6OYgWiLJxFNDenpg5v1JD/O1ROEatepIh+eU7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798792842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Zkl9sp4W+cmT9TkJT9BR+hkCaE7NBmWvfldPQCqav4U=;
	b=k6xmbbFZP3C/JgmAm38tH0hWzS6pVTBian29K30HpT/XUMUkLciGKpBvMD5sU4xXfso5
	 GCUoAkS6ZXd8Xxooz9nwIoQAEC1p0iaw9QoJ+2hIx2ksV2TI1TOcJPwtI84puxvFKhxYk
	 bu+ZsxxTlFhPmdqUXKSUNW//x+oOvZWpuFb0ybvskNLm6NxuzjYLVzMipVcRnvDYqgqJJ
	 a7dcCjZysg2gtfLyGemf9q1PhBPqnUHCE4ulmUCtiVRZ7Bm3xP9ylHg6fdQs3tekD/HZz
	 MiB5AdXiagRA1evPYnFaYbhknrYvH584hSyucZc9zsMr2zNfmzLniatScCCehn79W7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hzp+n067;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8CD3606A68A
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 08:40:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8CD3606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hzp+n067
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1e1a25c75d3so2091418c88.1
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 00:40:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798792841; x=1799397641; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zkl9sp4W+cmT9TkJT9BR+hkCaE7NBmWvfldPQCqav4U=;
        b=hzp+n067nNYc8MxW2G2OxJGHiMg+T8vAakvCeNtGHOq7xc33U3lDdVCHguHiT4rKuM
         c6MQjo327+pDGy90pt2nO5Qp9ezoh2twH5Qdof2mzu+ufMcPPHraHHWVDy4D7Bk6axem
         GWTQ+90jlE/vF1XzeRJar2GZDOO56hfNOy6cmEMeILjj7q2g/R/9DwKM9dxXPP4DHNuS
         Q965Jda9rXjQddWuV+7mNlvt/DBafq/u2H5ksN+BtyGOLjkFrv0ZkFiyOZueDPfEsLqX
         yVaJmTnxkbdBhyqkEdePTM81UJLOkaTYY866IXV86YJ2mL+uoRVQwGGUTvh/ELqZKSyh
         bmIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798792841; x=1799397641;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zkl9sp4W+cmT9TkJT9BR+hkCaE7NBmWvfldPQCqav4U=;
        b=u2aW8XOMUdG25Pqv61aNc7UZeEHUzCptp5M/xSCr+xZzsWTz377BeYdCh3VVBCqy+D
         D/B7NMOMwCPjx4+s6SpuI2Om2fr+JKrKsM/W5R6hTTtrGdPa+Ft7OtLN1VaTh+se1XvO
         VNzOk/qbYwM6p/VznL/eahMDT5ubO2STnaglm4ZRfGcc2qee46Hj78/gwulO5q84aWiN
         nou2k4lVELNq8o0TEpflM9aRiBRiqAKGNp2+zqKEPRPWJ69oldJGraezX0HF6deT0tp6
         zCc+SZSbvFGf4cGqk5FwKCfILHJzWW+IS6nkO7oWAVRYOQjV0tG0p49lwMiPAU2fmNCC
         SYLw==
X-Forwarded-Encrypted: i=1; AL+hErHR6cQ4aMWsoFbL6Au0h/FD+U+4a+qCrqnHiuUWKI1O1gNKqxvLB68uTcUpO3FT3W/PfxU6XHY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPMI4FDyIgb2taYIh83kl2T25nOryjHMHQ+knV6TlM4R5FJwDm
	Yl+4zynzGc6jntmqjL81y467fbi1pbwS513tp6DwmfLfXAyChiTb2juw
X-Gm-Gg: AZFdTZd+rWboFAxf0xl528jrFrDb1tV4hTwx3aghb+8VomsmbRuiGdNewpKXwARtldN
	CH9OrMcU+ddAZtYTKp5iUFv1yP3TnFLI46nHRhua67kNaBTbEZZrTZfjU/ka1+n6GR6NLIcN9at
	PpRoIkHncRnnM7EaLKEgJDg0HIcUA5uQ15dEqswCHHROq9z1QEjxQpv0ZoWEefuk+iC3RF9yJ+r
	uk7D5J7gLGjqvi0udhkutnQi7e/DjrRwGdfQMBpCbDZFEdghqnTk0fPJf71VCyJqN6y4otQivQ9
	QigNrCSyXs4bR7K9ZLhV7lwdvGrJQmTfGP+wRWdfCsY5HcIn8Eu3dl+0B1FGMHUMwcNnyuc480E
	EqR+zeoFiDt6Wb+/s42+8A1QmCxU4NL8xwBjy7Sj/T20xfiqc5IBgc2kcVOtnGQZjp6g9L8sUr6
	9AcN3baeLjwq77bMT8Hh8qp4KToo421WGX84Mt2XUKRTxJVTgtsGeECbp9R/XH6+kpOkOOt0tS5
	LXAEjM9RXWUR5NcgDPoVIWiis8WxtqxC9Ow6rY2cQsmaUzpn/XNHuu1Pr3sZkxb9jriQ20TDk0N
	wjNWPTYa50epd4N3EccdHeaZLzecGEBaup7MXnC+QcYbrQusMYSpkAI+nSCZLjMIwUxOEdaO6SO
	kO0PuNSYqPPLB7VS+Bc4fgivWdkslsXW2HWj5P8hHEhn9tj/swk0DXw==
X-Received: by 2002:a05:7300:3082:b0:38d:ee1:4198 with SMTP id 5a478bee46e88-38d0ee1461bmr44132612eec.22.1798792840646;
        Fri, 01 Jan 2027 00:40:40 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm93538038eec.11.2027.01.01.00.40.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:40:40 -0800 (PST)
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
Subject: [PATCH v4 6/8] HID: hid-lenovo-go-s: Let config traffic wake the interface
Date: Fri,  1 Jan 2027 00:40:30 -0800
Message-ID: <20270101084032.2345285-7-derekjohn.clark@gmail.com>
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

usbhid runtime suspends the config interface while the gamepad sits
idle and nothing wakes it for config traffic, so sends fail until
other traffic resumes the port.

Wake the interface in mcu_property_out() before taking cfg_mutex,
because the power hint runs this driver's resume callback and that
path takes the lock. Treat only a system suspend as suspended, so
writes during an idle window are not blocked. Queue setup from any
resume while registration is incomplete, so a later resume retries a
device whose suspend and resume callbacks the PM core skipped for
being runtime suspended already. A reset resume queues the setup work
directly.

Suspend holds a second flag while it drains the setup worker, so a
resume dispatched by the worker's own wake cannot clear the
suspended flag before the drain finishes.

Fixes: e69b64d3d75e ("HID: hid-lenovo-go-s: Add suspend function and gate access under bool.")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-lenovo-go-s.c | 65 ++++++++++++++++++++++++++---------
 1 file changed, 49 insertions(+), 16 deletions(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index f8a3da883b2a3..9798960487c70 100644
--- a/drivers/hid/hid-lenovo-go-s.c
+++ b/drivers/hid/hid-lenovo-go-s.c
@@ -41,6 +41,7 @@ struct gos_cfg_drvdata {
 	struct hid_device *hdev;
 	bool orphan_ack_pending;
 	struct mutex cfg_mutex; /*ensure single synchronous output report*/
+	bool suspending; /* suspend drain in flight */
 	int cmd_status;
 	bool suspended; /* protected by cfg_mutex */
 
@@ -474,10 +475,17 @@ static int mcu_property_out(struct hid_device *hdev, u8 command, u8 index,
 	if (header_size + len > GO_S_PACKET_SIZE)
 		return -EINVAL;
 
+	/* Wake before locking cfg_mutex to avoid deadlock */
+	ret = hid_hw_power(hdev, PM_HINT_FULLON);
+	if (ret < 0)
+		return ret;
+
 	guard(mutex)(&drvdata->cfg_mutex);
 
-	if (drvdata->suspended)
-		return -EBUSY;
+	if (drvdata->suspended) {
+		ret = -EBUSY;
+		goto put_power;
+	}
 
 	/*
 	 * A reply to the previous command may still be in flight. Give it a
@@ -493,8 +501,10 @@ static int mcu_property_out(struct hid_device *hdev, u8 command, u8 index,
 
 	/* We can't use a devm_alloc reusable buffer without side effects during suspend */
 	dmabuf = kzalloc(GO_S_PACKET_SIZE, GFP_KERNEL);
-	if (!dmabuf)
-		return -ENOMEM;
+	if (!dmabuf) {
+		ret = -ENOMEM;
+		goto put_power;
+	}
 
 	memcpy(dmabuf, header, header_size);
 	memcpy(dmabuf + header_size, data, len);
@@ -504,22 +514,29 @@ static int mcu_property_out(struct hid_device *hdev, u8 command, u8 index,
 
 	ret = hid_hw_output_report(hdev, dmabuf, GO_S_PACKET_SIZE);
 	if (ret < 0)
-		return ret;
+		goto put_power;
 
 	ret = ret == GO_S_PACKET_SIZE ? 0 : -EINVAL;
 	if (ret)
-		return ret;
+		goto put_power;
 
 	/* PL_TEST commands can take longer because they go out to another device */
 	timeout = (command == GET_PL_TEST) ? 200 : 5;
 	t_remaining = wait_for_completion_interruptible_timeout(&drvdata->send_cmd_complete,
 								msecs_to_jiffies(timeout));
-	if (t_remaining > 0)
-		return drvdata->cmd_status;
+	if (t_remaining > 0) {
+		ret = drvdata->cmd_status;
+		goto put_power;
+	}
 
 	drvdata->orphan_ack_pending = true;
 
-	return t_remaining ?: -ETIMEDOUT;
+	ret = t_remaining ?: -ETIMEDOUT;
+
+put_power:
+	hid_hw_power(hdev, PM_HINT_NORMAL);
+
+	return ret;
 }
 
 static ssize_t gamepad_property_store(struct device *dev,
@@ -1721,13 +1738,17 @@ static int hid_gos_cfg_resume(struct hid_device *hdev)
 	if (!drvdata)
 		return -ENODEV;
 
-	guard(mutex)(&drvdata->cfg_mutex);
-	drvdata->suspended = false;
+	scoped_guard(mutex, &drvdata->cfg_mutex) {
+		/* A wake dispatched during the drain must not reopen the gate */
+		if (drvdata->suspending)
+			return 0;
+		drvdata->suspended = false;
+	}
 
 	if (cfg_registered(drvdata))
 		return 0;
 
-	schedule_delayed_work(&drvdata->gos_cfg_setup, msecs_to_jiffies(2));
+	mod_delayed_work(system_wq, &drvdata->gos_cfg_setup, msecs_to_jiffies(2));
 	return 0;
 }
 
@@ -1740,12 +1761,14 @@ static int hid_gos_cfg_reset_resume(struct hid_device *hdev)
 	if (!drvdata)
 		return -ENODEV;
 
-	if (!cfg_registered(drvdata))
-		return hid_gos_cfg_resume(hdev);
-
 	scoped_guard(mutex, &drvdata->cfg_mutex)
 		drvdata->suspended = false;
 
+	if (!cfg_registered(drvdata)) {
+		schedule_delayed_work(&drvdata->gos_cfg_setup, msecs_to_jiffies(2));
+		return 0;
+	}
+
 	os_mode = drvdata->os_mode;
 
 	ret = mcu_property_out(drvdata->hdev, SET_GAMEPAD_CFG,
@@ -1862,10 +1885,17 @@ static int hid_gos_cfg_suspend(struct hid_device *hdev)
 	if (!drvdata)
 		return -ENODEV;
 
-	scoped_guard(mutex, &drvdata->cfg_mutex)
+	/* Keep the gate closed while the drain waits for an in-flight pass */
+	scoped_guard(mutex, &drvdata->cfg_mutex) {
+		drvdata->suspending = true;
 		drvdata->suspended = true;
+	}
+
 	cancel_delayed_work_sync(&drvdata->gos_cfg_setup);
 
+	scoped_guard(mutex, &drvdata->cfg_mutex)
+		drvdata->suspending = false;
+
 	return 0;
 }
 
@@ -1874,6 +1904,9 @@ static int hid_gos_suspend(struct hid_device *hdev, pm_message_t msg)
 	int ret;
 	u8 ep;
 
+	if (PMSG_IS_AUTO(msg))
+		return 0;
+
 	/* Safe assumption. SET_INTERFACE ioctl can't be used while driver is bound */
 	ret = get_endpoint_address(hdev);
 	if (ret <= 0)
-- 
2.56.1

