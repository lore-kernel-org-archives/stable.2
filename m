Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798686936;
	b=Iqc1oE6xJB6vyCM0cuKgpoDEw6jRPlMJIVpltmwbKE1PKp5oZc1Msoge06Klh3K2EjJT
	 uLia7903NXpzq1Tc4ICUTj7skkB1JhJc3JV1WGy/ost8Wz2LBuQ2C6rzUn3a7yYfSqitj
	 nUiYSomhPCXflKZ8eGK4YhEmJKdHyyfMAgn3f3ORwx5+yZ2TLq/sAFd9muj4mWarArJMB
	 loCxzpvvhuxXSxjJHi+a4swOqR/jVpdwvtYyTH36r9ZnZSRW8p7k5+SDV+jmuphzykfV5
	 WCrnAgvvudVD6ALTr8n7+HdEcOc7WO7A46YSU2uY6d2aqPqnkr9x/KyFTg3Cut5DnDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798686936;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=grF13wPQL+BVShmXsO37tLz+/Fx081ALTWrjtu7KzCs=;
	b=kcTYxOQtJDETjaWBkuyYCFcgx2fAUx3Z40/6IMLcgomfLr3oWf+Wu6l2NnJCmKb5LZUh
	 fyG+xR2pTLql54YZD/F8MNSnCZ1ls1k4YBN5Bth7oOCWSjilXBdbuZ8RulELs8Lsy/m5R
	 /H5f0Pdh2H3bvNOsSMQz4lQ2YNwYM4fHLEBP6CyLrvsvGmCRto2jKDkb5qpEq9Ryessce
	 MeoLy4OQJhzzb19rknY6Ip1ftleB3Qa0nEVHYZx4uRwSe24saVjIb/vTJ2Row4NvJ191m
	 IT0UQ8GTvz50PttyojZ/9cqGvb2cbimceQlXUmzvXj3FVwcL7aNn2faDz2tSAy5Ot7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PZvxSIqV;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D7DD606A31F;
	Thu, 31 Dec 2026 03:15:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D7DD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PZvxSIqV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798686937; x=1830222937;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=grF13wPQL+BVShmXsO37tLz+/Fx081ALTWrjtu7KzCs=;
  b=PZvxSIqV3sJJ5griFS9NhsCrg1DWXYi7bJIQb6lSG8GeY5g2RnTB7HL8
   LoxRWsru6eM3c/1X0uZPUWTHb5MWUBg7dBeoOyi28xc9ZhAMOrlac3C/K
   cliCcnCzfNblMKCllrkxBhq+aWoa3atqbxbFM7CKq0CzdhxSf2CxtH1zX
   mrpmmQmiXBBvnvvuNBJU1xNBJqnTYWSFgSptUqqn0EU5NA2ICcngW1fcn
   i/CwT97vqLL/9yrJdWZp6myBtIiQTjQEqHnIa6THrSXMCRyaNyWzoN8WM
   2z5Yw7GxJIxQbkG6QAQrnvKvDPMe1Ai14Y1widMxtFWRejb6vj0Blyi/K
   w==;
X-CSE-ConnectionGUID: dyFFANASTy+oYmrhotA+sg==
X-CSE-MsgGUID: BOy/3/SDTz+U8/ydpF4mUA==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7459825"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7459825"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 19:15:36 -0800
X-CSE-ConnectionGUID: 9J4sK6sMSqmYEn6dZSkSQQ==
X-CSE-MsgGUID: tlWXF/iPTf6XPJHz0ubDLA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20979250"
Received: from linux.intel.com ([10.54.29.200])
  by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 19:15:36 -0800
Received: from [10.247.41.227] (unknown [10.247.41.227])
	by linux.intel.com (Postfix) with ESMTP id D7EFA20B8CEE;
	Wed, 30 Dec 2026 19:15:32 -0800 (PST)
