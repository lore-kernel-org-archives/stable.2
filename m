Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.149.156.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546572;
	b=3zkZuCSmJchoulYl3iVo3BGkB4zCFMHxuwqxyJcBH4CwZ1SRKzTE82fa3RlgZeSVdPd+
	 UJaWVXiJ2bRz6Dm83DNwB0zx5qdNP4GKaTT0/uMogq1ya8gurb6HEkfgOYVnVJsxOiWug
	 KMtf9uDWoIbGQGu8REx0bulngxqvJ7jrhQxqD8LT87+xkPlTnUVrvLBwLUqbF42WqGj9P
	 Jv44B1i9z3OHVD+SbCcT+/UQTbsP/5YmoQ1nv6UKODVN6x4dcfckQrxrjrOlnsI/2Worn
	 0sx5FH7x6VLwm/sbF0V5L16jvH6tvixWFdg7YPMjWdlfi0qG0imY0Ermy4sFQ+l10gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546572;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=4CVYZ2rPI17KDmgGJm8vtkLY6uSQHCkdJg6FkKSWLmY=;
	b=DcI+5beyjtrlAW3M1M5VuSKaHu37szoS4YpH+w9FKpzDaj2T4M3P/5EeTn1uXBtCadZH
	 x9lDSHiUhOC4pxIIIswwGJ88hAc1VWuQ+E6DwUZ+WsQqdHfoBy/QyvvDJ6A+BDWxVWQXm
	 F+XVJIEk5e32ixPsBOG9nQWPeh2oI94hOD8Ux1srHoyX1bzx39VvLznK78gczRQlwc7HM
	 KlL8uvBQKkwDZMZcky6YJ62ltWL1xheR5zHaZdDGA43yvqEweRwH7Aa9zZgZTwu8VMbeU
	 LmYrxrKQTTT+te/hSEK1M/SRGU6xXYypwCY9urBIAXlTNcDpjXUIUj4Zt1KHvH5bOsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=enneenne.com;
	spf=pass smtp.mailfrom=enneenne.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=M6igQQqk;
	arc=none smtp.remote-ip=62.149.156.176
Received: from smtpcmd15176.aruba.it (smtpcmd15176.aruba.it [62.149.156.176])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0845A606A31F
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 12:16:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0845A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=enneenne.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=enneenne.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=M6igQQqk
Received: from [192.168.0.186] ([101.57.122.26])
	by Aruba SMTP with ESMTPSA
	id iW7UxisB275O9iW7VxRzEc; Tue, 29 Dec 2026 13:16:01 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
	t=1798546561; bh=C5oBjtvM+G7L4uTyXe/UkaVHr4JRTskeOk83UTYdecI=;
	h=Date:MIME-Version:From:Subject:To:Content-Type;
	b=M6igQQqkILTCagEikzoNX5Q9A6SRAgowOK95DOgpIR5/lxlt3ofk8T1Ng0iXLmm9v
	 R1WHNF6vLRYHkxxfkBoABnFPg/JReMRh3X01y+t46MC8Ik5Hh9mLbgKbQzlVscLqwK
	 NszBc+aY7lF39dHBT1Seu96tWqqQHN7W30pG6bsPTnOiSGfrrOkbi1ZY97ukTsivV/
	 Vgxmp2ZIylkDNFzLL5KbgL1gTK6Af+nnCGb4ZQ9yQJdGIAZmQUTGCF9GYtRg44xyTK
	 +YXVjulz06ndrZ2tfvvclDr5zZdENxpw8djr4OP5BZTuBGrJMB8sIopY/VoLn/AqbK
	 O43b/p0LCX42Q==
Message-ID: <74a95ff6-5d89-4891-8f3c-2dfecc13c814@enneenne.com>
Date: Tue, 29 Dec 2026 13:16:00 +0100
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
From: Rodolfo Giometti <giometti@enneenne.com>
Subject: Re: [PATCH 1/5] pps: generators: serialize sysfs callbacks with
 ioctls
To: KhaiWenTan <khai.wen.tan@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Thomas Gleixner <tglx@kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, david.zage@intel.com,
 weifeng.voon@intel.com, hong.aun.looi@intel.com,
 christopher.s.hall@intel.com, khai.wen.tan@intel.com,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261224170008.2261788-1-khai.wen.tan@linux.intel.com>
 <20261224170008.2261788-2-khai.wen.tan@linux.intel.com>
