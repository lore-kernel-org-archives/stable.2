Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245506;
	b=FcHs3RMbm0Qsdc80tYmrWSpcyp2ErGSlnDctp5bPlzf8OSaDeWz6ZSZo5kHbQmJYXoH4
	 /2ZnSC3m2bvTrEJL2hXmrN4KzMH0hF8gVUY4cUJeWoQhxYlNtPYRC1iewK7zsYRiVm75C
	 4rhIHeeheZG/gssfhM9wwH6ILY+YNRCbGzeVJuKZtBITchadv+0Ckgz3pjJcY/btnOr/3
	 lZCpvAlyDM808YvDcfWbknasYSlEqpEP/q/3nLUICZ680ICc2OJNm0SxIiImMjfbHIsjT
	 jmUW17zp6vIPTCfg+zuW9cKgjBbXQvARwXMQH3aRf3pKwg/VS9nXh2nKNMZmNuU2MOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245506;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=mISS0ZX979XsXGhPDADy3sKuHzlkw3yKxfaWxtxjqpM=;
	b=TUFzZX44t6V3VvV+5q2HJDYFLydtVFjHAgS8ZlDRmDP+4m9IR3Ii3iGx9MP6F22Y32q0
	 2gtN9s4k2AwvtLWafXPm8iQhVAulCgLaIXX96nPayOFDd+P8eYmvNKNaNPepm7A4xVGpT
	 hxwglzg7H3weTxdMpnpQh+3Z8ax8ap7pHeoJqPGnjap3neGqiGoJL3LoDD7W+DWYDrpjU
	 9P6U49PwkPsREEk8+OMrTlQ8mlgCXnlWi9CIZ59rXe8vhKyFos44owtN9mhjTc2kHpPlK
	 Ds0JEFxN/MPmq8fmEQ8OrJdDM/aL0ZzNEb/rlKxJXwdoj+V3g14UPSFqB2bB64TlZ5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="cN/n09fJ";
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F1F8606A31D;
	Mon, 14 Dec 2026 10:51:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F1F8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cN/n09fJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797245507; x=1828781507;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=mISS0ZX979XsXGhPDADy3sKuHzlkw3yKxfaWxtxjqpM=;
  b=cN/n09fJ8NzhodwR+lFNZA+P959qaG5GJvBPVSJEKo3Lt3pxCMXTS/1h
   m24Dx2VBIFe2qebTyv0DApllwjSv9W5Q8KNtHvOe7c01Xn/PJz4VnGX/j
   QpCkJWLv8eUpQSUT7NcO4/i25Tmw1HmlQawXfJjOgeM721EU8Q+AuTiss
   K/mRnYXihlDdjCQLoQexQ9/QNj9nZgzDpyK0LLWs1BKQavPfQq8UrKO8x
   ctYWmGJC8LyidTlILvB2/guX44mURdYEFb7Dh7LhjEplc3I4JUmm+OEtH
   eHV9ImKfUBTmn2GYxclPwwCO+65X6EfHMyehHM8gZ5vjJii+ssN4zIXmM
   Q==;
X-CSE-ConnectionGUID: f6LUDp8OS6+8Cd+xnYLPrg==
X-CSE-MsgGUID: LtgRH4l/SN6PYBOR95kP4g==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6279836"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6279836"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 02:51:46 -0800
X-CSE-ConnectionGUID: 7hXZb7nlSb2rOrjQaxLsQA==
X-CSE-MsgGUID: FqJpBnTBQVupEDtB1VsMDw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16359866"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa008.jf.intel.com with ESMTP; 14 Dec 2026 02:51:44 -0800
Received: by black.igk.intel.com (Postfix, from userid 1008)
	id 91ECC9B; Mon, 14 Dec 2026 11:51:42 +0100 (CET)
Date: Mon, 14 Dec 2026 11:51:42 +0100
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: Kyle Tso <kyletso@google.com>
Cc: Max Andreev <drunkbatya.js@gmail.com>,
	Badhri Jagan Sridharan <badhri@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	stable@vger.kernel.org, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org, RD Babiera <rdbabiera@google.com>
Subject: Re: [PATCH v2] usb: typec: tcpm: fix missed frs_sourcing_vbus() call
 during FRS
Message-ID: <ax_KPiE4od1pkQaM@black.igk.intel.com>
References: <2026112206-lapped-unvalued-8696@gregkh>
 <20261122115639.2912666-1-drunkbatya.js@gmail.com>
 <awaqAnBF94n5t3sC@black.igk.intel.com>
 <CAGZ6i=1_uR-_vFWDJx0iPe_QdWSHbACx0Ec4F5KVkbrncaf=fA@mail.gmail.com>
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
In-Reply-To: <CAGZ6i=1_uR-_vFWDJx0iPe_QdWSHbACx0Ec4F5KVkbrncaf=fA@mail.gmail.com>

On Tue, Dec 08, 2026 at 10:33:20PM +0800, Kyle Tso wrote:
> On Sun, Nov 22, 2026 at 11:56:38AM +0000, Max Andreev wrote:
> > Since commit 0908c5aca31e ("usb: typec: tcpm: AMS and Collision
> > Avoidance") the TCPC reports sourcing vbus while the port is still in
> > AMS_START with FR_SWAP_SEND as the upcoming state. Because of
> > _tcpm_pd_vbus_on() ignores this state, frs_sourcing_vbus() is never called
> > during FRS.
> 
> Nit: "Because of _tcpm_pd_vbus_on() ignores" -> "Because _tcpm_pd_vbus_on()
> ignores".
> 
> Otherwise looks good to me.
> 
> Reviewed-by: Kyle Tso <kyletso@google.com>

Thanks Kyle. With that fixed:

Reviewed-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>

Thanks,

-- 
heikki
