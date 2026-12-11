Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004287;
	b=jNer8/LA3lXFqd93Rvj8i7UnHZw0/Gpwku7Zl2tZMirXxkPVoi3nBPgNkK0ps09y20bD
	 O3zR0juwPrcnk9A9riVpF/51WuAw5zneXv2pdcnTvclMWgufCRyF1e9uymd1LJztv29fW
	 xXyiIpmO73yaqf40VY6DM/tmfNpbuU20GaOSiCYQpcCTPTmDLOOnVfPcXA9Lc8Qw6RZNx
	 17cRDAjAb8HQ3dCxzqgMZ3XGdcoTFOXVVtXIJ1SpeTVCYsJlQrw2j5wKpZoRcHD7ZE9x5
	 iDAy/06UonujmRpeXZbpEoXd1vN9TvFIKQvrQnXRZ55IoNiMrutglKQpgdl0t8O8HXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004287;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=93eATR6vXKocBgMbIVYtW9EzCq9xzCrJDqoKZeBUT4E=;
	b=clCr2X2gSd1jfqilROuiF/dIpRpozOgXhez2dpob9HfowqUzE1i6wWHGLInyrN3MEFVa
	 uGM9KUTgOl4KZgAoc3C869pLQkMKrYPhaNFdpBrku4OghLKjxdtPQC8gi9M8+6W4g10Sb
	 cuLkdvc4F6SddRo4uYXeDrX+lJ3KjSR5m9qeD7nEXSU24g9t6Ich03GSFlAl64EQ+Ydjj
	 KX80/4FzX87kE6jWH+oPObicjldz1ppRgaS/bmpjWMvJku04y04DYRnqXRtt9DcGrg6mf
	 F8G+zO+GYeygrtd8cbVzEl6LOIQzyolXfa3b1/m8Rt2NGUKFP66rkhTkBiWt3dc7ZyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Yyy1wQg+;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0EFD606A31D;
	Fri, 11 Dec 2026 15:51:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0EFD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Yyy1wQg+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797004287; x=1828540287;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=93eATR6vXKocBgMbIVYtW9EzCq9xzCrJDqoKZeBUT4E=;
  b=Yyy1wQg+GvlcG+7iRGogSzedY7xvnCNqUacPiYIlxYbOhv1i9TO0LaLi
   11Dk1xXlJyyrtfFHeiUp6TOeBJKnK0JMaHZMmUiDaa1u7mMRt5ASE3a/g
   Rxzjofxq9HtrXHtEg/IZbX7XI9CpgjsOQvwUqRIzeJMosPS8Eyfrd3D/j
   +RwyBrUnm4wF12xugI421EYAhgcW0oIJ7uuwoXiSNU6UvyJb35ol/wMxk
   bxGJQnz6fwcQTDLmhqt3rd3TQirJ00mGzJiLWX5qDDs9C7ES8vDDPWJxS
   Bt4Um+JQAhagzw4j14MR8QmZ5Fap/jirDFFXlZptT/32eBhIDZrElbC7H
   w==;
X-CSE-ConnectionGUID: 8jx6KaLrRcCq86A3nyZGxQ==
X-CSE-MsgGUID: Eee3uQIOQ0yaB6m2S9+6dg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6101745"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="6101745"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 07:51:26 -0800
X-CSE-ConnectionGUID: qSZ0NcnRRGCqlcTmrwQQSQ==
X-CSE-MsgGUID: 6Yjuy9F2S6+2G9Cy341NFQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15786561"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost) ([10.245.244.222])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 07:51:25 -0800
Date: Fri, 11 Dec 2026 17:51:22 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Timur Mirzoev <timurholcim@gmail.com>
Cc: Mika Westerberg <westeri@kernel.org>, Andy Shevchenko <andy@kernel.org>,
	Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org,
	stable@vger.kernel.org, mika.westerberg@linux.intel.com
Subject: Re: [PATCH] pinctrl: intel: Mask and clear interrupts before
 requesting the IRQ
