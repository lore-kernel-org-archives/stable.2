Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798702557;
	b=oluDHDsWHu8Vc95SfZbg89Z7XWCLJ+bw/0oAIV5MYjtoJKBQxGsqE/csIsObGXn0zuM1
	 5fA9c1TcsVLRA8CuMOwbG4AxBJiwyl036+X9gGiTiCe/1TwAaTsP24WjhQUU4cHXYlc/y
	 Yz5atsmt05JQAwd2SIpmq8kaXZhTsDrPjtykpMBwA5uEQKOXemjAnB8Cr2wrBIXhdvufQ
	 oZHdfhTGeL4Sr3TL6PZotl8Z0kru7vYTJ7Vkcq+qnzh7xYFD9lXr8iKwS3L4yWVgcyTnF
	 kZlEGaBgcvO1FW7ZeXpbiicDqxT+7Fa6XF96QmTUte9j4X57CCTwBq5p+mZsPlGjZ9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798702557;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=EZkr+Q/J7uZKwb7+zVs7RZSwfsAZ1T8CH+dy356HgUQ=;
	b=KT+tZuVljc0WyHbeoEwv7OG205PHirhKZqUS8vwx/+3GVz6GZ96kWd7giaoGqRxVnEjA
	 L1RPV+UvDRuNT7ZXIzjFXcrJW1gWHF5mHNjVbTCyemrDzhpImqPvSbMHG606S+J20NOCN
	 /UwKq9O31M5n4lRxaGWuoYP2V6RVBXa1Ap4kb202xp6crI2jpxGlv/zNqDZyXO9lUBVeQ
	 klKkJSy1zS1PTbtc/5+bb7IsGmC1O8uSudJO6VTezLqskjYVRaewUbgGaQYO18G0WnCcB
	 8prAq7wJS3ctlHZNMWC5UTfo9HlLsefgNQWJqOdIGuCFZ+rSLuQsS9an2t8tAXmh7Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V3cn2q6v;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9AB9606A31F;
	Thu, 31 Dec 2026 07:35:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9AB9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V3cn2q6v
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798702557; x=1830238557;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=EZkr+Q/J7uZKwb7+zVs7RZSwfsAZ1T8CH+dy356HgUQ=;
  b=V3cn2q6vaVD59zPtm1pZSuu5odE9VhHtkcWHIUw7u7J1FP7k1cekXWiQ
   JeE3FmFlh0Tla6QKUAakl5Mx2TLFCdHYaesVedLxtA1zWozpm5HvQFgta
   z8dndz0IZ29UQdIOA86uCIQVcG8F1EP5z76MSbBr0NpiKk09bhAaCDZMu
   sBJhDne/gWNnMrY1V50py6NKtrApLqk/d13By69poRs0qf09+nbPUjKQY
   ORqL/o4OfDEFjScwyAR/349zpdbutbiiA2Qtddx9Pa2472XUX7GU8cc4/
   HVvTFRlbh5gM2o13x/6WfDLRjIcGdKGAayaDDyBzY9rCcV+K44KcmqrVQ
   Q==;
X-CSE-ConnectionGUID: Nd2AEyt3QOO5ph6ozuUQxA==
X-CSE-MsgGUID: 8/TyTnCCRwGmz6UOQtAg3A==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7469692"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7469692"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 23:35:57 -0800
X-CSE-ConnectionGUID: 99PdJE+3QPCd8Hp/TdRvbQ==
X-CSE-MsgGUID: 4rFZP1ZJQOWMt5vTZ8qREg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20812538"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.244.114])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 23:35:53 -0800
Date: Thu, 31 Dec 2026 09:35:50 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: KhaiWenTan <khai.wen.tan@linux.intel.com>
Cc: Rodolfo Giometti <giometti@enneenne.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Thomas Gleixner <tglx@kernel.org>, david.zage@intel.com,
	weifeng.voon@intel.com, hong.aun.looi@intel.com,
	christopher.s.hall@intel.com, khai.wen.tan@intel.com,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 5/7] pps: generators: cancel TIO timer outside spinlock
Message-ID: <azYF1pZ2kuB9-EUJ@ashevche-desk.local>
References: <20261231153637.3736847-1-khai.wen.tan@linux.intel.com>
 <20261231153637.3736847-6-khai.wen.tan@linux.intel.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261231153637.3736847-6-khai.wen.tan@linux.intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 31, 2026 at 11:36:15PM +0800, KhaiWenTan wrote:
> 
> Disabling the TIO PPS generator through sysfs or PPS_GEN_SETENABLE
> can hang if the timer callback is running on another CPU.
> 
> pps_tio_gen_enable() calls hrtimer_cancel() while holding tio->lock.
> If the callback is waiting for that lock, hrtimer_cancel() waits for
> the callback to finish, but the callback cannot proceed until the
> caller releases the lock.
> 
> Cancel the timer before taking tio->lock in pps_tio_gen_enable()
> so that the timer callback can finish.
> 
> Userspace can still issue enable or disable requests until the source
> is unregistered. Protect pps_tio_disable() with tio->lock in
> pps_gen_tio_remove() to serialize hardware access with those requests.
> Keep timer cancellation outside the lock here as well.

...

> +	if (!enable)
> +		hrtimer_cancel(&tio->timer);
> +
>  	guard(spinlock_irqsave)(&tio->lock);

While at it, add a blank line here.

>  	if (enable && !pps_gen->enabled) {
>  		pps_tio_direction_output(tio);
>  		hrtimer_start(&tio->timer, first_event(tio), HRTIMER_MODE_ABS);
>  	} else if (!enable && pps_gen->enabled) {
> -		hrtimer_cancel(&tio->timer);
>  		pps_tio_disable(tio);
>  	}

-- 
With Best Regards,
Andy Shevchenko


