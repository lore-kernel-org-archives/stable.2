Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797849780;
	b=Jw7BxJYrKaEbMM4HiXagAihcTm9K/t/o3ijZ0SppWBcuI+rWzjPJ7i8dnqppAWY9oegk
	 mgDmmcrkH5CyJsGama4msIJDl4C8eTb5TNjI208mKokuEN2YBkobF/TAInce8izukDkPo
	 d5heCwz4UXvcK20XyYArz1jJ1B+4dwTwXXwVbdRJiGKUqtV0Amw6dzLz15YdYLTHBgIPV
	 2r/N/9SsqBKXHoac4O8eCBWga1tnR0Y7q8NDjR9NQnxa8aitEk/rp/Q/kAiAtBiNOStwX
	 VKYO+AbKipyvIBGzgBi8Hqcso0ELjGOZH6+EoM/8cp+fJYs+fPJlqqrEQcOfkqduLeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849780;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=jifGb0iofdeUJyBb41Agd5Yc78DMj4Me2WFA2Xi3F1g=;
	b=KFk5cDQGMWFW8bubrubjaH+fkRlP/Gxh49YIbCFGIQfDvgewM2/s6brNzpEa9jabTlN6
	 TPMnpnaIlTepXGvxrbrh9KS8VYcrz7ZYB2Dpu6pl7oUXutYdjBgxsRIqEKCMJYfkZ3bRe
	 3Hih/4ucIMOgw4+4G4biz95i5hv2knR0TQTpmfMp1YSglzU2kxLCZdLETm8gWZJnM771r
	 e9TBZZOOCtv+HyIn8X/vGh32ZUF2HFT41hKzPkRMv4rH9NyN2WRnEmGL/cUKBCTzS63ju
	 5QxXlotJx42V3uSlMVfPIDEvHd64BwygaC6Zfa321U/NKhfp3zfPPoRYyliU+Mjsq3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WfCNJK54;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26DCA606A332;
	Mon, 21 Dec 2026 10:42:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26DCA606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WfCNJK54
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797849781; x=1829385781;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=jifGb0iofdeUJyBb41Agd5Yc78DMj4Me2WFA2Xi3F1g=;
  b=WfCNJK54abgg2ltUEtqNEfvkQkr94pfz7qmGmlV6/4a4tmbfEnN5Jgq3
   PfRG0hImlY3nIRBflqoaMgZIUzpk1T2nSoD/hmpqzjF2nII9+PRU8Knoh
   trEES7SWws9tip5TLZcMLqatHvHOE6mvdk+6OOldsn5UO3XBHo1j2OSMn
   lgfaRuaOJ587znq0eXQEjuFFHo66RIio1mIV6216xXJHCcSafpuvstGJJ
   SzisUYMjBjEhnEywZplmv3/EoD4UGkBZnc8UZqax9+OX/73z+9t+abise
   QRSecXKMSdNunRVzrnkCS53MOA04TTmZcdEVM+lEwhwQDVHDCgcxxVYRn
   A==;
X-CSE-ConnectionGUID: H8CvwLxIRoy0omDmAnm4rw==
X-CSE-MsgGUID: jYjgahXgTVaokLTrUadnSw==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6793859"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6793859"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 02:42:59 -0800
X-CSE-ConnectionGUID: v9pOqH4fQhCvi1gHOu4+6w==
X-CSE-MsgGUID: MQPSXYYyQXa5wT2roZEWCQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18592390"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.149])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 02:42:56 -0800
Date: Mon, 21 Dec 2026 12:42:54 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Ziheng Wei <zihengw03@163.com>
Cc: Hans de Goede <hansg@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-media@vger.kernel.org, linux-staging@lists.linux.dev,
	stable@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: atomisp: fix GPIO mapping error cleanup
Message-ID: <aykCrl9-MVveVKlL@ashevche-desk.local>
References: <20261220093301.183165-1-zihengw03@163.com>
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
In-Reply-To: <20261220093301.183165-1-zihengw03@163.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 20, 2026 at 05:33:01PM +0800, Ziheng Wei wrote:
> atomisp_csi2_add_gpio_mappings() allocates a faux int3472 object and
> sensor_name, then calls int3472_discrete_parse_crs(). On failure it
> runs int3472_discrete_cleanup() and frees int3472, but never frees
> sensor_name.
> 
> The object is zero-allocated, so gpios.list is not a valid empty list.
> parse_crs() registers the lookup table only on success, therefore the
> error path always reaches cleanup with an unregistered table.
> int3472_discrete_cleanup() then calls gpiod_remove_lookup_table(),
> which list_del()s that zeroed list head.
> 
> Initialise gpios.list before parse_crs(), matching the int3472 probe
> path, and free sensor_name after cleanup.

I think it should be done a bit differently. I will send a patch soon.

-- 
With Best Regards,
Andy Shevchenko


