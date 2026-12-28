Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798478129;
	b=bPSKpJjKbcpU46c2Qr8aKzCQEJHw2371diXQ/fLjIYCOQtBQ72i8veUv4ckicJ66FVwh
	 T359YfVLH1afdQQaCKKi6Hp9lh2JZSsB/sa5s15lx0JGvckMnJmAVKtGyxEiunXyNp4Ox
	 xs3uYo5xfsIaC4RhN/SX198Xn2tojjzCfLVyB9/KoDEl58aY89WSEh2zPY1H/Cgs3Sjfn
	 KfGOSKvk51JA+5d7S2tQ8KrSMDGpA3L9vVm/km4t5y4Ce5618CEb4WVbUmGbzls8FXUt1
	 /jZ9IJev+xqTrMu5hSY1Rvxu7p70b4s+hz3kvf+FvxxFMfoaWWdLR8Z+mbucGUk/2xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798478129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LU9dZGfpIMo2eR90i6YqmIjU2oNCbviLpbIcwWieLcY=;
	b=ccg6dveKXMOXk+5qxiOVkLKgrWvln126HgxPwMaxgDV+L/oGjCBO3J+lbOeMh0aJNWcP
	 uMauEd23K/b0cKytxBdRfhgzYFcUsZlGB7enPJaBhd+n0oOad8Lp2pE3+Hp/QUkxuRDFF
	 dLQ06bXiU+feU7qAlYBobWbGoPyMfgQvhIPoWuoYRmD0bqgpCQ8He5FzswVrHp3rx8iPC
	 Xz3hwHFRggCOVK+XHeUfaK0sG5hfmZ3H2CVNDWShkVUmVv/US7QHjeqz9LZYlTiLMVv6G
	 VJsSygLEotkb70O+/QSeEii53/t6XaLQrO4WNS3dOCRsA7HMOmaIgdJj/XdjeHDqURQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IJy543OU;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AFBC606A684
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 17:15:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AFBC606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IJy543OU
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so49698505e9.3
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 09:15:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798478127; x=1799082927; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LU9dZGfpIMo2eR90i6YqmIjU2oNCbviLpbIcwWieLcY=;
        b=IJy543OUsvdMy+1rut+zHDwhiyL7CJJKyWCALiwCEylo1HM/igNGWrdtm78Zq1Mr5m
         SyemrVu8/4P1VX9kTUwR+gQ9v8MWucK9UTPfCIQ7O/r/K6Kgwf5xo2QYS6RCx35yHFn6
         VhMcRQF5kNnJlGK4leHb7nK6M0KG83aQPAcJZESSw8K77C5oYONNcOsOEjlnOjDQKjlu
         HHUqhRMKS3GHTb+Z2JahWIa9pC6lF5287RXZ2WSIaTzbzpo2+u1h/n3/8CEsgo7VecCM
         GiVxajGYpdhPqxbkSyuUnLgf1JcFrCD8DYq+e+8pkqRASCr2Y6cNEvJqjuK4hQwNLlq8
         v6ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798478127; x=1799082927;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LU9dZGfpIMo2eR90i6YqmIjU2oNCbviLpbIcwWieLcY=;
        b=N3NsOzz37rd1/1t6IDfh+/AcJR2aCS468bcyAeNgcMKOy52CpodGfYMikaA44U6l3N
         RFyPj5qC1X8DLjkGBSFg/28JgAY7cbVhxCybDoJILu94ts6GTgFzr/sIwiFlPg8rgvpJ
         jW8pGwbz8qBXPwJTztV37U1knr91k/tWGyp/Mxp3x5l6KuX7XqIcTtrVKGrrfxT3P9Ls
         PfElUVmo5AOKBVV3swFUqivzF5tKMX+8rIMwAQwf8E7etRop//XQAczLyl+7+0pr1W6X
         XxVRUgxdN+uqIW367B9dOcjlCrt0fDOOyVKa7AZ4+oDLi1OwG6UelV7ZPcHfQ5vNFfa3
         py1g==
