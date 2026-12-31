Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798702331;
	b=ypBduR+ezcqgQiOLdhXGf07j2ueKW2LwYDt7ftx6W8lLF6oZA0o6sQyl4ffdAhA8y15Q
	 /vAV3Rkz2aM5LobZ9I6qZrw60cWFdlcsd7K3z5RSl5vg43IOTBnFfJHc7pHgxnAHup220
	 vhUBa/7pqj54scTnnMaPhqhm8c3G2Hl0g+1NWLxQjozDQ1ENQKISef1GgdY0y2GP3TRZo
	 wDO+ymBGs3sFt2X1wIT0ey/8QLWbivOyELngnRZORpUI/siscNCckkBiopWWn5zdHrJDx
	 colLoyczZ78s5cXfsO+F+MpjAwiU6diIvdiPk8cjbmWMKAKKX6+BBDMwG3FboHoLgjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798702331;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=AnKghlQLYngzo+ePd3p2Y6Y3nePJ7NOVi3EXrfBFssQ=;
	b=S5pUHqCNXvA9EzY1gJl6FpNbJOTpeVqFZafODl0kjNxcb06JTKQLyBuaeGTA45+Iv5CR
	 L4vrlkeguAzEwRMYcC5IXDYpR/aVl/gJWapd6PdCuTnruJ41svp/zTQzbcatNU/zR47mg
	 aNC43rZGr24hVLJ/Kxfh67stTWnfBNsjr44dqSYvvnu3ter26vB9g30gyvEiRPAwUrH5+
	 Z/IJMR36lfh/D0g0Kj8nFK2tav9ZXewtQ5Mg0KpCm6+DcZxrh9M5+ghBwe0Qga6WXdlyL
	 P5WdyyZT+aG33wAZMhe1s/MDlpxCzNMM5dS2pHalD2nibhBTE9SvVHlkY37OTa7iXSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PbPKOQUc;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 719B1606A683;
	Thu, 31 Dec 2026 07:32:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 719B1606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PbPKOQUc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798702331; x=1830238331;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=emNZG94ZZ1HMy3B5Qy4SKOkDl6NUgDyQQunX4Sq1nVk=;
  b=PbPKOQUc5+IOMrvnvYtvhCLL3CFaVt7+UYjpNZFz2gqPrOfD7Z61yLpd
   1Br0mv1m6n49+/Oyp3oePKsJA4/Fl9ynFTSLYwiereF2TYg24ev5vs0KX
   UFzyHoFTYROgsvqsebmXHY+U7dutzUzV/lQT/bw35/TYGB+FungVc8J3U
   n67CU4QJF+mit1qD8cKK+WBAQRUNhyZa658n1U0YSP7A0oSUdouwvl5ZF
   7jgXDhGNQQAxRRsZJZJsQzhxLuF0oUAtp/fjwKiKjwAyfMLYYqArqsnt2
   vTWOL8W4NrHaaTgdjoJSdsa75YH/oLyD5dp6ISQiOZRVm7GGX59qAvXW5
   g==;
X-CSE-ConnectionGUID: N7EBSXSRQjCxO8bG2e5+ew==
X-CSE-MsgGUID: SZDBCmyhT7GRahKi7Wy7tQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="1264087"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="1264087"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 23:32:10 -0800
X-CSE-ConnectionGUID: T+U+d0EHSmOxv3pExCxmKQ==
X-CSE-MsgGUID: BfVEVENPSvGCLAHZPhQ/ZQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20907705"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.244.114])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 23:32:07 -0800
Date: Thu, 31 Dec 2026 09:32:04 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: KhaiWenTan <khai.wen.tan@linux.intel.com>
Cc: Rodolfo Giometti <giometti@enneenne.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Thomas Gleixner <tglx@kernel.org>, david.zage@intel.com,
	weifeng.voon@intel.com, hong.aun.looi@intel.com,
	christopher.s.hall@intel.com, khai.wen.tan@intel.com,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 1/7] pps: generators: serialize sysfs enable requests
 with ioctls
Message-ID: <azYE9P7I6HdPkOqS@ashevche-desk.local>
References: <20261231153637.3736847-1-khai.wen.tan@linux.intel.com>
 <20261231153637.3736847-2-khai.wen.tan@linux.intel.com>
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
In-Reply-To: <20261231153637.3736847-2-khai.wen.tan@linux.intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 31, 2026 at 11:36:11PM +0800, KhaiWenTan wrote:
> 
> On a disabled TIO generator, writing 1 to the sysfs enable attribute
> while another thread issues PPS_GEN_SETENABLE with a value of 0 can
> leave the timer stopped even though pps_gen->enabled is true. A later
> enable request then succeeds without producing any pulses.
> 
> PPS_GEN_SETENABLE holds info_lock across the driver's enable callback
> and the update of pps_gen->enabled, but enable_store() does not. Once
> the sysfs callback starts the timer, the ioctl can cancel it and clear
> pps_gen->enabled before enable_store() writes true back to the flag.
> The TIO driver then skips restarting the timer on the next enable
> request because it sees the generator as already enabled.
> 
> Hold info_lock across the driver callback and the state update in
> enable_store() so that PPS_GEN_SETENABLE cannot run between them.
> 
> Unlike the ioctl handler, enable_store() does not need to check for
> a NULL pps_gen->info. cdev_device_del() drains active sysfs callbacks
> before pps_gen_unregister_cdev() clears the pointer.

...

> +	guard(mutex)(&pps_gen->info_lock);

You should wait at least 24h from your last reply in the previous thread to
make sure nobody else has something to add. As I replied previously here is a
blank line missing.

>  	ret = pps_gen->info->enable(pps_gen, status);
>  	if (ret)
>  		return ret;

-- 
With Best Regards,
Andy Shevchenko


