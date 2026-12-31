Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798703247;
	b=2SNRBX1O03+5tjrUNphUYPo1lH/uXJwINO7SwOGh7Nqv33R3MtmvJZo0qylzy9Rzo0/V
	 u+NKXUuC1VhiT/7icFBCzalV1xyC+AlpeGEL2FNfPuWZOsER6GvVmNzIRZDQPvWS+2e+t
	 2X3sUUj6Fld7OdFB5FCbZGspWATe3ArLIarf6K/a/n7DJWymV2DsN6M4S8r5wD61J1lJZ
	 TbX5RSGXRkQDe0S9cl+oidR2fRnMfWNlNCS0mPB5+tVPn2lm8PnuLVRo/1v521aGxXnwU
	 VP2DaWH9GTTXwrYxHfrG2+PbGVCxtj2birBBevrm4KylLUgr07NvqcT/2I6tDr12Xhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798703247;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=I0/UwnTAVbv5Ki0r1Z39xnEiZyBsrSJaR6p8o0AUBAY=;
	b=zJ4i44aeVnoKNgbrO5zqYAR6Spgvoyd2zn2FsWxFg2OGoUO0Pog9CPm8nB3Zhb5c06c7
	 7JBORPIWvhA42vkTwk4aUiM1f3XDZke3D42cr1Fa2eXdC5P6QjjeXTeG3mKCL72T2wNUe
	 nAbW3mWXkt5YGlLkVEGRdivECBOWYSjSZEV2N+C/shNEBEz74L8EmVtWvBUxzXGnOBpGu
	 0uvwoWeq2oN8b0d3U8GOeLTWNQwtQ5qQloZ2R1Vfd5H1s3r+7NHEeg/BjMnTTJ4kM0ukO
	 3dcphxmd/LaDq/+/mysvoc+z89gcUGfDcsu4oPz9aKC0PoT3KK+t1H/A/A1lGURkSiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HytdNulu;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 900BA606A683;
	Thu, 31 Dec 2026 07:47:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 900BA606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HytdNulu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798703246; x=1830239246;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=I0/UwnTAVbv5Ki0r1Z39xnEiZyBsrSJaR6p8o0AUBAY=;
  b=HytdNulu54vMu2WKjpxBoOpuD0SGa0abD/O7A+9R5qAL60WMEZNAcmth
   x2NeNQ/gUxKOXowTNEb3cjQAsEXvAaU6lsuN4hKQabeKWLNUBOwMmJnQC
   HCg6Npkk4wALsnEeVpn6TYFnmxikDV0BZISTIOx/6WVGOsWDB4L4a/HH/
   3zbBYU+KfFd36VL2nVI2aTIiRmlqeapq38DOMNu/SskyE8rpmgDcqdpk/
   +kbb+oTodXV2pGgiyD+0bzuSuuAK3iSX2P1ebSk9PdvgXM+tGZG/Aivof
   MgvmoWbowvBo+dP8DDUKyhSzo8j/dVy1u9o4HDdDoBTKr650Sar9XB38P
   A==;
X-CSE-ConnectionGUID: nWIoH3ooRwmvRyHdO46VRw==
X-CSE-MsgGUID: zS2InZLDRLuHiF/OO4bwkA==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7638444"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7638444"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 23:47:26 -0800
X-CSE-ConnectionGUID: OwgDxIRtR/+BQHQgmIxfYA==
X-CSE-MsgGUID: 6Y7d0+JLQD2LKsB/REhs/w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20765883"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.244.114])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 23:47:23 -0800
Date: Thu, 31 Dec 2026 09:47:20 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: KhaiWenTan <khai.wen.tan@linux.intel.com>
Cc: Rodolfo Giometti <giometti@enneenne.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Thomas Gleixner <tglx@kernel.org>, david.zage@intel.com,
	weifeng.voon@intel.com, hong.aun.looi@intel.com,
	christopher.s.hall@intel.com, khai.wen.tan@intel.com,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 6/7] pps: generators: stop TIO driver from writing
 pps_gen->enabled
Message-ID: <azYIiN4pFDu26Gnv@ashevche-desk.local>
References: <20261231153637.3736847-1-khai.wen.tan@linux.intel.com>
 <20261231153637.3736847-7-khai.wen.tan@linux.intel.com>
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
In-Reply-To: <20261231153637.3736847-7-khai.wen.tan@linux.intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 31, 2026 at 11:36:16PM +0800, KhaiWenTan wrote:
> 
> pps_gen->enabled belongs to the PPS generator core, which sets it under
> info_lock after a successful ->enable() call. The TIO driver writes the
> same field too, under its own spinlock and from the hrtimer callback,
> and uses it to decide whether the hardware has to be started or
> stopped. The field therefore has two owners that do not share a lock.
> 
> This can leave the output stopped although an enable request succeeded:
> 
>   1. An enable request calls pps_tio_gen_enable(), which returns 0.
>   2. Before the core records the request, the timer callback detects a
>      missed pulse, stops the hardware and clears pps_gen->enabled.
>   3. The core sets pps_gen->enabled to true.
> 
> The flag now says enabled while the hardware is stopped, so the next
> enable request finds it set and does not restart the timer. The output
> stays off until userspace disables and enables the generator again.
> 
> Leave pps_gen->enabled under the exclusive control of the PPS
> generator core. Track the hardware state separately in hw_enabled,
> protected by tio->lock.
> 
> When the timer callback stops the hardware after a missed pulse,
> it clears hw_enabled without changing the state recorded by the
> core. A subsequent enable request can then restart the generator
> without an intervening disable request.
> 
> The core retains the state of the last successful request and may
> still call ->enable(false) during teardown. The driver cancels the
> timer but skips disabling the hardware if it is already stopped.

...

> struct pps_tio {

>  	struct hrtimer timer;
>  	void __iomem *base;
>  	u32 prev_count;
> +	bool hw_enabled;
>  	spinlock_t lock;
>  	struct device *dev;
>  };

Have you checked this with `pahole`?

-- 
With Best Regards,
Andy Shevchenko


