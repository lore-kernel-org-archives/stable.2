Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798792837;
	b=VQPV3wBwUP2ZK746eiRDIPijEj6lLq5T3oMMNGirYH7po/7q+Don6EHOucElMPofSquB
	 RxKvMAEdeFK9pXvN5Lt9zC+UaX5wnDQ41c2l+wn8rWSiFV8nVYb8VBwa+AycsNl/1P85j
	 iqFQrFF4QBORnZ+cVXUqnu/C3hhDuQyAhHI28b8+qIdoUpgM27SUITbwHZBCwpyXUuQGB
	 041mJAb3JGkkzFbmTSgvjwDgLYF0M5EueIQTqFv7v0xgmq8MZHJe/f9HFo7IOsPKRpJf+
	 R1qgwBe6a6yS/niykaoiy5OR+jxKr72swWtGE202/SphJVBUMt3ppZ2G/VPog7Eb9fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798792837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YgxA/VSjflsrh1dAE0w6rw3+BJYx03mUHmGsK/AQxC8=;
	b=aLkoOorbmnhqGvfUcFTYW4DYlTv45b6zlcXmVGRmD+EAE/MZZwAz8cVIWmD/QGZwCqT+
	 M1ZzMSfnn2afEGWHqdYb7ppegbR1H0CRlneJRqFRXnAg640QOKBscqxPRo0AeFOfKqKnU
	 uN3MrJKnMYYL2dV3F9MFgDUaYLlUbTQkwukB1Ia+p8B8/6ijxmjJnB+K88XfWswNzrsZo
	 av5LkVqFV6QdQ3dste/WbG+uoYC05v1/87JzhQ6is1pnjOSdjXBZSjp5/gAue7Sh16JSD
	 uFdBms5BBzw7hx4QVT0SnpT5EthenafDi/rCH3zHN0P8dI27lxDQFCoAFenwz5yL1aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oHS+tofE;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A5B8606A68A
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 08:40:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A5B8606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oHS+tofE
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a456f1491so2034476eec.1
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 00:40:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798792836; x=1799397636; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YgxA/VSjflsrh1dAE0w6rw3+BJYx03mUHmGsK/AQxC8=;
        b=oHS+tofEENuJL6Pfo+bQjn+V+wq5YnwkaNQZUX7uYgplTrPnyAth6sTtBGOdDwcZwa
         JCAnk5TZP3dAby5du8AHC1XUenKMx2wGjXdx355ZVEDCUBhE0wNeVQYcwynbVHquAe+A
         oSxPS/NOT5dxhNwN5wMGhLOulRP4kHarxl4W9jnEjjVMMDFJqKsGzP+xMQt5vLibLRBS
         SZ7lWlBFPUc3t1r6SGCiDH738bkKtPWaiuQwLv960bfTmpSm9vwNMV+CU25yQsQb2SwY
         gDMjOCL6tRnE1qW3BYDOO/1wax64aTV4EhFjCUkCj1HiaXN2HLq7UDYl52EtB7OuiyGs
         WsLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798792836; x=1799397636;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YgxA/VSjflsrh1dAE0w6rw3+BJYx03mUHmGsK/AQxC8=;
        b=FfRTv8QfnHCjV801GMlX/3B1KC0hU9LiTSd2XDFT/+fDHtr2tA5z/iDcQLHITRQRxQ
         Vdyz1plaYyg4qjyewVVt7TXWHu03Sv2O1LfJoSiy2No7ZiqoaIvk+qT9ufJFAmPE63G+
         20vNrEou1iY//wlyZ3d1HKs+VFOhjyUduTOze7NIs5HxWeX12yff1+YxwW45VT86E4Rw
         kmsiKtcBlnawI4h77o67GuPU44pxOkZUAyfbCCAoHv1uJp6qrlLfx1ppqXVG/YBfXjVT
         VwqSHNyBlBAWbL/QUxqx9J2yY57fbeF/6aiXzMWaNwBvwN0EiBH0UOAsQDJubiXIQD2a
         q3aA==
X-Forwarded-Encrypted: i=1; AL+hErF+LXHXO63HNKIOdAd16JpI4Pg3hCm+ykENRox4b1X1EVGwOEsYvcc7LT5C/X7pUpwRAkMv+80=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUFLRS1MsOWL6Qu/tVAogpmeUfQpGKvKMiH4ELOHwc0vqws/4p
	Jim3jqDz1KU3e+d6XZgYjf9KcN0lDlev9VkGBlHL9Qi17HnlzNeDV1gr
X-Gm-Gg: AZFdTZeYYYnrwIyJgsvVphQWoEwrHAyJgujRPf0/ZGC9RGEV1wrAjYWcUfbyaUqJMRi
	CLr9xOCZOXFgiUEM0OF6HO5vjpBNznKGfeUwN/BcIrCCsFKMc5JO6SR5rIVattmMiVxB5Pjp0u4
	/S4jIk3tt315cTyYDP68p+RIjcWtK4f2bybIHpVdxrArhkMd3vRWNwehztfMJkOnfbX/DfDghEE
	Xew9Db31ClWdFDX7KYrOpwUaC1aSRSgqNS9Ef+Bb2JYlXBHdf3rV4OeEOTmBdVZAtWoPMSCFPi7
	tcug54Quc0L7/TftvvFAy2CfxWsFEdclJxBxAoPiOR45i0SR1QO9B2++rpFTsIOlLkDtOL9cF2B
	WCxnO9OuJG/8KkPnWmIxAHde3Edy9xt6tT3b8+Hi5fOKUelPSs91VChFExJOEfkQaWaJBpmj2rx
	aOXZ+tKfyqcbWvSfuMd0z68Yz5z2R3biaEJk6WL1qcUqHtsJM0w20inY32GJEmuoajfDNcBwxqv
	xheENBOYyqfp23L4zNxjsZQnNY3vjQm4bbuFO3pmXgYBnk1bHv2tws4mqUT0Fte2txnGvfPyrwL
	BgIHbZRP9NamklKf8o66jpSMBN7/RVuCyavXwWwskug9/+WF+mfmPwZUD+8KUjxqRkTqDQi0Nfo
	5MTEE2MyeaA4BbmSmMEFVIBxM/h23qN/woJlphqYtN1Q7qo5oME88zDY=
X-Received: by 2002:a05:693c:2294:b0:386:ebc5:3dfe with SMTP id 5a478bee46e88-38b1fc8a16emr60915126eec.22.1798792836388;
        Fri, 01 Jan 2027 00:40:36 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm93538038eec.11.2027.01.01.00.40.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:40:36 -0800 (PST)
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
Subject: [PATCH v4 1/8] HID: hid-lenovo-go-s: Stop and close device on probe failure
Date: Fri,  1 Jan 2027 00:40:25 -0800
Message-ID: <20270101084032.2345285-2-derekjohn.clark@gmail.com>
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

If hid_gos_cfg_probe() fails, the HID device has already been started
and opened. Probe failure does not trigger the driver's remove
function, so the device is left open and running.

Close and stop the device on this error path.

Fixes: a23f3497bf20 ("HID: hid-lenovo-go-s: Add Lenovo Legion Go S Series HID Driver")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-lenovo-go-s.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index c922ed6ef83f7..e77c55fb22ddd 100644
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

