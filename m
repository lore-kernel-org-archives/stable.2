Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.119
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797891457;
	b=GrCHhEHfmsZY1FzN4Zqy8TtalSiDa/X2d8Gz61rQcKQnBJRS4QLVdnKZAFFCVk+u2n0T
	 X+BZuuvTodhbhmaosYu3cDI1QacDbkLFDTFzZI4yIN3Q3y74HFQzqKMJwdH9f1/TVSsW1
	 jj67wc5JUl9WgQYXigbLex6jqGf6tNXrM00NABqw4YJK1PEVWg3BIfFF31415EneAKUFJ
	 jYSCmpxjyhJ5ssCB797zyqQBVT3Vk3TE7CjENJGmTnuvblqL0x100U57KLHpcTvZ9oujE
	 QBjbyMjIEzA2hFgMEc/iIWmmqSeTT+cV/WcgbEIAsxW8sxsAkbWxlb1y0GmEjQg0znA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797891457;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=Ox4Ouz3rQ8DM3WSEkJLajMEEXkCnl4bB4iasWS7Pa5o=;
	b=GLBjGFwgVssg+suH6mr/EHVD5GSw3f98KGifoqgwRUvPaK3W6a9QoksPmjg+anuakpUR
	 o48eDQBrfXQ18x3Ji7TDvr5217IUTxu+y4YZ184v6Ooq2MbLmfFxltd89CpqVdIfDTpFK
	 Z6biJZa2QvrFRmfOcSQAoMmDiVE/QiU8sUoobtYKaMJiPf84VXnE9U92S4ZMtOFJYuaX/
	 Qe5pR9Toif+My+so5Cvv78K6SVqERPPjaX+lDHj6Xgj11hwh7T6zQJMehp7v6bYCNTbZa
	 2ld5obzac/U1DxP7s2Er+eCgNXsa7dDnzH4hj1fXo8HUIVTl4tfTfJ/prZRaDfjzyaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bmak.me;
	spf=pass smtp.mailfrom=bmak.me;
	dkim=pass header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=FNP2XL4l;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.119
Received: from sender6-pp-f119.zoho.com (sender6-pp-f119.zoho.com [165.173.180.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D31FE606A31A;
	Mon, 21 Dec 2026 22:17:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D31FE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bmak.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bmak.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=FNP2XL4l
ARC-Seal: i=1; a=rsa-sha256; t=1797891367; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=FHWzmR6BGFTNvr4TvWgaa6v5bhKRJgyY93wW0Zdk7DRmGzsbv9C70zzr8exOz5orCin+hyq6PcYHuQb26NHm5lBvvGOkPOD/gKVWkUhGn2xzsEw539F8HNjrlFHhX699aoK+gW2rT79jaE3hut0LkWMqcl9m5eqSqeCDdXXOe88=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797891367; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=Ox4Ouz3rQ8DM3WSEkJLajMEEXkCnl4bB4iasWS7Pa5o=; 
	b=NLGdDpdFKWus+Zi96xdmX7HBXGgLpPSlACf5iglBPWCI4rxpogsoZz2J62RpxWLHWJ4iQUfgjGOv2J3OH2qs4gw/0lL3DfYHi0oynnRUgbE9BjY9pptk6qyafEs575CN48LPwiCjJevpVWu6HF1uAR0Y4epACl80o0QZQbLsomY=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=bmak.me;
	spf=pass  smtp.mailfrom=brian@bmak.me;
	dmarc=pass header.from=<brian@bmak.me>
DKIM-Signature: a=rsa-sha256; b=FNP2XL4l/4fiuMZ5AVUiDFOs72TbUEYKNa2SWveAtMKUzzN1kV21n8Qhi0s3JZOKrQ7R+75YSBI25nAshs2xEVZt9S+BH9zWxx1/6OBQvQJwe0xmsHbi6hm/el1AFqkqronheKGDx4vVVuPGmZBhqsaYjFl/uPOBdPehFLB8cfs=; c=relaxed/relaxed; s=zmail; d=bmak.me; v=1; bh=Ox4Ouz3rQ8DM3WSEkJLajMEEXkCnl4bB4iasWS7Pa5o=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797891365252514.1164511354375;
	Mon, 21 Dec 2026 14:16:05 -0800 (PST)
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
Subject: [PATCH v2 2/9] hwmon: (it87) Read temperature sensor types in probe
Date: Mon, 21 Dec 2026 14:15:35 -0800
Message-ID: <20261221221542.12374-3-brian@bmak.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221221542.12374-1-brian@bmak.me>
References: <20261221221542.12374-1-brian@bmak.me>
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
index e72271800f7f..c205353b8bd1 100644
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
@@ -2585,11 +2586,8 @@ static umode_t it87_temp_is_visible(struct kobject *kobj,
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
@@ -3741,7 +3739,7 @@ static int it87_probe(struct platform_device *pdev)
 	const struct it87_devices *chip;
 	int enable_pwm_interface;
 	struct device *hwmon_dev;
-	int err;
+	int err, i;
 
 	res = platform_get_resource(pdev, IORESOURCE_IO, 0);
 	if (!devm_request_region(&pdev->dev, res->start, IT87_EC_EXTENT,
@@ -3874,6 +3872,12 @@ static int it87_probe(struct platform_device *pdev)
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

