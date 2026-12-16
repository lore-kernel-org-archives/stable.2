Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447041;
	b=Yqzo+Ic5+DEaVSeM+RHEAZnGvSOt74M+NyO5qn/4SDXkK/QEgKKqboYgHopHAnNlzVn0
	 aN1tNLHlI6/ErO3NhAq+7CHrX2O3lHVo8uOPBG93igxdGOsljOf62eYcT6h1tGqKjVh8S
	 kvUrBKpSba2bgJEAAP0MVEhNzr4iTA9dn9RivgMFMRh1hV+FrSsf8T2JDvANKiXZmB5Zc
	 Epy+LbJZsBI3sDElMO+N0xX5mdx2JT2s0npO4drLvmyVWfOCAYNLlyUj8dTw1Xl4gyAas
	 d2PNS+RTHJEasM+DXJmYrSyyollnVC4OoXYzHmGpEyc+L65iUpXow1xw29nbhgpYDqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447041;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Nbs5Ove7Mji0D6AOak0iuR909k20165RKUHyL2zXmUI=;
	b=KhjK2njBZG0G4XKArTzfmMycSmaNdXnQ225CGFbsJ768U90Kr1ReyqBpj1xfuMVP8FmP
	 gmau9DSeqfmMD67fMry7nFA0NXzVvjiC6DUSz7D/2tDD+hr48gBBeb4VJJwFWJgDPMtZ1
	 ugS7Kpzmk2eODFPqH+iSy9PewG2/yd2E4F0u15hZicW2g1INjHRTXYydZRGHclxUsap/T
	 +S5OOMNKjkdHyI3KC8hEkTyMV6IbAyJROi3ERBeXPHqztxSqZ61CjCECpL5XrJfD7NswI
	 +wuD8rYXwB8e4lf5IWBOSo+FJ2b0+3hLQGB9L28XeNS44F0JOBZYa83c7VaFZVOqz+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JK9E64vh;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E5C0606A326
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 18:50:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E5C0606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JK9E64vh
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so3017334c88.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 10:50:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797447040; x=1798051840; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nbs5Ove7Mji0D6AOak0iuR909k20165RKUHyL2zXmUI=;
        b=JK9E64vhjPePA8CSVXzxCBm+L+KhZ7DjpsoViYj3xmkT3AauqPQ6S71zjtiiceNILX
         QZaRfMBmsjfzCjQS57O+JUMQjxi6ZdSfWtVmODyyV4RopVY1IUxzyxh/jEr9ZcXJj6Vu
         +JWKP/8JmioIoeIDJREOKSd33QVnJZclMZV+w7NSWh2nlpGcW2wVh0h0D5q3DlvO4gu6
         zaQKyykDHrpCN/Hxtk3ztGT8NXmRuJksxzSba4bTBz545B3NUXDNzOZ0rVGj9Y0WdRR7
         msoccNZLZ/Tat9w0JeN80xWkNOF5xqL1BAD20RZbM3cKPU10IhP0LPfIR1Xh9ga99NQ+
         lEBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447040; x=1798051840;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nbs5Ove7Mji0D6AOak0iuR909k20165RKUHyL2zXmUI=;
        b=XhJNT2yULl/JcVe2ujPWqHvQY1RiTI2rvIyQENTdvSyuLa9h3N6QFlAaGBzOPKoKPE
         mDj7T4zwlaBKYb4bmsg+HqZxEcQH7IW/qeSHt/AolFOTseb2NfKAh9EMV6hSdBw8S6Hp
         4Tl06aETJL+YAL2ecBJghAs7UouSmCyQtzNbLhxwZSMHcSTxcf7fI7JswuEBEDiotSDm
         O2YIb8x67D+7tJH6OYqv5EARctajGmLiLLFhZQXgamiB3m4OTFwZaZFOZ6A8qmy55GSL
         ViOEhKKUoKo+ysZojcfPaf3dm7r+akFFp8oGLR8+KYUtDpZgQjxko/ReH3w6MkaPMT+A
         N4vQ==
