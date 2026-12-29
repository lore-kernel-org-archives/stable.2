Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798554565;
	b=i0EgtPHu8jrfDs5t9OHgnLAaUsuuAldXfISVswWpaIqjnlWpS8CiRud+/8+u6U1hHLZT
	 xXHmvRgPIgN4iJCj0irAMNQasnpYfANLwvr4L0PC0SCQD/DT2wJ8UZIH0NVclLCQE+bnS
	 utZEbu7+0CDH371Cvax66qj1aJ+i9tVkcogja2mkM0aYGMGKnESnpSmt2MPF3HHfvWmyH
	 E68BSjKlquS3UlrB7xgx+tA3NyBjyMtud6Rto/heWMLob0j22Qd5tMVI2JrrV5OvttPLC
	 xtuoPKud9IWbVjNnDXOtpsHQ+TjUZACkkQVK2JUYlFW5qJE9T4Ya/iXu6scnjPrckww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798554565;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=WGDjeoI8elgCyDkt1nCPhvy0FCwqIieoACKRtXuttkc=;
	b=PU8DU4yC4VWylCPVnrC8AjCE4x5jOFJ2kJ8jMshemMAacujNEhtkc1eMNKNmNDw9871+
	 YsmbKZ2rCTZ/nFTEZUP2NTIq01LVgMsNjtLqhD14juPXmX4CQO6u+aiRENWzCmwX24g9w
	 wHVyC6rwmxNJKqY2LgYojq+omqf65qGZIgkQfdVbbiJzhf3SVEVFU1XR09D6seqkP9Qpl
	 qb34sxO5rfLS7+Jt5O/+M4wh/qNvsXicqmmIYSK1WVN+CdH6dQNtdmlbz54/lpTHtebry
	 YN782voYDxLd7Fft3xUlrGJgou0VriFAabrKHpbFwTh7uQZhz/oEwrJv42kDVNXAKAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Xu2fdVSp;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36659606A31F;
	Tue, 29 Dec 2026 14:29:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36659606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Xu2fdVSp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798554565; x=1830090565;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=WGDjeoI8elgCyDkt1nCPhvy0FCwqIieoACKRtXuttkc=;
  b=Xu2fdVSpbN2mBZ27W4sUb7FidsZkZ2xIMNmkB2g9g23HeP2pqKmW64Dw
   KGtVjuhjvpavqWN23nrDUmrVgEZZQfBSxGO6I0WV9dEp1lmefdrkyJim+
   VVJLFxm9vnYZ5mI+rLx/A2LapKp9gTIJLMKcJh6v+CinwXsub4qFKHLFV
   QZdmUd+uzDnOi3pU05eKv0pCMHAYQvOlggJ4V5jGJqjZGFcHrwkz2Y4Ov
   jy8z3OyedtnNY/uBF8XSuMA0nOj7/GMiivvEvde5FLwvCXf0pmOGuB7NF
   Z/rzZk6v+B2v+xLxR6w5xm5EJpqD4PFtACB5fWJc8zOReBpLD7DISqONY
   g==;
X-CSE-ConnectionGUID: OTFtAPRzQ86wE7xLTZVxvA==
X-CSE-MsgGUID: MqQOiDqQQjukgvbLr2xC7w==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7483646"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7483646"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 05:56:29 -0800
X-CSE-ConnectionGUID: IybTwsTUTl2vf+NIDnrknQ==
X-CSE-MsgGUID: qNomOGspQ8KMZEBqlUQp0w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="20799128"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.230])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 05:56:27 -0800
Date: Tue, 29 Dec 2026 15:56:24 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Rodolfo Giometti <giometti@enneenne.com>
Cc: KhaiWenTan <khai.wen.tan@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Thomas Gleixner <tglx@kernel.org>, david.zage@intel.com,
	weifeng.voon@intel.com, hong.aun.looi@intel.com,
	christopher.s.hall@intel.com, khai.wen.tan@intel.com,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 1/5] pps: generators: serialize sysfs callbacks with
 ioctls
Message-ID: <azO8CBiDVqaY47rP@ashevche-desk.local>
References: <20261224170008.2261788-1-khai.wen.tan@linux.intel.com>
 <20261224170008.2261788-2-khai.wen.tan@linux.intel.com>
 <74a95ff6-5d89-4891-8f3c-2dfecc13c814@enneenne.com>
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
In-Reply-To: <74a95ff6-5d89-4891-8f3c-2dfecc13c814@enneenne.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 29, 2026 at 01:16:00PM +0100, Rodolfo Giometti wrote:
> On 24/12/2026 17:59, KhaiWenTan wrote:
> > 
> > On a disabled TIO generator, writing 1 to the sysfs enable attribute
> > while another thread issues PPS_GEN_SETENABLE with a value of 0 can
> > leave the timer stopped even though pps_gen->enabled is true. A later
> > enable request then succeeds without producing any pulses.
> > 
> > PPS_GEN_SETENABLE holds info_lock across the driver's enable callback
> > and the update of pps_gen->enabled, but enable_store() does not. Once
> > the sysfs callback starts the timer, the ioctl can cancel it and clear
> > pps_gen->enabled before enable_store() writes true back to the flag.
> > The TIO driver then skips restarting the timer on the next enable
> > request because it sees the generator as already enabled.
> > 
> > Hold info_lock across the driver callback and the state update in
> > enable_store() so that PPS_GEN_SETENABLE cannot run between them.
> > Use the same lock in system_show() and time_show() to serialize their
> > access to the source with enable and disable requests.
> > 
> > Unlike an open character device, a sysfs callback cannot outlive
> > source removal. cdev_device_del() drains active sysfs callbacks before
> > pps_gen_unregister_cdev() clears pps_gen->info, so the callbacks need
> > no NULL check.
> 
> Then what does the lock protect in system_show() and time_show()? If it
> protects nothing there, can you drop it and keep only the enable_store()
> change? This patch goes to stable, so the smaller the better.

If you want even smaller, it should use guard()() from cleanup.h.
With that being done, the rest can be still in the fix for the sake
of consistency.

...

> > +	mutex_lock(&pps_gen->info_lock);
> >  	ret = pps_gen->info->enable(pps_gen, status);
> > +	if (!ret)
> > +		pps_gen->enabled = status;
> > +	mutex_unlock(&pps_gen->info_lock);
> >  	if (ret)
> >  		return ret;
> > -	pps_gen->enabled = status;
> 
> Can you use scoped_guard() here, as PPS_GEN_SETENABLE does?

Why not guard()()?

-- 
With Best Regards,
Andy Shevchenko


