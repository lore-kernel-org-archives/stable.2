Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261708;
	b=aNbpteyQa7x/CwHcBZiAKmzpd7n82ZuO0hN33+jc7PWiMJ7HalD57Eb5K9WfdziEqkN7
	 VqqBBju3GqVEM7cyjaucfvRN+pz97Rj+BuRS3oQX7TCVMDu7TnfmfhlLU552rGRcKEvYa
	 hcRoPN8dGOZzGIi4AzLwWa4F+bBfwwyoB5FKp4+x3QJ+tdguvtxPhyFyZ1HtLZaK5sQni
	 eihsF1fx5OMaJU0p5S44jpOcNeBtNIKllIEt9morzVGuB/51HfygW4AD+ETVYFcjgbt0Y
	 K3X6sNDNqB7Mjq515tby7Ni4XI8n4//ZkPJgA41yvhQWz7uumO5AWWPSjIARrfZihEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261708;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Z3uKGr5lTHVo9yueDa/MAsp/zNpzcnEiqgOzcgG40Ao=;
	b=ECDlKSIUJOq5kCQ7JDfAeQsgpnsqYDeCU613JuCvOdFAmtBX5zHut0FsVZgpSiz/SWol
	 yNdQz9vhcuuwwV7VUZmZJSdI797WK4AxnOV26NshvPTkjtPVbvGuMs81nVr66KRL8v1Cr
	 8hHtCTO5O3oWVwTIElzQ6YurtEJw8cwrzbNxMNC/7H49EtIKn5/nGMyRtLpot9Xvs2H9E
	 HM1o/b9/BiN8ZtHzfcZ2v858PBwEIOJkqV7PhvXqyqWu7MHpXbE8HFfQSvACPQySK6FAq
	 faWwa89nt2qmbJeUZxo6s9RNIEiTFqqGCn5bTt/yFUftFN3fkU0ArYphTHIJP1Yl5ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OrEaNxzI;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCD2D606A32C;
	Mon, 14 Dec 2026 15:21:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCD2D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OrEaNxzI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797261708; x=1828797708;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Z3uKGr5lTHVo9yueDa/MAsp/zNpzcnEiqgOzcgG40Ao=;
  b=OrEaNxzIc2FPg7qKpJEtzQRe7LAJIqeGzm5+wVNDAccMlSPg1TVqVgjd
   1JSBDQeZu1ocS8CXXDrZQwVJ1O73AEgJcdo8rzyMvwJ4crfRZpFfFzegi
   daDynNLAwzposEuXn/Q2BOzDpmA4sAo0yX5Ex9Yrb9xip/IcN5JTLTtSC
   tgK3toXDb7hXzMbT/mBv80PaeoAtC4ME0fBfIagJPojfrQ/S1j6pWLycc
   GpCGk9G2phYAyhHtP6ywxuM3ksfOgUcjU0hyrJ1++6hpPXjMyQBnIPNL2
   Kf7UekQLLmHYqnpzg2gB/3UdAqrAnO4FmX7BMXCN9DT3ENnQTA+D+F8ma
   w==;
X-CSE-ConnectionGUID: cxA10NpORTCNUhv7Usz/2Q==
X-CSE-MsgGUID: MBMXrK/YQeu+zeG7eCdoJg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6408024"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6408024"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 07:21:48 -0800
X-CSE-ConnectionGUID: u2nnmWteQvKf6jVwCida7Q==
X-CSE-MsgGUID: Hz14NtkhSI6A9gE7dUjeuw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16697559"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa007.jf.intel.com with ESMTP; 14 Dec 2026 07:21:45 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id 94ECF9B; Mon, 14 Dec 2026 16:21:44 +0100 (CET)
Date: Mon, 14 Dec 2026 16:21:44 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: Basavaraj Natikar <Basavaraj.Natikar@amd.com>
Cc: andreas.noever@gmail.com, westeri@kernel.org, YehezkelShB@gmail.com,
	Sanath.S@amd.com, mario.limonciello@amd.com,
	linux-usb@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 3/4] thunderbolt: Do not handle DPRX completion while
 the domain is frozen
Message-ID: <20261214152144.GT210128@black.igk.intel.com>
References: <20261214104633.2490836-1-Basavaraj.Natikar@amd.com>
 <20261214104633.2490836-4-Basavaraj.Natikar@amd.com>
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
In-Reply-To: <20261214104633.2490836-4-Basavaraj.Natikar@amd.com>

On Mon, Dec 14, 2026 at 04:16:32PM +0530, Basavaraj Natikar wrote:
> tb_freeze_noirq() clears hotplug_active and the control channel is
> stopped right after it but the DPRX work of a DisplayPort tunnel is not
> canceled. If the router of the DP IN adapter is USB4 or Titan Ridge the
> work keeps polling because reading the adapter fails. For the rest it
> marks the tunnel active and calls tb_dp_tunnel_active() right away, so
> the callback can run while the domain is frozen and every access to the
> adapters fails.

What you mean every access to the adapters fail? During the hibernation
snapshot we briefly stop CM activity but when it is finished continue. The
hardware is accessible all that time.