X-Forwarded-Encrypted: i=1; AL+hErGNxKM01YOscZbweMVIp7jXEF2dsHdKK4+4nbOrHtxlb4BLnEe1ZFuVUVJjIG+PgDFlVK/sL/c=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQp/yiVWPnISpGAL5fKJEAO/m/+7ThcSxG4/yVg73zlL7i7jS9
	jhB2YvnvTA0hi2yzu7yRR2IuKvXGFnVlXhg6LP2HIWPPOFhqRp1AX3Nq
X-Gm-Gg: AZFdTZcW7zjlh5NxLv9FVQdkwy8IxMGL6ciApPlcAGT03DoJqnzC1SJ4rCnvvw3PBLb
	01MTm0nCduXlZKKM0WDZMsjEEkpxHFxUBWFcY8Pe6DYmyVOux8YlpI9I/FPklRCDDnObF/UPUp9
	fcy0auH28LrTJYGhDe4Prrn885VmII435GL5sH4MMQtRzw4aaOlNKD75x5HaGk59Sp6alpLEu/i
	Z0Ava2Tq+4eGVzkeO5lUK15ZDG55i3TMCMEGu0n7ktKlSbVP879KOpZVEDvKNFFZcoX4Dn9MuvC
	SLAHY3TqAsqYWf5o06hzDNw+OQXalwzc0siYUsqR7BsSUq07W/5jVbGe8muQnzQOW53nmO8YotO
	2Vs21BbZiTmPRRlWGtBbLizC5l5jRGfXKkpURgZZW0DNsfVUFMogvD+HcVSDiuRYwxbV+mDu/ZF
	CpkQccGszHO/Ug+syWdfJhrhZhfl1DTiR86n3rxaXq+iIpFDcura5s8sLcc7xp6Qa6dgvI1tlCj
	gTKIZOj2XqMpiIcv+olCctg61kVV0mEeblWFxXnvskNu7DA5jCzIDpp7E64P+DB/uKNLllMxmdF
	LAfxBK341lJSobfbdcbV86A7FYdeYpDjXvswmx6XSXBVfLNJt7rAb4xpnfC/Ox5J+iSBRUJOUD5
	b2zdvXMcjFP4qwAZbyGOB0QXNsbwtZYb47v9TkYw6uzKeuAdRn9ac
X-Received: by 2002:a05:693c:2d8a:b0:386:c724:cc68 with SMTP id 5a478bee46e88-38a574518acmr3809195eec.2.1797447040408;
        Wed, 16 Dec 2026 10:50:40 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a51211590sm8686567eec.19.2026.12.16.10.50.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:50:40 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v3 1/6] HID: hid-lenovo-go-s: Stop and close device on probe failure
Date: Wed, 16 Dec 2026 10:50:31 -0800
Message-ID: <20261216185036.4054918-2-derekjohn.clark@gmail.com>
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

If hid_gos_cfg_probe() fails, the HID device has already been started
and opened. Probe failure does not trigger the driver's remove
function, so the device is left open and running.

Close and stop the device on this error path.

Fixes: a23f3497bf208c59ad ("HID: hid-lenovo-go-s: Add Lenovo Legion Go S Series HID Driver")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-lenovo-go-s.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index c922ed6ef83f..e77c55fb22dd 100644
--- a/drivers/hid/hid-lenovo-go-s.c
+++ b/drivers/hid/hid-lenovo-go-s.c
@@ -1749,11 +1749,16 @@ static int hid_gos_probe(struct hid_device *hdev,
 	}
 
 	ret = hid_gos_cfg_probe(hdev, id);
-	if (ret)
+	if (ret) {
 		dev_err_probe(&hdev->dev, ret, "Failed to start configuration interface");
+		hid_hw_close(hdev);
+		hid_hw_stop(hdev);
+		hid_set_drvdata(hdev, NULL);
+		return ret;
+	}
 
 	dev_dbg(&hdev->dev, "Started interface %x as Go S configuration interface\n", ep);
-	return ret;
+	return 0;
 }
 
 static void hid_gos_remove(struct hid_device *hdev)
-- 
2.56.1