X-Gm-Message-State: AB4q+uHu5BnjIjORsd+Pmfjg1iQiS2jopzCdjAejk4/rWbtJ1t/KQI4l
	1Gqb3fQNUb+RoCK/z0aougwlLFn8l8njYn4r3Xy0c2BLD1xY+Vlsm9rVabxV5Tbpd5I=
X-Gm-Gg: AZFdTZfplu8GOb7tsNJV/3S7q6zbpXDzok3HU0zCi97dYHV4qU2SFT6XVXStjqzeYvh
	Pu/GtTJWPCvpE3E40rh4gpxUoX3pZKbV7zglv+m2qovYGhaweiHVi3EB7xnbi0ZSuL/3ClKs8vE
	pTLevwmaJ+sAZFJjDP0OuRy0+Wpk2RyfoQiBREgyPYdBVdEI6IIR37KJhrxi1ZF6FpuKNNEjo42
	Fcskxsc3uEC8LcB9z+r8Htl/56jgOst4FakWuoyXUsp3xpGEw1xy4AOfB2N/jEqoNsFta3TwXC0
	GV5Cgoc7tBLzm+JDXzs1cAvibFDXrFVyhGq2j81O26ohHsV6W44o2HpZcnOQrz2jUYe47Z7FL6K
	+uzKZXj6I8ir/NpWNOr/auY62meXq0ZEngXlFVts7hiJwx7qItjmmFHz8A8NGYaMjem0TM5dwlK
	NFPUoXhk/D0yUM1GBXGMJnZDjB62K34Bx9Zae2ypc1hw5PGbtVTAezwslBLvPhIGge2A2eKjenl
	J8xJ6D4LcRmXiqAV7bGJddu1bIYWj9nic66KBiKSmkVNrAV1Fuy/swl3H+HJ5wLuPn1+2JUPQGj
	y2iv8X+dqtDq/OOP/hgMiP4CH+rCwVkyRVI/6rEynUjCwkLI2iWBWFoAw2oVRlL+hjqG
X-Received: by 2002:a05:600c:354a:b0:4bf:3357:2f1b with SMTP id 5b1f17b1804b1-4bf335732f7mr90153365e9.22.1798478127363;
        Mon, 28 Dec 2026 09:15:27 -0800 (PST)
Received: from localhost.localdomain ([2a02:810d:80b:7000:4753:7daf:a65e:5355])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb734a072sm648575665e9.8.2026.12.28.09.15.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:15:26 -0800 (PST)
From: Arold Ngoumkoue <raskteg.dev@gmail.com>
To: stable@vger.kernel.org
Cc: Ayush Kumar <ayushkumar2.0ds@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Arold Ngoumkoue <raskteg.dev@gmail.com>
Subject: [PATCH 6.6.y] hwmon: (adm1029) fix out-of-bounds read of fan_div in fan_show()
Date: Mon, 28 Dec 2026 18:15:25 +0100
Message-ID: <20261228171525.195245-1-raskteg.dev@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <2026121917-overdue-broadcast-62c0@gregkh>
References: <2026121917-overdue-broadcast-62c0@gregkh>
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

From: Ayush Kumar <ayushkumar2.0ds@gmail.com>

[ Upstream commit da769950efffad05ea688190a8c9ac920067bb53 ]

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

Backport note: 6.6.y's fan_show() has no update_lock annotation, unlike the newer tree
the original patch was made against, so the lock/unlock lines are omitted.
The divisor index fix is unchanged.

Signed-off-by: Arold Ngoumkoue <raskteg.dev@gmail.com>
---
 drivers/hwmon/adm1029.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/hwmon/adm1029.c b/drivers/hwmon/adm1029.c
index 9a465f3f7..2f4031e3a 100644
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
2.43.0

