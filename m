Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031348;
	b=Hr3/T4Jy319GjowE+CXg6shhqcuU0coAEQ2mbCB6yHWuA+4ciXPlQ4d4f8cf3/v04Tg2
	 N/xkZ6KHHjXhhsYNFXZkYYg+bhQfCiH/7X8yBGo+c3yzMjig5zX/8VXkBaUQkiupZcvyS
	 evYuLfwtrGty6lNbEGi0hSlYBF14VfCbAxxgai7y7scRRnkHINQ4IWjIEGpMYhNOddHlz
	 9IRbJmEV7x+XJfQdwFnNMfnfTKszJOKRtCvVUu8aOKnTk7A9E+nAoVoikP0VWkoYizWAs
	 h9qkmNJhKjYB8wYvyjap041avKPfWibGCS48oOVnMmPGS+/Pm8lTkhfDC69183dv0IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031348;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=mYv6OuPVgWg1J9gO2UuNELC2SXzflJ7D+5mCEELA3LM=;
	b=cZvPPzHx85ZQLR9r4OvzC6M/DSo9ZOW9IlXeRg7J9dFZtRR9HF0wRZWRyeXzCTSz1iGN
	 f0bkQ6qpXTW3FPet2oOMNiIQp/2V2DUH3lWhyLM9lOifV5z/M3H3mO8i8tgVDWAVVJjYO
	 Iij6nICIJKrtMu1O3KrBuXJRGf9WwrtvKmJWEAdtIByUKVYr2vIPkpRXd5+rVsyLkJFtW
	 /f4QVieAFQ2tCuazxeiDeJJHfSoUT+umRsMd4oIDkJ82XwQkWxO6on7TGzJ5HN71ajEh9
	 ZqwqSE+NogdOWZ0DEJhKO74ZITxwt/5kZsz8W5Ds4KQ/MpifHMfvDhVknkSdWwlQyFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="F3V/558h";
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F330606A31F;
	Wed, 23 Dec 2026 13:09:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F330606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=F3V/558h
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798031348; x=1829567348;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=mYv6OuPVgWg1J9gO2UuNELC2SXzflJ7D+5mCEELA3LM=;
  b=F3V/558ha1Zc5vqkJJVVzJXNDa6UblTpuXlfJ6HXoNDvaYgB53dTlzXU
   zGDRdfNbr9RZKcaG0HuvjhvCTTcIyj1+yaZIH9TlKzVdFQ2WnmhZx1nSY
   dZS2MWk/9IM2Bno/Buf6Lmq4EN8pr2jA0JlsNo94MNukfQYY1xAwduXIo
   HMolM+urnjyk1yc8S/hv4qEQKl62y0XbSWmDM0FtA6mt/aUDiDkRZkGxG
   urBI2n+wSKWCXhTJbA59iOwi//wiL/UAQH9mScqgpdO7RGajP/liuY1vU
   71nB1FXQUUMnP4WcP6I9Zph590oWi3Q61Jq6II23hG574FYJWfyaRgoWi
   Q==;
X-CSE-ConnectionGUID: 0NwUTVrQQqOG/2tyYhVRvA==
X-CSE-MsgGUID: fMCnLfeFT+6REv/QGA+b0g==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7172673"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7172673"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 05:09:07 -0800
X-CSE-ConnectionGUID: Jm638lagSSuIepV4nZP9pg==
X-CSE-MsgGUID: n0SN4TSiS4ejTczI9oiIuQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="19553051"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa001.jf.intel.com with ESMTP; 23 Dec 2026 05:09:05 -0800
Received: by black.igk.intel.com (Postfix, from userid 1008)
	id 3DE3E99; Wed, 23 Dec 2026 14:09:04 +0100 (CET)