Message-ID: <axwb-uywwTzVn8ZH@ashevche-desk.local>
References: <20261211-pinctrl-intel-mask-before-irq-v1-1-362347f5f59b@gmail.com>
 <axvppZgAWk_MKeil@ashevche-desk.local>
 <CANRTNrM2gzqBQnA4wA8Cmm-X9v+zfGyMJVtSWs4A_DonLUQCkg@mail.gmail.com>
 <axwNr4B9ciab97UQ@ashevche-desk.local>
 <CANRTNrOFiz+DRtuN5cijz53SMhUV7yBZEqfegLY4rFyGFNwV9Q@mail.gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CANRTNrOFiz+DRtuN5cijz53SMhUV7yBZEqfegLY4rFyGFNwV9Q@mail.gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 11, 2026 at 07:22:10PM +0400, Timur Mirzoev wrote:
> On Fri, Dec 11, 2026 at 04:50:23PM +0200, Andy Shevchenko wrote:
> > Can you review and possibly test this one
> > https://lore.kernel.org/linux-gpio/20261126104936.GO191152@black.igk.intel.com/
> > ? It sounds like the mitigation to the issue you described.
> 
> I had a look at it.
> 
> As far as I can tell it addresses a different problem: it lets
> wake-capable _AEI events run their handler during s2idle and only
> wakes up if the handler reports a wakeup. It does not change when the
> _AEI interrupts are requested or freed relative to the parent handler,
> so it does not close the probe window I described. It also does not
> change the probe order in pinctrl-intel, so a stale pad left enabled
> by firmware is still dispatched to a NULL domain before the GPIO chip
> is registered.
> 
> The new path is not exercised on this machine (no _AEI events are
> requested), so a test here would only show that nothing regresses.
> I can still run it if that is useful.

It might be, but I see now that that is different, so up to you.

> One note on the patch itself (I may be missing something):
> pinctrl-intel enables wake on the parent IRQ in ->irq_set_wake() and
> requests it without IRQF_NO_SUSPEND. When a pad fires during s2idle,
> the armed parent IRQ is then recorded by pm_system_irq_wakeup() and
> intel_gpio_irq() does not run, so pm_wakeup_irq() returns the parent
> IRQ rather than event->irq and acpi_gpio_irq_wake() would not match on
> Intel without a change like the pinctrl-amd hunk. Mika, is that
> intended?
> 
> Separately, Sashiko found two windows in my v2 [1]: _AEI pads can be
> unmasked before intel_gpio_irq() is installed at probe, and on unbind
> our handler is freed before gpiochip_remove() masks the pads. Both
> could in theory get a shared parent IRQ disabled as spurious. The v1
> approach (mask and clear before requesting the IRQ, original order)
> has neither window. Would you prefer v1 (optionally without
> ->init_hw(), which then becomes redundant)?

Yeah, this is unfortunate. The whole logic of _AEI seems quite hard
to implement without this rather twisted path.

So, yes, drop the callback and add to the comment that it's called too
late for the scenario that (new) comment describes.

> [1] https://lore.kernel.org/linux-gpio/sashiko-outbox-263724@kernel.org/


> пт, 11 дек. 2026 г. в 18:50, Andy Shevchenko <andriy.shevchenko@intel.com>:
> > On Fri, Dec 11, 2026 at 06:31:07PM +0400, Timur Mirzoev wrote:
> > > On Fri, Dec 11, 2026 at 02:16:37 PM +0200, Andy Shevchenko wrote:
> > > > Can't we simply register an interrupt after the GPIO controller registration?
> > >
> > > Yes, that works and it is simpler. Once devm_gpiochip_add_data() returns,
> > > the IRQ domain exists and ->init_hw() has already masked and cleared
> > > all pads, so the stale interrupt from firmware is gone before the
> > > handler can run. I tested it on this machine (warm reboots with and
> > > without prior dGPU load, plus s2idle suspend/resume): no NULL-domain
> > > dispatches and no hangs.
> > >
> > > One difference I see: pad interrupts enabled during the registration
> > > itself are enabled before our handler is installed. When the driver is
> > > a module, gpiochip_add_data() requests the ACPI _AEI events right away
> > > (they are only deferred before late_initcall). If the parent line is
> > > not shared, that is harmless, it stays masked until we request it. If
> > > it is shared with another controller that is already up, an asserted
> > > level-triggered pad would be unhandled until we request ours. The
> > > window is short, so I don't think it matters in practice, but please
> > > tell me if you see it differently.
> >
> > Can you review and possibly test this one
> > https://lore.kernel.org/linux-gpio/20261126104936.GO191152@black.igk.intel.com/
> > ? It sounds like the mitigation to the issue you described.

-- 
With Best Regards,
Andy Shevchenko


