Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991402;
	b=ezzuEe7FjjKsLWpClk6LSNhZfb7YNY6C0sVThoG4p3uZRZmiFA8xe0/zk6QIougC5CQn
	 fPIssOU1t8FS8hSj4bqFC/c6PJ7sPKthvC2sgi1HhEqX3SOrmuKlaOsSXDe2v4dR9mnCl
	 NUzYsAxlmJ5NPsIf8d+/kwvC0YR5FvOgU5QxOGaYwZVBby9bPjqIk5/N9tuyOFNan+ykv
	 ZxVEtp4QZDn17SkqXYH9ytCUJHqfxm6QnTf8i8f6Jwn6Oc5RkGoPXzHEoJtbUtm9Degou
	 EDqjCESg9LcjOatQMTwkQTbmSZZ2BOB+Vt7IsWKGq1J3G2NHQxG2nzUZKsvBNVxCOUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991402;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=TtGDMxmq0Odw0KmaQDMIAO19+JCUpctbpWiIxeE7j5g=;
	b=P9Lu4CY4WXvIE7boOJ3c8VBYu1odsyr9zWDYL9Rp8O5cBFHzYU4Xi+/7c5bdK3mf0E8v
	 RgNlkeCs9UtlbGXZhVygLQ12NNgGr6ShlIhPSd9vlIc4+Hga8b2NTJV4VHPSdJxpXAqzC
	 PsAkF6me0B4KQcwJy8eVsq2pcjHC9GEJRkbRUDo0io+o/tcAgPYsi0m9g8wmkGzdjWlEv
	 zxhBmIilsPDLFS9Fhd8utZ75wjkQoonUt+ov6ujKxp7Dsi9q1lw3a0m78G9Rir1qXbNvF
	 G4p0pGgz/HkkJSsBc/VWwRqBaAMIU/STitRmNmRWE2XgVsTOlmYnsJH6HGghwqX2eAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AR7b2wKW;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09CCF606A31A;
	Fri, 11 Dec 2026 12:16:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09CCF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AR7b2wKW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796991403; x=1828527403;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=TtGDMxmq0Odw0KmaQDMIAO19+JCUpctbpWiIxeE7j5g=;
  b=AR7b2wKWN/DzrASYL+/fXYGQiIRxyjEkVBXOOy2BLpWUxB+rDWiABUF+
   wZ1CON0db12Im4kN3hptmUsvhUpuBG/MDIJnZwFpTitEjTgWOBaJ4II37
   qGyBvxqt76uP4kc835EMfyv3KhlfPiYRDMOEq3rol/YBe3fLiTyZKBact
   sF2hV/7SXsWn/77KRk+NcQ2oVQcFnt4o0svPeEupsrERMePT/7IyVRnO1
   l0oxnurlvMKUCzuj6lNsT445wp/lK+v6RcLvuSE2LeWT1QDMyCaKPQaOb
   yIcYQSXsc2zZ04BzJnhhRWHC32J3lF3pSi/NcV1W98+rrwt+FD0XDtMq7
   Q==;
X-CSE-ConnectionGUID: YUjjQoODQXyskCXvO4px5w==
X-CSE-MsgGUID: bf7TGAybTgOXq6fCFNEl9g==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5935887"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5935887"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 04:16:42 -0800
X-CSE-ConnectionGUID: 12VITZXZQHyW59sMwNQ20Q==
X-CSE-MsgGUID: ACFPu1zuTVCc/yEwM/hxyg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="16401058"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost) ([10.245.244.222])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 04:16:40 -0800
Date: Fri, 11 Dec 2026 14:16:37 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: timurholcim@gmail.com
Cc: Mika Westerberg <westeri@kernel.org>, Andy Shevchenko <andy@kernel.org>,
	Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] pinctrl: intel: Mask and clear interrupts before
 requesting the IRQ
Message-ID: <axvppZgAWk_MKeil@ashevche-desk.local>
References: <20261211-pinctrl-intel-mask-before-irq-v1-1-362347f5f59b@gmail.com>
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
In-Reply-To: <20261211-pinctrl-intel-mask-before-irq-v1-1-362347f5f59b@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 11, 2026 at 12:30:04PM +0400, Timur Mirzoev via B4 Relay wrote:

> intel_gpio_probe() requests the parent interrupt before it registers
> the GPIO chip. The GPIO IRQ domain is created, and the pad interrupts
> are masked and cleared by intel_gpio_irq_init_hw(), only when the chip
> is registered. If firmware leaves a pad interrupt enabled and pending,
> the parent interrupt fires in this window and intel_gpio_irq() calls
> generic_handle_domain_irq() with gc->irq.domain still NULL. The hwirq
> is then resolved in the default (x86 vector) domain and the interrupt
> is delivered to an unrelated Linux IRQ with the same number, while the
> pad stays pending.
> 
> This happens on an ASUS Vivobook Pro 15 OLED N6506MJ (Meteor Lake-H,
> INTC1083, BIOS N6506MJ.313) after a warm reboot: the touchpad pad
> (hwirq 130) is left enabled and pending and gets delivered to IRQ 130,
> an NVMe queue vector. nvme_irq() returns IRQ_NONE, IRQ 14 fires about
> 220,000 times in 38 s, the kernel reports "irq 130: nobody cared" and
> the CPU servicing IRQ 14 hits a soft lockup. With pinctrl_meteorlake
> built as a module, 3 of 4 warm reboots after heavy dGPU load hung.
> 
> Mask and clear all pad interrupts before requesting the parent IRQ.
> Commit e986f0e602f1 ("pinctrl: intel: fix unexpected interrupt") added
> this clearing for a similar firmware issue, but from ->init_hw(), which
> runs only after the interrupt has been requested.
> 
> This was tested only on the Meteor Lake machine above. It should be
> safe for the other platforms using this driver:
> intel_gpio_irq_init() already runs on all of them a few lines later
> in the same probe (from ->init_hw()) and on every resume (from
> intel_pinctrl_resume_noirq()). It only writes the GPI_IE and GPI_IS
> registers of this controller's own communities, which are already
> mapped at this point. The GPIO chip is not registered yet, so no
> consumer can have set up a GPIO interrupt that would be lost. Other
> controllers sharing the parent interrupt are not touched.
> 
> Tested with a boot-time kprobe on generic_handle_domain_irq():
> - without this patch, every boot had 19-95 calls with a NULL domain
>   (hwirq 130) during pinctrl probe;
> - with this patch there were none, in 1 idle reboot and 2 warm
>   reboots after 10 minutes of dGPU load, and there were no hangs.

...

>  	pctrl->chip.add_pin_ranges = intel_gpio_add_pin_ranges;
>  	pctrl->irq = irq;
>  
> +	/*
> +	 * Firmware may leave GPIO interrupts enabled and pending, e.g. across
> +	 * a warm reboot. Mask and clear them before requesting the interrupt:
> +	 * the IRQ domain does not exist until the GPIO chip is registered, so
> +	 * the handler cannot dispatch them to the right IRQ yet.
> +	 */
> +	intel_gpio_irq_init(pctrl);

Can't we simply register an interrupt after the GPIO controller registration?

-- 
With Best Regards,
Andy Shevchenko


