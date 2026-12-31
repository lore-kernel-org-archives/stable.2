Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704427;
	b=34xGP/mv9s1BnteMyDy500SL53vyNYERyW8e87UhVEGjzN2UGb4zc3yzIiokgSvENe6s
	 bNfdOPaUwJz5qVq31+no6FxzUfM3DQN8YXMk2K/TXfzAV8GPGXPPGl++xya0RuwhAIada
	 6VT9l5DcgvRUw67i0qkohSTDN9Tn+ekZb5ibcv4ybW2G2phNb+i78FfJ87ghbMIiQFdZX
	 PubPfKehLhzLoIb/Ci0ml3IutQqX5sX7kgF4dUnhZmBRwo2MMoXBFTU7Cj5hGKguTGoNP
	 8sTlD6lJRZuXF5w8b9n4QbDfdzHrxJvUFNf9XiCmueUmSnjCF/W5kJ3hNHRT2CD517A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704427;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=oWqWRz0/rrMYT2v9hYsEYlalt/yz/OlttbFJ+DiOOcs=;
	b=AhkvyiG3ZZWnbzu9KMD03bxkzBKQl0/YZO7pT+HeTawZdCK2u+XQDAyMVMvSHRVjjSRJ
	 b3hn5JC2/h54UrohUZMK9BApy0lh/gPskBJO6DKCb6EfcARnb6rr9eFAW0zr2q6AB9/wv
	 EccEj5sW6++XeWf50Nmu4s6zZDl0y9U8f8hG3aWX0Ljjv5N8dGfxWIf0KRDcsmlR1aL+f
	 c/CmesTxjaP4iDnUUTNxiRAapURN4hb4vAhaIzOoLjcATk7pcgDr/tVyOnyhFNOi6DlIy
	 2oyGB82q5jYAQxOthHRGAAslNGaZohA/2B0q5pZNmrAgTFecrmoSrNkWyvFpWjndI3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aq+j70xY;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4986606A31F;
	Thu, 31 Dec 2026 08:07:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4986606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aq+j70xY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798704427; x=1830240427;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=oWqWRz0/rrMYT2v9hYsEYlalt/yz/OlttbFJ+DiOOcs=;
  b=aq+j70xYFUSl1cZW9woBzXWJI1qJZ73efR0Mb/TdkqKhlOw+cvWgFWg6
   /JW75ITlX3HwqVEeOdXmlsnhgo3QQ/mtdQiNAydvoebxejWje7ptXpIYH
   EQs3gCH5ohQxnROVidZQb6FSFQbwkl7Z7gnugxLijPb7EX6N7O7GTAirf
   lFPt0Uk/w367jmdJxcHDkX4NOtW2ivCYo3FUQnt0uUnTIKE/JaKyDJZa6
   GT4Q7zhip5Dmypt4TjPhZsLfqlznCqFi+qVM5KwHL4w4emHbVBZJCqPx2
   z/G2ClT+bKdLsU8sEfc4vCNMwL7h2tEi67bci8Ma2NoC/JBwO5lB9lHAH
   g==;
X-CSE-ConnectionGUID: WXBm0+0BTJKC+kJN6H9FkA==
X-CSE-MsgGUID: 0ACFo7v2TwKWU8QJtmZMCA==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7507631"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7507631"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 00:07:06 -0800
X-CSE-ConnectionGUID: 1yVHt8EYRBy1Ake5y5gB1w==
X-CSE-MsgGUID: WpZu7utJRrCb2ucO0A9NxQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="21179003"
Received: from linux.intel.com ([10.54.29.200])
  by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 00:07:06 -0800
Received: from [10.247.120.52] (unknown [10.247.120.52])
	by linux.intel.com (Postfix) with ESMTP id 896BA20B8CEE;
	Thu, 31 Dec 2026 00:07:03 -0800 (PST)
Message-ID: <2e004343-d16e-4071-9969-7454f441d111@linux.intel.com>
Date: Thu, 31 Dec 2026 16:07:01 +0800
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
Subject: Re: [PATCH v2 1/7] pps: generators: serialize sysfs enable requests
 with ioctls
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Rodolfo Giometti <giometti@enneenne.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Thomas Gleixner <tglx@kernel.org>, david.zage@intel.com,
 weifeng.voon@intel.com, hong.aun.looi@intel.com,
 christopher.s.hall@intel.com, khai.wen.tan@intel.com,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261231153637.3736847-1-khai.wen.tan@linux.intel.com>
 <20261231153637.3736847-2-khai.wen.tan@linux.intel.com>
 <azYE9P7I6HdPkOqS@ashevche-desk.local>
Content-Language: en-US
From: KhaiWenTan <khai.wen.tan@linux.intel.com>
In-Reply-To: <azYE9P7I6HdPkOqS@ashevche-desk.local>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/31/2026 3:32 PM, Andy Shevchenko wrote:
> On Thu, Dec 31, 2026 at 11:36:11PM +0800, KhaiWenTan wrote:
>>
>> On a disabled TIO generator, writing 1 to the sysfs enable attribute
>> while another thread issues PPS_GEN_SETENABLE with a value of 0 can
>> leave the timer stopped even though pps_gen->enabled is true. A later
>> enable request then succeeds without producing any pulses.
>>
>> PPS_GEN_SETENABLE holds info_lock across the driver's enable callback
>> and the update of pps_gen->enabled, but enable_store() does not. Once
>> the sysfs callback starts the timer, the ioctl can cancel it and clear
>> pps_gen->enabled before enable_store() writes true back to the flag.
>> The TIO driver then skips restarting the timer on the next enable
>> request because it sees the generator as already enabled.
>>
>> Hold info_lock across the driver callback and the state update in
>> enable_store() so that PPS_GEN_SETENABLE cannot run between them.
>>
>> Unlike the ioctl handler, enable_store() does not need to check for
>> a NULL pps_gen->info. cdev_device_del() drains active sysfs callbacks
>> before pps_gen_unregister_cdev() clears the pointer.
> 
> ...
> 
>> +	guard(mutex)(&pps_gen->info_lock);
> 
> You should wait at least 24h from your last reply in the previous thread to
> make sure nobody else has something to add. As I replied previously here is a
> blank line missing.
> 
>>   	ret = pps_gen->info->enable(pps_gen, status);
>>   	if (ret)
>>   		return ret;
> 
Hi Andy, Rodolfo,

Sorry, my mistakes. Will take extra cautious on this for following 
patches submitting.

I will be out for next week (Jan 4 till Jan 11 2027), will continue with 
v3 update after I came back.

Wish you all a Happy New Year! :-)

Best Regards,
KhaiWen
