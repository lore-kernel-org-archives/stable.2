Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798025089;
	b=HzdmlxkhuBwzY2HshJos0NgBtkaswdS1pWoEOIs/O8iJL6+BdQeMTBXgf9dmqCqkCcY1
	 ZSZ4QU8HzisRkqnJuwFHBgrtB/Gs82WGv5VjdHNaemrkxdxPLoC6E48KAD6O0wk9woRlw
	 /CsOgqshwm8CEZIotmqkzDBC+dUi7odB5ZEyo6eZszd0SryDX789VXRuVftz4gsUwGj4b
	 4gwOabhih1DuD9t4n+LSSX0Yrq6pJfY+CblFVS3vpGyBkLTlSFGzG74PF9QGi9XK2Ds+d
	 S9r5HDmqzogQ4C2LGk0We4wlI920fLAYpOvfGtNiZm2d6ACaa2et/X7TiKddxR30GDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798025089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=P79PH7cXvalyeMwbPG3ISoaBee0ik3OPCCsJACziF1c=;
	b=5Wkba2Z7YqeJcFkUA0MivylWUeWLY5mMoeTM0mVxXskyF34DABQzWfbp8kP8UYbZpiQ8
	 NyStJ9YHTokSaEj6Iidl0r8wCShxlmwPGIk0euX28eEF9ff2r+YJGIuYf//NxH5SKkREe
	 thKhymmpv9SodXbya2rLw1kqCdtrwXZ0fAnRs7qheOPyejpL7IIEgf6fA4UjbHcRPGoIc
	 bTv5QdXVLt08LfR8kfaNZcnwyxFpl/fopRoioaEsSptHV0YoqygcgU2Zgtl6Ebfq2w/pl
	 RllRvISlfJtgD/gqR7Bt7ZE4QqaCDX8BOWfWb3x/OhS81tw0T3ea/NZtS1jVfTsysnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CNOnHd97;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E555606A31A
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 11:24:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E555606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CNOnHd97
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c56bf0629c1so342013166b.1
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 03:24:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798025087; x=1798629887; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P79PH7cXvalyeMwbPG3ISoaBee0ik3OPCCsJACziF1c=;
        b=CNOnHd973gjhc4kjSdzBKyu8fMgivqRYJtNJvCqgfYkpBwsYyaseNg/HMDYe1ttw5u
         P3QCn2+VvZPXn1cYOxGdGBp6WiyoCkBXoRvwJ7nBNnj6t8/raCljB5zxXHD+VFVsP4lJ
         BAT6q8Bk0cmL4uLMciLFJc8oWXAdNI0Stw4sOQbQeuJHUYpgc+IcDgwklkKml4fpiKOQ
         zNJbAtK2xyYc64u2sqPJwHUlvALh0sd6G0OKN2sGlsq0o+ZSCXOS++QOpBtBiv/O62HA
         wfQs9Qh9qdJ7Dgnd8L/xOXL+5XW1EFkoL3VIbBPlujpPDK59jjNxhRmPITonfxfJhEzz
         oK7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798025087; x=1798629887;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=P79PH7cXvalyeMwbPG3ISoaBee0ik3OPCCsJACziF1c=;
        b=FTGVxcntDU3Zqtc2ldlrUAcKX8g60BLjMF4nmxI3TehF9v+hsh8NdYIMl0nyN7hZ/W
         Y3X8OjsSz3Wr1LN+chAzZAHnJYQvAuO1ItvcKDsACGxqO+tw4KMHYh0j4LJQbEJfMufR
         jvmcTG5q7g6AE4qH2HT/C3FMpciYlNxECq+POggvOwH3rBqa0YG4ffkdUSlM14lc5D/+
         qMbKYCRtRfHz/yWlsZpuAgMA06KPq6Eut4hEZ9YysEy0EwOGqvU7fTG2scI9OcNfsl7U
         1U5ouMxLAcC5zXNucvjvNxyhdvN17j80u7LlnT97Y0FIe2GLyuY1Qb7myJH1i+DpKb0m
         t6rg==
