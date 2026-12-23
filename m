Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798044999;
	b=tB3kk9rbztKIHOSSvvQfPNrxR80MXN1FuH+v0qIcbcI7g/X6nXTMPSBAKUSOZq52TB2z
	 pPsjJ9RZQrI8GGfdqf/Um6N/rTEq5xNqX5PzhpSlR3Bm5OrvV42D/qrksz7goBGjCGLDZ
	 AI/ANyYPKTNiRnzRR+dfKRC9m/GAVEeeivMdNBmVyd7xOQSjtZ9vjFVhWK7hFA/eSpzj+
	 7BmsNVrBiNdAYRzHuhvBKeCqyD8fi1cI09Z+Mq5piQ+ZQBzPlC1ZzYzgGrvK5rIpdOFu7
	 r/onXeV9bbBkPM52Ivi+ezPzrsMjBK0dcb811VQGEzHSrSXLntldVEa/rmuyszY4+QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044999;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=eFCQv7NPmEblY/7SfOCvpsQhIYCAt9GP13MJYTcmy2w=;
	b=faH+hy/jvHFC9pJq+AJ6jx1fAELKQMB+eHYHqWMD8i+8x93vXl/IvcV8n8bQ5eqJytM4
	 BSOUzbtrRRxDZ0zqQES/O+GFvazKXPYuHbM9mQo5r+Kgumd9aH5lsvnyn9veGQYNpqawz
	 kIu/OFPLesvdkc4dsPSmbRH8Tf1E1wycJ6LIlpGsWYmylQm9/sfb2didiUKNISaJcxLiY
	 hfEUNQaUzdoVEgIeAkaJIe2+xlI00J5OgCky1UPCy02CWj8FgwZr6kJ5xTI0jLFPkT1w9
	 hRPIU2VSvUQgad9SRB5dnw8Zl+zE6Ui4HnDOeAguXBazTiF4bGikVmRNauFgFtk/LyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kOWln4q4;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDDDC606A333;
	Wed, 23 Dec 2026 16:56:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDDDC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kOWln4q4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798044998; x=1829580998;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=eFCQv7NPmEblY/7SfOCvpsQhIYCAt9GP13MJYTcmy2w=;
  b=kOWln4q4EM/zxj9VQUNupR4zf62WkyFS5TFDhk2LGGRSoo1lS/76Hm20
   1VJjy6fjzbqNi9mPJ0OwVk9MzFqI3pDBwHS0SG4SMdVg6+42XfYx1jEER
   t4+ewrgCXWCYkFxZTnmIfNCgBZu21H2X6a8KADbEk7sJIA2FA6qUfT1yU
   5oz7YpqlCu8A3abr6M+ErRY45i0LUL7VFpUYoR9MzLQGBBCWzLdYtx+49
   +X8H1d3P06jNgfcHo7UUEkg+CF+XGRZo/R7QHZt1PKbbR3chAjdOEs9xV
   bTIOUlHVSK2vAG1U6WC62AQ6PxpRum9HD9Mxf8jQIUQ0tffouMn6OmUMt
   Q==;
X-CSE-ConnectionGUID: a1Qvval0RjuHHo9ucwmGBA==
X-CSE-MsgGUID: iRGUck+nStSnCLIpgrVBFA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7026046"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7026046"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 08:56:37 -0800
X-CSE-ConnectionGUID: NxguXEopSrC48z0B9TCrZA==
X-CSE-MsgGUID: xxYqysGaTwql1ccDxsNhpw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="19441580"
Received: from zzombora-mobl1 (HELO localhost) ([10.245.244.189])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 08:56:35 -0800
Date: Wed, 23 Dec 2026 18:56:32 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Javier MV <javiermv@gmail.com>
Cc: linux-kernel@vger.kernel.org, mfd@lists.linux.dev,
	Lee Jones <lee@kernel.org>, correctmost <cmlists@sent.com>,
	stable@vger.kernel.org,
	Mika Westerberg <mika.westerberg@linux.intel.com>,
	linux-i2c@vger.kernel.org, linux-gpio@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [PATCH v1 1/1] mfd: =?iso-8859-1?Q?int?=
 =?iso-8859-1?Q?el-lpss=3A_Register_dummy_IRQ_handler_for_I=B2?=
 =?iso-8859-1?Q?C?= host controllers
