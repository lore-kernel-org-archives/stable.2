Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798012216;
	b=3PoCK2yTdcb0HPEhXJoMhep+sjvjScEMUeKNzQFU9UjXbDzNoCCXl8ZlK4sbwLUzqX4T
	 42xa5NOfrVeaXGFOc0V8WUQe1i1oBMXDHAIENDHA/Yb4UnHeZ58AJCGCTicb0mlezxO4C
	 BZvSeoQ1AvVzSI28DBEINxoQ6j/YtO2AWE75CJRuFZOOGv6i4HOegrwlPabsa1Stj/Fi9
	 CStT+tC+dQmY31bQHKCYPSryHIdjrrruxPbOFgIGe4Fk9rJDXMt2WZgZ/VXLyg+g4v9em
	 ee3QMLLRSKhL2OGXogKadPOPpwRif1Oia0NK3RKIiVzyjcYnKMClluL4PEM2T0DP0uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012216;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=xjypd9j+NYEh0gZAojxU/xxVFttTTB1Du8siBo3tLTQ=;
	b=ou785XqToKrjY9kzJ12/swNG9n592bEleZ97ZkqC8ECd3oZFVCQOqlKDEvhJQnEhL/Uu
	 diDdyv2X0/UnCy64tgIGprgY8j9dAWE8dKamENBVUl0lMBVUwYSYs0x62rXkR2iaOw7jv
	 WMUPp0QApGnfkXqHEJmXTZaUawMtSE/3vy0+aBJ2JAPEUaNNC2sc3elRKSre0a5vrE1dy
	 3Tu4nuwilSGr8xdyGIQoyCmZcU7QaDrvl/MTEHKmnT8rKa1yoAYlHYSahr/+f5wa0l8yQ
	 7J6z1m0YTOMnYdFESdtJoS89HQW2RyqrpLrAvxHrYvefyjsRjtjysR8oZuwbAZ8TIow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="cpKJ8/Vs";
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E10D606A31A;
	Wed, 23 Dec 2026 07:50:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E10D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cpKJ8/Vs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798012216; x=1829548216;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=xjypd9j+NYEh0gZAojxU/xxVFttTTB1Du8siBo3tLTQ=;
  b=cpKJ8/VspKFZqnTXJWL88a9jU8f7kQoul+nHE9XXGit4FR3cVd16pQWe
   180DPZ/yS5ZAlCduznJqlWWjBVS7Rfbwy4F3wzaS0PvRUPiotI+oGgIst
   jRvbATMAVR83gdUc3cA2wNTumkHeWYoeza/95exZWZsKh+yPGyzT/C/TW
   Et5bLgGE47hZWRTnOX+B2YidYMrlr9+abUYrMRzNn0C2tK0uKosfoD3UI
   6fOwP61XQl8OzO6FDWb+GCTqIp5WlVqn4OkFvNJ0QPIB+F6ey2srrcnhT
   y60oV/h7K6pf7UEUDNskvs2uz11xgP+PTi5AGLrGFMkgPH4rtjgGiuc1m
   w==;
X-CSE-ConnectionGUID: yzGppgkzQc2Fv+A3HO0fcg==
X-CSE-MsgGUID: zY5E1ocqTpq8sSI1mFDKIQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7185048"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7185048"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 23:50:15 -0800
X-CSE-ConnectionGUID: /j2lMv1lQjK8NDQSyD6XTA==
X-CSE-MsgGUID: skg5GPXoREKybfjMREfAGA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="19939265"
Received: from mev-dev.igk.intel.com ([10.237.112.144])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 23:50:12 -0800
Date: Wed, 23 Dec 2026 08:43:34 +0100
From: Michal Swiatkowski <michal.swiatkowski@linux.intel.com>
To: "Ilichev, Konstantin" <konstantin.ilichev@intel.com>
Cc: Damien Claisse <d.claisse@criteo.com>,
	"intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
	"Nguyen, Anthony L" <anthony.l.nguyen@intel.com>,
	"Kitszel, Przemyslaw" <przemyslaw.kitszel@intel.com>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"michal.swiatkowski@linux.intel.com" <michal.swiatkowski@linux.intel.com>,
	"Loktionov, Aleksandr" <aleksandr.loktionov@intel.com>,
	"Keller, Jacob E" <jacob.e.keller@intel.com>,
	"Lobakin, Aleksander" <aleksander.lobakin@intel.com>,
	"Fijalkowski, Maciej" <maciej.fijalkowski@intel.com>,
	"andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>,
	"davem@davemloft.net" <davem@davemloft.net>,
	"edumazet@kernel.org" <edumazet@kernel.org>,
	"kuba@kernel.org" <kuba@kernel.org>,
	"pabeni@redhat.com" <pabeni@redhat.com>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: Re: [PATCH iwl-net] ice: fix MSI-X max capped by the default queue
 count
