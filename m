Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.108
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797968221;
	b=IAEU6kj2IiuUA3+w91IbooBiXt9mPe7sfvC1YF6jan2pWMkw11HEQmT+SXOHerRsp3qG
	 v1VV9ARKVMA+dtbfAtRUSjkMKq/JnyLCtoPPGTYkeXNtj6R/Pu8ZaFKPMTkpuWmCozOin
	 FTnpAhZ+nvKYXct0bmcFS1qTChy2l9oTU7O3rYY2CfLrNyWPIAMA3xp8EoBm5piU3A1Qw
	 wdnFkKLDINmfh0UjdecND+f3vWG6qXDukaTKMFiWFVlJqTQJCDqGiJ54lzdexi1Z8l2be
	 E+46tAbyU0xgHs58SOvEmUTmYrR9ZLExiSG+IGH6VDWyrobXUmkaoKqnUKOVRs8SaiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797968221;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ZohoMailClient;
	bh=W6HJUKnyGOLfJMX1mOKrE3CYUMvg7yRkWloh33xPjoI=;
	b=uUzwTsYezTW8+EGFmW4Ipc9+IKUprN5XBGSfOcterEOpVN/Lh1NmP4sx0dp8oJ3fOvkS
	 duTAelYvwoytPXbbaZpGBuWHfyOxngDYDylGAjW6rOq4ueJJhoxzfJYMtSH4cralylEDd
	 0RkuJxI34fKREex5fN+W9wGrgJGSbgFdwA4Q+Sh3yfMC6LQpW41hHYkwYfCAsH6aTuQvo
	 cn7wrb/mif/+Kfk09qtANVEvYkw61slwLm1afNv+8nBYY0SkSgJCBnO3QUnUJ3taeBQ3d
	 D33XUH7vP+OudJN9+6HQ18FCui2QUBrtkI+n5ABkLFZ95pQmOr8REQlU0xDCoXAw2mw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bmak.me;
	spf=pass smtp.mailfrom=bmak.me;
	dkim=pass header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=fd1zpcWl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.108
