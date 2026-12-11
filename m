Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796950754;
	b=JU1uk3nR3OifAyJahoCfW0IZ71mrseab384ePXWujo0xyNDQ9AnIPYsj6E26IA/s6aXS
	 CHO4WeNCl8+PSptja5YymR+IdkDMHnSzv2tVR6gJRtiUuNhuuqLVeONQFwy0UINL5ymDo
	 /ZORJUsTGxtR/QMFL+ps+X9nTlH52OCr/6ndHPZgV+XzbLCjDOhjD7Q5gPenorG+h96AM
	 2m4TAnorTGwU2Xe+WBYhZoKzvnanRrHhA29iHzJ+5+EMnm/JMEB4gFn85mH88lF3W0stC
	 Pu2gsLfaaxSA66A3mWep6sBN9I/XqziYuGHMdoUxPBEWABwO26B1/qsuG3sRZjWd8iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950754;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8YNNNdyECQy1JanUbPi+BllC/PTaMHGwWTsslJbI2IQ=;
	b=pr6KfSXsaY2i5dHZNRYU2eV/IUKF9aGEj+7FsfrgrJSt/jgbBRe61cRUalY0qlYN60UB
	 fDKzo7TSwSX/KHw5xxxGvGdMRhMdW4mJ3QmQReruqEXS0+FX6Y6zFiPaS9Zpt6Fn+uqoT
	 JG6cz/5lxS+37hY+NBTezrUmm/tbcNi1Msblcehk5630Hyy4gDOVtxUZTmdXsQV48c2MW
	 9HCCGz1srtTGSdVfA8pXsUgZFNTJGuiA8Iqd0f821Kqp71PCqAcBNpKRrHxYpMVXuB0lI
	 1blAWm5KwCyMcoksXscNd/JRF2VKLrtEsL5JRbsf9YE+qToKVMGf2cDTqL8ZgaD47CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AujgE4YN;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0B7C606A32F
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 00:59:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0B7C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AujgE4YN
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-15ea896ddc8so667574c88.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 16:59:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796950753; x=1797555553; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8YNNNdyECQy1JanUbPi+BllC/PTaMHGwWTsslJbI2IQ=;
        b=AujgE4YNrEn1JI46OnsBuLdw9DklryIXoa9JuQxDJmh4sXHQEf7NrUfgTr4fitRoAn
         vU4qOApHhidhrz6BgeR8+NLzQsTxZCoCysmP3y0x2c02jIc+ZE42JNL/ths8cymsMo3m
         4kzaosry34YaePcUrBFoN4bnyZnSqBSKyCIF4VXtgyqKnSoGoTSaxl8MmU7QwZ4hmkqR
         3UMkpMuNKXNV2eo4Z9k5jOK6FZRQcCKKyrAzqoKs0SBicccizkSB1WqVxR31kK/V+w4e
         ANwjwC63oql+lSyd6gzeEOEW8bKunZSy7XYdN5PzsvzEAKYzXeHTjlBQvtQ3PvhjHTEG
         /fqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796950753; x=1797555553;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8YNNNdyECQy1JanUbPi+BllC/PTaMHGwWTsslJbI2IQ=;
        b=bQkDTe51PNc4ORX3Zf1cgfjB5Rp7ftbcv9ZCWMMlXsC8u4qVzSCc/QmAuAUt+DTWZ8
         o99wAhZbZpLRGQnDuE8ZR0oBy6d8Ko6mj36ttIjrVbbDv+1eip/gYL/FsLL7502dszYX
         nMdQLsc7ncrzh46/CY3xN+8vC9QiE41fR9HV6AW9XUvBuMyr2pkQXRHvrFYn8MjTmLh4
         7HsodR3lPw/N5ugRC4ppVvJGnXMH1Ws4k56N78Tk+517ywXdgVEkiHbfGSl5ruadc+nD
         91Kl/w2fDLxPCDZZSjxcoFAlAfAtss/HXOiaHBk34xWjlZzAP5j0VfN/wDDccbuceVEP
         LvfA==
