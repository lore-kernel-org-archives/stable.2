Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798041203;
	b=1ogwkEZRXu5RZB39ad/CiChou/AS1dBFW1TBTILDFeu5aq5QOSPbpRLUXtrkznvRDst/
	 zRY79pqFqFQuJXdgYzWVzItgp2+LVXghK6t2TUsHrCrPjNyDLobnxWv52acNKcu1mm7s1
	 x5wV4pZYGw+sTFNG7B99JQolXofxf9iDHizYIU9iTWBM91/ozn2XfXwTVooUddGORNd1V
	 g0i2SB9rcKIl3PI8vA5jfWf/fNhJvSLxJxpoCqysHwOBB5esI5vY9au28Nvi93Nvleqsy
	 WPgwm+tsaCMNy0DB0Zki6qWFikX9QafeW3WTfeU1xybrdYFzlXZvHKJqFpxH4PLHF3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798041203;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=rM/bfuh2nEn6L9bgGrTRMuogwpqRsYszYillej6Ghd4=;
	b=zRhvtwEy9VwpHpngixn9eYXZ4Gslb9vWTQGw1KnG5T10HIc1bTBr8Y1/3idZZa4T2OX8
	 7YYo97j1kesM+G9k0vCO+qFdHOBQhIoN/hhVHx+bLN/GMZIt/Lh4d+RiCLO+Z3Im63rZz
	 kTVFlecXZH4Dx2qp1iC99MQVUjxvdKLNDq6/WL9w/4dhryuHg3IJKB9t+jtRgkG6svlCn
	 ucteGhxK/pEh7aB5XEuBO1v7SdDZXEL7uS3Csqx2UNXqpXNmTL0/EXquELlQOyALvGVeA
	 KCQNjGsUQFE2Xq7SMbxrev+8LgUGSqq9315TrYXeoTBB2nzZ6oi7oQhKgouicyNOzxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ha+A1LDd;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD82C606A31A;
	Wed, 23 Dec 2026 15:53:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD82C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ha+A1LDd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798041202; x=1829577202;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=rM/bfuh2nEn6L9bgGrTRMuogwpqRsYszYillej6Ghd4=;
  b=Ha+A1LDd85+MoPJUw5nIW1pbn2rHsoi4hPI2k251swaC6SoRFqF/h6N2
   n5L3dVEq0bWPUAmtWw8G8sTSIz0vAcJttYLBVucY0r45vP4GhqI3XVmkw
   Bp7VjFtwTOWuiO6kYuILuucwTvz3/+AE4KZhxECxaQH47BtSX0IjT4YeQ
   0jACm6qCw1D5LMU1k/FXcXjZRMvZG3oCmiX7frr/FpRLpoImKzMGqT2Qw
   UIUSFU1GAZUGjJnTXcDnZz3ghw7JISpsH8MQ6MTtU5DYPg8dgfcBn6O4q
   jHEAa8cEPK+cqenmkpVwyPWEUH8bZOcOsojzsfWyY3JUw3JuH2DHqU1a/
   A==;
X-CSE-ConnectionGUID: gp8ysufZT86BoEsQ0gdSOA==
X-CSE-MsgGUID: zRmGyVvbTheY82hZ9SgwMw==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7178070"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7178070"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 07:53:21 -0800
X-CSE-ConnectionGUID: EFGGhL+/QjifFJXWgfgUUg==
X-CSE-MsgGUID: 9vJp7023Q0KMLEcXVCbT2A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="19085183"
Received: from zzombora-mobl1 (HELO localhost) ([10.245.244.189])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 07:53:19 -0800
Date: Wed, 23 Dec 2026 17:53:17 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: linux-kernel@vger.kernel.org, mfd@lists.linux.dev,
	Lee Jones <lee@kernel.org>, correctmost <cmlists@sent.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH v1 1/1] mfd: =?iso-8859-1?Q?int?=
 =?iso-8859-1?Q?el-lpss=3A_Register_dummy_IRQ_handler_for_I=B2?=
 =?iso-8859-1?Q?C?= host controllers
