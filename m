Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798703088;
	b=uiQD6L7jbPrUGhdGhriZSXNFWzgiZduk7y7mrOGbM4gKlqKRWTuOVK9duNu8/BE11fBL
	 pwxCECmmxZEp4xVenghuWfEO14pEekAjJxVzdhYcdouml4k9mcO80SdPfUiNls6/PKNtV
	 bmDpkmrUbzGl/pe0fzkhy9QHnNkQSSpKSR1rNI1kH8UesfND2KaSGwPFM6sREr24Vt+VQ
	 LHPsJvR0W0jlq+cvjagpAXa7DjDId7dT7ALZw77WYXKtp35vb/tTPsWbPZftR/1Qiq+9U
	 hFL3OQc8Dd98wyyXYV20+M5W+x0UDqVK4guKpNkIwqsik4pSjauETj43dUEW1oF4Itg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798703088;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=1LCoLmca3TXTj7yfx6xO82WTanOeZ9Njv/YRNFAffG0=;
	b=ZcoxDlDMLE+wuRsUx1KNIqUHvRUZrl5Hq7jOv9Id29XrSbhbUL5Mz/zdb7630OC5npR4
	 0T6VXsiZzTQBUPPHLy8jf5H6vOmWhbRzcUOEM1LINqAKOLLq+73E+gDh7gDxRkk3yrg9/
	 kgz1ijeMHmg3ElSNiMfOQoLjzP4vpCIDfjs7xqp5RPjIiDonCnaP2Ax+ZydfOsJkOt6nf
	 YK3XhHAfTvkUdfC3Dh3+n7KC5vJJU3Pylh7yvTqOLBH5FHCwYmAKWLbA2CZtOqKmMygmL
	 sJflyc5ZqAZCVRnCervTt+ZjFcnwAMZJTqbtvnG+rKKdVQ60T2uP5kt56dlReRJiKlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Zf0bAqgP;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C0B1606A31F;
	Thu, 31 Dec 2026 07:44:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C0B1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Zf0bAqgP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798703088; x=1830239088;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=1LCoLmca3TXTj7yfx6xO82WTanOeZ9Njv/YRNFAffG0=;
  b=Zf0bAqgPEQW437jDC+A0SRXFXwOmhx4RnyVWUexM8bUe6YP1s7a8/gwV
   sLn5UBUfPPB9HOOQ1tSJW9itoTV7x45f2K7m1ToIrOptJ5AnMx8O9yS0x
   k8Dlb2ovp/QUWNOP+aP/IkMapZQQNiOY6nKfqtb5JheJQItP2XkWHGaXX
   yJHU8qLOq+YxMMuFh9R00De3vf3jp0XA2240bmmuhqUi+hyfWgqaVmJ5Z
   jcxG5TsbR0tE1KsNsYfq9Az3iiq4BbvxXNX41J4GNgOHAM/16y++IEZiS
   CT2ITqGhaFV/FR/qM+MWBYR9Dqok3HYGzT4P1b5oIAVWxP9agcJjDR8Mi
   Q==;
X-CSE-ConnectionGUID: h30sbGxjTteXicOZJT47oQ==
X-CSE-MsgGUID: QrCvpTs3QwmdfePK1EmnHg==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7582960"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7582960"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 23:44:47 -0800
X-CSE-ConnectionGUID: RGI7wV5uSyqjp/CzeSV+Ag==
X-CSE-MsgGUID: PKxfT5ajSKOlRdA6tTNSCw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="22590975"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.244.114])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 23:44:43 -0800
Date: Thu, 31 Dec 2026 09:44:41 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: KhaiWenTan <khai.wen.tan@linux.intel.com>
Cc: Rodolfo Giometti <giometti@enneenne.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Thomas Gleixner <tglx@kernel.org>, david.zage@intel.com,
	weifeng.voon@intel.com, hong.aun.looi@intel.com,
	christopher.s.hall@intel.com, khai.wen.tan@intel.com,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 5/7] pps: generators: cancel TIO timer outside spinlock
Message-ID: <azYH6YFwLtTR7n-M@ashevche-desk.local>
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
>  	if (enable && !pps_gen->enabled) {
>  		pps_tio_direction_output(tio);
>  		hrtimer_start(&tio->timer, first_event(tio), HRTIMER_MODE_ABS);
>  	} else if (!enable && pps_gen->enabled) {
> -		hrtimer_cancel(&tio->timer);
>  		pps_tio_disable(tio);
>  	}

> @@ -235,7 +237,8 @@ static void pps_gen_tio_remove(struct platform_device *pdev)
>  	struct pps_tio *tio = platform_get_drvdata(pdev);
>  
>  	hrtimer_cancel(&tio->timer);
> -	pps_tio_disable(tio);
> +	scoped_guard(spinlock_irqsave, &tio->lock)
> +		pps_tio_disable(tio);
>  	pps_gen_unregister_source(tio->pps_gen);
>  }

I'm wondering if this piece of code can be deduplicated from both functions as

static void pps_tio_gen_quiescent(struct pps_gen_device *pps_gen, bool enable)
{
	if (enable)
		return;

	hrtimer_cancel(&tio->timer);

	// see below comment
	guard(spinlock_irqsave)(&tio->lock);

	pps_tio_disable(tio);

	// OR as it was in the remove in this patch

	scoped_guard(spinlock_irqsave, &tio->lock)
		pps_tio_disable(tio);
}

-- 
With Best Regards,
Andy Shevchenko