Message-ID: <ayv9QFb3CzeRGSgf@ashevche-desk.local>
References: <20261219083932.1005277-1-andriy.shevchenko@linux.intel.com>
 <179804363943.12974.15589846603640101168@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179804363943.12974.15589846603640101168@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 23, 2026 at 01:33:59PM -0300, Javier MV wrote:
> On Sat, Dec 19, 2026 at 10:39:32AM +0200, Andy Shevchenko wrote:
> > Work around this by registering a dummy shared IRQ handler for the LPSS
> > I²C host controllers before adding the MFD child devices, so the line is
> > never disabled.
> 
> This fixes the touchpad on a Lenovo ThinkBook 14 G4 IAP (21DH, BIOS
> JFCN51WW, Alder Lake-P, FocalTech FTCS0038). I tested it on vanilla
> 7.3.8 plus this patch, without my local initramfs workaround.
> 
> Boot 1, stock Arch initramfs (intel_lpss and idma64 in it,
> pinctrl_tigerlake and i2c_hid_acpi loaded from disk): the dummy handler
> was registered at 1.010 s and i2c_hid_acpi bound at about 2.89 s. IRQ 27
> took about 118,000 interrupts in between and was not disabled. The
> touchpad works normally.
> 
> Boot 2, pinctrl_tigerlake in the initramfs and i2c_hid_acpi
> blacklisted, so nothing clears the routing of the touchpad's pad: IRQ 27
> kept firing at about 18,600/s and was never disabled. Loading
> i2c_hid_acpi at 187 s cleared GPIROUTIOXAPIC on pad 82, the storm
> stopped and the touchpad worked.
> 
> Tested-by: Javier MV <javiermv@gmail.com>

Thank you for testing!

> Two side effects I noticed, in case they matter:

Of course, the same state of affairs as before the commit against idma64.
Note, Heikki and I fully aware that this is *not* a solution. This is just
a quick hack fix, because too many users are suffered with it.

> - When no driver ever claims the pad (blacklisted or not installed), the
>   storm never ends. In boot 2 it took about 65% of one core. Before, the
>   kernel disabled the line instead.
> - The handler stays registered after the consumer driver has bound, and
>   claims every interrupt on its line. Here it was registered on IRQs 27,
>   29 and 43 (00:15.0, 00:15.2 and 00:15.3), so a stuck interrupt on any
>   of them would no longer be caught. Lines 29 and 43 saw no interrupts,
>   even though pad 84 is also in Direct IRQ mode, to line 29.

> Would it make sense to release the handler once the line has gone quiet,
> or to limit it to the controllers that actually have a GpioInt() pad in
> Direct IRQ mode on their line?

I believe this text is written with help of LLM, so if you have time, energy,
and tokens to spent, you can try to play with it to propose a PoC of the fix.

The proper one should lie somewhere in the ACPI and/or IOxAPIC drivers, not
here. The idea is to get a list of the present devices (_STA = 15) that are
rely on GpioInt() resources and hence disable Direct IRQ mode for the pads
listed in the GpioInt() resources (this is ACPI level of mitigation).
Alternative idea is to ask pin control driver each time IOxAPIC is about
to unmask/enable interrupt to go through all pads and if there is any pad
that is in GPIO mode and Direct IRQ, disable it. In this case we also need
to be sure that this won't disable BIOS programmed valid Direct IRQ cases.

In any case do it only at boot time once.

Any other ideas are also welcome.

-- 
With Best Regards,
Andy Shevchenko


