Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959128;
	b=H+xAieSTW80CmHl+bZb99Wm23DtVYDl1a+g21+L+W6tdvlNzhR56jZmoegzisTW/f8ec
	 nfYAx9uKJCEQhuqlRNw1/6YBt56xxRjE6uaqJVh3LWA+p5C40gh4vpVnrpFEaxbHMPldg
	 sAM8atEs5yAgGTDg5j12GHWU1t5OGY8GWv/lz5q6Po3yHRRpX9x2JT43DyqyZWZrsQANb
	 Lwd5MCXP24fZTIL9KDf+Ro17oJ6GW8ntnu4HVSiY61yjH7Dyq5ZtzF9s+rNHlO6vO8ueI
	 1kqyRDvHKzK0j4JNEl3dUXimtTRUGM/PiY4I8pLw/iJ3vLf3T3EYpsOYH2gI0yCvhBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959128;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=jk36pPnUHOUO/64r/FCGWqjLnhjmmD6Ky+27MWlRhfo=;
	b=IGjcSK1Is+zpNv4HHuQCopKW/zQ/pQWM+vu7Y2GeGWA1eL0fQPkAKlOOhR7vmS+SEQge
	 ACu0skJWA/lTiLFYExCx9F+m0ss05JxHM3cNwRs7dd9e4Kl4MeN0y/chswzW45QF+n8eT
	 36WEQNXjCudkK2XuJoqm9G86rWUWOoHKdG4evkzoZiMK3sRD8NRmz3+CB+WoHvQtLvkKL
	 8r7lbqx2RBUzrdpb5A2E5W36yGwQ7jOhTA2byrP8oLDnr6CgxtvpDzylV2bXebgSaJ1aB
	 3NXmKIUBE7JEfcLJiGe/L7tQ8yPYIqdOeylkc/M58nrnYWcqAnkz1Ceit3ZjT8EH/gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZOJM9Tdv;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DB08606A31A;
	Tue, 22 Dec 2026 17:05:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DB08606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZOJM9Tdv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797959129; x=1829495129;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=jk36pPnUHOUO/64r/FCGWqjLnhjmmD6Ky+27MWlRhfo=;
  b=ZOJM9TdvkZJ+QkcB2HLziszbO1AZ9Tw+SC8dcXcoRrYZcC6NUY/nXTbb
   Jb+DHjgov25S9Wnp6fjzG4GlNEYmY2WFaT5dVsL09QcTC1pb2QHurL3W4
   J1z0oGE7T/2LXuEh7CpF9RIsTyeGsopkNhU8GMUGvZrsJyQsxyjet9ixj
   6tlQbUzIqV95ImxlWjPn9FWaEXUVHTAPenQHbRnjLxIxfCqolCLP5OlF4
   aSGfpzLbGZVJm7eWoG7leAcgyPPV8yWEIX+AoQ4JnBbdVe3djw7lbL5u5
   gnJqqHKpv5AvnV3cwBDQSEATlgtOgyc1RVws9VZ5CaIeavj/flDjJhwtu
   g==;
X-CSE-ConnectionGUID: zFwEM3RTQ+Oh+y8u8oJ4xw==
X-CSE-MsgGUID: TSHQDcxfRx6+qX/ajr6psg==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7033860"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7033860"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 09:05:28 -0800
X-CSE-ConnectionGUID: BpzDriWKS4GYFkrx21BQIw==
X-CSE-MsgGUID: NMiW8LHFRt2WQCFohSlCcA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="19260541"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa007.jf.intel.com with ESMTP; 22 Dec 2026 09:05:26 -0800
Received: by black.igk.intel.com (Postfix, from userid 1008)
	id 06E4599; Tue, 22 Dec 2026 18:05:25 +0100 (CET)
Date: Tue, 22 Dec 2026 18:05:25 +0100
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: linux-kernel@vger.kernel.org, mfd@lists.linux.dev,
	Lee Jones <lee@kernel.org>, correctmost <cmlists@sent.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH v1 1/1] mfd: =?iso-8859-1?Q?int?=
 =?iso-8859-1?Q?el-lpss=3A_Register_dummy_IRQ_handler_for_I=B2?=
 =?iso-8859-1?Q?C?= host controllers
Message-ID: <ayqt1RxC7gRdh4qc@black.igk.intel.com>
References: <20261219083932.1005277-1-andriy.shevchenko@linux.intel.com>
 <ayqAdy3n4ja5jHew@black.igk.intel.com>
 <ayqRWE6cOwM7aAoB@ashevche-desk.local>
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
In-Reply-To: <ayqRWE6cOwM7aAoB@ashevche-desk.local>

On Tue, Dec 22, 2026 at 05:03:52PM +0200, Andy Shevchenko wrote:
> On Tue, Dec 22, 2026 at 02:51:51PM +0100, Heikki Krogerus wrote:
> > On Sat, Dec 19, 2026 at 10:39:32AM +0200, Andy Shevchenko wrote:
> > > Some firmware leaves the GpioInt() pad of an I²C connected device, such
> > > as a touchpad, configured in Direct IRQ mode, i.e. routed directly to
> > > the IO-APIC line used by the LPSS I²C host controller. Until the consumer
> > > driver reconfigures the pad, the idle level on it is seen as an asserted
> > > interrupt that none of the LPSS child device drivers claims. When the
> > > consumer driver probes late enough, the kernel detects an interrupt storm
> > > and disables the line, which leaves the I²C host controller, and hence
> > > the touchpad, non-functional.
> > > 
> > > Before the commit 9140ce47872b ("idma64: Don't try to serve interrupts
> > > when device is powered off") the problem was hidden by the idma64 driver
> > > that blindly claimed all interrupts on the line.
> > > 
> > > Work around this by registering a dummy shared IRQ handler for the LPSS
> > > I²C host controllers before adding the MFD child devices, so the line is
> > > never disabled. All of the faulty cases observed so far are with I²C
> > > connected devices, hence limit it to the I²C host controllers.
> > 
> > Instead of working around the problem like this, why not just disable
> > the Direct IRQ mode with the pads used as GpioInt()?
> 
> How? I would like to see problem solved this way, but I have no idea how
> to achieve that without ugly hacks all over the kernel.

Why would we need to touch anything else except the pin controller
driver?

I can take a look at pinctrl-intel.c. I'm pretty sure we can solve
this in a generic fashion for platforms that have the pads described
in ACPI.

> Note, this has to be done _before_ pin control driver is even considered.

I don't understand? Why?

Thanks,

-- 
heikki
