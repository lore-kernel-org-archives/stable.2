Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798686954;
	b=KIsd8v7qU9G4hUvb2NSRjRE2K/VUWnBOTMW/JhtT21k+3WEMwAwsGntcJhKgg3PjtYRf
	 BrgbvqKsx/nzHH6cG4DCYUXQoQDYOn/snQv1+OH8Ul6RpDXFiew22miAUmJpGaTQehBPO
	 zBnQ/ARhTSGBN/61piLTO9CeSKcKgJXw8SH6SSSuP713hNTkJr/mAcPAmgMYdVvBkpvdM
	 kXYyVIce8hexhBHECpcF2UAnpgNcMB9lRx6MWmEzWrKlLRSug5rtmt3PVRiI4GLoOsPrw
	 VjssPQii3qr7nr6O34HuSm9ta0DlAboEiiK4Fg5vAOOz+JoONOWK22GjWkBiEazlU+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798686954;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=mOqIVcu8bNDCnwjlk9M5knelQ/yrZhSJPfXiuVgxY9c=;
	b=BBa4WwaEg2TvEAyjHuQ1Tfg9QPdWwoRO5xhAh3hfktW6GSZVsp5tqdYR4dkRRHZrrM4n
	 0LlFjpxIbUF0CjOuz0sVikmJReP3fmOQY0rT6VrPO2T3EM9qhp1ZvQhB3m3IHtzeIj5tK
	 92Q7CvRRYAcYLjdUAa65gIStRW1VnI0zGC5l8R+BE2SZrPNtW9RPUsFu0KbCP7w9o+YY0
	 NrEoe2b5PMfPuKsdgHOI/rgvdtjxld2dJOUq00Ol63DkyP42BZDc+SRx8m0KQKiOzUOqd
	 dZ4M1gcxg1HJ4x0fcXqnaortiOMsk3vM5EawVL50qHllDb8OOp1ZRez6sy1nI1W/rjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cnhSOGK2;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1834606A683;
	Thu, 31 Dec 2026 03:15:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1834606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cnhSOGK2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798686954; x=1830222954;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=mOqIVcu8bNDCnwjlk9M5knelQ/yrZhSJPfXiuVgxY9c=;
  b=cnhSOGK2cIjKf3W40LDT8cJDYLUXkGwggWQd87KSEERGFI6FsLPd5ua3
   oP/ZKQ8VI6/O8BHty1tY2iVlAK5kfgHTu3+bOlSxIeIAbKM+CvDSk3V2P
   LdGez/uEzmAAntWtj/1Gpj+M2vDJH8d7uXZERpaypugg/dbUfhXVfGczC
   fuP9L6dGQ7HHzUOfAJT3XQZtQ48S9sNkjTEa+KmwMzz6yAa476ebh3mqV
   GG+Ecb7jfRbxyUovIzA9joMu4zBDZAkVfuXoC0bY44rSxlgDNpBNboYAC
   WAKARkUpIrgz89hR92gg5OjAGZWYPoTNWW9S1eoTzJUzighHqzVN+7IOX
   w==;
X-CSE-ConnectionGUID: rLQf/kc8SEG95rbUs6TyyQ==
X-CSE-MsgGUID: GKNc3NkvSue1XDlgA5LgAQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7459857"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7459857"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 19:15:53 -0800
X-CSE-ConnectionGUID: xAnBDMBeSc+wnXm7CZXLDg==
X-CSE-MsgGUID: tPfSL2eFSqSuG+xKLh+cbQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20979302"
Received: from linux.intel.com ([10.54.29.200])
  by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 19:15:53 -0800
Received: from [10.247.41.227] (unknown [10.247.41.227])
	by linux.intel.com (Postfix) with ESMTP id 7A2EC20B8CEE;
	Wed, 30 Dec 2026 19:15:50 -0800 (PST)
Message-ID: <7e7ba530-3cde-4a50-82a3-9bcc493605db@linux.intel.com>
Date: Thu, 31 Dec 2026 11:15:48 +0800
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
Subject: Re: [PATCH 4/5] pps: generators: cancel TIO timer outside spinlock
To: Rodolfo Giometti <giometti@enneenne.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Thomas Gleixner <tglx@kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, david.zage@intel.com,
 weifeng.voon@intel.com, hong.aun.looi@intel.com,
 christopher.s.hall@intel.com, khai.wen.tan@intel.com,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261224170008.2261788-1-khai.wen.tan@linux.intel.com>
 <20261224170008.2261788-5-khai.wen.tan@linux.intel.com>
 <b01b8eab-1b16-415c-98d2-8ba3a6b9b277@enneenne.com>
