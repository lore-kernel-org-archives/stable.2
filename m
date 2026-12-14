Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261950;
	b=Ygd1JBWkuvhgaF1D74lCfPY7EMTdZ6e0yQqaU/8t0aJxIxl+C53quek5W1NUlvUWIa94
	 BOngGJTr2rsltdCTbnQrALwjW6cUNDvmSMmCsHSNFpJ9+r+4m1gXG80PrfcIA7hJHT4Re
	 ZWHMy0jsCfYmMnapJWEo4DfHcQbAWGmAS9yh9eofqwQTcMK/A4Y/ijD6KCW3Gmy8KEI8E
	 KKaRoCLsBs8o5I5fBMKONmFZvMmEDIOeI3okcTm/tdnmhBO5+qLz924v9uowvcO+EMGwV
	 9cFYcdd/3SkypwN39kCW7CDnT028nGKAGD+gTNIZ3A+48NfYetGNNQfucQvy10a+Z3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261950;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=ok2X8iGpjK5zYNeTTe5beX+Uir3PjrAOl4TXTAGFrN0=;
	b=xPMTQNivuUl4Q8LfWZA2yOFbush5ufzTX8Rmba78wvTOvBKhMuKczxaglhmn9D/EZhre
	 W3lQT2uGPAI2cZGirWrimTWJFXf6RASF8SQ2W3czgbePT1gSjBNTDujP4WrlCK7iA2YVo
	 TJrb5ogMg6tytxhi/nFtYXKUrc3SM2cD4MEiqkJX3C8bUjSinVKSYb2KwynGypXKzXXIT
	 0pCZZPvb8dQHdF7FBm80Hqdb5wn3LyGCRzpNGggfQIURxFaw6jxfvrLdUuyMQFyHze6GZ
	 FTBfOXJaNKiRMEnG31xUqLSaGOKLkzcFRHIb8IjxxIxPeYk0+1VzHsnJKz6zha8inbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WhnQh9Hb;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15F51606A32E;
	Mon, 14 Dec 2026 15:25:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15F51606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WhnQh9Hb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797261951; x=1828797951;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=ok2X8iGpjK5zYNeTTe5beX+Uir3PjrAOl4TXTAGFrN0=;
  b=WhnQh9Hb+/cKgCutKOjyb1FV6IVYCF68UEUNlECVwTQa9pfTlmy3CT+2
   rQdoXwEMsuJoR3iSmc1KhkfOOy3ZiETsN7VeETOBTI6V19rPBUcgUJiI9
   0cqLiqbXNox64KM2hUhV/wxcHPAMM72SAkhrAaSjSaugbqxWsRfDCoJ9r
   TTGueOJ+UGNKK2XlvtjWwtPLsuLinNuT4IfgSGP67o0ag/YkOrFAfzj+A
   NcDalEkslZ15OA4iUys4Nk8I/FlQ4tUruGQP+uiWnPLqYCzff9iyQqiop
   FeBBIfcp0SfNHrHMaUNohTkB+/dZwTxU/u58xmKi9EY7DrLTZreH9Cs7y
   g==;
X-CSE-ConnectionGUID: 9S2KdZxuQm6TWLTG0CG/RQ==
X-CSE-MsgGUID: RtiX2lOlR46lARcotHl2lw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6322759"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6322759"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 07:25:50 -0800
X-CSE-ConnectionGUID: /610ZiyDRy6rzdpfxxYBTA==
X-CSE-MsgGUID: +s6p3u3oStW10btBUFoXDw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="18399897"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa011.fm.intel.com with ESMTP; 14 Dec 2026 07:25:48 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id 9E0819B; Mon, 14 Dec 2026 16:25:46 +0100 (CET)
Date: Mon, 14 Dec 2026 16:25:46 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: Basavaraj Natikar <Basavaraj.Natikar@amd.com>
Cc: andreas.noever@gmail.com, westeri@kernel.org, YehezkelShB@gmail.com,
	Sanath.S@amd.com, mario.limonciello@amd.com,
	linux-usb@vger.kernel.org, stable@vger.kernel.org,
	Mario Limonciello <superm1@kernel.org>
Subject: Re: [PATCH v2 4/4] thunderbolt: Defer DP tunnel creation while DPRX
 is pending
Message-ID: <20261214152546.GU210128@black.igk.intel.com>
References: <20261214104633.2490836-1-Basavaraj.Natikar@amd.com>
 <20261214104633.2490836-5-Basavaraj.Natikar@amd.com>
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
In-Reply-To: <20261214104633.2490836-5-Basavaraj.Natikar@amd.com>

Hi,

On Mon, Dec 14, 2026 at 04:16:33PM +0530, Basavaraj Natikar wrote:
> Since commit d6d458d42e1e ("thunderbolt: Handle DisplayPort tunnel
> activation asynchronously") we do not wait for the DPRX capabilities
> read to complete anymore before the next DisplayPort tunnel is created.
> However, until the read completes the tunnel consumes as much as it
> reserved initially, see tb_dp_consumed_bandwidth(), so a tunnel created
> in the meantime may fail or end up with a reduced rate even though
> there would be enough bandwidth once the first one has settled.
> 
> For example Apple Pro Display XDR has two DP OUT adapters. On a 36000
> Mb/s link the first tunnel reserves 25920 Mb/s (HBR3 x4) and consumes
> 17280 Mb/s (HBR2 x4) after the DPRX capabilities read. The second tunnel
> is created while the first one still waits so there is only 10080 Mb/s
> available and it is reduced to HBR x4. If the monitor ends up using
> that tunnel it cannot be driven in its native 6016x3384 resolution.
> Once the read has completed there is 18720 Mb/s available and the second
> tunnel gets HBR2 x4.

This is exactly why bandwidth allocation mode was added - the GPU driver
can then, once it has figured what supports what, dynamically tune these.
