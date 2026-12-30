Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622766;
	b=i4Jw3aqL3GsLJZNSAkCW9mIeb6QfC2EZ5Qjp0tAGJbr0cd2ClaUOlvpmP/whMQ/eoVw8
	 xHtnSA/PNb8b8ad5xD6523la/FjmORP1Uqiil8W7MWGnafQWag35nLGr8zetiI+w2Wzx6
	 RxvhCVSA+H7y4qxbDntS2RTVWOCqWksUxPCosKB17ywEfqrjCA8s66RKozMAHLgCS29UH
	 5E+yrOuXG7xKkhrtJCx7erlKjNuFanGWtwJQjcSx++HAENXBkT5UIHy7ZJIh0YgBaUD9Z
	 37voMGu5GyErBjGPImTL3IHlzJuwlh5vB0apdkw1c0Zyy+ti6uhGzzPYet7PprnF9uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D1/DJbQi2XlrAFehR1q0GHK2XVmKDWZQMOPy4dNZcZY=;
	b=nuRNK+54SgQoyXKXFVSx2XLMFV47h4/4sjoJP9/H4dwxXw3uIfotUxCU7nlhtNiAVl+b
	 YsTagREtUz+DuWBOz+IBJ68LZ+USZUVQYwLYaqDLo5tpABvfAyNvoarxpCpSRTpLAXiRk
	 RfzYhH4W5QmpS/4eUpJSt4mvzz0oZWNzbWGCT2d2TGKaym8WDEgoj4UvJOQx/s5cuq19M
	 QIDmZb+ejjWpMu97JWfvTLQNIUHlHfcjQXfrYHbAFGTAG1W9SmmOIuv9NhFQQbHhTJP+h
	 IAdSM+ttclcBf2VTueptKa40g4D5KCfA0sYxlbCsMnOBX0DHknyx+ebhkBja7xJYXdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qRotAvUQ;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D80AE606A689
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 09:26:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D80AE606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qRotAvUQ
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38d03109f4cso2718056eec.0
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 01:26:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798622765; x=1799227565; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D1/DJbQi2XlrAFehR1q0GHK2XVmKDWZQMOPy4dNZcZY=;
        b=qRotAvUQYFDpHRGWkYdsko48pRocdBq9jHILe6i+n7MTHYvBqLGuOeIaLjJshtbz1/
         g47KdjH2SYhpfp6Vrnj8ZaZ4QkGeLC7VN0XUL9UvwM30h5eiVtP7xjLNnWWGwO/GvVjA
         6rsiuP7bVhC0jhSRdJ0jKZQC594tHPTZYR3vDTn+9YCW7NUO1l1tXXs1fgQk7t9q76MY
         Yjbhj8I0wxsePqntHwI2jTwKNNh6ErgjWMUuJROlR9pf8LDGjc/fm/dkNmQLRM+gO9cD
         a2pnkcJl2RPSp3ePtPF7U1Eyv/X7KC8P1hl4t0/OJxxt2J7vR76lm3+xUFN9y1nQZNH2
         sASw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622765; x=1799227565;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D1/DJbQi2XlrAFehR1q0GHK2XVmKDWZQMOPy4dNZcZY=;
        b=LLPDAfe0TVXOMOed7qsx5x2HNnDM4RNBqTF9zKDvBwNSArInU1pJG6XDCtq+GQYEXC
         /1QkZAXvUGHTwnVkPzSKc2pF2a10vSL1UmxjdcaNkTgTVxh3hnWn7zuqMA09IXzxguta
         uNz43GcUIid6UZHbpmiUMi0OhrSnHq7b71Gp2Xyo6VIW+4HH0owCuZDKORQcwALP953J
         OJtqI8W2YYNhthIEYK2sRfodPjxJ0Sk8p7BotHcwvMp6TZJ21iFdLidDNDSE1XN0CsHc
         DKNe3RB1n9gY7bymq9Oz1QCy+gNJO0XQM7Bq+B4vJsEBrwh/e4G/Ows+oX3MyQEwjhOY
         Q+NQ==
X-Forwarded-Encrypted: i=1; AL+hErG05N7qI8qXiDKEYVmhCJtYFh3ACqwewuop+s5IC+KakQfdOvZ1A9xgHyMQ1x4lnl10E+koiVk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZzOcR4yy4b9g3t6DrHgZ5sPJ8P5lV2txIVtcxdcZ5ZCYzLl1B
	zxBAV0Rf0f/zOi5CY4DXjYTviUY7wzPDPHOPGjJ4HARv2Xv/doAuJj/k