X-Forwarded-Encrypted: i=1; AL+hErH9b7u8+wTtrCaFDQ3m5QSkld52EG81Jwa2ORWEHimdiaPORrASEgPKsSaiHriq5vIp9ii5X6w=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMyT6YiXA2O+GQNrLbiDOGl6Shd63gEkET/BUMYFVHLGv94SB+
	PIFbq+w1/Wa/cPGznyetbrlweUjy5HIZ9Qq9LgT/C6UnMWsAgK1rBrCu
X-Gm-Gg: AZFdTZcwiuWQ7oTbxx9F9dyKMC3mF+aL2flMlMd4wWzHckSQ6lLMwzf4QIHXnBqEEeP
	smltd6yptFWGc8Pz9Lgx1wecOPqJHvfAJFhA/qpj+SgwvJYM0aBKUiUwrcJ1b/GoAhKGgV+IYkz
	mkjnLqRrSbVLVW3KrsOjFRnw0mIowZBfpcZKHcJI+X6DycrbsRCOXNdtlyiluhiYAItXUBYp6Rc
	uLjdDKFBCKzwOCpOX1M1HqUlci+OoanX4ZGmng1ReqA97wgRlSgpa6slnDBFbu7kQsG4Z1fI35V
	E5Wlx5UXsdiuAfRtmZp3pbYm2rmiScnoP6sk2/b1xd1bbiQpdj+BIzJQRMv6HtGjNME17NxM9Xk
	VhFnSR6vtQiVyhDSWoLUhBu3KCBmps6Bza3CAYGNoK6N6g7QtdhxaWkxd28lT28BC/61Ylr9YHO
	YVbZICQWVKzFt7bIkn4tilnZxYebMVv64OLdNIfh0LU/hd2+9oUaZxVTgxwBlPKj4qxGyYLt7QN
	0/UrTLwUnRJRg69LqcUAsR8VWxm2KC5e0/320qaYSn7tRX9SDZt4NoY3/SFnjFGGClCPvc7d8Ax
	QoJPSZreIUCWAeN587uRdc0N9SmpiWemF0Oy0nZHckhzsfkU+jXRAw9HAAIHbkJuaMnacIRpsWE
	hos6mzdQZUpmCFBpLuWul4reVIFbfnj/DMPgYgWxtX6U=
X-Received: by 2002:a17:907:86ab:b0:c54:e227:3f69 with SMTP id a640c23a62f3a-c59e1367d37mr420377266b.23.1798025086657;
        Wed, 23 Dec 2026 03:24:46 -0800 (PST)
Received: from MacBookPro ([193.69.138.50])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a7739e0sm323733666b.86.2026.12.23.03.24.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 03:24:46 -0800 (PST)
From: Vegard Hagen <veghag@gmail.com>
To: linux@roeck-us.net,
	jdelvare@suse.com
Cc: linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	yahoo@perenite.com,
	jerome.tollet@gmail.com,
	brian@bmak.me,
	Vegard Hagen <vegard@stonegarden.dev>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] hwmon: (it87) Select register bank 0 on IT8613E
Date: Wed, 23 Dec 2026 12:24:10 +0100
Message-ID: <20261223112410.48011-2-veghag@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261223112410.48011-1-veghag@gmail.com>
References: <20261223112410.48011-1-veghag@gmail.com>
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

From: Vegard Hagen <vegard@stonegarden.dev>

The IT8613E has three register banks, selected by bits 6:5 of register
0x06 [1]. The driver only uses registers in bank 0, but never selects it.
It therefore only works if the BIOS leaves bank 0 selected. The BIOS of the
Hardkernel ODROID-H5 leaves bank 2 selected. The chip ID register then
reads 0x7f instead of 0x90, and the probe fails with -ENODEV without a
message. No hwmon device is created:

  it87: Found IT8613E chip at 0xa30, revision 12
  it87: Beeping is supported

Select bank 0 before accessing the chip, and restore the previous bank
afterwards in case the firmware depends on it. Do this in the same places
where SMBus accesses are disabled and enabled again.

With this change, fan2_input on the ODROID-H5 reads about 1230 RPM. This
matches the value read directly from the tachometer registers, and the
BIOS setup shows 1243 RPM.

The problem was found, and the fix written and tested, with the help of
Claude Code, an AI coding assistant.

[1] https://github.com/coreboot/coreboot/commit/dd5676e6e5a5

