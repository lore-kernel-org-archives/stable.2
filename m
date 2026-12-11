Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980119;
	b=nE/OPtqSqWXkQ7Ck5TTh8UxtJNJUtoQW6wetQ+Bug7ZM+I3jEXSwvlNI5OJ1jVD90lbw
	 lE47VO1v/gYp84l+12QlCQZNEiVL4vx/RocS8qFo9hTrCxvvscqRuUy5i8kSEzRYkH0r0
	 kqCexeo/lWU8+6uCba77ePoRnaNWxeDj5A5HRF9qNRMyHWDKDhMS1pPiri2OthMdh1v5a
	 DCfAlV65zWRwW3pycQBGjWG8s4noVbfvB+/Ae+LR56IQIzG4jsU+igbOL2yHJswj1yHvk
	 nAr5QHLAUB/nxaRlIILU8xS81/+iXGLbA5GnnwEoV7YuUmINPx9g7EpNvSDtpcvoHrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=soo+uQeuYJ69K8Pn6RGnmCgd50sEQ15VuI+/lw00iE8=;
	b=mm3HGF6FqpI8RqiBVTiK7SgoO7QRLtm19LhCo8RlK1JxolFnpUN2rjhQ71M1kfwjy8u5
	 3Wn7DQoQf1w8ZvoMPiXgswh3jH9nBzI8Vg6sYbbRaWlQ5M7VKyQt29bslqM5YYnStJ4CF
	 Xvpcsz4NoubWI33AY/jQe/ldH8/OCA9ecC/P+B4FaTLrDtJ1Y7+CPKApUuUgRwPtuoqeA
	 ViErZGtd45HGWQ6JB8VFO3sSV8mxmXjigstEPYrTN4fsCKa/6DDIHBJl8GAPaVe78pweS
	 xXsvoKN2XGcxFyEkWIC711HBPWEK1wm17LDm9yH3h8ao40UHoBp8dnD/lJwwi4ukrwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=QAPmAWgF;
	arc=none smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FC54606A31D
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 09:08:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FC54606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=QAPmAWgF
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c3a86bdcc4so437800e87.0
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 01:08:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796980117; x=1797584917; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=soo+uQeuYJ69K8Pn6RGnmCgd50sEQ15VuI+/lw00iE8=;
        b=QAPmAWgFtnn2+nhgxugIJDXPmYnPYLJwQ8wsVAhg3d72u+uKpDFpDsbtQhiCsFPCt4
         1O30y/SglaWRtMpizCaH7rpNI6Fb4bXUm/94dtgQiQmEkt8bcGPm2MxagV68QeYUi+bJ
         eP2nrLtbF1F/zCVL53V39rFmiYlra7Srv9Qxyh3c7pfYmTwyhq4pVeifvUUMxM2xN832
         IJ+ohRKmiKJE5YxPObBaTvpYO7lixnu0Yn6YcwEiu9dUqsq9q43Tb7BP7ZmvUVOfCvqZ
         +4njuahhSKZUmmxLotK46D20GHJdmVUE9Zq6FzkrADdP+wszELHr/9SCbvvenXpXzXCr
         jWCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980117; x=1797584917;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=soo+uQeuYJ69K8Pn6RGnmCgd50sEQ15VuI+/lw00iE8=;
        b=X+rdexsZ54hifz9UDZDOYRH5PuPRgwt0vYRL653NPQhtraiQLoqOWfyPO2sEcgXkKo
         szm/YcSjg3snxEfBV6cfAbS2YRsdRekT2DBbQdCHv0iQ52nSj7pvjH869yLBLbLYNejq
         xKoXEgBi6B+0Dryj/HXAvmuHIJSkugVt5cidIxO29yigaoMH7XZ4bZNkb1hqJmU2FYtJ
         VG9NVTASAChp+X8UDmv191zAiq5VzOEvtzTL5mLRVNE46YSfGGVD4qdEgr3GOg7rJ7mT
         KLx35ATddjxHef6BycAcw+ElccNFbgK5SuTrFqF1e2EyHkVb916haZOr81w1bZk67qe6
         zFDg==
X-Forwarded-Encrypted: i=1; AL+hErGY5Q2RLaWdztm3g6odKd2SCPyHC9rlzl2ywhYewSashmpw3mceJW6gckVpfWLwTaRpJV0YgB8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGcksppUuhbic6k4sY67awyT8NDSerLNWdJUrbUz3pY9XhkYM9Z
	EvEkYvYq243v4nloMx0bBrPj0iuMpWEzm8petxjSgZmr2JVl2zqhLMfFxa9vA2n6SSfltjfg6sW
	4zCFq