Message-ID: <ayvubdxECGM3_Afk@ashevche-desk.local>
References: <20261219083932.1005277-1-andriy.shevchenko@linux.intel.com>
 <ayqAdy3n4ja5jHew@black.igk.intel.com>
 <ayqRWE6cOwM7aAoB@ashevche-desk.local>
 <ayqt1RxC7gRdh4qc@black.igk.intel.com>
 <ayrSGhUsPeXS50BG@ashevche-desk.local>
 <ayvH8NZGTsJJNAR8@black.igk.intel.com>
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
In-Reply-To: <ayvH8NZGTsJJNAR8@black.igk.intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 23, 2026 at 02:09:04PM +0100, Heikki Krogerus wrote:
> On Tue, Dec 22, 2026 at 09:40:10PM +0200, Andy Shevchenko wrote:
> > On Tue, Dec 22, 2026 at 06:05:25PM +0100, Heikki Krogerus wrote:
> > > On Tue, Dec 22, 2026 at 05:03:52PM +0200, Andy Shevchenko wrote:
> > > > On Tue, Dec 22, 2026 at 02:51:51PM +0100, Heikki Krogerus wrote:
> > > > > On Sat, Dec 19, 2026 at 10:39:32AM +0200, Andy Shevchenko wrote:
> > > > > > Some firmware leaves the GpioInt() pad of an I²C connected device, such
> > > > > > as a touchpad, configured in Direct IRQ mode, i.e. routed directly to
> > > > > > the IO-APIC line used by the LPSS I²C host controller. Until the consumer
> > > > > > driver reconfigures the pad, the idle level on it is seen as an asserted
> > > > > > interrupt that none of the LPSS child device drivers claims. When the
> > > > > > consumer driver probes late enough, the kernel detects an interrupt storm
> > > > > > and disables the line, which leaves the I²C host controller, and hence
> > > > > > the touchpad, non-functional.
> > > > > > 
> > > > > > Before the commit 9140ce47872b ("idma64: Don't try to serve interrupts
> > > > > > when device is powered off") the problem was hidden by the idma64 driver
> > > > > > that blindly claimed all interrupts on the line.
> > > > > > 
> > > > > > Work around this by registering a dummy shared IRQ handler for the LPSS
> > > > > > I²C host controllers before adding the MFD child devices, so the line is
> > > > > > never disabled. All of the faulty cases observed so far are with I²C
> > > > > > connected devices, hence limit it to the I²C host controllers.
> > > > > 
> > > > > Instead of working around the problem like this, why not just disable
> > > > > the Direct IRQ mode with the pads used as GpioInt()?
> > > > 
> > > > How? I would like to see problem solved this way, but I have no idea how
> > > > to achieve that without ugly hacks all over the kernel.
> > > 
> > > Why would we need to touch anything else except the pin controller
> > > driver?
> > 
> > Because the interrupt storm happens as soon as intel-lpss enables IRQ for a
> > device in question (that has the same RTE, but uses Interrupt() resource for
> > it). Here is the i2c host controller that has the very same RTE. If you want
> > to have the quirk in the pin control, you must load it before any of
> > intel-lpss. Which simply makes no sense to have as modules.
> 
> Oh, for some reason I thought this [1] was applied at some point,
> because it would have covered that problem, but the code is not there?
> 
> [1] https://lore.kernel.org/linux-i2c/20260718054330.8975-2-hardikprakash.official@gmail.com/
> 
> Well, that patch did look quite hacky. I think it would have just
> broken i2c when there was no driver for the child device with the
> GpioInt() resource.

But that's unrelated. GpioInt() resource is for client. We are talking about
interrupt storm that happens way before client or pin control drivers appear.
It happens exactly when host controller interrupt (either from PCI or from
Interrupt() resource) is enabled. It may be any host controller (not only i2c)
generally speaking.

When we probe intel LPSS, we add idma64 to the juice and it is the driver that
enables the problematic RTE.

> Fair enough. Let's go with this patch. But it still leaves the storm
> when there is no driver for the client device, the interrupt is just
> always marked as handled like I guess idma64 did before, so we need to
> patch the pin controller driver in any case.

The pin control comes too late to the party in this case. It should be ACPI or
IOxAPIC driver level that can "disable" the Direct IRQ mode (yes, for that to
happen, the pin control will need to share some helper kernel wide).

> I'll send my proposal for that now, but FWIW:

Will wait for that!

> Reviewed-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>

Thanks!

-- 
With Best Regards,
Andy Shevchenko


