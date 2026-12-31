Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798702183;
	b=RtUCtOA+MenYKegG7Lf+J8aq3ePx+KrqW5GvKFKE2GWFk1KJkaEb/tTexDLRsLFPiC+b
	 29qKW57o3tf/fcu0BLRSlGVtXiLvEVLZziZTdePiHsiFI0ax8x49A0Ugo9XhqJHOXsz4O
	 vfbMzEZQFoiwR1zEaWZS6xolUEBlXWYoFTlCexCq3aTI6EuLDuNbTUp0hR0Onma5cV+a+
	 BsYWxEwH0MmJwJ+8TqwJy+s08mA5HMHuVfEkgvqUOhtkZtXL6g0mHgVGl2Lcm1X6CxVdh
	 ZqcpoKf6XFp/8W1sz0Ejxc3b6PO+bFWqZnNwe3UxCug2sb6Emx4jhjTzN5XZsPjJdiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798702183;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=HgiY1ArAXu0odKZXK4RUTwDbFrhoiwwW5xMuabM+ZEs=;
	b=Ds99zvg5fmmn7K4PhTomFTl98O/TB7mAF+UoOTbc5YGwtBvba8m7PpiQXXaWrhHX9rnU
	 sPnXekGQkC9p6o0Sq1XXqjFZIVohKGrYSBm6ybW4NsCdYoCnV3O4iAm6WXf6rT2xLKur8
	 gFrnDzVx5c7SJJJkvi+RydlReZgDppti6JoUjlnfgvtDV4e5+qdmTDU+4LM738l4TIxxg
	 ZLNqXabU2k85slQ6DboIIQNogatvM2EUQ30eqv5ms95kI3o+YxY3P5Az4YiMs39IQO9vR
	 zPcnkpYzSL3U9mNB76NKm1rckw9eOXtQM+JFhPWYlX+zOUV5wq0dJjE4Y9wpznO0XTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cSCwdbgu;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADD04606A31F;
	Thu, 31 Dec 2026 07:29:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADD04606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cSCwdbgu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798702182; x=1830238182;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=HgiY1ArAXu0odKZXK4RUTwDbFrhoiwwW5xMuabM+ZEs=;
  b=cSCwdbgulGNGHmCpYyDPdHK6ZIkOh/6/EW6Ejekx6neNRlSso5erouHw
   QCBvX1PgoESep1BVZFrE+qn2YnJd1DEOU9wJ6vCwx73nWXw9s4gLPFQ5N
   wCDICXb9N9n2ZvYs6rQ1qxjPNr/hpM7wE0a2PUlSQzCAANliW7LTOojvY
   YXoIMug0rn48zbFfKqF1lN7655ojXTh64o4waoMyKTEI8q0OnsRNDptXP
   Ducw9JJnlYjPM57VN71EQUeA2KU00VZ78MHs9ZZwUYyYWQSoWfO7TanLa
   1bx2nm+g8/FalPDHXU5YAypoNn0BCUEzMn9NI0bUZug0acKb8470dLj2J
   g==;
X-CSE-ConnectionGUID: UKCFiAfxRpWbH3GN2YcawQ==
X-CSE-MsgGUID: EhyA+zJAQES4Vb+/uI8UAQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7637768"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7637768"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 23:29:42 -0800
X-CSE-ConnectionGUID: tXcmuSYSSve+UMB57gysSg==
X-CSE-MsgGUID: a5SdxridTY6STpYlGW284A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20762349"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.244.114])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 23:29:39 -0800
Date: Thu, 31 Dec 2026 09:29:37 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: KhaiWenTan <khai.wen.tan@linux.intel.com>
Cc: Rodolfo Giometti <giometti@enneenne.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Thomas Gleixner <tglx@kernel.org>, david.zage@intel.com,
	weifeng.voon@intel.com, hong.aun.looi@intel.com,
	christopher.s.hall@intel.com, khai.wen.tan@intel.com,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 1/5] pps: generators: serialize sysfs callbacks with
 ioctls
Message-ID: <azYEYfbeYXJevTEv@ashevche-desk.local>
References: <20261224170008.2261788-1-khai.wen.tan@linux.intel.com>
 <20261224170008.2261788-2-khai.wen.tan@linux.intel.com>
 <74a95ff6-5d89-4891-8f3c-2dfecc13c814@enneenne.com>
 <azO8CBiDVqaY47rP@ashevche-desk.local>
 <0ff02e3c-4356-44b6-9c32-73da8276bfbe@enneenne.com>
 <8299b210-6e5a-4ead-9f85-ab29c595095e@linux.intel.com>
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
In-Reply-To: <8299b210-6e5a-4ead-9f85-ab29c595095e@linux.intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 31, 2026 at 11:15:20AM +0800, KhaiWenTan wrote:
> On 12/31/2026 12:14 AM, Rodolfo Giometti wrote:
> > On 29/12/2026 14:56, Andy Shevchenko wrote:
> > > On Tue, Dec 29, 2026 at 01:16:00PM +0100, Rodolfo Giometti wrote:
> > > > On 24/12/2026 17:59, KhaiWenTan wrote:

...

> > > > > +	mutex_lock(&pps_gen->info_lock);
> > > > >   	ret = pps_gen->info->enable(pps_gen, status);
> > > > > +	if (!ret)
> > > > > +		pps_gen->enabled = status;
> > > > > +	mutex_unlock(&pps_gen->info_lock);
> > > > >   	if (ret)
> > > > >   		return ret;
> > > > > -	pps_gen->enabled = status;
> > > > 
> > > > Can you use scoped_guard() here, as PPS_GEN_SETENABLE does?
> > > 
> > > Why not guard()()?
> > 
> > It's the same to me, guard() is fine too.
> > 
> I will be using guard() for this part, update like below:
> 
> +	guard(mutex)(&pps_gen->info_lock);

When do a such, always make sure that guard()() is visible by delimiting it
with blank line(s) from the actual code

> 	ret = pps_gen->info->enable(pps_gen, status);
> 	if (ret)
> 		return ret;
> 	pps_gen->enabled = status;
> 
> This should be able to minimize the patch size and maintain how this patch
> works.
> 
> I also remove the info_lock in other functions, only remains the lock in
> enable_store().

-- 
With Best Regards,
Andy Shevchenko


