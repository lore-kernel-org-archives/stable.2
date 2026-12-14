Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263332;
	b=AmslxDJuVN5fPd689lJCOAQtj7mbwKTX9R5VREYkUrtHhqYGPqMklBmoVTzPCV3Y6FaI
	 Xw80jtJqNz2i6p3ViJbFXGJdWtkdr45fCLHAk7dSs3NKmCc8K+QyqEhX8vwjL4IwCo2h2
	 rg4nB9O/zHrkQiy0VcdPU+fsCaImClBxqGwTnyI5knXovQwkUdnbAJCxL8jQiiNqcX/Dc
	 23x8+yBfxGPh1Rot51ccAS0frWd85cRtSTMY/hXKD7TSpco/oA+1Un9lC860/3Ofb3cB0
	 eUe8KFpkuWbbrApU15a1OqpWhedu6p/nooVjvsTDgLjSvk5HMs/PiX9+Qq8rbORujqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263332;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=ucQtvAF4BKV+YXQLPi3zjG8PvE7noptKCFLE22MZ3AY=;
	b=xahGIad+7uND/DQx/uFRq6PF5BIBa5TCJ0+7qeb9pWYVzVkP2WifV74eC2P5mIk2r86R
	 xfWS32SjJQl6lPGytQumxiFdH6opUrRP8dFdCbhGbozZL1QyHJ9aBa+exA7WtI1/Ie4LS
	 CFOnych5Hu/DVwNyuzrvmmbopfePwtlNA4YI3ZFQSamD92U/4Bzsy6OrZZURqKMNERSmz
	 GM0a4OAca7FfiX53OSyxFiAyeRGeIT+xPSIbLSXD1QVGMNeDWnQHke99O21EyImgIoOag
	 sWgo6TPQGk3kKol3klA3QEEN71iZkoWdv68tcFUioRFwshRErXQmqWGkTId0nMHgYCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Gy0uBlWP;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3357606A31D;
	Mon, 14 Dec 2026 15:48:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3357606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Gy0uBlWP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797263332; x=1828799332;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=ucQtvAF4BKV+YXQLPi3zjG8PvE7noptKCFLE22MZ3AY=;
  b=Gy0uBlWPv2i5ay0rKutjaEfJ4/qtSXy91cSs5J/83DHtuD8lIJz+7r9m
   8euUCcqkPML9mGdxFfn9z7QY3igsr6NmKH5/1+s1kgf5HZkleg8C73zPH
   jpbUGTeFL+A77PjkhkCKS3kSfjSKEUT0ReJc5HGChNGSaLIO/GJB3ckJw
   d6/5pZZrkXsGW3N843NyqOZ3GfO2triwNsJmqv2iwbXCGrIDKbAXU7Dnd
   RdFHskOOBj81+oAUE7wUTspuGES4Jmd5gnReWZuyJITQgoUFWlFv2ufUu
   NmR0bcJVpioQBjHhxh/PCvClRixWL5yXMr9B+Vq3/r2ArYuvEmYYAodgZ
   Q==;
X-CSE-ConnectionGUID: ktNX9yJ2Rmq5MYB7HEyI8g==
X-CSE-MsgGUID: Eiqas+T9Rq64RYwdR8J2Tg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6311665"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6311665"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 07:48:51 -0800
X-CSE-ConnectionGUID: Q1iZi7x8REqhQj1v2xg6cw==
X-CSE-MsgGUID: umzy2wj7Qvi9MGtRpjHRzQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16762278"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa005.fm.intel.com with ESMTP; 14 Dec 2026 07:48:49 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id 1A83F9B; Mon, 14 Dec 2026 16:48:48 +0100 (CET)
Date: Mon, 14 Dec 2026 16:48:48 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: Mario Limonciello <mario.limonciello@amd.com>
Cc: Basavaraj Natikar <Basavaraj.Natikar@amd.com>, andreas.noever@gmail.com,
	westeri@kernel.org, YehezkelShB@gmail.com, Sanath.S@amd.com,
	linux-usb@vger.kernel.org, stable@vger.kernel.org,
	Mario Limonciello <superm1@kernel.org>
Subject: Re: [PATCH v2 4/4] thunderbolt: Defer DP tunnel creation while DPRX
 is pending
Message-ID: <20261214154848.GW210128@black.igk.intel.com>
References: <20261214104633.2490836-1-Basavaraj.Natikar@amd.com>
 <20261214104633.2490836-5-Basavaraj.Natikar@amd.com>
 <20261214152546.GU210128@black.igk.intel.com>
 <b7558f88-c555-43cd-80ef-9a0b3182b3b8@amd.com>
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
In-Reply-To: <b7558f88-c555-43cd-80ef-9a0b3182b3b8@amd.com>

On Mon, Dec 14, 2026 at 09:37:33AM -0600, Mario Limonciello wrote:
> 
> 
> On 12/14/26 09:25, Mika Westerberg wrote:
> > Hi,
> > 
> > On Mon, Dec 14, 2026 at 04:16:33PM +0530, Basavaraj Natikar wrote:
> > > Since commit d6d458d42e1e ("thunderbolt: Handle DisplayPort tunnel
> > > activation asynchronously") we do not wait for the DPRX capabilities
> > > read to complete anymore before the next DisplayPort tunnel is created.
> > > However, until the read completes the tunnel consumes as much as it
> > > reserved initially, see tb_dp_consumed_bandwidth(), so a tunnel created
> > > in the meantime may fail or end up with a reduced rate even though
> > > there would be enough bandwidth once the first one has settled.
> > > 
> > > For example Apple Pro Display XDR has two DP OUT adapters. On a 36000
> > > Mb/s link the first tunnel reserves 25920 Mb/s (HBR3 x4) and consumes
> > > 17280 Mb/s (HBR2 x4) after the DPRX capabilities read. The second tunnel
> > > is created while the first one still waits so there is only 10080 Mb/s
> > > available and it is reduced to HBR x4. If the monitor ends up using
> > > that tunnel it cannot be driven in its native 6016x3384 resolution.
> > > Once the read has completed there is 18720 Mb/s available and the second
> > > tunnel gets HBR2 x4.
> > 
> > This is exactly why bandwidth allocation mode was added - the GPU driver
> > can then, once it has figured what supports what, dynamically tune these.
> 
> Right.  The patch distinguishes between the two.
> 
> If dynamic BW allocation mode is supported by the HW then it's used and
> bringup of tunnels remains parallel.

Hmm, I don't see anywhere in this patch that it differentiates between the
modes?

> If dynamic BW allocation mode is not supported, then serialize the tunnel
> bringup.
> 
> We confirmed this on both sets of hardware (HW w/o vs w/ dyn bw mode), and
> we also confirmed this is how Windows works too.

I thought they only support bandwidth allocation mode, maybe it was
changed?
