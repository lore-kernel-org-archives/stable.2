Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796165517;
	b=lCwUfb0/mmNPn7V2C2ZO+wznJu8cfgJXrhKFPlppa1QceyMSq9C943g0s6suQL2sUXJ5
	 p5UgVr9BAmjnrk/hKRlSfcTjrS6gdJh6TYICipFx7EMZZiMPxX/dpgcRpBh0PDxMnxlSe
	 MC2qBqrkqyNxB2wGpNpBgEjb4UBCBSgSWlOCfNM/hIlZRsRrHK2ZGOlVfJmq55Sc2aLDO
	 Tc8rjz1heTEehMH4VWKWCwAOHmndYnXZPbKpGWPgHj4iE3HxwpP21VNlAQ47rxey01yIf
	 gjDWHDOXPPYsI93daoxD+J4NQJiSCc+JvqMzQdOBRJM32MA6LiDpr1ZjziUPROnTntw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796165517;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=XoVz1okNdXTHqcOTZPv6sYhwx4kPmoWLJ5Z7zw/k+1Y=;
	b=PGxJ2sILQVq4kRZLcvuC2HHYizF4VXpgJtgXZMgjwhysVLulx/r2zHvDbPTWUng6UA0w
	 mqCM5xYAnIKsWW9SNcU5KT3lege+4KGThzYHKG6ns2+hrOziLJIQ+BqZyfdrtcHN23Hve
	 Gxzw8rA900jBizymD+TsvibxxYgPlU9KFT4dLK0Fz0a+bZHpSYSuycCMYHM9G5u0lfn7l
	 H0ILcvSsU+lkM4Dk9yIeuOAummsfp8DtI1vDDB8lL71DSpf40Jdkgn7I5aW2BdAWoxlI/
	 Tf2lDYcrsuLudry2xzAx441rkMSIYop5o/2yE/3vkRXzAnqvjT167QHHpD1JgEjkKOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=3tUtgYFc;
	arc=none smtp.remote-ip=35.89.44.39
Received: from omta40.uswest2.a.cloudfilter.net (omta40.uswest2.a.cloudfilter.net [35.89.44.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4932606A31A
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 22:51:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4932606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=3tUtgYFc
Received: from eig-obgw-5004b.ext.cloudfilter.net ([10.0.29.208])
	by cmsmtp with ESMTPS
	id YSUFxxd3lyb4YYWhYx1tM8; Tue, 01 Dec 2026 22:51:56 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id YWhXxlj5GuJrPYWhXxKjrs; Tue, 01 Dec 2026 22:51:55 +0000
X-Authority-Analysis: v=2.4 cv=WLZ/XmsR c=1 sm=1 tr=0 ts=6b0f4f8c
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=IpJZQVW2AAAA:8 a=v1NJW6NzwOF3YTDLdh8A:9 a=QEXdDO2ut3YA:10
 a=IawgGOuG5U0WyFbmm1f5:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=XoVz1okNdXTHqcOTZPv6sYhwx4kPmoWLJ5Z7zw/k+1Y=; b=3tUtgYFckP0P
	0Wl5jc+1u57LWyBdUI+TowwRHbzD3tMMuFhDJlfpEVSRJBLrFsV8boC50DxnawLlXEIW7W+Oy7k81
	TIG+MBqwKejsDap6QYSWoW3PZZ/yvUuCuw8Wy4fK1S+0U2U/Myp4DHjM39wiSe0WeetfeozrIlHNc
	OM9NrPTDnt6lan17t0SzM+np/+26coruoxWfDb5RxEuGYbFrKhPFPWZvpOB9ol6tZvjVbc2NzTZ1A
	hHO7iUnEV02P65eBcssxDLCZxRUbNZs1zROfS4Zv+nR4f1BGK8n1I7tzNq+uluRxlvSt06WHKW+bh
	34r9ltR9rD66wKJisD1kPQ==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:53690)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <linux@roeck-us.net>)
	id 1xYWhX-00000002lPw-093h;
	Wed, 02 Dec 2026 04:21:55 +0530
Message-ID: <565e0a1f-0884-46dc-b811-344009dfdeb7@roeck-us.net>
Date: Tue, 1 Dec 2026 14:51:53 -0800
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
Subject: Re: [PATCH] hwmon: (da9052) Tie the tsiref regulator to the hwmon
 device
To: David Lechner <dlechner@baylibre.com>, arina.kharlamova@mbzuai.ac.ae,
 Support Opensource <support.opensource@diasemi.com>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Jonathan Cameron <jic23@kernel.org>
Cc: linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261201-s2p-lpr-hwmon-v1-1-c9dacf93eae1@mbzuai.ac.ae>
 <e76ef77c-a6bc-43b1-9be5-b6b30b77ae80@baylibre.com>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <e76ef77c-a6bc-43b1-9be5-b6b30b77ae80@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xYWhX-00000002lPw-093h
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:53690
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 1
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfJfZjAhcZsMEc4aIa0UOIYMzpk6K0uyhwmba3qiohrT1jX8EreZjBsB8rPQ98gXAVPjMzLRLQ2WsAVya2q4/7AtoW+SiUKF2F5MbhJ3iuxelXDqJz7RY
 NKDzD5buY84dCUpIDWdxozJF+A+n1TtLCmdypO3Gie7tXG8/ETC4QrVTkT3Nq8eNYUe1fXoSvJfK1ulwGtcpPeuw0vZlyyZOfX3h3XYnddvi1UWAD5HGvKuw

