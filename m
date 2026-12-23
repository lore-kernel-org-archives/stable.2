Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.119
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798057921;
	b=MxfbWQvBumfCf6GCNXMRfl+z0CfsOCq0B1zjgCz6bAX3gEtBzDTu819ZuT4q02kZRFr0
	 uFwm8milDZLgYnMQv1HFGbMFm/kM9uAgCYGI03c7t8DkCZh4aX/vlsHWYJn9OgbRzSuBl
	 7UoTNsSLRM4TiUK2QLQn5HS2l9iWMS8F6cL6+s4TFg5NqzZTNRwmawLblC/spG1SsbNWc
	 4igXQEIjxrX38kZLkNqOPlgAFI7lVhZcSGQqxmflkQGWT/8I1zZfUGXFVXbRgmiZxqU4T
	 4hNqXAeV8x9+dr1cBFCldA8kZCLhqLEdTKuuj0Wat9FlkKxVOlp0qxGDP1us/XvjCNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798057921;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=ZSuHFJEKJRkVGXHDTxW221z4a2UmJmlrxJq3/RPmPzw=;
	b=QGy8tPabjafqS8ewAvyNgGKcotuFc9hfqs/EwDzWGCRjdaVZSLCzHNZY1NOoP5iVJBzu
	 HEzl62DdhhV/JtGPuaQOtz73nznw02ZoG+ap7lHq9tVG9Nip5ZQMOEoTDUNinj0+7n5iM
	 nBmg5Jq/OKVXagP5dtL0YK+UHdWBzjHwMCgU7L1hTwJyaEnO4CrrWM+OyMJta/zpKDMpk
	 ZTXwea8SgG6SgFCJEw7ORuXwQnYuRYjcp+gynfzrycqD+IGB2gGFkmjsqnFYy4SY1kJpR
	 EsbM3Dcl83ILeAOcPUzPGiK8zzIfLpa9jM0CIz2bHCxy40RPgbrZTCaRjlBckRz7Sxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bmak.me;
	spf=pass smtp.mailfrom=bmak.me;
	dkim=pass header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=B8qkigZ+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.119
