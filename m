Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798686925;
	b=gsc2+k5P0tnlFNWPjPpABg9ninwVNtwmqx+vV3QMUq+7Ff8BbeZSN4LMbCaqANn530nE
	 /XFjGKPqqwmSCzgVpZAstaG1Tdftq9ybGoOR5rYhrJvNW5RHDh8xYUN0T7fxOW6K3oaeT
	 +Cw4gX/kakOt0JeGIpR6fkuE7Iaf3eyN3Esf3tkqPEth57S1ngmP8bUT563RJBR+jSUZ2
	 umvcq7OBy4Xi1orcNOJlUHfr/d21KSptszdYN8sr/vuxNIIG0xhjjEWgZPdCg6F0sN+kJ
	 jfZCfOiHvdiV06odW2iL8olhS+HFCGvRgn3A+vSJ6mjo9aiFOnskbMNjsM5c+XM9Shg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798686925;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=KtV0Mtx5S+yTSm+URVdbQ4xqDvFy2G5gtMyP5JTWWow=;
	b=nkc1i/ZGBIMw6fPLg6n/DlDv0PSv+vTL8DqIl8WJUiBrOQcGuQNwRzzmXLi5CB3GXKXp
	 Fq1DyQYEb1Y8u+XEcVkLISmhIC1SC9XXrsgXJcq/xj4GccfFcxv64wIr//nq8PdvmNB4B
	 SXXBS/KV8Xm+Or3LzgpV2jxvEifbF36M5VQg4tpQKWpjC6tSwgbKNdzhflVIMgTrvRlB7
	 jOtCjmOA73pjFIBzpBQ9kwAfi+iPo+DfF1X92DKOgB790kUFQRuI0VaSN3cCLMdmnlY1w
	 w8sfSwLMbv7+SG1AlABTHOBMob/nLxJjBOjgo/h2HIuRqyHpdkh179y8sDMMeAB0G5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hOtBYpvY;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DE93606A31F;
	Thu, 31 Dec 2026 03:15:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DE93606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hOtBYpvY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798686925; x=1830222925;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=KtV0Mtx5S+yTSm+URVdbQ4xqDvFy2G5gtMyP5JTWWow=;
  b=hOtBYpvYUcHCeGALTGNY/CSXoFquV2QVFM/h+IIIYo9cuT7qFQDIcfVw
   Q54HI/vShMQLeqNnidfj+iLkwUf5l0LED08c+b6zZ9YR6aME8GrUNRFaU
   U1qFcb2+5pXLYDuYSW9xeJb639seflaYh9ednlp+tzV+8I20lFTRCwa4e
   RB48p11VuOVOss0wFVYnciLxacat8XYGA+tQyhXhkxNzMx8z+5/poBItV
   Wc3i69BK/DB/tLL7yRrXbJFnmOzYBPitPUEvlo0qSmfUV74lFDGmUqgSP
   4HGFg0Kjjnjub9WT/CQdTqIIc1ftTz4I9kfK3CvmolIbB8HEjjFIxMa/Q
   A==;
X-CSE-ConnectionGUID: 8cdoX0RvQtWhXWpnuvMlrw==
X-CSE-MsgGUID: uTSkyHN+R1ml7339Z8mnQQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7477751"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7477751"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 19:15:25 -0800
X-CSE-ConnectionGUID: BwlsvmtnQZurFrzTNpbOdw==
X-CSE-MsgGUID: 8TZDagwMSOa/5raNQ4bs5Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20729309"
Received: from linux.intel.com ([10.54.29.200])
  by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 19:15:25 -0800
Received: from [10.247.41.227] (unknown [10.247.41.227])
	by linux.intel.com (Postfix) with ESMTP id 0F1C320B8CEF;
	Wed, 30 Dec 2026 19:15:21 -0800 (PST)
Message-ID: <8299b210-6e5a-4ead-9f85-ab29c595095e@linux.intel.com>
Date: Thu, 31 Dec 2026 11:15:20 +0800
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
Subject: Re: [PATCH 1/5] pps: generators: serialize sysfs callbacks with
 ioctls
To: Rodolfo Giometti <giometti@enneenne.com>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Thomas Gleixner <tglx@kernel.org>, david.zage@intel.com,
 weifeng.voon@intel.com, hong.aun.looi@intel.com,
 christopher.s.hall@intel.com, khai.wen.tan@intel.com,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261224170008.2261788-1-khai.wen.tan@linux.intel.com>
 <20261224170008.2261788-2-khai.wen.tan@linux.intel.com>
 <74a95ff6-5d89-4891-8f3c-2dfecc13c814@enneenne.com>
 <azO8CBiDVqaY47rP@ashevche-desk.local>
 <0ff02e3c-4356-44b6-9c32-73da8276bfbe@enneenne.com>
Content-Language: en-US
From: KhaiWenTan <khai.wen.tan@linux.intel.com>
In-Reply-To: <0ff02e3c-4356-44b6-9c32-73da8276bfbe@enneenne.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/31/2026 12:14 AM, Rodolfo Giometti wrote:
> On 29/12/2026 14:56, Andy Shevchenko wrote:
>> On Tue, Dec 29, 2026 at 01:16:00PM +0100, Rodolfo Giometti wrote:
>>> On 24/12/2026 17:59, KhaiWenTan wrote:
>>>> +	mutex_lock(&pps_gen->info_lock);
>>>>   	ret = pps_gen->info->enable(pps_gen, status);
>>>> +	if (!ret)
>>>> +		pps_gen->enabled = status;
>>>> +	mutex_unlock(&pps_gen->info_lock);
>>>>   	if (ret)
>>>>   		return ret;
>>>> -	pps_gen->enabled = status;
>>>
>>> Can you use scoped_guard() here, as PPS_GEN_SETENABLE does?
>>
>> Why not guard()()?
> 
> It's the same to me, guard() is fine too.
> 
> Ciao,
> 
> Rodolfo
> 
I will be using guard() for this part, update like below:

+	guard(mutex)(&pps_gen->info_lock);
	ret = pps_gen->info->enable(pps_gen, status);
	if (ret)
		return ret;
	pps_gen->enabled = status;

This should be able to minimize the patch size and maintain how this 
patch works.

I also remove the info_lock in other functions, only remains the lock in 
enable_store().

Best Regards,
KhaiWen
