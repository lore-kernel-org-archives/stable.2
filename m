Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798053347;
	b=qg/Mc7CzLwbY4+VAsRphoGwLdi/2/FkFdcAivPvEZW/OGuxJE7Aco6tv4BMvrUQvEgNo
	 s/6OmehZZmmjEijX04KLnjCe8ZvzvszVnWqhtTAgpf1BWruxuIvw1PApHpxp1pxdElOKX
	 PZ3LSGM4UP7e9ogxJK3AMVLauQRfLy52OFSOWgjnPv/5wthZKbUqwDJvLLcKDaOC8JCp6
	 rkZWZm9R1V+eSGEX/fniLGM2HZ+KKsgzjsY4Zc34P/loyTXJNOjSbGzjFlPDVESK0oNQV
	 0CRrj676Wmyv5d4RJnZN2dQrGTZ0gdt/om7MKrqvYM58hlesnXU8sHGJc8wG4tshxvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798053347;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ZohoMailClient;
	bh=4Lo/QOJ0UIZI0jm7MLT6zK1MAAsH+6+zezbjsfybkSI=;
	b=Se9HGNwqcWUUwatoVxbgIUhgFJ0yKjstvtPoz56j/HCjiqLhNEED6JnL5lYfDEGTFmHf
	 cvxaaIwWyTj36lUzNCxjmOmeVXNnK3TNRdKuOFRYhzY2LoElhmCDV9Hj87OCxYNnhBKH6
	 EsiUt0jI14lR25q/hD+wVB0Y/IHy3YH4Gu06N7ozpV2abPG4Gmxa59zZcbO7bV5fJvBVO
	 56chhQhKCZR6XPvKOv7ogfMVl06ksXrzg76g9SOfoOHLGG9YVnyJNEx4hmqWV51TZKJl8
	 O7RvL7TvY7R4xmvJsmwBorzLCNU2lYGUFJxeja/PhtugsGbQsxojELxRRF+PMc+21eg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bmak.me;
	spf=pass smtp.mailfrom=bmak.me;
	dkim=pass header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=PdlFgXUa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.54