On 12/1/26 11:51, David Lechner wrote:
> On 12/1/26 1:26 PM, Arina Kharlamova via B4 Relay wrote:
>> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
>>
>> da9052_hwmon_probe() calls devm_regulator_get_enable_read_voltage() on
>> the parent MFD device, because the tsiref supply is described in the
>> PMIC node. The reference and the enable then belong to the parent and
>> are not dropped when the probe fails later or when the hwmon driver is
>> unbound. Every new bind enables the regulator once more.
>>
>> Look the regulator up on the parent, but enable it with the plain
>> calls and disable and put it from a devm action of the hwmon device.
>>
>> Fixes: d72fd5228c9f ("hwmon: (da9052) Use devm_regulator_get_enable_read_voltage()")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
>> ---
>> The tsiref regulator stays enabled after unbind or a failed probe,
>> and every bind enables it once more.
>>
>> I found this with spec2patch. I model-checked the probe and remove paths
>> of the driver with CBMC against formal specifications of the kernel APIs
>> it calls. The specifications are checked against the kernel source, and
>> some of them are proved in Rocq against a transcription of the kernel
>> code. I also checked lock usage separately. With the help of an AI
>> coding assistant (Claude); I reviewed the analysis and the fix.
>> Compile-tested only, not tested on hardware.
>> ---
>>   drivers/hwmon/da9052-hwmon.c | 37 +++++++++++++++++++++++++++++++++++--
>>   1 file changed, 35 insertions(+), 2 deletions(-)
>>
>> diff --git a/drivers/hwmon/da9052-hwmon.c b/drivers/hwmon/da9052-hwmon.c
>> index a795b71c54f6..428da8022695 100644
>> --- a/drivers/hwmon/da9052-hwmon.c
>> +++ b/drivers/hwmon/da9052-hwmon.c
>> @@ -391,6 +391,40 @@ static irqreturn_t da9052_tsi_datardy_irq(int irq, void *data)
>>   	return IRQ_HANDLED;
>>   }
>>   
>> +static void da9052_tsiref_disable(void *data)
>> +{
>> +	struct regulator *tsiref = data;
>> +
>> +	regulator_disable(tsiref);
>> +	regulator_put(tsiref);
>> +}
>> +
>> +/*
>> + * The tsiref supply is a property of the parent node, so look it up there,
>> + * but let this device own the reference and the enable.
>> + */
>> +static int da9052_tsiref_enable_read_voltage(struct device *dev)
>> +{
>> +	struct regulator *tsiref;
>> +	int ret;
>> +
> 
> Could use a comment similar to the one from devm_regulator_get_enable_read_voltage()
> to explain why we use optional here (to get -ENODEV here instead of -EINVAL later).
> It is not actually optional.
> 

Agreed.

Thanks,
Guenter

>> +	tsiref = regulator_get_optional(dev->parent, "tsiref");
>> +	if (IS_ERR(tsiref))
>> +		return PTR_ERR(tsiref);
>> +
>> +	ret = regulator_enable(tsiref);
>> +	if (ret) {
>> +		regulator_put(tsiref);
>> +		return ret;
>> +	}
>> +
>> +	ret = devm_add_action_or_reset(dev, da9052_tsiref_disable, tsiref);
>> +	if (ret)
>> +		return ret;
>> +
>> +	return regulator_get_voltage(tsiref);
>> +}
>> +
>>   static int da9052_hwmon_probe(struct platform_device *pdev)
>>   {
>>   	struct device *dev = &pdev->dev;
>> @@ -413,8 +447,7 @@ static int da9052_hwmon_probe(struct platform_device *pdev)
>>   		device_property_read_bool(pdev->dev.parent, "dlg,tsi-as-adc");
>>   
>>   	if (hwmon->tsi_as_adc) {
>> -		tsiref_uv = devm_regulator_get_enable_read_voltage(dev->parent,
>> -								   "tsiref");
>> +		tsiref_uv = da9052_tsiref_enable_read_voltage(dev);
> 
> Why not da9052_tsiref_get_enable_read_voltage()?
> 
>>   		if (tsiref_uv < 0)
>>   			return dev_err_probe(dev, tsiref_uv,
>>   					     "failed to get tsiref voltage\n");
>>
>> ---
>> base-commit: 32a9f95f4fd42a0b7c0b750597e68175948fd3d0
>> change-id: 20261201-s2p-lpr-hwmon-fb3f04daaa75
>>
>> Best regards,
>> --
>> Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> 
> I made a few suggestions for improvement, but the important parts look
> correct so...
> 
> Reviewed-by: David Lechner <dlechner@baylibre.com>