Content-Language: en-US
In-Reply-To: <20261224170008.2261788-2-khai.wen.tan@linux.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CMAE-Envelope: MS4xfHE2IitGRdM5PJ4aluHZ+hG5fAGY89ei8WbJjox0ubDyE1jLgbCMagEWzcOWJY3rspcZ89zauxSfUDOrus2spnMEb1i8dUD2WuhVCcZ6YGcRbCyt+aTx
 EWNiktCn9Diot+E3pZGGYedsAo9xNBt3YTOrasJHEetpOegHAtPTELF5H/PHkd+ciairtSdOF8Y3g0payVSQwazeV6xFti7gxV4wrsJY5obL6hiaV/LtiZEi
 ftW4h/5aHfRra4UJclOHkFf1spCwGJ1pYc90hWt8yVkJ07T+jWHTrHvrlVQP34vwNfWPCPpJOBAynd1UNtCNVhGzNt00Jakle565bNWSgsu2V1w2TVbNRCGT
 6J6UW9+fpkZbwWkK2X6Yg96xJ8FznDjoxbNZnJ2W3SZDh84M2AwuFSUL43av/6Yw+0qdzvTnOWH4JsoBQxEblfK6dC91P9OfnsM9cREGTsLwDLtTBAOPvxDZ
 tiUVMBpVPa0oPbLEqVWmkWvx8gkFSdmzQr7wEvHl1Z1JEhhluzwWE9ifroRLGIUIrxh7K/F7LM7P5j+OmGgvk/Ausj9OqzNs1Lg7oQ==

On 24/12/2026 17:59, KhaiWenTan wrote:
> From: Voon Weifeng <weifeng.voon@intel.com>
> 
> On a disabled TIO generator, writing 1 to the sysfs enable attribute
> while another thread issues PPS_GEN_SETENABLE with a value of 0 can
> leave the timer stopped even though pps_gen->enabled is true. A later
> enable request then succeeds without producing any pulses.
> 
> PPS_GEN_SETENABLE holds info_lock across the driver's enable callback
> and the update of pps_gen->enabled, but enable_store() does not. Once
> the sysfs callback starts the timer, the ioctl can cancel it and clear
> pps_gen->enabled before enable_store() writes true back to the flag.
> The TIO driver then skips restarting the timer on the next enable
> request because it sees the generator as already enabled.
> 
> Hold info_lock across the driver callback and the state update in
> enable_store() so that PPS_GEN_SETENABLE cannot run between them.
> Use the same lock in system_show() and time_show() to serialize their
> access to the source with enable and disable requests.
> 
> Unlike an open character device, a sysfs callback cannot outlive
> source removal. cdev_device_del() drains active sysfs callbacks before
> pps_gen_unregister_cdev() clears pps_gen->info, so the callbacks need
> no NULL check.

Then what does the lock protect in system_show() and time_show()? If it
protects nothing there, can you drop it and keep only the enable_store()
change? This patch goes to stable, so the smaller the better.

> Fixes: 86b525bed275 ("drivers pps: add PPS generators support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Voon Weifeng <weifeng.voon@intel.com>
> Signed-off-by: KhaiWenTan <khai.wen.tan@linux.intel.com>
> ---
>  drivers/pps/generators/sysfs.c | 13 +++++++++++--
>  1 file changed, 11 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/pps/generators/sysfs.c b/drivers/pps/generators/sysfs.c
> index 6d6bc0006feae..3a6ac27e4da7e 100644
> --- a/drivers/pps/generators/sysfs.c
> +++ b/drivers/pps/generators/sysfs.c
> @@ -18,8 +18,12 @@ static ssize_t system_show(struct device *dev, struct device_attribute *attr,
>  				char *buf)
>  {
>  	struct pps_gen_device *pps_gen = dev_get_drvdata(dev);
> +	ssize_t ret;
>  
> -	return sysfs_emit(buf, "%d\n", pps_gen->info->use_system_clock);
> +	mutex_lock(&pps_gen->info_lock);
> +	ret = sysfs_emit(buf, "%d\n", pps_gen->info->use_system_clock);
> +	mutex_unlock(&pps_gen->info_lock);
> +	return ret;
>  }
>  static DEVICE_ATTR_RO(system);
>  
> @@ -30,7 +34,9 @@ static ssize_t time_show(struct device *dev, struct device_attribute *attr,
>  	struct timespec64 time;
>  	int ret;
>  
> +	mutex_lock(&pps_gen->info_lock);
>  	ret = pps_gen->info->get_time(pps_gen, &time);
> +	mutex_unlock(&pps_gen->info_lock);
>  	if (ret)
>  		return ret;
>  
> @@ -49,10 +55,13 @@ static ssize_t enable_store(struct device *dev, struct device_attribute *attr,
>  	if (ret)
>  		return ret;
>  
> +	mutex_lock(&pps_gen->info_lock);
>  	ret = pps_gen->info->enable(pps_gen, status);
> +	if (!ret)
> +		pps_gen->enabled = status;
> +	mutex_unlock(&pps_gen->info_lock);
>  	if (ret)
>  		return ret;
> -	pps_gen->enabled = status;

Can you use scoped_guard() here, as PPS_GEN_SETENABLE does?

>  
>  	return count;
>  }

Ciao,

Rodolfo

-- 
GNU/Linux Solutions                  e-mail: giometti@enneenne.com
Linux Device Driver                          giometti@linux.it
Embedded Systems                     phone:  +39 349 2432127
UNIX programming
