Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798882124;
	b=q6bdSB9jSDgBA6I2un2qX8ea00RXKUm+DUrplyCDKAXJTsPGm8SXlsUwao864BCTV9zV
	 JQ4hGa6d9FxDsKwtpJH/UVZyjWJrnqlMBmdu2zZh6GkNo1qkKkniqjrNAowo1xCeeCL+A
	 lxogCTo+foQvWtVwjIiCjHXKgZPW81dU/vkwuJ65M3BE8mj+Dt5Mw5oVz9opSG1+G0AET
	 SsdOWU0z34fcKbrf3ogtY1k9qDVV36OJgbXcyOS7A0qeb8DVjfOKPK/6KErw8az+6y+kE
	 Mil62HzFR72rqUoPLsMWGYC3uMDi/L8jy+uGLFV6cEaWIHk9NhaJH+6zHXUPzR86mbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798882124;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tO0CSYxl789z8k/7JN4fw6tZpuPIUCWs2ipt+ddy6iU=;
	b=mgfmUmXyp+gW70hYiiG9uL4YDjuDSFFurUf/5OJT1SxqyXqEVfpoVd9t94YUiSueF/DS
	 lXFmt9jkGayFyBe2oLHALSNKgDicODEJ6L9rj924U7jOGC7IjZwxlXvMF79BPfeo4wkD9
	 mzxc5NMcBNbnldgmWSdZ7wS0XGAGzlHiM8rE+XUFNGGR70dCV9gCNF3G5/4Ydoyr0T7mk
	 IrqBNtoho3Xx6oLRuKgD5kcrwOUG8e4cJJKiPyWz5XBWdxgs/k8JlyxQat1M1ygWlBXEY
	 GzXeWlosrGuKOynRrCB4TRMIgA01mgSBij3rie01QqumuFzXV5VJYjK+IIuE7j1Gu7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HRA7QkSH;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01DA7606A68C
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 09:28:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01DA7606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HRA7QkSH
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38af265f23cso20628600eec.1
        for <stable@vger.kernel.org>; Sat, 02 Jan 2027 01:28:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798882123; x=1799486923; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tO0CSYxl789z8k/7JN4fw6tZpuPIUCWs2ipt+ddy6iU=;
        b=HRA7QkSHJgb8214lFqGi7mjqKmFWFBxOaTXGnAeRMco+qHet1hpDLIdUEw5Ps99UGr
         Byqf6mGWsAZH6w5VrKdaX7e4mccnrOJAWbEyqt0sMeERTE5h30D66wLVYaLYaoAyire4
         2ZZcRIvXuwhNENtVBxXUqPmjAgOVXknydmNUypkea6T3AEYIdrPIwVlK61SyvF2RgYA6
         77wE0FyN3FLxrwhXLgShDWj0xUPcl18Frj5hp8e7FDVDh67P/H2C2HLn/JJ0bN4JBdFo
         SYwq9LOfSi1ERXdqCNSaFwX1Q5FdlcxxN2Iyqt4wX6VTLoHJ49ACaT2Mkzqy7KWYX23o
         ANZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798882123; x=1799486923;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tO0CSYxl789z8k/7JN4fw6tZpuPIUCWs2ipt+ddy6iU=;
        b=AVO7tqO64UzXnju1DM96Ass6BlsovrJjxNp/8y3od9HMHTK9+Fj/Sd5zVIV4l7TghA
         aOpVoh8VLE9a6V4mLC8z7dSy9qHHfJflcIdPrmQaB1z5X7Ze3Bgr3JDRleN+CmzS1iia
         RSFNRUVau2OYqCzudbzIxW1/pYp4nzqPqEZxIMpKaPEwO3XUSiPrsVR6ZkHBZ9PKWN2H
         02Te38sRBzNyulc9C1FTcn0JadCBB7F9Igak9zFUEMMigf0SJ+x56u5oQARpXCLUQm5q
         lQ2WSBLY9xdVEbtbmqAbjWOtoM1Ews9R721ZYJJHGkXP+4LZlbzSUN1kmg+5FQz88kkS
         E9dQ==
X-Forwarded-Encrypted: i=1; AL+hErFgPNUiB/Of2s1gu1CyJFz69IQdSksz211bLAF5lkKieq9sXxXVBHPI51AGkKNems8f0HI2ZMM=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/o6vVHQ/dXJCWIsFzHmANhjyE3kMMEgo5JGV/bmXwtn194XmQ
	ZOnJqu6QaGZg8eloDDZGfrSSH4frsFalUjYrgSnPewReNiPUxKd++Dri
