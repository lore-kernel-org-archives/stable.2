Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797315789;
	b=ahw6YRduuglPMPvTrKglzmk1RVBDfa10fHNC0xrqL8PZhqVRhQSOoPwxS6IFhrY8rkDg
	 FExCfIAUsPKShlS1tvz6Ix4gOdzlPLImLdIBItGuOqtXI5A+ojgf5yWyFKZuq/NGmySbG
	 ndXMLo0zRwZbMmMxu6MpnfwrCApIsiUaMniZqVMbHdFVH2eoPi5DW3jCIFEX7rUd/OoS3
	 7xj6A+NuJjcrcJIzlDj0O8VkZCZyQ+0BjkVZIeDv2MTBbC2t9HY+d1l/IoCvqWzU3DynQ
	 fJYB+9zbDGtOEWPQDN1SdtI+FASb4ijSTPC5xvv6DsjcyqIVGMYMo5Bp4ZzJqFBD/dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315789;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=33n7vQ39VgE1HnAbFJ1EH0hRBJSO5ljpMyRuWw01AHU=;
	b=HROhRuXcVfN8ijuFvqpPxhTgAWHtGa5nP6fVB6HsvqjO1VCDh7ZqChmG0mBSC+SIzXzi
	 0VD+9TMcTLEsblyD2rOzUWevynea8/YtgYMQpCC3m5RHcy0QE5H3MwaKvIPtfENO3tJWz
	 4Xtf+8Gj9UA2O8iogDZ+iMizFs2QjULuTRzNT+xMZPDq1Fr+rfG7FpU5nW2mHKKkr6Zc8
	 h8hWPCYwlyhW0C45FHAOm4yyjixBfsjl+9tgdnpwnaBpvCQgMQPdLH6+Lsd6hbd0AP0BR
	 CcMq1/YauU8qjDGARFGiO3bsLIQTRw3C6NylY6eOVHhvUSM62AvGXJgG0jkD6wICYlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J5A4ZCPa;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 611C6606A31D;
	Tue, 15 Dec 2026 06:23:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 611C6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J5A4ZCPa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797315787; x=1828851787;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=33n7vQ39VgE1HnAbFJ1EH0hRBJSO5ljpMyRuWw01AHU=;
  b=J5A4ZCPauIoTcS2rw6nzg2pG1bPfJlU7zIHkUz1fLgB4B68fIVCzwOZ6
   uLIE7CHvCMSQ383skhlJk3lmopVg8ZPvmVgAObPaK0NWgqBJ+wGkapCXh
   IwVaSDlNiBQJOD3mbV+STDbLNVvnvom5zo3x6Nuj/Mtl/k+IRymXjsDmx
   L7pJO5mDqGJ/oN+/VLyA4Z1vXGhgKlF5xuR3fTTTsS1YL2z7zu9Z/Ktgc
   2aWQSJv30qdQIuA3+M9L6JPYD0Sg4dTqtEhxJnT5mFTsVOEHUVZkiT4H/
   w2sw7Mmy91t6hPbVw+E7hMTfyRaRGzArCY+i+BUv2AUai2KezcXhPJLOs
   w==;
X-CSE-ConnectionGUID: ubm56VqkR4OGocTA0lRC+w==
X-CSE-MsgGUID: yI0oFAM6SU+AGWZ/FIVwfA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6344528"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="6344528"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 22:23:07 -0800
X-CSE-ConnectionGUID: V4dB4AF/QwCZPGytjHcriQ==
X-CSE-MsgGUID: 5amc7hawTXqv9yZaRzkUiA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="17339399"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa006.fm.intel.com with ESMTP; 14 Dec 2026 22:23:05 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id BBD5399; Tue, 15 Dec 2026 07:23:03 +0100 (CET)
Date: Tue, 15 Dec 2026 07:23:03 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: Basavaraj Natikar <bnatikar@amd.com>
Cc: Basavaraj Natikar <Basavaraj.Natikar@amd.com>, andreas.noever@gmail.com,
	westeri@kernel.org, YehezkelShB@gmail.com, Sanath.S@amd.com,
	mario.limonciello@amd.com, linux-usb@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 3/4] thunderbolt: Do not handle DPRX completion while
 the domain is frozen
Message-ID: <20261215062303.GX210128@black.igk.intel.com>
References: <20261214104633.2490836-1-Basavaraj.Natikar@amd.com>
 <20261214104633.2490836-4-Basavaraj.Natikar@amd.com>
 <20261214152144.GT210128@black.igk.intel.com>
 <03b96eef-b232-4dc2-a5a0-adb8a4fcba63@amd.com>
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
In-Reply-To: <03b96eef-b232-4dc2-a5a0-adb8a4fcba63@amd.com>

On Mon, Dec 14, 2026 at 10:14:06PM +0530, Basavaraj Natikar wrote:
> 
> 
> On 12/14/2026 8:51 PM, Mika Westerberg wrote:
> > On Mon, Dec 14, 2026 at 04:16:32PM +0530, Basavaraj Natikar wrote:
> >> tb_freeze_noirq() clears hotplug_active and the control channel is
> >> stopped right after it but the DPRX work of a DisplayPort tunnel is not
> >> canceled. If the router of the DP IN adapter is USB4 or Titan Ridge the
> >> work keeps polling because reading the adapter fails. For the rest it
> >> marks the tunnel active and calls tb_dp_tunnel_active() right away, so
> >> the callback can run while the domain is frozen and every access to the
> >> adapters fails.
> > 
> > What you mean every access to the adapters fail? During the hibernation
> > snapshot we briefly stop CM activity but when it is finished continue. The
> > hardware is accessible all that time.
> 
> Sorry, that was badly worded. The hardware is accessible, the driver
> just cannot use it. tb_domain_freeze_noirq() stops the control channel,
> so until tb_domain_thaw_noirq() starts it again tb_port_read() and
> tb_port_write() return -ESHUTDOWN.
>  
> Your commit 2794d3a2040e ("thunderbolt: Reset topology after
> suspend-to-disk") covers this for the routers we poll, the DPRX work
> keeps polling until the control channel is running again. If the router
> of the DP IN adapter is not polled (Thunderbolt 2, Thunderbolt 3 before
> Titan Ridge) the work marks the tunnel active and calls
> tb_dp_tunnel_active() right away. If that happens in this window,
> reading the consumed bandwidth fails and we tear down a tunnel that
> works fine.
>  
> We have not seen this happen by itself, it came from the Sashiko review
> of v1. On hardware we could only trigger it with debug changes that run
> the DPRX work while the domain is frozen.
>  
> What would you prefer for v3? We could let the DPRX work check whether
> the control channel is running and queue itself again if it is not, for
> all routers, so that tb_dp_tunnel_active() only runs after thaw. 

I prefer we do the same as for USB4 without actually reading the DRPX done
bit. Something like tb_dp_dprx_poll() is called for all DP tunnels and it
then checks if it's USB/TR or not and for not it calls tb_dp_read_cap()
instead. That will return same -ESHUTDOWN when control channel is down so
we effetively "hold" them as well. For TB1 the tunnel is already
established, no need to poll anything.
