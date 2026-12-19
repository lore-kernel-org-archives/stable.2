Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797698261;
	b=3I5kWFsHKN7cSUIGMsa8oygYauppNYm6lYcrSSSfgxcv45mCn5e966VK3n1pu3zIuncE
	 39pksRC054M06b8pHUqfA54WJRY/717Dd/eOzRYv73Wc9D9t884dHNhOeXMgO2pkxrJXG
	 PRQCGAh5Bgr0PXQp0z0lIRDmUYJQUxhrjU593AmKMG4keSruDKosteycS8xpNpu3DuOMU
	 u9wTz9WZ32Pd485ENl7gSNm765yEAlU6s9iW1RWv21g6V1A06JRaXfILoJzmehNZ+roJS
	 TRNMM8+zMnhmg+wKnWQZf+sgEgz6Czqbm1a/irMm566zNKZkB0WYvm+Meq1+xHoT0IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797698261;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ujjcpdQhx5A5VIeLh4EMU5Yx9QfvhGCkhFDg/w5qo08=;
	b=EFeSSbixAXY8R7j9zzIKgzBg00yAMxmGOKw1jXShfeRhMTIy/512cTnymfXbAm+qu5d+
	 1/Kbxy4tl1IOfdpdZ6SyLQYPGjEQB5dUARRxTyjJKUhVEsm5eU+Q2Tu/KUTU52lHNnwpn
	 GIignEcI9qdYX5vKnYUXzwNuQgSh+JCY8GEjVto2es3TItdg6scoDTNoBtgGKjw22GVJg
	 Zm7cIcZQvdZcxSQplQAQEpuqCl4MZarIKY+C+cS0j6KvWQ2iuXZHJyDqtDKUJQBtsd2a8
	 hb9GCvSxebbJhr+W2TklVWjzDpPufwN0Inlj65RfENPg4Kq8nsniexyQTyMRK3OO1Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rZUh0XNf;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E294C606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 16:37:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E294C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rZUh0XNf
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-3875618ad88so217731eec.3
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 08:37:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797698260; x=1798303060; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ujjcpdQhx5A5VIeLh4EMU5Yx9QfvhGCkhFDg/w5qo08=;
        b=rZUh0XNfIVEHTMD049L68uzuUbnQEcu4tPP8Jm4EsN9bsWUnujMcGfCLp1sXyfOV/3
         SCUDMWgn5uXlKSSgxQzJvcHE++i4f02uoQP1NKkogOp340DxX3o/ptdj7SaKSLy5ChDa
         mxTS/4x/jQhCWEHkt19v8NSkVPbQh5XB/NMrTAq+vA2FlVztlDpr48xojr+j5s8gBKgB
         6neH5Ij7pHHJ5ofJn9x7YUGRmo165iC4djpr4u3hgtkAZ3psKKTYYv7TLA84Ik3q0QuC
         8p3iG9FgKm26XDokHX3qZk96ihKfYyDQgZR0glZj4i18Tv/H/OxoD2CB6EMATSHhR374
         PtEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797698260; x=1798303060;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ujjcpdQhx5A5VIeLh4EMU5Yx9QfvhGCkhFDg/w5qo08=;
        b=JX2WTw9FeGBnrVZI6rzmFjT10ImXHr99xebzD09Mbty9RpYF1SWPaAAOdv0VLeK4O6
         sPIs4KvDCqIqJ2WkN4oEv4I5P6xm0bguUxl7tLDKYmKcWjHhEFANrs9NlKZlSvSz01KG
         115RKXGM1ksUMNwSGFYcak1cRq5XXDjHwWpD1kxobZYHx3wmEUhCeWNb7jUnIlJs+Wcn
         QRrw8PihVaOggxNC9GuNzrVSANCk3u/obbCn55ZHdXl4Ow3MChjV8H67vDh2XYAJwMvP
         qaw5IS5tuAvZSXwz4itSkegKKJAp+fhVChVKa3tAF6w4J0oZKZwja3lTHge/k78E+wur
         0qiw==
X-Gm-Message-State: AB4q+uG8qvU6nN9uyB+iCwFBnjVadVatHEghDs6BpW6HrY2JgYLHRI+o
	Fc+wNmx++k4FUaHCiylS8LM+lYQJ8wmJSIWY5/ltoSanYoW2B1xI0yIlbSs3ZOMi
