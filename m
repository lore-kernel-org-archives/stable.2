Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798714809;
	b=ag4hvpgNE0ioDKQOKVazGHJuIAUq8tu48CHz94fNSjEEHdka5mANHLBg4EjVZkb32fE9
	 ty69kq3SpNvLL3UVsitVPBrDBF0bVyDdJChlStpMtNZlQcnqZLFR3MfpwHMMXKzvwBiJX
	 8ktqAze0FYHObqjuzeViN+0ZARqH7GGdrHI+482KGR3d5mr9zTO9+GFgG8uTGmD2sOBwm
	 2NsZN+tY+JdCcHgNdqXZdetBJL0+Ce3dE20jYTMIFoUnzQd3pu5l+og+fS2jPm7TmsO0g
	 NPL1QdKCPjz/zWNB2S8S48bS6F2yN6doPAs3rbm1v+r/1N+nE9iv/tWCX/SR7ThgYYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798714809;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=IVWP0rim/bRnV6W1qZkAtClaWfBbiwX/Jp1QM6eYoqI=;
	b=y3O53ape/pXrqZlTB7SQ6BEsNXa+5gnroChrvaiCv90wMy/Y3Qv2XMuRLpA8xCTa6he8
	 uXCD2OaKaV9VbcgLUctVgMg6t5b6BYnpJXtTziGbBFIvHCI6YAVbpuUeMu6IcavSgk/0O
	 8BIqlAGrT2ZFpHmcBtdqTCPkOL3evLB54ftcEtjrHelNetM9ATM+sC4IL5yPYGfBbAyXp
	 TA8Sg9hSud5IBSGD2Z5AF8GtDZKHaqjmb+E0ANlEdJPf5Unb7PBAN3///qnPe9RjGmjW0
	 WFD4FaPfzrEYamx1XRwFjvX6RysaBfhp7bmiOLWBqzlPRl2rXIzLyjGj+3vqmvWdR2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VPo5awTz;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DAED606A31F;
	Thu, 31 Dec 2026 11:00:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DAED606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VPo5awTz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798714809; x=1830250809;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=IVWP0rim/bRnV6W1qZkAtClaWfBbiwX/Jp1QM6eYoqI=;
  b=VPo5awTztsUU9zaqC6k2OLuf3VWS+WwCt+wOF8bLneLVM3UnPY0Hdvkh
   Q3Wrx0mG6Ez9cFpMlOMS87+EiovpKQBIn44RjBvuj1WmjBTd1dx4ExzFO
   S5daz16TAoFBpiJRMUcIuJabPJzLmhYsX32dEJcprioEpH1qlFShKrAKM
   /GtHssN1ks0HXRFVFdIpJVZ8jLofVEL7460IUENv2qI8pIidD+lYlpTHV
   ixvZkXi0I0l6PuiJrBedU4tSEtjyqFGL+QZVX8I9VzQbQkbAhLWOKAcD/
   +tQJbdnTb8pEjKx8BK43glYjM/Wd28NFYk4X3k7Kf9KluZeYBc+95R01g
   g==;
X-CSE-ConnectionGUID: 16VkLxoHSqSPTFo13bStdg==
X-CSE-MsgGUID: xGNvZ2kgT0202Ig8zvT1fw==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7622964"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7622964"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 03:00:08 -0800
X-CSE-ConnectionGUID: zJcEqlvtRMyNwt187zGs8A==
X-CSE-MsgGUID: mrQWvd+FS3qvOsuEtMgFow==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="20733076"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.244.150])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 03:00:05 -0800
Date: Thu, 31 Dec 2026 13:00:03 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Rodolfo Giometti <giometti@enneenne.com>
Cc: KhaiWenTan <khai.wen.tan@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Thomas Gleixner <tglx@kernel.org>, david.zage@intel.com,
	weifeng.voon@intel.com, hong.aun.looi@intel.com,
	christopher.s.hall@intel.com, khai.wen.tan@intel.com,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 3/7] pps: generators: fix poll support
Message-ID: <azY1sx4F7_hBBg7S@ashevche-desk.local>
References: <20261231153637.3736847-1-khai.wen.tan@linux.intel.com>
 <20261231153637.3736847-4-khai.wen.tan@linux.intel.com>
 <azYFdCdgwdQZ6hd_@ashevche-desk.local>
 <fc8d051c-cbbc-4a6c-841b-9a51bc7593af@enneenne.com>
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
In-Reply-To: <fc8d051c-cbbc-4a6c-841b-9a51bc7593af@enneenne.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 31, 2026 at 11:06:55AM +0100, Rodolfo Giometti wrote:
> On 31/12/2026 08:34, Andy Shevchenko wrote:
> >> struct pps_gen_device {
> > 
> >>  	unsigned int sequence;
> >>  
> >>  	unsigned int last_ev;			/* last PPS event id */
> >> +	unsigned int last_fetched_ev;		/* last fetched PPS event id */
> >>  	wait_queue_head_t queue;		/* PPS event queue */
> >>  
> >>  	unsigned int id;			/* PPS generator unique ID */
> > 
> > Side question (mostly to Rodolfo), are we planning to switch to kernel-doc
> > format for this (these) structure(s)?
> 
> Good idea, but in a separate patch, not in this series.

Sure, that's why it was a "side question".

-- 
With Best Regards,
Andy Shevchenko