Message-ID: <83c83eda-149b-4954-9009-b472bcee8e65@linux.intel.com>
Date: Thu, 31 Dec 2026 11:15:31 +0800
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
Subject: Re: [PATCH 2/5] pps: generators: reject opens and report a hangup
 after removal
To: Rodolfo Giometti <giometti@enneenne.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Thomas Gleixner <tglx@kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, david.zage@intel.com,
 weifeng.voon@intel.com, hong.aun.looi@intel.com,
 christopher.s.hall@intel.com, khai.wen.tan@intel.com,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261224170008.2261788-1-khai.wen.tan@linux.intel.com>
 <20261224170008.2261788-3-khai.wen.tan@linux.intel.com>
 <39200754-5574-4404-afad-0461a942f48a@enneenne.com>
Content-Language: en-US
From: KhaiWenTan <khai.wen.tan@linux.intel.com>
In-Reply-To: <39200754-5574-4404-afad-0461a942f48a@enneenne.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/29/2026 8:16 PM, Rodolfo Giometti wrote:
> On 24/12/2026 17:59, KhaiWenTan wrote:
>> From: Voon Weifeng <weifeng.voon@intel.com>
>>
>> Keep /dev/pps-genN open while unbinding the generator driver. After
>> unbind, poll() still reports the descriptor as readable even though
>> PPS_GEN_FETCHEVENT now returns -ENODEV.
>>
>> An open() racing with unbind can also reach the driver's open callback
>> after the source has been invalidated. It succeeds but returns a file
>> descriptor on which generator ioctls fail with -ENODEV.
>>
>> Check the source under info_lock in open() and return -ENODEV if it
>> is already gone. Report EPOLLHUP | EPOLLERR from poll() when the
>> source is no longer available.
>>
>> Fixes: 86b525bed275 ("drivers pps: add PPS generators support")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Voon Weifeng <weifeng.voon@intel.com>
>> Signed-off-by: KhaiWenTan <khai.wen.tan@linux.intel.com>
>> ---
>>   drivers/pps/generators/pps_gen.c | 14 ++++++++++++--
>>   1 file changed, 12 insertions(+), 2 deletions(-)
>>
>> diff --git a/drivers/pps/generators/pps_gen.c b/drivers/pps/generators/pps_gen.c
>> index 474e17c36458d..9e1fa117a582d 100644
>> --- a/drivers/pps/generators/pps_gen.c
>> +++ b/drivers/pps/generators/pps_gen.c
>> @@ -42,6 +42,8 @@ static __poll_t pps_gen_cdev_poll(struct file *file, poll_table *wait)
>>   	struct pps_gen_device *pps_gen = file->private_data;
>>   
>>   	poll_wait(file, &pps_gen->queue, wait);
>> +	if (!READ_ONCE(pps_gen->info))
>> +		return EPOLLHUP | EPOLLERR;
>>   	return EPOLLIN | EPOLLRDNORM;
> 
> There is another bug here, in the core and not in your patch: poll()
> reports EPOLLIN even when there is no event. Can you add the patch below
> to your series, right after this one?
> 
> It was tested with pps_gen-dummy only, can you give it a try on TIO too?
> If it works, please add your Tested-by.
> 