Content-Language: en-US
From: KhaiWenTan <khai.wen.tan@linux.intel.com>
In-Reply-To: <b01b8eab-1b16-415c-98d2-8ba3a6b9b277@enneenne.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/29/2026 8:16 PM, Rodolfo Giometti wrote:
> On 24/12/2026 17:59, KhaiWenTan wrote:
>> From: Voon Weifeng <weifeng.voon@intel.com>
>>
>> Disabling the TIO PPS generator through sysfs or PPS_GEN_SETENABLE
>> can hang if the timer callback is running on another CPU.
>>
>> pps_tio_gen_enable() calls hrtimer_cancel() while holding tio->lock.
>> If the callback is waiting for that lock, hrtimer_cancel() waits for
>> the callback to finish, but the callback cannot proceed until the
>> caller releases the lock.
>>
>> Cancel the timer before taking tio->lock in pps_tio_gen_enable().
>> Use the same ordering in pps_gen_tio_remove() by taking the lock
>> around pps_tio_disable() after cancelling the timer.
>>
>> Fixes: c89755d1111f ("pps: generators: Add PPS Generator TIO Driver")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Voon Weifeng <weifeng.voon@intel.com>
>> Signed-off-by: KhaiWenTan <khai.wen.tan@linux.intel.com>
>> ---
>>   drivers/pps/generators/pps_gen_tio.c | 11 +++++++++--
>>   1 file changed, 9 insertions(+), 2 deletions(-)
>>
>> diff --git a/drivers/pps/generators/pps_gen_tio.c b/drivers/pps/generators/pps_gen_tio.c
>> index c6d41fb2105f4..30b5682642053 100644
>> --- a/drivers/pps/generators/pps_gen_tio.c
>> +++ b/drivers/pps/generators/pps_gen_tio.c
>> @@ -167,20 +167,24 @@ static enum hrtimer_restart hrtimer_callback(struct hrtimer *timer)
>>   static int pps_tio_gen_enable(struct pps_gen_device *pps_gen, bool enable)
>>   {
>>   	struct pps_tio *tio = container_of(pps_gen->info, struct pps_tio, gen_info);
>> +	unsigned long flags;
>>   
>>   	if (!timekeeping_clocksource_has_base(CSID_X86_ART)) {
>>   		dev_err_once(tio->dev, "PPS cannot be used as clock is not related to ART");
>>   		return -ENODEV;
>>   	}
>>   
>> -	guard(spinlock_irqsave)(&tio->lock);
>> +	if (!enable)
>> +		hrtimer_cancel(&tio->timer);
>> +
>> +	spin_lock_irqsave(&tio->lock, flags);
> 
> Can you keep guard() here? The diff would be smaller, which is better
> for stable. Something like this:
> 
> 	if (!enable)
> 		hrtimer_cancel(&tio->timer);
> 
> 	guard(spinlock_irqsave)(&tio->lock);
> 	if (enable && !pps_gen->enabled) {
> 
>>   	if (enable && !pps_gen->enabled) {
>>   		pps_tio_direction_output(tio);
>>   		hrtimer_start(&tio->timer, first_event(tio), HRTIMER_MODE_ABS);
>>   	} else if (!enable && pps_gen->enabled) {
>> -		hrtimer_cancel(&tio->timer);
>>   		pps_tio_disable(tio);
>>   	}
>> +	spin_unlock_irqrestore(&tio->lock, flags);
>>   
>>   	return 0;
>>   }
>> @@ -233,9 +237,12 @@ static int pps_gen_tio_probe(struct platform_device *pdev)
>>   static void pps_gen_tio_remove(struct platform_device *pdev)
>>   {
>>   	struct pps_tio *tio = platform_get_drvdata(pdev);
>> +	unsigned long flags;
>>   
>>   	hrtimer_cancel(&tio->timer);
>> +	spin_lock_irqsave(&tio->lock, flags);
>>   	pps_tio_disable(tio);
>> +	spin_unlock_irqrestore(&tio->lock, flags);
> 
> And here:
> 
> 	hrtimer_cancel(&tio->timer);
> 	scoped_guard(spinlock_irqsave, &tio->lock)
> 		pps_tio_disable(tio);
> 
>>   	pps_gen_unregister_source(tio->pps_gen);
>>   }
>>

Sure, will update this in v2.

Best Regards,
KhaiWen
> 
> Ciao,
> 
> Rodolfo
> 