Fixes: 600a85f556b7 ("hwmon: (it87) add IT8613E support")
Cc: stable@vger.kernel.org
Signed-off-by: Vegard Hagen <vegard@stonegarden.dev>
---

v2: Changed the bank mask from 0xe0 to 0x60, as pointed out by Brian Mak.
    Added the source for the bank bits and the fan speed shown by the BIOS
    to the commit message. it87_temp_is_visible() is fixed in patch 1.

Tested on one ODROID-H5 (Intel N300, BIOS 1.02), with it87.c from mainline
built as an external module on Debian's 7.3.4 kernel, because I have not
booted a mainline kernel on it. devm_kzalloc_obj() was replaced with
devm_kzalloc() for that build.

- Without this series: no hwmon device, 3 of 3 module loads.
- With this series: hwmon device and fan2_input between 1207 and 1214 RPM in
  20 of 20 module loads, with another process trying to read the sensors in
  a loop. The bank register is back at its original value (0x42) after each
  unload.

I don't have a datasheet, and I only know that the IT8613E needs this, so
FEAT_BANK_SEL is not set for other chips.

This conflicts with "[PATCH v2 0/9] hwmon: (it87) Add IT8696E support, MMIO,
and fan control fixes", which adds functions with the same names around the
same calls. I can rebase if that series goes in first.

 drivers/hwmon/it87.c | 68 ++++++++++++++++++++++++++++++++++++++------
 1 file changed, 60 insertions(+), 8 deletions(-)

diff --git a/drivers/hwmon/it87.c b/drivers/hwmon/it87.c
index 822d59a..08a2c00 100644
--- a/drivers/hwmon/it87.c
+++ b/drivers/hwmon/it87.c
@@ -221,6 +221,10 @@ static bool fix_pwm_polarity;
 
 #define IT87_REG_CONFIG        0x00
 
+/* Register bank selection, on chips with FEAT_BANK_SEL */
+#define IT87_REG_BANK          0x06
+#define IT87_REG_BANK_MASK     0x60
+
 #define IT87_REG_ALARM1        0x01
 #define IT87_REG_ALARM2        0x02
 #define IT87_REG_ALARM3        0x03