X-Gm-Gg: AZFdTZcSojtrVJURaiectek1Aj6dEbBy/Btv03wP/Tm/4Y6HI+bHE6Q2oqCH7aqxAzF
	ksM+VmJpu1As2Qs1hZ03OXaJqxax471AAW6GWS8XFhvMgFf9e3Zhw7TNmAGFZYxuZmQBhEhyzXO
	zznEWxdFxEMtq/FZZKCDmvCMbv8CyA+corhbXI4AJFyz8JZTaSnNFby6WieWMt8voyptkqhOZWk
	siAQUlm8qfNVCxIu8C3xIDFDCv8Ukx9gAURwUQ942oqVebFkCJqQE+oU3hlXFNulXBJ4425pYsQ
	5fj6cSxSFs1oQswVGKS0ZGjlu/DVrCsjdueLF0zPPQ7lscYPalL82ehKEDCNTDiHCZOUicqBRe+
	36WLpJc56ydCXl8E7kPeFZ/LihWbnh7Dafiw1c/4oHMa3rMbkmFvGbSJv+eTeMRWBfnZSq5Vk8X
	RaPonrpcYlD4WWjFaLJXN4ye6iNgIvHPzTjG8SGgUVyXYnSi4fUSmDJkQYRm6Pc6czrj1L7Yzh1
	UUu6JUpqHAp09H4SjA8CDCNBh+PQkyyjscCld4ziSC5nXcdTCnrZ9a8TvTr9phQPX0oXzlKMwdA
	T8TOg+ZCOFiob0t2VitmsNSaLPhB8JMYlbiipCjzFbzd0emc9NbAckjGH+VfS+Dg1p/T5eq6gmW
	qKqFPC+lQD6FXLHHAJTR8HzdUTCBySaFbEaAeZ8REI0csJt2mG3Kp4919MZbpBttY1dwpJPxzJx
	C0U8SFiYPCfn3wceU6X/5aWWGip2jvUmlvZ1xAbMWT
X-Received: by 2002:a05:7300:a90c:b0:386:9f89:aa80 with SMTP id 5a478bee46e88-38b142e5dacmr52120323eec.0.1798882122971;
        Sat, 02 Jan 2027 01:28:42 -0800 (PST)
Received: from mini.taild15e12.ts.net ([2804:14c:55:497e:24f6:c3d:5912:f4cb])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm111885425eec.16.2027.01.02.01.28.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 02 Jan 2027 01:28:42 -0800 (PST)
From: Gabriel Rondon <grondon@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Maxwell Doose <m32285159@gmail.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 2/3] iio: imu: kmx61: take the lock before checking ev_enable_state
Date: Sat,  2 Jan 2027 06:28:32 -0300
Message-ID: <20270102092833.58448-3-grondon@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270102092833.58448-1-grondon@gmail.com>
References: <20270102092833.58448-1-grondon@gmail.com>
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

kmx61_write_event_config() compares the requested state against
data->ev_enable_state before acquiring data->lock. Each axis has its own
event enable attribute, but all of them share ev_enable_state, so two
concurrent enables can both pass the check and then each take a runtime PM
reference.

Only one reference is dropped on disable, as further disables return
early, so the usage count never goes back to 0 and the device no longer
suspends.

Do the check with the lock held. The runtime PM reference has to be taken
before the lock, so drop it again if the event is already enabled.

Fixes: fd3ae7a9f21c ("iio: imu: kmx61: Add support for any motion trigger")
Cc: stable@vger.kernel.org
Signed-off-by: Gabriel Rondon <grondon@gmail.com>
---
 drivers/iio/imu/kmx61.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/iio/imu/kmx61.c b/drivers/iio/imu/kmx61.c
index 30c173e..8c1826b 100644
--- a/drivers/iio/imu/kmx61.c
+++ b/drivers/iio/imu/kmx61.c
@@ -920,9 +920,6 @@ static int kmx61_write_event_config(struct iio_dev *indio_dev,
 	struct kmx61_data *data = kmx61_get_data(indio_dev);
 	int ret = 0;
 
-	if (state == data->ev_enable_state)
-		return 0;
-
 	if (state) {
 		ret = kmx61_power_on(data, KMX61_ACC);
 		if (ret < 0)
@@ -931,6 +928,12 @@ static int kmx61_write_event_config(struct iio_dev *indio_dev,
 
 	guard(mutex)(&data->lock);
 
+	if (state == data->ev_enable_state) {
+		if (state)
+			pm_runtime_put_autosuspend(&data->client->dev);
+		return 0;
+	}
+
 	if (!state && data->motion_trig_on) {
 		data->ev_enable_state = false;
 		return ret;
-- 
2.56.1