X-Gm-Gg: AZFdTZdcOIoitLI0mnUvh5Du02nWcuXZ7akf6/t4GDZGjSYK2EdGSBpEwLjs+FfE126
	cXpUhQxwPrDMM1SyN6esyVj3Rh61T4ffV+J0N/P13kI6d6a/CqrxWTdO8e5ogYm5ESKVV785/1H
	QijmF72taLKtesFYX8ILSge8FQPzoMjs+jghVMEaD1U42OYToEgeyQ5NXN9S8Hgjfy4aHOYRvkZ
	MWLrvcK/L/vXnnFEJ1POPM6MalU6naZnpWSeYfcMiNKsltZ03TisP+P8KDXbzNZiIpUy7PX0eFO
	RV9FET6lsHtIM7CXBi+aouqGjMSf5gPvvAtAPXq0x40aUvm7QNsKmB4Hq6ygADUpo5nVf2G1xi0
	bQQGqqg8uSqPHxn/ym1RQPEYRmnP4nvjDBN6zuMqi8MS0j3IzAUbADKDegWCp6hxWpk3XJ1wSIw
	Grq671QtJwRrIFTSGvVszo/lCTEfkq39aI5tHPkQxzxCdcBXwjF/mtElaHZ9emUkOE5+Bshy5vj
	d41YSm4eLWxocQPDRIYK8s/f1jY2FTe0egeodK42x6skHM0HpdiXldA+VneaebFH0jfyWIqV4Zk
	+aUDNwa1wX2/HPlPr2awR2UDtgLDS55nMSe8UbReryKftuMHPbizd9w/PpSJJSMR4wOf/hpp/K3
	pHrKPrXJlGj2rDV6gPihgbYNCCWwwr5yJMc5Ntf0Obc2CVePDtD7F3J9PNzjjXTIclcO1P5/1dz
	qboCqfS8PW61+alKpH6Gmv/EkdOsL4XlLBDqXfWcVx8w==
X-Received: by 2002:a05:7301:9f04:b0:386:9f4c:e07f with SMTP id 5a478bee46e88-38b1829e054mr37093072eec.14.1798622764849;
        Wed, 30 Dec 2026 01:26:04 -0800 (PST)
Received: from mini.taild15e12.ts.net ([2804:14c:55:497e:a5e1:a65:ffbb:b3fa])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24c0asm43234505eec.18.2026.12.30.01.25.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 01:26:04 -0800 (PST)
From: Gabriel Rondon <grondon@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Maxwell Doose <m32285159@gmail.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Stepan Ionichev <sozdayvek@gmail.com>,
	Yash Suthar <yashsuthar983@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 2/3] iio: accel: bmc150: take the lock before checking ev_enable_state
Date: Wed, 30 Dec 2026 06:20:47 -0300
Message-ID: <20261230092048.59286-3-grondon@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230092048.59286-1-grondon@gmail.com>
References: <20261230092048.59286-1-grondon@gmail.com>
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

bmc150_accel_write_event_config() compares the requested state against
data->ev_enable_state before acquiring data->mutex. Each axis has its own
event enable attribute, but all of them share ev_enable_state, so two
concurrent writes of the same value can both pass the check and then both
call bmc150_accel_set_interrupt(), which counts users.

After two such enables the count is 2 while ev_enable_state is 1. The next
disable only drops the count to 1 and clears ev_enable_state, further
disables return early, and the interrupt is left enabled.

Do the check with the lock held.

Fixes: 3e825ec98d36 ("iio: bmc150: introduce bmc150_accel_interrupt")
Cc: stable@vger.kernel.org
Signed-off-by: Gabriel Rondon <grondon@gmail.com>
---
 drivers/iio/accel/bmc150-accel-core.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/iio/accel/bmc150-accel-core.c b/drivers/iio/accel/bmc150-accel-core.c
index bd8fe1f..91642c4 100644
--- a/drivers/iio/accel/bmc150-accel-core.c
+++ b/drivers/iio/accel/bmc150-accel-core.c
@@ -807,11 +807,13 @@ static int bmc150_accel_write_event_config(struct iio_dev *indio_dev,
 	struct bmc150_accel_data *data = iio_priv(indio_dev);
 	int ret;
 
-	if (state == data->ev_enable_state)
-		return 0;
-
 	mutex_lock(&data->mutex);
 
+	if (state == data->ev_enable_state) {
+		mutex_unlock(&data->mutex);
+		return 0;
+	}
+
 	ret = bmc150_accel_set_interrupt(data, BMC150_ACCEL_INT_ANY_MOTION,
 					 state);
 	if (ret < 0) {
-- 
2.56.1

