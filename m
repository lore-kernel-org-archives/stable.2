Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798686910;
	b=LavmdV5f5LHBKp6KxQNd2Fwxum7m0ZNMrfrsJTVq5m60ivwWlXpVUYaIJmL40VqgxTqo
	 VNwOCzzbu4i568jubX6KDnFJl69oJm8a1uTCH94I+uD/N4hNghnUHnm2p80k05qX2Mv8U
	 P6L/VuVHn0hU/32fCzVs7g+Da6EKKoVTiE+DMETWRFplerbp37qNrLrNmnz1cbBMmwKBB
	 xQtN8zYUb/BtpONMjLwnaRq4wl3nEerFZgm0qaNtAgQ2fiP6X/Rki7kOgNQs22STykxEd
	 X8Vg99skvQib3v3jKNfB9/3l8DmSblavouTAmasKHseGLs0WRigA/YdCC8r8cPYy4oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798686910;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=f5N7VrWwp1tTfyHphUZCnBhAwRS4iAKHA/u2sC+RvRA=;
	b=c1C0nEYm2PyHgLz9kU+JoRFxhrkWqqhA48Uicg6banK0BergfkFFTyoxOsh/6Bdnp6fR
	 OevR9BXiKdiKyLH7EHsRjogNwqq7p4bf7G0n6GMpY3qTkkpLOBiK4tWAHLwiVqQvxI2vC
	 R7pxE6J8jZ3s5ZzwO7gujnPqWPWVVPJryr642N8ml/OyNinXgtRTu03bhmlvD1fVeqVyZ
	 p8Utwy/u+++1DkmYM1J5b8jVFad+aysCsIowDBHXL95Lt/1/pclQqnukF5YI5SwqsrTq3
	 JllvUEIFvEXmm64BYx7gDFrjg3PUeHIzJiNUCNW4RBAtnGMGGsXEFnQxPd7k/SwEjTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dsdvTUnu;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68705606A685;
	Thu, 31 Dec 2026 03:15:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68705606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dsdvTUnu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798686909; x=1830222909;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=f5N7VrWwp1tTfyHphUZCnBhAwRS4iAKHA/u2sC+RvRA=;
  b=dsdvTUnuchHJuW13SLx46me/ZczOEgFLXuDjf3JVOLnLNbkxfoXTtDFL
   2rj0uii80a5jDz73o3V5JxrWf8wW0PePwad1KegMGYKSNLJFsD6j6Tojh
   HjdR74Z5dN+uvYfMYwMghqrMfhq93tHiKKPvqNoUpRDu3mxPuPwqBeXQh
   nW74U9cg6amCb5ZX4pQwu7mFD6yZmm3pvCOINEArNbaXKZ9n7bI1kXr90
   Zy/DGWNtpg1AeXMEJjPHLPySB7sv2VqtpTCtSJlC93PLMNtm2w1hsMtKa
   lUZVWIekfW/KwEmJfjDIp9W24h0xjl1N9gEcgpdHeYaiJT7KQRIYSIL5h
   g==;
X-CSE-ConnectionGUID: AmNWaRKcTjWTE+Gx3ZsPzA==
X-CSE-MsgGUID: JhhJAMJuRqKwT0PfAB6CWg==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7741036"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7741036"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 19:15:09 -0800
X-CSE-ConnectionGUID: F8/mjpeqSXGtzM+0XXC8ow==
X-CSE-MsgGUID: gybUmgNDSTyDT51UJ9zOxw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="17623246"
Received: from linux.intel.com ([10.54.29.200])
  by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 19:15:08 -0800
Received: from [10.247.41.227] (unknown [10.247.41.227])
	by linux.intel.com (Postfix) with ESMTP id 1AA0320B8CEE;
	Wed, 30 Dec 2026 19:15:05 -0800 (PST)
Message-ID: <68ccdd06-b94a-4873-913c-85d0e991b354@linux.intel.com>
Date: Thu, 31 Dec 2026 11:15:00 +0800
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
Subject: Re: [PATCH 0/5] pps: generators: fix races in enable, disable and
 removal
To: Rodolfo Giometti <giometti@enneenne.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Thomas Gleixner <tglx@kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, david.zage@intel.com,
 weifeng.voon@intel.com, hong.aun.looi@intel.com,
 christopher.s.hall@intel.com, khai.wen.tan@intel.com,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261224170008.2261788-1-khai.wen.tan@linux.intel.com>
 <f4e959a1-a389-4839-8c52-20c1dde56a8b@enneenne.com>
Content-Language: en-US
From: KhaiWenTan <khai.wen.tan@linux.intel.com>
In-Reply-To: <f4e959a1-a389-4839-8c52-20c1dde56a8b@enneenne.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/29/2026 8:16 PM, Rodolfo Giometti wrote:
> On 24/12/2026 17:59, KhaiWenTan wrote:
>> Voon Weifeng (5):
>>    pps: generators: serialize sysfs callbacks with ioctls
>>    pps: generators: reject opens and report a hangup after removal
>>    pps: generators: handle character device registration failure
>>    pps: generators: cancel TIO timer outside spinlock
>>    pps: generators: stop TIO driver from writing pps_gen->enabled
> 
> Isn't there one more race, in pps_gen_tio_probe()? It registers the
> source before the ioremap, hrtimer_setup() and spin_lock_init(): what
> happens if userspace enables the generator right there, or if the
> ioremap fails?
> 
> After 5/5 pps_tio_disable() writes tio->hw_enabled and not
> tio->pps_gen->enabled, so can you add a patch on top that registers the
> source last? Something like this:
> 
> 	platform_set_drvdata(pdev, tio);
> 
> 	tio->pps_gen = pps_gen_register_source(&tio->gen_info);
> 	return PTR_ERR_OR_ZERO(tio->pps_gen);
> 
> Ciao,
> 
> Rodolfo
> 
Good catch. I will be adding this fix as a new patch in this series.

Best Regards,
KhaiWen