Received: from sender5-of-o54.zoho.com (sender5-of-o54.zoho.com [165.173.182.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC041606A31A;
	Wed, 23 Dec 2026 19:15:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC041606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bmak.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bmak.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=PdlFgXUa
ARC-Seal: i=1; a=rsa-sha256; t=1798053323; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=m9/z3xRuL0a1MhjTSvA6GWp4jLdZkvWHCNLKdfTNhlrQbZ88agiPCbYro+YeVH58ung56OLpOP0qjFJAc2wQ/mXIhputjkE9KrGADNCmghTU70xsWJPbXZnwD6qYK++YdyyldhsZdTUA7UyA0Q+wfbYgeHt6MNJevb3wZOQRmCA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798053323; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=4Lo/QOJ0UIZI0jm7MLT6zK1MAAsH+6+zezbjsfybkSI=; 
	b=OJK/cVcmEJvi8IAk03LQmW+GxhgxrpRUrpvpyePFZxpGYyOY0X9as9zr/yroS+iMAlC/3IA4gJSKO3qZ0IR323Witk6Y5fsIurQiyoak1jYxvj0rEfPkxZ5/0BUfX/2aNEBkI4wJFoPkTCGytr2HWifa2lzQrR0DzM0dUFBekYw=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=bmak.me;
	spf=pass  smtp.mailfrom=brian@bmak.me;
	dmarc=pass header.from=<brian@bmak.me>
DKIM-Signature: a=rsa-sha256; b=PdlFgXUaCw91aPdpoQY2xoK3JVK9pft6pvaTEjfsC80tyAP0V6AeSxxfZA5f00WsGHaqgnC4B5D4Y245atsJGn1UE7DTJVI+G4yPBoGx5pmQZC/sPdCJQpLP6tofLBFiNnWb2QSXmICDMwTb+VYyL26MfuX6tJ4dVP+x3C3rg3g=; c=relaxed/relaxed; s=zmail; d=bmak.me; v=1; bh=4Lo/QOJ0UIZI0jm7MLT6zK1MAAsH+6+zezbjsfybkSI=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798053321095410.2297387093831;
	Wed, 23 Dec 2026 11:15:21 -0800 (PST)
Message-ID: <3515c514-0ef0-42b4-8a95-c9574717efe8@bmak.me>
Date: Wed, 23 Dec 2026 11:15:19 -0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] hwmon: (it87) Select register bank 0 on IT8613E
To: Vegard Hagen <veghag@gmail.com>, linux@roeck-us.net, jdelvare@suse.com
Cc: linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org,
 yahoo@perenite.com, jerome.tollet@gmail.com,
 Vegard Hagen <vegard@stonegarden.dev>, stable@vger.kernel.org
References: <20261223112410.48011-1-veghag@gmail.com>
 <20261223112410.48011-2-veghag@gmail.com>
Content-Language: en-US
From: Brian Mak <brian@bmak.me>
In-Reply-To: <20261223112410.48011-2-veghag@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ZohoMailClient: External

On 12/23/26 3:24 AM, Vegard Hagen wrote:
> From: Vegard Hagen <vegard@stonegarden.dev>
> 
> The IT8613E has three register banks, selected by bits 6:5 of register
> 0x06 [1]. The driver only uses registers in bank 0, but never selects it.
> It therefore only works if the BIOS leaves bank 0 selected. The BIOS of the
> Hardkernel ODROID-H5 leaves bank 2 selected. The chip ID register then
> reads 0x7f instead of 0x90, and the probe fails with -ENODEV without a
> message. No hwmon device is created:
> 
>    it87: Found IT8613E chip at 0xa30, revision 12
>    it87: Beeping is supported
> 
> Select bank 0 before accessing the chip, and restore the previous bank
> afterwards in case the firmware depends on it. Do this in the same places
> where SMBus accesses are disabled and enabled again.
> 
> With this change, fan2_input on the ODROID-H5 reads about 1230 RPM. This
> matches the value read directly from the tachometer registers, and the
> BIOS setup shows 1243 RPM.
> 
> The problem was found, and the fix written and tested, with the help of
> Claude Code, an AI coding assistant.
> 
> [1] https://github.com/coreboot/coreboot/commit/dd5676e6e5a5
> 
> Fixes: 600a85f556b7 ("hwmon: (it87) add IT8613E support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Vegard Hagen <vegard@stonegarden.dev>
> ---
> 
> v2: Changed the bank mask from 0xe0 to 0x60, as pointed out by Brian Mak.
>      Added the source for the bank bits and the fan speed shown by the BIOS
>      to the commit message. it87_temp_is_visible() is fixed in patch 1.
> 
> Tested on one ODROID-H5 (Intel N300, BIOS 1.02), with it87.c from mainline
> built as an external module on Debian's 7.3.4 kernel, because I have not
> booted a mainline kernel on it. devm_kzalloc_obj() was replaced with
> devm_kzalloc() for that build.
> 
> - Without this series: no hwmon device, 3 of 3 module loads.
> - With this series: hwmon device and fan2_input between 1207 and 1214 RPM in
>    20 of 20 module loads, with another process trying to read the sensors in
>    a loop. The bank register is back at its original value (0x42) after each
>    unload.
> 
> I don't have a datasheet, and I only know that the IT8613E needs this, so
> FEAT_BANK_SEL is not set for other chips.
> 
> This conflicts with "[PATCH v2 0/9] hwmon: (it87) Add IT8696E support, MMIO,
> and fan control fixes", which adds functions with the same names around the
> same calls. I can rebase if that series goes in first.
> 
>   drivers/hwmon/it87.c | 68 ++++++++++++++++++++++++++++++++++++++------
>   1 file changed, 60 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/hwmon/it87.c b/drivers/hwmon/it87.c
> index 822d59a..08a2c00 100644
> --- a/drivers/hwmon/it87.c
> +++ b/drivers/hwmon/it87.c
> @@ -221,6 +221,10 @@ static bool fix_pwm_polarity;
>   
>   #define IT87_REG_CONFIG        0x00
>   
> +/* Register bank selection, on chips with FEAT_BANK_SEL */
> +#define IT87_REG_BANK          0x06
> +#define IT87_REG_BANK_MASK     0x60
> +
>   #define IT87_REG_ALARM1        0x01
>   #define IT87_REG_ALARM2        0x02
>   #define IT87_REG_ALARM3        0x03
> @@ -340,6 +344,7 @@ struct it87_devices {
>   #define FEAT_FANCTL_ONOFF	BIT(23)	/* chip has FAN_CTL ON/OFF */
>   #define FEAT_NEW_TEMPMAP	BIT(24)	/* PWM uses extended temp map */
>   #define FEAT_11MV_ADC		BIT(25)
> +#define FEAT_BANK_SEL		BIT(26)	/* Chip has multiple register banks */
>   
>   static const struct it87_devices it87_devices[] = {
>   	[it87] = {
> @@ -529,7 +534,7 @@ static const struct it87_devices it87_devices[] = {
>   		.features = FEAT_NEWER_AUTOPWM | FEAT_11MV_ADC | FEAT_16BIT_FANS
>   		  | FEAT_TEMP_OFFSET | FEAT_TEMP_PECI | FEAT_FIVE_FANS
>   		  | FEAT_FIVE_PWM | FEAT_IN7_INTERNAL | FEAT_PWM_FREQ2
> -		  | FEAT_AVCC3 | FEAT_NEW_TEMPMAP,
> +		  | FEAT_AVCC3 | FEAT_NEW_TEMPMAP | FEAT_BANK_SEL,
>   		.reg_pwm = IT87_REG_PWM_8665,
>   		.num_temp_map = 6,
>   		.peci_mask = 0x07,
> @@ -652,6 +657,7 @@ static const struct it87_devices it87_devices[] = {
>   						     FEAT_11MV_ADC))
>   #define has_fanctl_onoff(data)	((data)->features & FEAT_FANCTL_ONOFF)
>   #define has_new_tempmap(data)	((data)->features & FEAT_NEW_TEMPMAP)
> +#define has_bank_sel(data)	((data)->features & FEAT_BANK_SEL)
>   
>   struct it87_sio_data {
>   	int sioaddr;
> @@ -688,6 +694,7 @@ struct it87_data {
>   
>   	u8 smbus_bitmap;	/* !=0 if SMBus needs to be disabled */
>   	u8 ec_special_config;	/* EC special config register restore value */
> +	u8 saved_bank;		/* Bank register restore value */
>   
>   	unsigned short addr;
>   	const char *name;
> @@ -986,6 +993,51 @@ static void it87_write_value(struct it87_data *data, u8 reg, u8 value)
>   	outb_p(value, data->addr + IT87_DATA_REG_OFFSET);
>   }
>   
> +/*
> + * All registers used by this driver are in bank 0, but some BIOSes leave
> + * another bank selected. Select bank 0 and remember what was selected.
> + *
> + * Must be called with data->update_lock held, except during initialization.
> + * Must be called with SMBus accesses disabled.
> + */
> +static void it87_select_bank0(struct it87_data *data)
> +{
> +	if (!has_bank_sel(data))
> +		return;
> +
> +	data->saved_bank = it87_read_value(data, IT87_REG_BANK);
> +	if (data->saved_bank & IT87_REG_BANK_MASK)
> +		it87_write_value(data, IT87_REG_BANK,
> +				 data->saved_bank & ~IT87_REG_BANK_MASK);
> +}
> +
> +/* Undo it87_select_bank0(). The same locking rules apply. */
> +static void it87_restore_bank(struct it87_data *data)
> +{
> +	if (has_bank_sel(data) && (data->saved_bank & IT87_REG_BANK_MASK))
> +		it87_write_value(data, IT87_REG_BANK, data->saved_bank);
> +}
> +
> +/* Must be called with data->update_lock held, except during initialization. */
> +static int it87_start_access(struct it87_data *data)
> +{
> +	int err;
> +
> +	err = smbus_disable(data);
> +	if (err)
> +		return err;
> +
> +	it87_select_bank0(data);
> +	return 0;
> +}
> +
> +/* Undo it87_start_access(). The same locking rules apply. */
> +static void it87_end_access(struct it87_data *data)
> +{
> +	it87_restore_bank(data);
> +	smbus_enable(data);
> +}
> +
>   static void it87_update_pwm_ctrl(struct it87_data *data, int nr)
>   {
>   	data->pwm_ctrl[nr] = it87_read_value(data, it87_reg_pwm(data, nr));
> @@ -1048,7 +1100,7 @@ static int it87_lock(struct it87_data *data)
>   	int err;
>   
>   	mutex_lock(&data->update_lock);
> -	err = smbus_disable(data);
> +	err = it87_start_access(data);
>   	if (err)
>   		mutex_unlock(&data->update_lock);
>   	return err;
> @@ -1056,7 +1108,7 @@ static int it87_lock(struct it87_data *data)
>   
>   static void it87_unlock(struct it87_data *data)
>   {
> -	smbus_enable(data);
> +	it87_end_access(data);
>   	mutex_unlock(&data->update_lock);
>   }
>   
> @@ -1071,7 +1123,7 @@ static struct it87_data *it87_update_device(struct device *dev)
>   
>   	if (time_after64(get_jiffies_64(), data->last_updated + HZ + HZ / 2) ||
>   	    !data->valid) {
> -		err = smbus_disable(data);
> +		err = it87_start_access(data);
>   		if (err) {
>   			ret = ERR_PTR(err);
>   			goto unlock;
> @@ -1178,7 +1230,7 @@ static struct it87_data *it87_update_device(struct device *dev)
>   		}
>   		data->last_updated = get_jiffies_64();
>   		data->valid = true;
> -		smbus_enable(data);
> +		it87_end_access(data);
>   	}
>   unlock:
>   	mutex_unlock(&data->update_lock);
> @@ -3773,14 +3825,14 @@ static int it87_probe(struct platform_device *pdev)
>   
>   	mutex_init(&data->update_lock);
>   
> -	err = smbus_disable(data);
> +	err = it87_start_access(data);
>   	if (err)
>   		return err;
>   
>   	/* Now, we do the remaining detection. */
>   	if ((it87_read_value(data, IT87_REG_CONFIG) & 0x80) ||
>   	    it87_read_value(data, IT87_REG_CHIPID) != 0x90) {
> -		smbus_enable(data);
> +		it87_end_access(data);
>   		return -ENODEV;
>   	}
>   
> @@ -3846,7 +3898,7 @@ static int it87_probe(struct platform_device *pdev)
>   	/* Initialize the IT87 chip */
>   	it87_init_device(pdev);
>   
> -	smbus_enable(data);
> +	it87_end_access(data);
>   
>   	if (!sio_data->skip_vid) {
>   		data->has_vid = true;

Reviewed-by: Brian Mak <brian@bmak.me>