X-Gm-Gg: AZFdTZcJGtO2zIja2XoFuDf3+dXSmk0YFqU8/Fl+dL12sfRIMtA+CEILcsd1B2yoN5S
	0K535Z33WQbD8UDz0SLQETrctpyZEeO0LZa64e5itX0yxTtjGmFmZQwcrgMTctOvOeT7xAATW+F
	S/B6tNamzO5irVQzrAWnvzqx1VDRSp8Fig4D4CoX3X+wGItTjXief7SxSIaVDR4V9xfE2cFx8Al
	pYbHq23681+EyNCqnLBycXYUR79FlFqXPM2fCRb1T/XNtFEY53M+EMhgkALFjATz7xK026JihU6
	K6RY3z7KGWDWWpf/SQEtYrudyDLMx1PwxLh72CoVABfQE/35bdquZL/CGF6Y/ZRARJ5019j3OQa
	9NvT7ThpVXp+9NCzTGBo3/MdpQG3RAHNi1zDP9gihchG19IPMDO7U8ri4o03iNZhg03qxO9xaYv
	Qj+40rMHJ+sq6vghkFVQylbasu7tLDjzU92+hNyNIhDHoTsSwTg0JvBVA1623nytK+7jOoZp9UV
	fzTw/sSVV+j3pIUuuPS2yWHMT+I2I4ocMT+qMrXI/1+KPdCLlosHOgPG6NbAnipBY/H7IQWbX/4
	/t3sxkMq4AkrK4bEJR2S48UNBVdUb7tHSDH02gW1pSgVsisZEWTX/VnmT6EbqUPviY6Zfg==
X-Received: by 2002:a17:906:9fd0:b0:c55:47e4:686f with SMTP id a640c23a62f3a-c55d10f3623mr118337366b.12.1796979685081;
        Fri, 11 Dec 2026 01:01:25 -0800 (PST)
Received: from ?IPV6:2001:a61:13af:5e01:a8c9:ea37:9a79:710? ([2001:a61:13af:5e01:a8c9:ea37:9a79:710])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b3450sm4365246f8f.12.2026.12.11.01.01.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:01:24 -0800 (PST)
Message-ID: <dc60ce79-976f-49f7-8e96-288df8296b27@suse.com>
Date: Fri, 11 Dec 2026 10:01:24 +0100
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
Subject: Re: [PATCH v3] USB: cdc-acm: do not delay TTY write wakeups behind RX
 error cooldown
To: Chinmay Singhania <chinmay.singhania@gmail.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261210164524.16269-1-chinmay.singhania@gmail.com>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <20261210164524.16269-1-chinmay.singhania@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 10.12.26 17:45, Chinmay Singhania wrote:

Hi,

I appreciate what you are doing. But I am sorry, a few issues
remaining. Let me comment inline.
  
> diff --git a/drivers/usb/class/cdc-acm.c b/drivers/usb/class/cdc-acm.c
> index 6281b18..ce81a0a 100644
> --- a/drivers/usb/class/cdc-acm.c
> +++ b/drivers/usb/class/cdc-acm.c
> @@ -606,10 +606,26 @@ static void acm_write_bulk(struct urb *urb)
>   			status);
>   
>   	spin_lock_irqsave(&acm->write_lock, flags);
> -	acm_write_done(acm, wb);
> +	wb->use = false;
> +	acm->transmitting--;
> +	/*
> +	 * Transfer the write URB's autopm reference to EVENT_TTY_WAKEUP so the
> +	 * device cannot autosuspend before acm_wakeup_work() runs.
> +	 */
> +	if (test_and_set_bit(EVENT_TTY_WAKEUP, &acm->flags))
> +		usb_autopm_put_interface_async(acm->control);

This will either block autosuspend ...

>   	spin_unlock_irqrestore(&acm->write_lock, flags);
> -	set_bit(EVENT_TTY_WAKEUP, &acm->flags);
> -	schedule_delayed_work(&acm->dwork, 0);
> +	schedule_work(&acm->wakeup_work);
> +}
> +

[..]

>   
> @@ -1679,7 +1696,7 @@ static int acm_suspend(struct usb_interface *intf, pm_message_t message)
>   
>   	spin_lock_irq(&acm->write_lock);
>   	if (PMSG_IS_AUTO(message)) {
> -		if (acm->transmitting) {
> +		if (acm->transmitting || test_bit(EVENT_TTY_WAKEUP, &acm->flags)) {

... or this test can ever trigger.
I like caution, but we need to be consistent.

>   			spin_unlock_irq(&acm->write_lock);
>   			return -EBUSY;
>   		}

> @@ -1710,6 +1728,13 @@ static int acm_resume(struct usb_interface *intf)
>   
>   	acm_unpoison_urbs(acm);
>   
> +	if (tty_port_initialized(&acm->port)) {
> +		if (test_bit(EVENT_TTY_WAKEUP, &acm->flags))
> +			schedule_work(&acm->wakeup_work);
> +	} else if (test_and_clear_bit(EVENT_TTY_WAKEUP, &acm->flags)) {
> +		usb_autopm_put_interface_async(acm->control);
> +	}

This would be much less complicated, if we handled just the autosuspend
case with -EBUSY and forewent the manipulation of the PM counters.
The race should be rare. It needs to be handled correctly, not
efficiently.

	Regards
		Oliver