Message-ID: <ayt7nMN6IZgKHyor@mev-dev.igk.intel.com>
References: <SA1PR11MB6613C7CF9D8C33B96A8003478458A@SA1PR11MB6613.namprd11.prod.outlook.com>
 <20261222163425.1504735-1-d.claisse@criteo.com>
 <SA1PR11MB6613F2B971761C19F5F966838458A@SA1PR11MB6613.namprd11.prod.outlook.com>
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
In-Reply-To: <SA1PR11MB6613F2B971761C19F5F966838458A@SA1PR11MB6613.namprd11.prod.outlook.com>

On Tue, Dec 22, 2026 at 08:28:00PM +0000, Ilichev, Konstantin wrote:
> 
> > > On a system where the new PF maximum reaches total_vectors, no vectors
> > > remain for VFs, and enabling SR-IOV fails with -ENOSPC. The original
> > > commit specifically aimed to preserve resources for SR-IOV on
> > > high-core systems.
> > 
> > You're right, v1 reintroduces this issue on systems with a few hundred CPUs,
> > please drop it.
> > 
> > For context, our hosts mostly do networking, so we'd like as many cores as
> > possible to process packets. With the current limit, at most 16 of our 32 cores can
> > handle the queue interrupts of a port, even if more channels are requested with
> > ethtool.

This isn't a limit, it is just default config. You can change pf max
msix using devlink.

> > 
> > For v2, I'd like to suggest a new behavior: size the PF max from
> > num_online_cpus() only if this leaves at least half of the vectors to VFs, and keep
> > the current default otherwise. So nothing would change on high-core systems:
> > 
> >                                  PF max        vectors per VF
> >                               today    v2       today    v2
> >    64 CPUs, 2 ports              36   132           5     5
> >   200 CPUs, 2 ports             104   404           5     3
> >   512 CPUs, 2 ports             260   260           5     5
> >   512 CPUs, 4 ports             260   260           3     3
> > 
> > (computed, with RDMA and Flow Director enabled, and 2048 vectors and 256 VFs
> > per device split between ports, so 128 VFs per PF with 2 ports, all of them
> > enabled)
> > 
> > All VFs that can be enabled today still could. The drawback is that just below the
> > limit, as in the second line, each VF can get fewer vectors.
> > 
> > > Could you test SR-IOV with this change and explain how the fix avoids
> > > reintroducing that regression?
> > 
> > I tested it on a host with 32 cores (64 CPUs) and a 2-port E810 NIC
> > (1024 vectors and 128 VFs per PF, RDMA disabled):
> > 
> >                                        without patch    v2
> >   queue vectors after ethtool -L       16 (of 28)       64 (of 64)
> >   vectors per VF, with 128 VFs         5                5
> > 
> > VFs were enabled with 64 channels on the PF for v2, and with the default
> > 16 channels without the patch. I don't have a high-core system to test the other
> > case.
> > 
> > What do you think of this approach? If it looks good to you, I'll send
> > v2 as a separate thread.
> 
> Thanks for the explanation and for testing this with SR-IOV enabled.
> 
> The proposed approach looks like a reasonable compromise to me. It addresses your queue-vector issue while retaining the current default on the high-core configurations you listed. The possible reduction in vectors per VF is worth mentioning in the v2 commit message, as you have done here.
> 
> Please go ahead and send v2 as a separate thread. I can review the implementation there.
> 
> Sincerely,
> Konstantin
> 

Why not to use:
devlink dev param set pci/0000:16:00.0 name msix_vec_per_pf_max value 64 cmode driverinit
and reload after that:
devlink dev reload pci/0000:16:00.0

to increase pf->msix.max?

The idea was that user can tweak this parameters. 