Received: from sender5-pp-e108.zoho.com (sender5-pp-e108.zoho.com [165.173.182.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18D01606A6A7;
	Tue, 22 Dec 2026 19:37:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18D01606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bmak.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bmak.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=fd1zpcWl
ARC-Seal: i=1; a=rsa-sha256; t=1797968200; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=c5DE8P+dT+8HPlJEr3KQhxfUJfvrei9JIwfkSNFOM5Mj7NRllG3Zlt08d613k/N5P1CgZuTnLCvUoTRY4KnCD4QA76I0EaV8W16IhNe4mWC/MESwn+gJdJxqRkczhw3aB5Me5JthRsExKLGdUVgVGd6GAe978aJ95GApYPwwdHo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797968200; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=W6HJUKnyGOLfJMX1mOKrE3CYUMvg7yRkWloh33xPjoI=; 
	b=ffj0DsbFjEOe6HEfTObm6PLYKdieSO58wpkDRRaYdcD5SmMFnJF+wcU+L8IwcivkMI5wCduadCeVdcm0ET1Mg74ZAvfFG/mcwkp1FJYdjTYz2Crr8pHx0cCwQFSE5hs/0P2u2hwBI3xzNlzj+efpUgWk6kQDKNe/zr/zbOhmfu8=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=bmak.me;
	spf=pass  smtp.mailfrom=brian@bmak.me;
	dmarc=pass header.from=<brian@bmak.me>
DKIM-Signature: a=rsa-sha256; b=fd1zpcWlzZKcMl9tEn5bhyc2XG+8eEbOsUvVQ2+Awo0sz1n9ydUUWPeObiYc6QZAV1Ha4JR2LvQSPIJ9OYdWjOoO7//DzSFyO1R6sWpbGuYKpv4aNAB+zcFqu3lH5BAReZD/cbwBR7bxl8vR27bvn1Wamb5/dJS9hmct3fOcOnY=; c=relaxed/relaxed; s=zmail; d=bmak.me; v=1; bh=W6HJUKnyGOLfJMX1mOKrE3CYUMvg7yRkWloh33xPjoI=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797968199043406.46268826611345;
	Tue, 22 Dec 2026 11:36:39 -0800 (PST)
Message-ID: <9ad39d69-5e3e-40af-bd47-3173dd44a993@bmak.me>
Date: Tue, 22 Dec 2026 11:36:38 -0800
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
Subject: Re: [PATCH] hwmon: (it87) Select register bank 0 on IT8613E
To: Vegard Hagen <veghag@gmail.com>, linux@roeck-us.net, jdelvare@suse.com
Cc: linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org,
 yahoo@perenite.com, jerome.tollet@gmail.com,
 Vegard Hagen <vegard@stonegarden.dev>, stable@vger.kernel.org
References: <20261222190603.2223-1-veghag@gmail.com>
Content-Language: en-US
From: Brian Mak <brian@bmak.me>
In-Reply-To: <20261222190603.2223-1-veghag@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ZohoMailClient: External

On 12/22/26 11:06 AM, Vegard Hagen wrote:
> From: Vegard Hagen <vegard@stonegarden.dev>
> 
> The IT8613E has several register banks, selected by bits 7:5 of register
> 0x06. The driver only uses registers in bank 0, but never selects it. The
> BIOS of the Hardkernel ODROID-H5 leaves bank 2 selected. The chip ID
> register then reads 0x7f instead of 0x90, and the probe fails with -ENODEV
> without a message. No hwmon device is created:
> 
>    it87: Found IT8613E chip at 0xa30, revision 12
>    it87: Beeping is supported
> 
> Select bank 0 before accessing the chip, and restore the previous bank
> afterwards in case the firmware depends on it. Do this in the same places
> where SMBus accesses are disabled and enabled again.
> 
> With this change, fan2_input on the ODROID-H5 matches the value read
> directly from the tachometer registers, about 1230 RPM.
> 
> The problem was found, and the fix written and tested, with the help of
> Claude Code, an AI coding assistant.
> 
> Fixes: 600a85f556b7 ("hwmon: (it87) add IT8613E support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Vegard Hagen <vegard@stonegarden.dev>
> ---
> 
> Tested on one ODROID-H5 (Intel N300, BIOS 1.02), with it87.c from mainline
> built as an external module on Debian's 7.3.4 kernel, because I have not
> booted a mainline kernel on it. devm_kzalloc_obj() was replaced with
> devm_kzalloc() for that build.
> 
> - Without this patch: no hwmon device, 3 of 3 module loads.
> - With this patch: fan2_input reads 1222 to 1231 RPM. The bank register is
>    back at its original value (0x42) after unloading.
> 
> I don't have a datasheet. Bank selection in register 0x06 is how the
> out-of-tree driver at https://github.com/frankcrawford/it87 does it for
> other ITE chips, and reading the ODROID-H5 this way gives the expected chip
> ID and fan speed. I only know that the IT8613E needs it, so FEAT_BANK_SEL is
> not set for other chips.
> 
> This conflicts with "[PATCH v2 0/9] hwmon: (it87) Add IT8696E support, MMIO,
> and fan control fixes", which adds functions with the same names around the
> same calls. I also tested the change ported on top of that series, and it
> works there. it87_temp_is_visible() still reads the sensor type without
> selecting the bank. Patch 2/9 of that series fixes that, so I left it out.
> I can rebase if that series goes in first.
> 
>   drivers/hwmon/it87.c | 68 ++++++++++++++++++++++++++++++++++++++------
>   1 file changed, 60 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/hwmon/it87.c b/drivers/hwmon/it87.c
> index d0bfc8e..4d0597f 100644
> --- a/drivers/hwmon/it87.c
> +++ b/drivers/hwmon/it87.c
> @@ -221,6 +221,10 @@ static bool fix_pwm_polarity;
>   
>   #define IT87_REG_CONFIG        0x00
>   
> +/* Register bank selection, on chips with FEAT_BANK_SEL */
> +#define IT87_REG_BANK          0x06
> +#define IT87_REG_BANK_MASK     0xe0
> +

I don't think this is quite correct. Coreboot's superiotool says that 
for this chip (according to the non-public spec), the bank selection 
mask should only be for bits 5-6 [1] (0x60). If that works for you, I 
would change to that.

[1]: https://github.com/coreboot/coreboot/commit/dd5676e6e5a5

Thanks,
Brian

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
> @@ -3769,14 +3821,14 @@ static int it87_probe(struct platform_device *pdev)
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
> @@ -3842,7 +3894,7 @@ static int it87_probe(struct platform_device *pdev)
>   	/* Initialize the IT87 chip */
>   	it87_init_device(pdev);
>   
> -	smbus_enable(data);
> +	it87_end_access(data);
>   
>   	if (!sio_data->skip_vid) {
>   		data->has_vid = true;
> base-commit: 19a5241d15ae20c422520e241d77c6bf4ce1f675

