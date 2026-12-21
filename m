Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859243;
	b=lvhTVf5JcrWqx+CKR2c5vEdi/RnqB6ytAW02YE8tseSyxybnrU0lW8VVVQIyEMFUqIR5
	 6dSwUdPqY8/XufUuUFIpYPfboBAtPR4arxJpwyIngruXOdg/FvFBUxCBvu9lsjmtyxhWa
	 14konkMjB4FsYQW9DPHhor5oDxhRLuQdYlBvJBWwgHzPilTF7W94o4QJ5WUaG0OJakafT
	 aLPW1OqLwr9rLYBXTKFgVZPVnXShROuj5tjJ4lTnyoa9QZzZeSTN9vhDXzQIy46rvIJNs
	 H0KgUHlCDepp4c4sIfAHAcZMCmYXLAqnW7wJFcgrEmD3+iaCbe3HDCe6/8sruAcoinw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859243;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=PSUqcbobwJCFSrtXcQU+di56Vlj7wu8IBz3r4EegJsQ=;
	b=wMoFkLWJF6+vhXaNgprKwc90w0rTkpshPzdviWc8o5/lTk59LOhqWRvRqhsUA6rO6IS6
	 TMciztjMzyjZjfURb57TtWQtBgoEtx/lp3N2jdl8nR9Xmmbigkakfu0cIpnWFBxvyxsTI
	 rb8RLm+qrBnESH7C+oUbLXT/YcW80oLdFfpWSDDaZ2dSX7HOtobvQB5+Twblm4lNQ1Z5v
	 aY1GAngegvia9dddW18GteU1JGpxPrzN4wOiC9y+l4DFBpjzAZzJr3RBg/obEetgEuurw
	 CqD21BdB+Kpbs4EYvO0yaV/s7Asg31ydp03RVZ5SX4286E8HOsrBmEcTr1D1skBTNtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SB1ooKvY;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64CE5606A338;
	Mon, 21 Dec 2026 13:20:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64CE5606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SB1ooKvY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797859243; x=1829395243;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=PSUqcbobwJCFSrtXcQU+di56Vlj7wu8IBz3r4EegJsQ=;
  b=SB1ooKvYDIvK3LSIj4iVwIIk3fMZTtFKDfLuWj/OjOgZtoxB+nFlqVij
   KnWvJoiirKHhaX58r4lW9zm1QT5D4WGNjdmnJMeIoCoyEp/YdRn1ua+Gb
   dVA2zV87WYcdSNH2knQs+ULq7M/VBENnx4NzAqM4UfRUrUz6V5oGK416C
   Jk7naboGquRq9fm9edQ+iSJ8cz+BqRFiLdiHqA/7UnPponrxENyMYfr9m
   I5q01ypbxHz6KZXDKNjjA7RJv/vOjPwR5HWC9Rhr472WSL5vqnVJfpoua
   q8WX2KNpCMpsoDLwDskAqTDTbh4EcfxbO8G6LeDz9sq5yAK7TXO7ABHCM
   w==;
X-CSE-ConnectionGUID: cO8HpHgoSkCXrzX+9mCf4Q==
X-CSE-MsgGUID: jHA87GpESyG79JUx85c+dQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6989865"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6989865"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 05:20:43 -0800
X-CSE-ConnectionGUID: P1XzjGxAQh+exIC5Dfhl/A==
X-CSE-MsgGUID: X2gx3cVfS4uDI5usifedHg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="19460125"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa010.fm.intel.com with ESMTP; 21 Dec 2026 05:20:42 -0800
Received: by black.igk.intel.com (Postfix, from userid 1008)
	id B940D99; Mon, 21 Dec 2026 14:20:40 +0100 (CET)
Date: Mon, 21 Dec 2026 14:20:40 +0100
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: Zhang Hewei <memoriaru@foxmail.com>
Cc: linux-usb@vger.kernel.org, badhri@google.com,
	gregkh@linuxfoundation.org, stable@vger.kernel.org
Subject: Re: [RESEND PATCH usb v5 0/2] tcpm: make responder Soft Reset
 channel-aware and fix SOP' MessageID handling
Message-ID: <ayknqOTGAFprpWCL@black.igk.intel.com>
References: <tencent_DB8BADA6E57E06450A05209CE92D25EE7507@qq.com>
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
In-Reply-To: <tencent_DB8BADA6E57E06450A05209CE92D25EE7507@qq.com>

On Wed, Dec 16, 2026 at 11:37:21PM +0800, Zhang Hewei wrote:
> Hi Heikki,
> 
> This is a resend of the v5 series. The Dec 6 submission was broken by
> my mail provider (foxmail): every mail went out twice, and the relay
> rewrote the Message-ID headers, so the two patches ended up with
> In-Reply-To references to Message-IDs that never existed and the
> series did not show up as a thread. Resending it in a new thread as
> you suggested. The patches themselves are unchanged.
> 
> The series is the complete solution you asked for on Nov 30:
> 
> > It sounds like this patch needs more work. Please take your time,
> > and prepare a complete solution.
> 
> It comes as two patches.
> 
> While preparing it I found that the responder side of Soft Reset is
> mis-handled beyond the duplicate check my v4 targeted: a Soft Reset
> received on SOP' resets the SOP MessageID counters, sends
> PD_CTRL_ACCEPT on TCPC_TX_SOP, and tears down the explicit contract
> with the port partner -- none of which targets the cable plug.
> 
> Patch 1/2 fixes that by tracking the receive channel (mirroring the
> existing tx_sop_type field) and handling the two channels separately
> in the SOFT_RESET state, so the responder now mirrors the per-channel
> handling that SOFT_RESET_SEND already has.
> 
> Patch 2/2 is the v4 duplicate-check exemption, unchanged in content,
> rebased on top of 1/2.
> 
> Both are needed for a cable-initiated Soft Reset over SOP' to work end
> to end. Each patch lists its changes below the scissors line. Both are
> build-tested with CONFIG_TYPEC_TCPM=y.

Thanks for the patches. There were still some sashiko-bot findings.

Thanks,

-- 
heikki