Tested in TIO, the TIO generator is working fine with this patch. Will 
add your patch into this series.
>>   }
>>   
>> @@ -134,10 +136,18 @@ static int pps_gen_cdev_open(struct inode *inode, struct file *file)
>>   {
>>   	struct pps_gen_device *pps_gen = container_of(inode->i_cdev,
>>   				struct pps_gen_device, cdev);
>> +	int ret = 0;
>>   
>>   	get_device(&pps_gen->dev);
>> -	file->private_data = pps_gen;
>> -	return 0;
>> +	mutex_lock(&pps_gen->info_lock);
>> +	if (pps_gen->info)
>> +		file->private_data = pps_gen;
>> +	else
>> +		ret = -ENODEV;
>> +	mutex_unlock(&pps_gen->info_lock);
>> +	if (ret)
>> +		put_device(&pps_gen->dev);
>> +	return ret;
> 
> Can you use guard(mutex) here and return -ENODEV directly, with
> get_device() after the check?
Sure, will update in v2.

Best Regards,
KhaiWen
> 
>>   }
>>   
>>   static int pps_gen_cdev_release(struct inode *inode, struct file *file)
> 
> Ciao,
> 
> Rodolfo
> 
> -- >8 --
> From: Rodolfo Giometti <giometti@enneenne.com>
> Subject: [PATCH] pps: generators: fix poll support
> 
> pps_gen_cdev_poll() always returns EPOLLIN, so poll() on /dev/pps-genN
> returns at once even when there is no event to read. The program then
> calls PPS_GEN_FETCHEVENT and sleeps there until the next event.
> 
> Remember the last fetched event, as commit 12c409aa1ec2 ("pps: fix poll
> support") does for the PPS sources, and report EPOLLIN only when there is
> a newer one.
> 
> This is not enough, because PPS_GEN_FETCHEVENT waits for an event that
> comes after its own call: it would sleep even when poll() has just
> reported one. Make it wait for an event newer than the last fetched one,
> so that it returns at once when there is an event nobody has read yet.
> 
> Found while reviewing the TIO fixes with Claude, an AI assistant, which
> also wrote this change and its message.
> 
> Fixes: 86b525bed275 ("drivers pps: add PPS generators support")
> Signed-off-by: Rodolfo Giometti <giometti@enneenne.com>
> ---
>   drivers/pps/generators/pps_gen.c | 5 ++++-
>   include/linux/pps_gen_kernel.h   | 1 +
>   2 files changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/pps/generators/pps_gen.c b/drivers/pps/generators/pps_gen.c
> index 9e1fa11..7d26aa9 100644
> --- a/drivers/pps/generators/pps_gen.c
> +++ b/drivers/pps/generators/pps_gen.c
> @@ -44,6 +44,8 @@ static __poll_t pps_gen_cdev_poll(struct file *file,
>   	poll_wait(file, &pps_gen->queue, wait);
>   	if (!READ_ONCE(pps_gen->info))
>   		return EPOLLHUP | EPOLLERR;
> +	if (pps_gen->last_fetched_ev == pps_gen->last_ev)
> +		return 0;
>   	return EPOLLIN | EPOLLRDNORM;
>   }
>   
> @@ -100,7 +102,7 @@ static long pps_gen_cdev_ioctl(struct file *file,
>   
>   	case PPS_GEN_FETCHEVENT: {
>   		struct pps_gen_event info;
> -		unsigned int ev = pps_gen->last_ev;
> +		unsigned int ev = pps_gen->last_fetched_ev;
>   
>   		dev_dbg(&pps_gen->dev, "PPS_GEN_FETCHEVENT\n");
>   
> @@ -117,6 +119,7 @@ static long pps_gen_cdev_ioctl(struct file *file,
>   		spin_lock_irq(&pps_gen->lock);
>   		info.sequence = pps_gen->sequence;
>   		info.event = pps_gen->event;
> +		pps_gen->last_fetched_ev = pps_gen->last_ev;
>   		spin_unlock_irq(&pps_gen->lock);
>   
>   		ret = copy_to_user(uarg, &info, sizeof(struct pps_gen_event));
> diff --git a/include/linux/pps_gen_kernel.h b/include/linux/pps_gen_kernel.h
> index c4d22b1..5ea3419 100644
> --- a/include/linux/pps_gen_kernel.h
> +++ b/include/linux/pps_gen_kernel.h
> @@ -52,6 +52,7 @@ struct pps_gen_device {
>   	unsigned int sequence;
>   
>   	unsigned int last_ev;			/* last PPS event id */
> +	unsigned int last_fetched_ev;		/* last fetched PPS event id */
>   	wait_queue_head_t queue;		/* PPS event queue */
>   
>   	unsigned int id;			/* PPS generator unique ID */
> 