X-Gm-Gg: AZFdTZcIr1SyPDp1ti9XjZLJ2elVmuwRAZPz0ZlAZ9c7fM6fjmKHIfc5RUkvmSr/i3+
	A/W3DFqMnTm4fuK/HYIGRNQRh9nn4Zj+q4RhiE3RVsy6yPenLCRAubkFZxm6tcmehAGuBDIbHhb
	/d2REVQ0V3oLO2vroOU0LH0w9dwPoHvoQSSUzzT51jQt7V8CKZ1da/mUmM9rpgiQh17kPmR9c2U
	XUarJUCkH2mQjRJ7TTzta9kfD0n9/A9wpqb90NsJbE5eILjdXasBArzaYhxaFMbG31IrI7NiGYI
	CLpzzKLk4PZeU9vfWTnHr0vxx3s1Bi4DS4lo2oX0s4ESS7tp4lTMdAm6Pe+k+/knwosxUn8L/32
	sB8B6HS8AAiE/sYVDf9Txswm0lVdO3vIWglk9Qfapojcig+HzrGNJw6EFJpOTIpTpoO0DpPr7+7
	akkMeeWG/cYQzo5z+r7yqPKC3PPzK87LhFmJVqcii/S+rf1cQSmrOot3KVDQwOKp65ImnkK6set
	hRcbvt+Pztq+9dHCuF3UQcaAgEus2xvpavxiI9KMLPRCs8rjozWUkKKSzJuslnodc8TW4gDiCef
	A4ghoT9rNTuu/juu+629sD5CueQ0+WRBJqwbpXOvNKSAtbMZ4XAOaXKqQzp0ASYSA6uyxH/BIzP
	HxW+/dwHbZuB/88HvHuDvVbxhN+FAF8/k0L5Wzf0Jzr8mCnn9eyYplP8wjYZbdXTTQf++J2Q3Eg
	2Yc3or79x47YxDPEfzpch+sw4XcULEz4o6
X-Received: by 2002:a05:693c:239c:20b0:386:c9b4:86e9 with SMTP id 5a478bee46e88-38a99fd7376mr3029429eec.2.1797698259755;
        Sat, 19 Dec 2026 08:37:39 -0800 (PST)
Received: from localhost.localdomain ([2409:40c4:34c:df7d:6436:ac8:950a:96cd])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a337c55sm7400453eec.10.2026.12.19.08.37.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 08:37:39 -0800 (PST)
From: Ayush Kumar <ayushkumar2.0ds@gmail.com>
To: stable@vger.kernel.org
Cc: Ayush Kumar <ayushkumar2.0ds@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.1.y] hwmon: (adm1029) fix out-of-bounds read of fan_div in fan_show()
Date: Sat, 19 Dec 2026 22:07:31 +0530
Message-ID: <20261219163731.36713-1-ayushkumar2.0ds@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <2026121938-hydrated-proton-6737@gregkh>
References: <2026121938-hydrated-proton-6737@gregkh>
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

fan1_min and fan2_min are fan_show() attributes with index 2 and 3,
which fan_show() uses for data->fan[], a 4-entry array, and also for
data->fan_div[], which has 2 entries and is the last member of
struct adm1029_data. Every read of fan1_min or fan2_min with a fan
reading other than 0 or 255 reads past the end of the driver's data:

  UBSAN: array-index-out-of-bounds in drivers/hwmon/adm1029.c:175:20
  index 2 is out of range for type 'u8 [2]'

and computes the minimum with whatever follows the struct as its
divisor.

The minimums use the divisor of their fan: take fan_div[] modulo its
size.

Found by running the driver against random register contents with
UBSAN enabled.

Tested with the same change on Linux 6.8 against a simulated chip, with
and without it: UBSAN stays quiet and both minimums are read back. Not
tested on hardware.

The patch was written with the help of an AI coding assistant (Claude),
which also found the bug with a test harness that runs the driver's
own source against simulated chips.

Fixes: cae2caae7825 ("hwmon: New driver for the Analog Devices ADM1029")
Cc: stable@vger.kernel.org
Signed-off-by: Ayush Kumar <ayushkumar2.0ds@gmail.com>
Link: https://patch.msgid.link/20261211202751.72157-1-ayushkumar2.0ds@gmail.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
(cherry picked from commit da769950efffad05ea688190a8c9ac920067bb53)
[ Ayush: fan_show() does not take update_lock in this tree, context adjusted ]
Signed-off-by: Ayush Kumar <ayushkumar2.0ds@gmail.com>
---

Notes:
    The conflict is only context: 6.1.y doesn't have 9eb4fb93069a
    ("hwmon: (adm1029) Add locking to avoid TOCTOU"). The fix is the same.
    
    fan_show() in 6.1.y is the same as in v6.8, where I tested this exact
    change. I have not built it on 6.1.y.

 drivers/hwmon/adm1029.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/hwmon/adm1029.c b/drivers/hwmon/adm1029.c
index eaf6e5e04aac..de8c0a16e108 100644
--- a/drivers/hwmon/adm1029.c
+++ b/drivers/hwmon/adm1029.c
@@ -169,15 +169,17 @@ fan_show(struct device *dev, struct device_attribute *devattr, char *buf)
 {
 	struct sensor_device_attribute *attr = to_sensor_dev_attr(devattr);
 	struct adm1029_data *data = adm1029_update_device(dev);
+	/* fan1_min and fan2_min (index 2, 3) use the divisor of fan1 and fan2 */
+	int div = attr->index % ARRAY_SIZE(data->fan_div);
 	u16 val;
 
 	if (data->fan[attr->index] == 0 ||
-	    (data->fan_div[attr->index] & 0xC0) == 0 ||
+	    (data->fan_div[div] & 0xC0) == 0 ||
 	    data->fan[attr->index] == 255) {
 		return sprintf(buf, "0\n");
 	}
 
-	val = 1880 * 120 / DIV_FROM_REG(data->fan_div[attr->index])
+	val = 1880 * 120 / DIV_FROM_REG(data->fan_div[div])
 	    / data->fan[attr->index];
 	return sprintf(buf, "%d\n", val);
 }
-- 
2.55.0