Date: Wed, 23 Dec 2026 14:09:04 +0100
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: linux-kernel@vger.kernel.org, mfd@lists.linux.dev,
	Lee Jones <lee@kernel.org>, correctmost <cmlists@sent.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH v1 1/1] mfd: =?iso-8859-1?Q?int?=
 =?iso-8859-1?Q?el-lpss=3A_Register_dummy_IRQ_handler_for_I=B2?=
 =?iso-8859-1?Q?C?= host controllers
Message-ID: <ayvH8NZGTsJJNAR8@black.igk.intel.com>
References: <20261219083932.1005277-1-andriy.shevchenko@linux.intel.com>
 <ayqAdy3n4ja5jHew@black.igk.intel.com>
 <ayqRWE6cOwM7aAoB@ashevche-desk.local>
 <ayqt1RxC7gRdh4qc@black.igk.intel.com>
 <ayrSGhUsPeXS50BG@ashevche-desk.local>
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
In-Reply-To: <ayrSGhUsPeXS50BG@ashevche-desk.local>

On Tue, Dec 22, 2026 at 09:40:10PM +0200, Andy Shevchenko wrote:
> On Tue, Dec 22, 2026 at 06:05:25PM +0100, Heikki Krogerus wrote:
> > On Tue, Dec 22, 2026 at 05:03:52PM +0200, Andy Shevchenko wrote:
> > > On Tue, Dec 22, 2026 at 02:51:51PM +0100, Heikki Krogerus wrote:
> > > > On Sat, Dec 19, 2026 at 10:39:32AM +0200, Andy Shevchenko wrote:
> > > > > Some firmware leaves the GpioInt() pad of an I²C connected device, such
> > > > > as a touchpad, configured in Direct IRQ mode, i.e. routed directly to
> > > > > the IO-APIC line used by the LPSS I²C host controller. Until the consumer
> > > > > driver reconfigures the pad, the idle level on it is seen as an asserted
> > > > > interrupt that none of the LPSS child device drivers claims. When the
> > > > > consumer driver probes late enough, the kernel detects an interrupt storm
> > > > > and disables the line, which leaves the I²C host controller, and hence
> > > > > the touchpad, non-functional.
> > > > > 
> > > > > Before the commit 9140ce47872b ("idma64: Don't try to serve interrupts
> > > > > when device is powered off") the problem was hidden by the idma64 driver
> > > > > that blindly claimed all interrupts on the line.
> > > > > 
> > > > > Work around this by registering a dummy shared IRQ handler for the LPSS
> > > > > I²C host controllers before adding the MFD child devices, so the line is
> > > > > never disabled. All of the faulty cases observed so far are with I²C
> > > > > connected devices, hence limit it to the I²C host controllers.
> > > > 
> > > > Instead of working around the problem like this, why not just disable
> > > > the Direct IRQ mode with the pads used as GpioInt()?
> > > 
> > > How? I would like to see problem solved this way, but I have no idea how
> > > to achieve that without ugly hacks all over the kernel.
> > 
> > Why would we need to touch anything else except the pin controller
> > driver?
> 
> Because the interrupt storm happens as soon as intel-lpss enables IRQ for a
> device in question (that has the same RTE, but uses Interrupt() resource for
> it). Here is the i2c host controller that has the very same RTE. If you want
> to have the quirk in the pin control, you must load it before any of
> intel-lpss. Which simply makes no sense to have as modules.

Oh, for some reason I thought this [1] was applied at some point,
because it would have covered that problem, but the code is not there?

[1] https://lore.kernel.org/linux-i2c/20260718054330.8975-2-hardikprakash.official@gmail.com/

Well, that patch did look quite hacky. I think it would have just
broken i2c when there was no driver for the child device with the
GpioInt() resource.

Fair enough. Let's go with this patch. But it still leaves the storm
when there is no driver for the client device, the interrupt is just
always marked as handled like I guess idma64 did before, so we need to
patch the pin controller driver in any case. I'll send my proposal for
that now, but FWIW:

Reviewed-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>

Thanks,

-- 
heikki
