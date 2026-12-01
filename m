Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136682;
	b=UwIRhzo41yF5Nd1fXHRE/GSAtkjIccVw8c5xwKNYw0RwNyqNywb+6OP5opqa2SUR6Qvu
	 FuOYDIeL9i43/ExOIfvjzVOjBL7yBoZumCUPBzpGtQcHlJwQAxiVPxHmTwQrliNa7opo8
	 IgrUCNUwv4SN5OShQHzdEjVtRPiPPYxUoph3xcYCnvgkLtAcjkdiYiQzJh+T4G5uugVpl
	 381kdJvDFeJa/tdH9HVNNUbwyNw+fr/MwR8RGT0ejrBQOcp2n+1hrWXzKMCZBSr3XyH0x
	 Y54jxjoCH8wJxY+LViZnPb4Qx5bqC+vtIWa9/dvrd6HEZ7gA8hmgCrELj3vGXfWHqkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136682;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=cYZ1DMaySO9i+IO7kViHBjMVTfBoiDwLO5D+29NYOHc=;
	b=3glIeGWfthU8PYrSWMngpuMC8Ec6AZSgI4wJgiwLMQgRQuc/IwDs/Leq6QV2tUfKK/qy
	 /0tjbXHXw2wWsERnWcMYud/HklYRuEuPHGM7eAUr0yaM43r6paQ2yRf0q0HWAFgNu9IUp
	 5sEP+pLid5rtMyvx4f3RWcAXJ8l5xqgEwgifw60TujZuwIU9AJMXM1D16pRLuKzl0N5fI
	 MXWinSEAoXM2e5663WWoK8/fdKZN3n3cxXMvg1PCr/rM3TA8I+mUQzUBk60S2TfIEi64s
	 I7LOnYPYoI9SVCIh7bP4Y/yFiZ0GQT/E7vo6/PIo3/cgcqOQ+x5+x4oIMd/cKGj1foA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ocbd4Ab7;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48A2C606A322;
	Tue,  1 Dec 2026 14:51:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48A2C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ocbd4Ab7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796136682; x=1827672682;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=cYZ1DMaySO9i+IO7kViHBjMVTfBoiDwLO5D+29NYOHc=;
  b=Ocbd4Ab7qMtqsZGzRY5KPRp8+r/UQ0pD/w/ILDat752i6paculy3CRRF
   Ggj7VeZZOgqAh98F9J8AAp01tsEWzeuLsx7quo8XdsVy++jIeuCoTVPiA
   9FaPE55ZsE7BgOBGx5MwnuFtlN7iEUMvM5T58QYnc7L7o72FMQORUMp6y
   AvIPyPiQGL+0ULTOmMp6KyU09TmlAQ58p16eTc2npMmCbj1oholLLeL3q
   lN5ky6HMD0pxLAMlmNFV846EDKOZqiIbZmjaC4+hPeJ7Wc0seKkVv4q3Y
   lzyBsGB+cWko9BuWrhnK1D4cmzwG5PfrVmKMNBRJ0m0wnzpKjCPlfStzY
   Q==;
X-CSE-ConnectionGUID: auiX+uuqT/uXFSi0SPLZLA==
X-CSE-MsgGUID: 2zG+OfIiS/SljTNK68Dycg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4932033"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4932033"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 06:51:22 -0800
X-CSE-ConnectionGUID: LK4eJ4NxSSiq6+qDZ95Ntg==
X-CSE-MsgGUID: HReYrZpyRvuIkrZi3trhAw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13652042"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.21])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 06:51:17 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, 
 Hans de Goede <hansg@kernel.org>, Gergo Koteles <soyer@irl.hu>, 
 Ike Panhc <ikepanhc@gmail.com>, Andrew Kallmeyer <kallmeyeras@gmail.com>, 
 Rong Zhang <i@rong.moe>
Cc: Eduard Aliman <edialiman20@gmail.com>, 
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Mahir Faisal <mahirfaisalantiq33@gmail.com>, stable@vger.kernel.org
In-Reply-To: <20261126-ymc-82yl-v3-0-e30842671ec3@rong.moe>
References: <20261126-ymc-82yl-v3-0-e30842671ec3@rong.moe>
Subject: Re: [PATCH v3 0/8] platform/x86: ideapad-laptop: Trigger the EC on
 YMC events following Windows behavior
Message-Id: <179613667111.15932.13185881523363199742.b4-ty@b4>
Date: Tue, 01 Dec 2026 16:51:11 +0200
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Thu, 26 Nov 2026 02:08:18 +0800, Rong Zhang wrote:

> Currently, the ideapad-laptop driver triggers the EC with YMC command
> 0x01, which is necessary for existing devices in the DMI quirk table to
> clear the pending event to allow further events to be emitted.
> 
> Newer models do not require command 0x01 anymore (writing it is a
> no-op), but some of them require other commands to properly synchronize
> and set the hardware state.
> 
> [...]

Thank you for your contribution, it has been applied to my local
review-ilpo-next branch. Note it will show up in the public
platform-drivers-x86/review-ilpo-next branch only once I've pushed my
local branch there, which might take a while.

FYI [if applicable to your patch], as per Linus' policy change, also
fixes are mostly routed through for-next unless the fix is for a
commit introduced in the most recent cycle or is clearly a regression
fix.

The list of commits applied:
[1/8] platform/x86: lenovo-ymc: Use enumeration to represent device posture
      commit: c1075fdb1fa1d78f7658f753cdcc168acfdd15b7
[2/8] platform/x86: lenovo-ymc: Serialize WMI event handling
      commit: 8a09da0490129ca685e2e6098d2c3372bae3bb8d
[3/8] platform/x86: lenovo-wmi-events: Modernize WMI event handling
      commit: 65ad5ca4fe497cab6768f2ae3f3b10b6820b1921
[4/8] platform/x86: lenovo-ymc: Modernize WMI driver and factor out events
      commit: 421a6666611a4ec778585ec16bc2b00a0ea08acc
[5/8] platform/x86: lenovo-ymc: Refresh posture on resume
      commit: c4ae0f20a3f050d5599a5de5ec11ff4caab1b689
[6/8] platform/x86: ideapad-laptop: Trigger the EC on YMC events following Windows behavior
      commit: 538a23992110791865e060ba4dcfc515fc612797
[7/8] platform/x86: ideapad-laptop: Enable ymc_ec_trigger for Lenovo Yoga 7 14IRL8
      commit: c221c3b17288b96bed8bf04ddff753acf7d4094a
[8/8] platform/x86: ideapad-laptop: Enable ymc_ec_trigger for Lenovo Yoga 7 14ARP8
      commit: 802a116f3ff7ae26b4ce79758e15b9ee7322ddc5

--
 i.

