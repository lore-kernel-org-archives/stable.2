Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020975;
	b=XBFifotpke85iumGE1BxhcGAyBwg6/1h0/uLhqC2P/0S5GbRJX0aKmFBeJ5ppaACSCfy
	 O9mdMfrIhRm0QfjKCi/CCKUTHeGe03IRI4in8j/oJiIIFWjiP8yc6JYKQHd47Kw9n30tW
	 grZm0PUDPg5squRBIOd+RWdYXvBzlSyLRvfaLNaSzczIbLlZNsFCtBTDDc9y73V/YmXcU
	 eBncvnbwjfiI3xeZVMsdt0uA2ESnkZBpPCUJ0qYrfw8z8FwOJhrHgC+vPV8sw84mGkuM7
	 Aq/NXMI1YyTJ1cDUo004uugqky0X5dCLEqQ+OoOaDOz8A7Sh1QIVfMeGvrKzkfPVQ3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020975;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=spIrOdSFFSJ2xiFi/jgWwahho3ogceOIFVCC+XpnZic=;
	b=TX3OaDd5X33PbzmEbVKy8RIhDRFZkIfppLa0IdTpB3edZWPKIo38wcG/54X1epO2wYtm
	 HrZKAjb2sawpZrezZtmarVOwSN3fg2K4+PUyBVMvoS2H865I872iK4pDZRati/aCqAg5z
	 x38+XNe67g2U85rlnbv2u8AxbPmBMULqjuwEX2Vm51+8j5U8CH5kq6BCRSfxggHbNa1kI
	 yjbmHTI8yVtoHDPboruP59k88fcyJUVBldmby7D2XUbTO3YUv0dXJ2JIH/Xp9hsOb1/4b
	 oD4Rq55q6wcSpvyKaJL2PU0rWB/iR9EglWqcPgf9C9Iych6RQNfMiuF6MMqkbvJ5//w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WRU4PxOS;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B56F606A33E;
	Mon, 30 Nov 2026 06:42:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B56F606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WRU4PxOS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796020974; x=1827556974;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=spIrOdSFFSJ2xiFi/jgWwahho3ogceOIFVCC+XpnZic=;
  b=WRU4PxOS9DglkMaw30uCs3IWJEyVgSaMd7S1lqPKKxYW2mUEw70KGmMA
   r+jmU4fvLIjKO8WS25RW7xWkzMozLQwNlauJ1XKg5jwHQQhh2O4fCCVxB
   XDXTjPUFH/s6DTDLgSSzxE0m5cRaumIIcQnbrgnPr8dzestTe53Yt70U8
   cp5oYkI650xYnuXGTWOCldQuxG+8MrFkCb5H93WJEekFSIZX5CM1VKim7
   qahIBMp4nf7IiozW5qr3+se36adza3M/frRL3gwtNhGfIA6WC9c0OIEPS
   3PB8tXhosOorirJrO9Bxxc73FaCyS5nC70LxyA3Tt5Iac4IBhzravWyQG
   g==;
X-CSE-ConnectionGUID: UME455wATtqUaX+FoAPwPw==
X-CSE-MsgGUID: nrlDOz9uQd+iWxpAzL7dUg==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4681868"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4681868"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 22:42:52 -0800
X-CSE-ConnectionGUID: 9MOSQl63SDqPuXkmthkPKw==
X-CSE-MsgGUID: IbN7GM7LR0aOH20z8BJ45g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="12887470"
Received: from mkosciow-mobl1.ger.corp.intel.com (HELO [10.245.244.50]) ([10.245.244.50])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 22:42:51 -0800
Message-ID: <4342d36d-a223-46be-85cf-73e2be5a1064@linux.intel.com>
Date: Mon, 30 Nov 2026 08:43:35 +0200
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH stable 6.18.y backport] ASoC: SOF: Intel: lnl: Enable
 offload for UAOL link
To: Sasha Levin <sashal@kernel.org>, stable@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, kai.vehmanen@linux.intel.com,
 yung-chuan.liao@linux.intel.com, broonie@kernel.org
References: <20261125152602.22513-1-peter.ujfalusi@linux.intel.com>
 <2026-11-26-1-daily-reply-0021@kernel.org>
Content-Language: en-US
From: =?UTF-8?Q?P=C3=A9ter_Ujfalusi?= <peter.ujfalusi@linux.intel.com>
In-Reply-To: <2026-11-26-1-daily-reply-0021@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 27/11/2026 19:01, Sasha Levin wrote:
>> -	return 0;
>> +	return hdac_bus_eml_enable_offload(bus, true,
>> +					   AZX_REG_ML_LEPTR_ID_INTEL_UAOL, enable);
> 
> On 6.18 and 6.12 hdac_bus_eml_enable_offload() returns -ENODEV when no UAOL
> link is found, and this passes it up, so lnl_hda_dsp_probe(), resume and
> runtime_resume fail on a part that doesn't enumerate one. Upstream doesn't hit
> that because 978152b2cab5 ("ASoC: SOF: Intel: hda-mlink/lnl: Convert offload
> enable functions to void") goes in first and skips absent links.
> 
> Is a UAOL link always enumerated on LNL, PTL and WCL with these trees? If not,
> could you send a v2 for both trees that ignores -ENODEV from the UAOL call

I'm not aware of any variant which does not have UAOL link, but you are
right, it is better to be protective.
Note: the UAOL can be disabled on a platform but the UAOL link itself
will still remain and still visible.

, or one that brings 978152b2cab5 along?

Initially I had the two patch backport (it is much cleaner), but after
re-reading the stable rules, the 978152b2cab5 did not pass the checks of
only strict small (max 100 lines) bugfixes.

I'll send both backports with ignoring the return value.

-- 
Péter