X-Forwarded-Encrypted: i=1; AL+hErHfBfDVHHHhZ9/uP6LbIGvm9Q3QN8vktCt3XedGBZilw2mThRJZ9BH+gHkk1k0tjQyOl4BBhiA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8BxODlCOqcZn0Da62JUv1js9BH0JudX3C6uw9dHAMX2w+hnynf
	dK8tTqEIWH3q/Lr2u+3sc7etkL9IcfY8HwGFt0OSMrcFizdBcksFueBq
X-Gm-Gg: AZFdTZdgtFvi29nwHqzdTDfgWJ4mqpmfVuCrTIgRCSatzqARykgf/c1lUjUiKFuiSBk
	EVpuxwOE2kia0ZOoyTxFFt1En8hz77vnpViH8o65x9NRCw1yQ2bB3rHrPrZ04w27vCEN7lpnHBk
	I+zeisRHUFpxF3tsBDbs9IuXFOZoiAWXBsnR1w9yUKfTRQBW2nIhwZBmjpecZxVOwoocjvtH3FA
	5pu+EmG+xl16qMu2PWr0sdKuKNdpRq4yR95GQvhN67CUdctGUMR7Zp7S678Gbu4tMSUyPFIj6cR
	VqM5ou8emdMIS7GCMxaNExjZskSkxVkGhvvt7OFKILxHOMnn8J75CPxY6HWcWFGn0jIz3wjqVwq
	DfTlx3xQo30mwhY5UHq3Ejk++nCRTKO3BWPI/dLzEZosRELEbBWBmR/nNOBRZtG/IjdYNzVwgsL
	WP/+qlmk5R3aTNbVRsQifg8ELBfS7z8ihkn3nCrDI98sIX1tmo78UxzoUWXkXlbljB1RMqRh9eO
	gXta5/WXuSlG99KBJGpyA5p0sPBX2vrZhw0Mjb+Yc/ZSj5qdDTobWR3vcXleLcVRRv7s7Z8junr
	eEVi+eiXlJsk4uLeCckXH9vUpepGXLlcGbBm5CwEFrPg2KBD8gke3CVH+alY5IrPq77s2EccWoX
	LfgaVRYfzxzGd9KlBVt8DfGtpF9A15w==
X-Received: by 2002:a05:701b:4513:20b0:1b6:149c:725e with SMTP id a92af1059eb24-1b614dae056mr947998c88.14.1796950752707;
        Thu, 10 Dec 2026 16:59:12 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c3c203sm99542c88.13.2026.12.10.16.59.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 16:59:12 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: "Pierre-Loup A . Griffais" <pgriffais@valvesoftware.com>,
	"Derek J . Clark" <derekjohn.clark@gmail.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	stable@vger.kernel.org
Subject: [PATCH 1/6] HID: hid-lenovo-go-s: Stop and close device on probe failure
Date: Thu, 10 Dec 2026 16:59:03 -0800
Message-ID: <20261211005908.1162868-2-derekjohn.clark@gmail.com>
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

If hid_gos_cfg_probe() fails, the HID device has already been started
and opened. Probe failure does not trigger the driver's remove
function, so the device is left open and running.

Close and stop the device on this error path.

Fixes: a23f3497bf208c59ad ("HID: hid-lenovo-go-s: Add Lenovo Legion Go S Series HID Driver")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-lenovo-go-s.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index c922ed6ef83f..c33cdf71926d 100644
--- a/drivers/hid/hid-lenovo-go-s.c
+++ b/drivers/hid/hid-lenovo-go-s.c
@@ -1749,8 +1749,11 @@ static int hid_gos_probe(struct hid_device *hdev,
 	}
 
 	ret = hid_gos_cfg_probe(hdev, id);
-	if (ret)
+	if (ret) {
 		dev_err_probe(&hdev->dev, ret, "Failed to start configuration interface");
+		hid_hw_close(hdev);
+		hid_hw_stop(hdev);
+	}
 
 	dev_dbg(&hdev->dev, "Started interface %x as Go S configuration interface\n", ep);
 	return ret;
-- 
2.56.1

