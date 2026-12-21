Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.109
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797845499;
	b=gXGxXCB4QhhFQ+v3fZT1gx+vbqr/hgkxdkX17B2zecdNq/IvwBgwGYrCsvLHwsYjv8Gw
	 Uei18knEDedvhzOQa3XBmpU39/wbX/5EwXtsNIie+o3pLc0iMixoJbuTYRZXihX6T0mOO
	 541d9QGkGpHnU7rkegkURH4FjlXNMiYte9zorWJlfXnFnyfXddBaBuPxmx/yvH4UhmNJF
	 CEFZOXXcuXEydxYgUce5rjLXb07YEPCTl+JNFONG8XRZJedoG8aZRQb0/VvGKcCUFaZAl
	 ZdEzwsdndSZ9iZkW80n0ePZRveg9Q+A/Irbvur2In0LmaGViXaw55HviBdw9qWuyMNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845499;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=Ox4Ouz3rQ8DM3WSEkJLajMEEXkCnl4bB4iasWS7Pa5o=;
	b=4GSklOd2UqKR/QCarS1amRUdf+C3vtoaSOF+6GM11Ewb2+Bobwp2e/M9ifvlfSUkTYot
	 0jOHT4HkSKB1c59aFpnX3VcpDnWfzsqynt2Yd+Exlvw+dieTMCzj+zMotF/YDGvZ4KOPh
	 qtyiJM17jIwOZAHU0I5yQRMlQot6JXdZKgbUfxtVtp+GlxiHGezEPfWpvRqmqoifbuT8D
	 S0eNrFypeJ38yE5NoQQ360I11PUqBlH4Ob3w/qa0EbGufcsANJH8LRO85eiqz2kLxGCZq
	 QaiiewfP73ILRe8vKsV2QxCZCzm70+c7XAQy2ycw7lg+QcDAA34TpRl+49zCejVD/fQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bmak.me;
	spf=pass smtp.mailfrom=bmak.me;
	dkim=pass header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=PoK5VOZG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.109
Received: from sender6-pp-e109.zoho.com (sender6-pp-e109.zoho.com [165.173.180.109])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2817606A31A;
	Mon, 21 Dec 2026 09:31:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2817606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bmak.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bmak.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=PoK5VOZG
ARC-Seal: i=1; a=rsa-sha256; t=1797845381; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=fPCbcyfk7O3+wxkQWmp2eDb2Rv8zgMKZvBQw2EmbaycnOk6AjzeS9YGSu9rOcLlmoEvSyzTHzp2wNn9DpFkjg5Cu8eXCs9dBthuK67eeCraCoFeZl5HiW38+UdQqnHKv+qQLrMMLtRQAoUYxmA7srVgTGoG1ZvXo+oCkr36WNMc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797845381; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=Ox4Ouz3rQ8DM3WSEkJLajMEEXkCnl4bB4iasWS7Pa5o=; 
	b=N94cN9jo6kcxOxRmasrFAagQYAAHhyPhj794eMrc+gidnCd1uuOh7/5/jIG/9USLaEMPguQGfaBpiOA80TvPegmh4J4q6jsZLHa9gMTtvV+74xLffm1dyWILVz905jTEX6aqQcFGld+wh8q9UAzSK+1C4ZutAp8aSHSsnJwlQZ8=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=bmak.me;
	spf=pass  smtp.mailfrom=brian@bmak.me;
	dmarc=pass header.from=<brian@bmak.me>
DKIM-Signature: a=rsa-sha256; b=PoK5VOZGTVB2SFZR2t/2tRtfpdflpy8hcBTG/YiC8OQpcHp5r5sRpSzuP3rktSBshZ6ZDNZDSXQW3M6eIKVaW3Ok9IuU/j5Wl3xlKSO+X7JUlAbQuuMmSUrOimTP2N5fXGKCbW4CwnLYu26riOnWV9INVF3Ed4HeeKX8akYiU7Q=; c=relaxed/relaxed; s=zmail; d=bmak.me; v=1; bh=Ox4Ouz3rQ8DM3WSEkJLajMEEXkCnl4bB4iasWS7Pa5o=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797845380976810.2867087347713;
	Mon, 21 Dec 2026 01:29:40 -0800 (PST)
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
Subject: [PATCH 2/9] hwmon: (it87) Read temperature sensor types in probe
Date: Mon, 21 Dec 2026 01:28:22 -0800
Message-ID: <20261221092829.1053733-3-brian@bmak.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221092829.1053733-1-brian@bmak.me>
References: <20261221092829.1053733-1-brian@bmak.me>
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

