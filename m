Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798702375;
	b=W3cjgVl8m5mmmcKXi6QXj45FmN4Lrq+Xe41NuMvMDSJSVTpszBbwJGg9ib2Uor2lBWLS
	 h3MtTH4alFZodzURZMStezgnmWAbWRQqcdsOFsmEK7xXA3GwWi32BXuz+QgW0+tvcOO2L
	 4dNLHYaIwjXPWSTT1vh60TbBd1Xf9oVWvElxwfc96zecgpu0H+HmJw7G5sM174uL6ziaD
	 UdA3epCLHIoeJl7QlmJ7G5JmFoqrG5qhqbTlybYso9kCOcMT3AajspPixQT4dQM9+l20r
	 2Hh4PvpDPCMhgQiDSz6aqYja9eoR++45ugwzQjuE06PyCIo94SZmR01Id0g+lf7isjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798702375;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=fPo9LpkDvbhY8m/pwV4nRdCMSD2npNa4eVQOd5R3Okw=;
	b=E9q0c8zb01khWC65P7iReDL8AGi5TykhoMfBjVme3PgDYCTrRFqd5mPG1dzoZI1O+h7x
	 5n43jnAECGmWWLhrIANIoJgBcKlZnYXI9VUu5l0tRcnzLkdl1BT6Pg30b++LlzY9H6ftr
	 lGaUhQQ1ZfFXsXrpp4Sz0dXO/qPCvHyFoIT4TiOzTUfCsAjf5QDltEUf6ubsqeLSmwtIR
	 AELyxfcZNlfrV8tKl56bkrObPM6wcBvszIgXYGt036zPf3HFZBmgFRxzOMpN8afYhgbMW
	 lwBSEQgrC4XJJfOqAwZYMd4W2TBu6rd7eNVhEzwCbbeKFXpBFp7OOxV+8lrZ7wJgTeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gNXp1Uks;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F763606A31F;
	Thu, 31 Dec 2026 07:32:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F763606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gNXp1Uks
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798702375; x=1830238375;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=fPo9LpkDvbhY8m/pwV4nRdCMSD2npNa4eVQOd5R3Okw=;
  b=gNXp1UksvFkSjqmpJuPclBn56+4qkFy4M+U1+hBeALSGUM765oD+iPYM
   KYq+4i8f4yemKGv7kDu1ldTIhKdVbkC0HfJfZkmzK+eaoCvNU40pV3CI9
   tYl/5Yr8k7ApIhfqGOPH1JWLz5GWv9pJwfIioxP6kUMu/GPFV2AtcOeSY
   dOBKOuANkTwYK9Prz7RpcPJQ5xZiqbpMswucPUNIqIOOj+zgnRmDKl672
   PJhcTPS9E4x08t7BJ3S96Jg+9gkup1pVyXnTIlzknlQuWpe+9fNzP4Ft2
   iAXOBnTawBsrwow++ZHxMtLGOU6ra684FL7NOUyrwxtCuO+lnkpW45r0J
   Q==;
X-CSE-ConnectionGUID: FtZZqxMFSqmqFNLBUQujlQ==
X-CSE-MsgGUID: FcizibIEROO1HL9MniN1WQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7613827"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7613827"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 23:32:49 -0800
X-CSE-ConnectionGUID: vfGBibsdT1mtBoR8EewwCA==
X-CSE-MsgGUID: LG8M4gyrQHuigMhq/Rj6KA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="18034450"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.244.114])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 23:32:46 -0800
Date: Thu, 31 Dec 2026 09:32:43 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: KhaiWenTan <khai.wen.tan@linux.intel.com>
Cc: Rodolfo Giometti <giometti@enneenne.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Thomas Gleixner <tglx@kernel.org>, david.zage@intel.com,
	weifeng.voon@intel.com, hong.aun.looi@intel.com,
	christopher.s.hall@intel.com, khai.wen.tan@intel.com,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 2/7] pps: generators: reject opens and report a hangup
 after removal
Message-ID: <azYFG8pRFe4uJ-QK@ashevche-desk.local>
References: <20261231153637.3736847-1-khai.wen.tan@linux.intel.com>
 <20261231153637.3736847-3-khai.wen.tan@linux.intel.com>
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
In-Reply-To: <20261231153637.3736847-3-khai.wen.tan@linux.intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 31, 2026 at 11:36:12PM +0800, KhaiWenTan wrote:
> 
> Keep /dev/pps-genN open while unbinding the generator driver. After
> unbind, poll() still reports the descriptor as readable even though
> PPS_GEN_FETCHEVENT now returns -ENODEV.
> 
> An open() racing with unbind can also reach the driver's open callback
> after the source has been invalidated. It succeeds but returns a file
> descriptor on which generator ioctls fail with -ENODEV.
> 
> Check the source under info_lock in open() and return -ENODEV if it
> is already gone. Report EPOLLHUP | EPOLLERR from poll() when the
> source is no longer available.

...

> +	guard(mutex)(&pps_gen->info_lock);

Same here, please add a blank line.

> +	if (!pps_gen->info)
> +		return -ENODEV;

-- 
With Best Regards,
Andy Shevchenko


