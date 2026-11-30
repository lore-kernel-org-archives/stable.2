Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796059665;
	b=Otud+v1JsOfLOsT8KzOyhX1/a/Kgjn9Sh9ZgHelkejMB9W1p2j0A/m1yXcpOBdUiHu2t
	 jdPOMrEFEtaeqBD00NIA+cnjpFkjmSGtqQhJHrK2HAy5E6Q3T5/fL0dBc76lrlHjq7k3L
	 mGZfuHPTsUvGL+fawxYZL3q6yEufEFGn8+b5sjv+BXIVXjzlxNdru7zJlKIAzYap5uAXn
	 HXJnYcv1ZGK02I0C3iNsAk6uoKmGNV1/DZ4Xyuzx2LEISgJNOgHhKzcrdCPnFky7QSL7/
	 w8T3T7YAddAgmtHbr6EjENjAn9K4T3HlKRAcWyVgfkhsT1RKyTzwX7yyioYSeu/2blA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059665;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=EXeF0AId61W9uG2RXcOY+RyqYgpfP+MllUjXamOqpyk=;
	b=rJ8OYQ1sIu5V62yoYMPcGvp0mzT3xhfuO/5n6MyMxK5uARcQoV67kcBaVDGossg9JrGv
	 wtvWhLCOq0TI3UDqW8OYCSS00LL6M/qFK5dl0BL/sABA9g1erKH1wN6STzsf96v8RXLEv
	 xiEnAq6xsrQJxbTtEA4kZFqebojG51JwpqD49+rLM9BtBoq8Xb/iVili6/PvLa95EPhAf
	 Q8es+wigNLAD4KI9eTD/NPLu1mqE1aqVfKakPaBmscHtOYYlQEHnZFjTheBjc5jwLXhkp
	 0Nss2DiMnKdtxfOSMY9HafK6SjfkXjUpS34XEUIqujWhu9s/W+ZzHcFS2gaRls+yKLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XUOPtc6b;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36428606A320;
	Mon, 30 Nov 2026 17:27:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36428606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XUOPtc6b
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796059660; x=1827595660;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=EXeF0AId61W9uG2RXcOY+RyqYgpfP+MllUjXamOqpyk=;
  b=XUOPtc6ba7x+hAylJzvizGMbF8aQi1orgLl2F6uzuC3XE4UYc5ZcmnE3
   aMtgk57n7E/mkKpaQXnp7eJPwB58+TODaHt3fYhhOLel1V5K7JfRfyI2M
   RxIlhw0A9HozhricDF1WSSUwah1RAoMXWIQGTddsN3a1X2b3wYnyLT70N
   gqO8ieKyXi6+nXnQhKgVLvAnoJNekt8v8xd79yjIjbEM7xTKz+zHEweY7
   vl72J8qZaCicc+qCDwTvwcm24X0/VbFrTJEyVYat5hYs5yB7i5SAXzSLi
   pHSJ5+vq/IDPLzsX//TpavwecSTPiUqh5zl+YsPZ51nPUJZ5ev4LTZdo6
   w==;
X-CSE-ConnectionGUID: aTOvhxqIQdqWNszYmVGIdA==
X-CSE-MsgGUID: vGZOOOzGRGaaY5brNNpVYQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4807636"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4807636"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 09:27:40 -0800
X-CSE-ConnectionGUID: tgVCxHZmQBiWRxi4TMEyyw==
X-CSE-MsgGUID: d3LDn2A/TbS55/RNKn1GOg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="14755834"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost) ([10.245.244.117])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 09:27:37 -0800
Date: Mon, 30 Nov 2026 19:27:34 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Gary Wang <is0124@gmail.com>
Cc: Andy Shevchenko <andy@kernel.org>, Linus Walleij <linusw@kernel.org>,
	Thomas Richard <thomas.richard@bootlin.com>,
	Daniele Cleri <danielecleri@aaeon.eu>,
	JunYingLai <junyinglai@aaeon.com.tw>,
	Louis Chen <louischen@aaeon.com.tw>,
	BillyChou <BillyChou@aaeon.com.tw>, linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v5 4/5] pinctrl: upboard: fix I2C pinmux-select set CPLD
 GPIO OUT not function mode
Message-ID: <aw2yBr_yryxyJEHv@ashevche-desk.local>
References: <20261130-upboard-pinctrl-add-intc1057-intc105e-support-v5-0-2ca1440b4e5c@gmail.com>
 <20261130-upboard-pinctrl-add-intc1057-intc105e-support-v5-4-2ca1440b4e5c@gmail.com>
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
In-Reply-To: <20261130-upboard-pinctrl-add-intc1057-intc105e-support-v5-4-2ca1440b4e5c@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Nov 30, 2026 at 07:25:37PM +0800, Gary Wang wrote:
> The CPLD I2C pin mode setting through pinmux-select is not correct.
> Should be set UPBOARD_PIN_MODE_FUNCTION on AANT0F04 devices.
> 
> Change UPBOARD_PIN_MODE_GPIO_OUT to UPBOARD_PIN_MODE_FUNCTION for both
> i2c0_grp and i2c1_grp. Additionally, replace the check variable `mode`
> with `modes` to prevent the value of `mode` from being 0.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

-- 
With Best Regards,
Andy Shevchenko


