Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000628;
	b=cQRqqn2vWB+JLTLMt2vyqkmEkPiD8lNKtOCjjW86riUX32L77J6c5DNn684oIewsO7t9
	 LoV9KAULDDJ84kUXmbkWKci0MWgpPrIyDzYWS93Ed8qPUaxMnI2XC5m48dDNhrKVlOqoG
	 8ZD7Ay1DzkpENqsyvx/uBeeOFkthokPdHZ9diOy2sqkJSvJklzEL0kfxTLWuLnwsN6XpA
	 v1FwoDUi6/+AuI7g2GG6rBsIrI5+mzbI4MKjbrBEp6MCI1smbyHalE8BWp6lKVMri25Do
	 vScVYeYTDaJ0Ma1WulOobPMduKJx5mFGOqIlVCsgQ0IhTGDmNoSfuaaH+K2w0gV/A8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000628;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=C12xFnIOK1p3F6Ik/TBWMVNOyPK4HfTTl4sPD39aLBc=;
	b=UNzaTn/1a/dpn1OVU/xJKiOxNxgHiw6mAN/d4orj7ez6Z5kqIgM2/AkWgLJfzDGrYscY
	 iiycMzVge8GjjqrYGK/NpxvgSvD8ni72BEUIkDOiLxzMOKKV4dSOD9ccWeAmYKriQlFn5
	 TDdP89wu7uVMXvK73ZLkehLyLKarbgbl2V1hBwR2yhZrTqdZ8Aic96hHhW72IYQgfhsx3
	 8JXVBc3G7IYXkzGZ70JpQUz38r++ignknlgBG6i9O70qQe/HZd9cpSfMhywXRcEhWZW5D
	 ofkUiefLKbITnuURDXGaEM+oruolCrZ6kNuvofCRM5xLQ4Hos8NdbtclwDf1GqXPlTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=X7KzrXAu;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E139606A31A;
	Fri, 11 Dec 2026 14:50:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E139606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=X7KzrXAu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797000628; x=1828536628;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=C12xFnIOK1p3F6Ik/TBWMVNOyPK4HfTTl4sPD39aLBc=;
  b=X7KzrXAugBMWrfh2wNSqvfPJRQyH3/+uCNTKm38rvPUg9qNZ2c2xP4Y2
   kxOoGVD4ypYFIWXsthzCeHDOXlAIyLFw4eH7cUGaVutdxtobAQHSwbbx5
   jYe6dlMpwa9SEp3WbUyL4N2RlhUWMlvVkKn4S2jFGIW2Dk9NSlf1u4v46
   vblDtC+9zKT8U8jq6P9wUJYWqheGGiXG74iVdz5VlBIoPKaL+H4oftQkp
   u6eo9xlf3RC04Cy8ivm1Q/GZfPGy4L3lJPiwUURU8QcvU8x9ilfaK0ZtD
   07FvJJ+zQQR8NbiHQgQ+JvMBzTDo0EztAWbDYUYC/7cWGtuCLZx8++qqr
   g==;
X-CSE-ConnectionGUID: Viu94hVLSBuW0l3VqPLTlA==
X-CSE-MsgGUID: TAuMY4eBTNeHDZ1Ujm63RQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6020023"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="6020023"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 06:50:28 -0800
X-CSE-ConnectionGUID: vXEbWeu1Sv6bkQMoLushyQ==
X-CSE-MsgGUID: TcpU2VMSR7+u7LglvE80Ig==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15772048"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost) ([10.245.244.222])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 06:50:26 -0800
Date: Fri, 11 Dec 2026 16:50:23 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Timur Mirzoev <timurholcim@gmail.com>
Cc: Mika Westerberg <westeri@kernel.org>, Andy Shevchenko <andy@kernel.org>,
	Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] pinctrl: intel: Mask and clear interrupts before
 requesting the IRQ
Message-ID: <axwNr4B9ciab97UQ@ashevche-desk.local>
References: <20261211-pinctrl-intel-mask-before-irq-v1-1-362347f5f59b@gmail.com>
 <axvppZgAWk_MKeil@ashevche-desk.local>
 <CANRTNrM2gzqBQnA4wA8Cmm-X9v+zfGyMJVtSWs4A_DonLUQCkg@mail.gmail.com>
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
In-Reply-To: <CANRTNrM2gzqBQnA4wA8Cmm-X9v+zfGyMJVtSWs4A_DonLUQCkg@mail.gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 11, 2026 at 06:31:07PM +0400, Timur Mirzoev wrote:
> On Fri, Dec 11, 2026 at 02:16:37 PM +0200, Andy Shevchenko wrote:
> > Can't we simply register an interrupt after the GPIO controller registration?
> 
> Yes, that works and it is simpler. Once devm_gpiochip_add_data() returns,
> the IRQ domain exists and ->init_hw() has already masked and cleared
> all pads, so the stale interrupt from firmware is gone before the
> handler can run. I tested it on this machine (warm reboots with and
> without prior dGPU load, plus s2idle suspend/resume): no NULL-domain
> dispatches and no hangs.
> 
> One difference I see: pad interrupts enabled during the registration
> itself are enabled before our handler is installed. When the driver is
> a module, gpiochip_add_data() requests the ACPI _AEI events right away
> (they are only deferred before late_initcall). If the parent line is
> not shared, that is harmless, it stays masked until we request it. If
> it is shared with another controller that is already up, an asserted
> level-triggered pad would be unhandled until we request ours. The
> window is short, so I don't think it matters in practice, but please
> tell me if you see it differently.

Can you review and possibly test this one
https://lore.kernel.org/linux-gpio/20261126104936.GO191152@black.igk.intel.com/
? It sounds like the mitigation to the issue you described.

-- 
With Best Regards,
Andy Shevchenko


