Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797320305;
	b=OJBdi9Gg0eFSPfqy6Z52BI2RtRw8uMcCVWHDLM/NIw6OPMsBuQ5Sz34Mf7HGFLWFgpAK
	 znidkxGBn1aSEvU2NzeTtai78/45wH2gtiJqPTMHRDatd1p4aCYiVZ4amBDED3wyKHZRV
	 SZejqoxc7NZ7uPt4tNynKjpLEQg18DuXY1fKS7ikk1K1Jh5YtzimOfO+Z83vd0/EL9uh0
	 9uo2FA2ZAqt/h///iZcV4j8r9f7XNATm6ra+efJtN80OnReUEYWJUAIU5Ob+U1pJNR43s
	 GJayiOBWPlNTfXMSFr4iexYkBarzq7H2S5CEmdksDFVQclyuIw2wVCbAAjQBXcDtnPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320305;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=sh8SDoF6ekQrKVsd4QcIRhYteTmkkwPPVfkLDySQDlE=;
	b=XwFG0ExfaOtmBhFe4O2FXNEHUx+9p+59k655Ci6RbohfDYdyaQotCPXQXojrmKC9nzdp
	 JIjqK3DfnlS99d2AXDhkaBzlwxyprwrIFW2crOvF6cdL70ZBpK4eky6Rei71LJ4o7Bn97
	 3tMHmL0HeJMM2nRjTsu35IFwfBjfJba0bTHSXEtOZbxsk4rz8LND73U+tx3fIAzhCHFiV
	 BfjxGQF4gSZXoFI8J6jcVxpsvxuVf6IRUZKDx9BA97hR7pu1V+8VAK0FOxxtLkLBRyRhk
	 Q/cTmQB+ss8cmkmyg4OQiskhoZGZcVfDcD79Y++6vd9JX8lulXBtNC0MIpR7XLVYMXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gGAZjblo;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DE3C606A32E;
	Tue, 15 Dec 2026 07:38:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DE3C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gGAZjblo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797320304; x=1828856304;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=sh8SDoF6ekQrKVsd4QcIRhYteTmkkwPPVfkLDySQDlE=;
  b=gGAZjbloVBf+sDhYxE7M5MPL96Gnc9ZQa714nd+NZONkSMEzXa7zcCFZ
   BBuRevEcq7S5YpjpRgfl62meEreCLvpgJ4bVg0g8VcdxzQmiEZcPFoSXF
   tav8LPeflBQ8CnorrkFzTzSiHb5W3MTL++F+ciAXY6yayKet4w/q2ujXR
   CZlAemynxoLDb95QZS/u9tpFOcoL4j/zh/hMp/8iq46zI853vSgYYVgOd
   vb/+3bIzW1lQ3ZeFB00gOeVMhbAyKq9E2M3T0q9HAxwLKKkoLVfXaNK0/
   irNuu4t9qbOuJgiFawxil38Q5xPXLuNqdWGcpuGIIVfORuvb9nv9n+jSS
   g==;
X-CSE-ConnectionGUID: 0GybkGA+TnqOki3kEb3sgg==
X-CSE-MsgGUID: Vu6kHmIiQXiW5PpfpFev9w==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6300611"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6300611"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 23:38:21 -0800
X-CSE-ConnectionGUID: LWx7ZeQsRMG+YXmeJWMxuQ==
X-CSE-MsgGUID: Kw8DzemITACxB0HAE4NJbQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="16803843"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa003.jf.intel.com with ESMTP; 14 Dec 2026 23:38:19 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id 5D80999; Tue, 15 Dec 2026 08:38:17 +0100 (CET)
Date: Tue, 15 Dec 2026 08:38:17 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: Mario Limonciello <mario.limonciello@amd.com>
Cc: Basavaraj Natikar <Basavaraj.Natikar@amd.com>, andreas.noever@gmail.com,
	westeri@kernel.org, YehezkelShB@gmail.com, Sanath.S@amd.com,
	linux-usb@vger.kernel.org, stable@vger.kernel.org,
	Mario Limonciello <superm1@kernel.org>
Subject: Re: [PATCH v2 4/4] thunderbolt: Defer DP tunnel creation while DPRX
 is pending
Message-ID: <20261215073817.GY210128@black.igk.intel.com>
References: <20261214104633.2490836-1-Basavaraj.Natikar@amd.com>
 <20261214104633.2490836-5-Basavaraj.Natikar@amd.com>
 <20261214152546.GU210128@black.igk.intel.com>
 <b7558f88-c555-43cd-80ef-9a0b3182b3b8@amd.com>
 <20261214154848.GW210128@black.igk.intel.com>
 <6656bd11-85c8-4a6d-98b7-5a00659d8053@amd.com>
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
In-Reply-To: <6656bd11-85c8-4a6d-98b7-5a00659d8053@amd.com>

On Mon, Dec 14, 2026 at 10:01:25AM -0600, Mario Limonciello wrote:
> 
> 
> On 12/14/26 09:48, Mika Westerberg wrote:
> > On Mon, Dec 14, 2026 at 09:37:33AM -0600, Mario Limonciello wrote:
> > > 
> > > 
> > > On 12/14/26 09:25, Mika Westerberg wrote:
> > > > Hi,
> > > > 
> > > > On Mon, Dec 14, 2026 at 04:16:33PM +0530, Basavaraj Natikar wrote:
> > > > > Since commit d6d458d42e1e ("thunderbolt: Handle DisplayPort tunnel
> > > > > activation asynchronously") we do not wait for the DPRX capabilities
> > > > > read to complete anymore before the next DisplayPort tunnel is created.
> > > > > However, until the read completes the tunnel consumes as much as it
> > > > > reserved initially, see tb_dp_consumed_bandwidth(), so a tunnel created
> > > > > in the meantime may fail or end up with a reduced rate even though
> > > > > there would be enough bandwidth once the first one has settled.
> > > > > 
> > > > > For example Apple Pro Display XDR has two DP OUT adapters. On a 36000
> > > > > Mb/s link the first tunnel reserves 25920 Mb/s (HBR3 x4) and consumes
> > > > > 17280 Mb/s (HBR2 x4) after the DPRX capabilities read. The second tunnel
> > > > > is created while the first one still waits so there is only 10080 Mb/s
> > > > > available and it is reduced to HBR x4. If the monitor ends up using
> > > > > that tunnel it cannot be driven in its native 6016x3384 resolution.
> > > > > Once the read has completed there is 18720 Mb/s available and the second
> > > > > tunnel gets HBR2 x4.
> > > > 
> > > > This is exactly why bandwidth allocation mode was added - the GPU driver
> > > > can then, once it has figured what supports what, dynamically tune these.
> > > 
> > > Right.  The patch distinguishes between the two.
> > > 
> > > If dynamic BW allocation mode is supported by the HW then it's used and
> > > bringup of tunnels remains parallel.
> > 
> > Hmm, I don't see anywhere in this patch that it differentiates between the
> > modes?
> 
> Oh right; that was the earlier version.  Now it waits until "at least" one
> tunnel comes up "because" the DPRX read activates it.

OK.

> > > If dynamic BW allocation mode is not supported, then serialize the tunnel
> > > bringup.
> > > 
> > > We confirmed this on both sets of hardware (HW w/o vs w/ dyn bw mode), and
> > > we also confirmed this is how Windows works too.
> > 
> > I thought they only support bandwidth allocation mode, maybe it was
> > changed?
> 
> The internal team double checked with ETL traces and that's how they
> realized that this was so different in Windows and Linux.

As the issue happens with bandwidth allocation mode support as well (I
missed this part from the commit message), doing it like this makes sense.
