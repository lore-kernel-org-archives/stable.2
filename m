Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798702458;
	b=n3wQVAm8WbBoyNRYeLLiaSnEbMiQF07AY3+Xo2ZIdUIc7wJ/RvH+YfnEYJ170LIdwOIM
	 CeSmEcqejt2tcIRl3BFLP8KbkvaeaWxFOHs/yOmQKKcl6OkULSvBYHTI8zAnww3P0t89x
	 C4MRxN5+7Xb3Hcuhju/UaJiWGBscmUmkQTAHWzicbYiN+LDyTAa8HcYwmYUP5gsQJMqy9
	 wnAfugW8xUuPSas9xZRLUbvVIsbTfj47AgAHDMBJ7KNc30K2w5h1gxdRL9nEiPiI4u3/L
	 SwLMy1il9mWJ8iLGXmhHyxbpkFYWY0jk1i2NjLcvhWydxpCdnwPG7yKODCYkIGZB7xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798702458;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=X/+b1uEHMnR5DPdy6key4kFx00xAP4Tq9WFV5KtckB4=;
	b=Kk4dgkJjOiQG02r1MhxvkRCUWJigdnqh/YfuM5qFq1akrvsFbxiD7uHgBxjd1rx8ysK2
	 S9J9cKne8v1UHcQo/9A/UZ4xX8G2IRTXnOWk6p35a1wR0/Wfq8hl5wepUacTxlZt0Dk5E
	 a9xtLtRbyKPEvcDk0PaGnpL0Ru9ElD0xJIDx/1VlzMmhpQPCqNG1D1EVW+BUH6xZY1jmK
	 ALNru0Dsl7VQc8njdTb4FOojXaAp6yA/94YBMUv71c6nImTmAFWkOLmh/69bniXradIVp
	 PWsaYm/PqMPEmyDZaDUFcxNlYEmDoyvJX0SoYC3ZAY2R6aftfusRv6kMHOfFZrP1J0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b1bKQoLz;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D470606A31F;
	Thu, 31 Dec 2026 07:34:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D470606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b1bKQoLz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798702458; x=1830238458;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=X/+b1uEHMnR5DPdy6key4kFx00xAP4Tq9WFV5KtckB4=;
  b=b1bKQoLzZjiBkLXVOV7XrKORdHnvsFPtJ66xHHX160WeRxb1pwH3E2mI
   mr+rHuyg4oav9kuYXxNtaBFTyN0kQs5DeYPytvln0NYqfFkBuhZ2RIM7U
   jxi9dq3eEUsGyP5sEPHdTpNv9nJXaoDAy0Tbqg6Tu9pTgQv/RPV1pMi5O
   qjqCT1q+p2imLdCWlHQMJl3yYMor4SiszlyBHx8NRRUSNoYTVJ1amHFdN
   KliPSMWjvLCZ6TRuyRPBme3lZYzGImGGWsTATDCe9YdYGA8bW9Yt8vERQ
   CXZt/2W7WhYhGRj+l5dlXDZk9zugUbNJmUe0ylLMk6TCgaWEt6FdHRUd5
   w==;
X-CSE-ConnectionGUID: h1K2l7+JQgiUbYUznkfguQ==
X-CSE-MsgGUID: RksqSrODS9CTfZn+60J3Xg==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7613552"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7613552"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 23:34:18 -0800
X-CSE-ConnectionGUID: HxmafFq5ROSMDnu+NQdz/A==
X-CSE-MsgGUID: iIRfcH1GTX+10UnzZRdQXw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="12422187"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.244.114])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 23:34:15 -0800
Date: Thu, 31 Dec 2026 09:34:12 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: KhaiWenTan <khai.wen.tan@linux.intel.com>
Cc: Rodolfo Giometti <giometti@enneenne.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Thomas Gleixner <tglx@kernel.org>, david.zage@intel.com,
	weifeng.voon@intel.com, hong.aun.looi@intel.com,
	christopher.s.hall@intel.com, khai.wen.tan@intel.com,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 3/7] pps: generators: fix poll support
Message-ID: <azYFdCdgwdQZ6hd_@ashevche-desk.local>
References: <20261231153637.3736847-1-khai.wen.tan@linux.intel.com>
 <20261231153637.3736847-4-khai.wen.tan@linux.intel.com>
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
In-Reply-To: <20261231153637.3736847-4-khai.wen.tan@linux.intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 31, 2026 at 11:36:13PM +0800, KhaiWenTan wrote:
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

...

> struct pps_gen_device {

>  	unsigned int sequence;
>  
>  	unsigned int last_ev;			/* last PPS event id */
> +	unsigned int last_fetched_ev;		/* last fetched PPS event id */
>  	wait_queue_head_t queue;		/* PPS event queue */
>  
>  	unsigned int id;			/* PPS generator unique ID */

Side question (mostly to Rodolfo), are we planning to switch to kernel-doc
format for this (these) structure(s)?

-- 
With Best Regards,
Andy Shevchenko