Received: from sender5-pp-f119.zoho.com (sender5-pp-f119.zoho.com [165.173.182.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6C22606A336;
	Wed, 23 Dec 2026 20:32:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6C22606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bmak.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bmak.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=B8qkigZ+
ARC-Seal: i=1; a=rsa-sha256; t=1798057820; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=YvghLgcYFu8/AL+ogRh1i7E/wLW6nlZ0tMZkkKKmmnvst0bhX5kLaROzf/fosM1/7D5/0fnXkISeizSH/9h0Q6DmSzhQsl0EJYwMo1JJ/DpwCK+sWH+DVmNy+SWsq0qApJGcjo5wuQ0VGxD9iwsfOOCK4F0akU1h26Y9ZTtnRQE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798057820; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=ZSuHFJEKJRkVGXHDTxW221z4a2UmJmlrxJq3/RPmPzw=; 
	b=ipLQjHmJoEDQkBd/jLttsvYt0PQzRZhLJlcIpUkTxIvdykIXC0VxTEUFfKHE0J/lydJQOGzY7neom7lqVRlp9J8qGlb2QAUwLS7M+gC1+4yveH5LyToJS9XwDuD4wWny13XB15pFarbREiqB9RN1VqGFjhr86l7Nw9XQes9p7FU=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=bmak.me;
	spf=pass  smtp.mailfrom=brian@bmak.me;
	dmarc=pass header.from=<brian@bmak.me>
DKIM-Signature: a=rsa-sha256; b=B8qkigZ+2pWVT143DP0RAf/8pe/wXbj5u8cLs9WGLl0uZa29nuQUfGUcCjD6vZCvCbgWazCUhH0SSUid+Fgu63FNILYJqdgF0vsRUIbeGQzHGl8+eVZd77T6TDDPX5rgLldQwuM+2lA5VqQeX/hSuRZB4Jr0QBKgKOWQA9sPSE8=; c=relaxed/relaxed; s=zmail; d=bmak.me; v=1; bh=ZSuHFJEKJRkVGXHDTxW221z4a2UmJmlrxJq3/RPmPzw=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 179805781840224.64668101930306;
	Wed, 23 Dec 2026 12:30:18 -0800 (PST)
From: Brian Mak <brian@bmak.me>
To: Guenter Roeck <linux@roeck-us.net>,
	Jean Delvare <jdelvare@suse.com>
Cc: linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Frank Crawford <frank@crawford.emu.id.au>,
	Brian Mak <brian@bmak.me>,
	stable@vger.kernel.org
Subject: [PATCH v3 2/9] hwmon: (it87) Read temperature sensor types in probe
Date: Wed, 23 Dec 2026 12:29:15 -0800
Message-ID: <20261223202922.1968227-3-brian@bmak.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223202922.1968227-1-brian@bmak.me>
References: <20261223202922.1968227-1-brian@bmak.me>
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
X-ZohoMailClient: External

On some chips, SMBus accesses need to be disabled while the driver
accesses the chip. Since commit 6593eac89920 ("hwmon: (it87) Add support
to detect sensor type AMDTSI"), get_temp_type() reads the sensor types
from the chip instead of using cached register values. When the sysfs
attributes are created, it is called after SMBus accesses have been
enabled again.

Read the sensor types in the probe function instead, before SMBus
accesses are enabled again. This is also in preparation for taking the
ACPI global lock while accessing the chip.

The attributes are still only shown if the type was known when the driver
was loaded.

Fixes: 6593eac89920 ("hwmon: (it87) Add support to detect sensor type AMDTSI")
Cc: stable@vger.kernel.org
Signed-off-by: Brian Mak <brian@bmak.me>
---
 drivers/hwmon/it87.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/drivers/hwmon/it87.c b/drivers/hwmon/it87.c
index f05fbc8e2f3d..5febc171ba42 100644
--- a/drivers/hwmon/it87.c
+++ b/drivers/hwmon/it87.c
@@ -703,6 +703,7 @@ struct it87_data {
 	u8 has_fan;		/* Bitfield, fans enabled */
 	u16 fan[NUM_FAN][2];	/* Register values, [nr][0]=fan, [1]=min */
 	u8 has_temp;		/* Bitfield, temp sensors enabled */
+	u8 has_temp_type;	/* Bitfield, temp sensor type is known */
 	s8 temp[NUM_TEMP][4];	/* [nr][0]=temp, [1]=min, [2]=max, [3]=offset */
 	u8 sensor;		/* Register value (IT87_REG_TEMP_ENABLE) */
 	u8 extra;		/* Register value (IT87_REG_TEMP_EXTRA) */
@@ -2584,11 +2585,8 @@ static umode_t it87_temp_is_visible(struct kobject *kobj,
 	if (!(data->has_temp & BIT(i)))
 		return 0;
 
-	if (a == 3) {
-		if (get_temp_type(data, i) == 0)
-			return 0;
-		return attr->mode;
-	}
+	if (a == 3)
+		return (data->has_temp_type & BIT(i)) ? attr->mode : 0;
 
 	if (a == 5 && !has_temp_offset(data))
 		return 0;
@@ -3740,7 +3738,7 @@ static int it87_probe(struct platform_device *pdev)
 	const struct it87_devices *chip;
 	int enable_pwm_interface;
 	struct device *hwmon_dev;
-	int err;
+	int err, i;
 
 	res = platform_get_resource(pdev, IORESOURCE_IO, 0);
 	if (!devm_request_region(&pdev->dev, res->start, IT87_EC_EXTENT,
@@ -3873,6 +3871,12 @@ static int it87_probe(struct platform_device *pdev)
 	/* Initialize the IT87 chip */
 	it87_init_device(pdev);
 
+	/* Read the sensor types here, while the chip can be accessed */
+	for (i = 0; i < NUM_TEMP; i++) {
+		if (get_temp_type(data, i))
+			data->has_temp_type |= BIT(i);
+	}
+
 	smbus_enable(data);
 
 	if (!sio_data->skip_vid) {
-- 
2.56.1