@@ -340,6 +344,7 @@ struct it87_devices {
 #define FEAT_FANCTL_ONOFF	BIT(23)	/* chip has FAN_CTL ON/OFF */
 #define FEAT_NEW_TEMPMAP	BIT(24)	/* PWM uses extended temp map */
 #define FEAT_11MV_ADC		BIT(25)
+#define FEAT_BANK_SEL		BIT(26)	/* Chip has multiple register banks */
 
 static const struct it87_devices it87_devices[] = {
 	[it87] = {
@@ -529,7 +534,7 @@ static const struct it87_devices it87_devices[] = {
 		.features = FEAT_NEWER_AUTOPWM | FEAT_11MV_ADC | FEAT_16BIT_FANS
 		  | FEAT_TEMP_OFFSET | FEAT_TEMP_PECI | FEAT_FIVE_FANS
 		  | FEAT_FIVE_PWM | FEAT_IN7_INTERNAL | FEAT_PWM_FREQ2
-		  | FEAT_AVCC3 | FEAT_NEW_TEMPMAP,
+		  | FEAT_AVCC3 | FEAT_NEW_TEMPMAP | FEAT_BANK_SEL,
 		.reg_pwm = IT87_REG_PWM_8665,
 		.num_temp_map = 6,
 		.peci_mask = 0x07,
@@ -652,6 +657,7 @@ static const struct it87_devices it87_devices[] = {
 						     FEAT_11MV_ADC))
 #define has_fanctl_onoff(data)	((data)->features & FEAT_FANCTL_ONOFF)
 #define has_new_tempmap(data)	((data)->features & FEAT_NEW_TEMPMAP)
+#define has_bank_sel(data)	((data)->features & FEAT_BANK_SEL)
 
 struct it87_sio_data {
 	int sioaddr;
@@ -688,6 +694,7 @@ struct it87_data {
 
 	u8 smbus_bitmap;	/* !=0 if SMBus needs to be disabled */
 	u8 ec_special_config;	/* EC special config register restore value */
+	u8 saved_bank;		/* Bank register restore value */
 
 	unsigned short addr;
 	const char *name;
@@ -986,6 +993,51 @@ static void it87_write_value(struct it87_data *data, u8 reg, u8 value)
 	outb_p(value, data->addr + IT87_DATA_REG_OFFSET);
 }
 
+/*
+ * All registers used by this driver are in bank 0, but some BIOSes leave
+ * another bank selected. Select bank 0 and remember what was selected.
+ *
+ * Must be called with data->update_lock held, except during initialization.
+ * Must be called with SMBus accesses disabled.
+ */
+static void it87_select_bank0(struct it87_data *data)
+{
+	if (!has_bank_sel(data))
+		return;
+
+	data->saved_bank = it87_read_value(data, IT87_REG_BANK);
+	if (data->saved_bank & IT87_REG_BANK_MASK)
+		it87_write_value(data, IT87_REG_BANK,
+				 data->saved_bank & ~IT87_REG_BANK_MASK);
+}
+
+/* Undo it87_select_bank0(). The same locking rules apply. */
+static void it87_restore_bank(struct it87_data *data)
+{
+	if (has_bank_sel(data) && (data->saved_bank & IT87_REG_BANK_MASK))
+		it87_write_value(data, IT87_REG_BANK, data->saved_bank);
+}
+
+/* Must be called with data->update_lock held, except during initialization. */
+static int it87_start_access(struct it87_data *data)
+{
+	int err;
+
+	err = smbus_disable(data);
+	if (err)
+		return err;
+
+	it87_select_bank0(data);
+	return 0;
+}
+
+/* Undo it87_start_access(). The same locking rules apply. */
+static void it87_end_access(struct it87_data *data)
+{
+	it87_restore_bank(data);
+	smbus_enable(data);
+}
+
 static void it87_update_pwm_ctrl(struct it87_data *data, int nr)
 {
 	data->pwm_ctrl[nr] = it87_read_value(data, it87_reg_pwm(data, nr));
@@ -1048,7 +1100,7 @@ static int it87_lock(struct it87_data *data)
 	int err;
 
 	mutex_lock(&data->update_lock);
-	err = smbus_disable(data);
+	err = it87_start_access(data);
 	if (err)
 		mutex_unlock(&data->update_lock);
 	return err;
@@ -1056,7 +1108,7 @@ static int it87_lock(struct it87_data *data)
 
 static void it87_unlock(struct it87_data *data)
 {
-	smbus_enable(data);
+	it87_end_access(data);
 	mutex_unlock(&data->update_lock);
 }
 
@@ -1071,7 +1123,7 @@ static struct it87_data *it87_update_device(struct device *dev)
 
 	if (time_after64(get_jiffies_64(), data->last_updated + HZ + HZ / 2) ||
 	    !data->valid) {
-		err = smbus_disable(data);
+		err = it87_start_access(data);
 		if (err) {
 			ret = ERR_PTR(err);
 			goto unlock;
@@ -1178,7 +1230,7 @@ static struct it87_data *it87_update_device(struct device *dev)
 		}
 		data->last_updated = get_jiffies_64();
 		data->valid = true;
-		smbus_enable(data);
+		it87_end_access(data);
 	}
 unlock:
 	mutex_unlock(&data->update_lock);
@@ -3773,14 +3825,14 @@ static int it87_probe(struct platform_device *pdev)
 
 	mutex_init(&data->update_lock);
 
-	err = smbus_disable(data);
+	err = it87_start_access(data);
 	if (err)
 		return err;
 
 	/* Now, we do the remaining detection. */
 	if ((it87_read_value(data, IT87_REG_CONFIG) & 0x80) ||
 	    it87_read_value(data, IT87_REG_CHIPID) != 0x90) {
-		smbus_enable(data);
+		it87_end_access(data);
 		return -ENODEV;
 	}
 
@@ -3846,7 +3898,7 @@ static int it87_probe(struct platform_device *pdev)
 	/* Initialize the IT87 chip */
 	it87_init_device(pdev);
 
-	smbus_enable(data);
+	it87_end_access(data);
 
 	if (!sio_data->skip_vid) {
 		data->has_vid = true;
-- 
2.54.0 (Apple Git-157)

