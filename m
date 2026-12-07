Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648519;
	b=NTM+JDCqUw2Il3RtofoWR1cnfNabfRsHDPZTrcIhBqIAaolwUctb20Eo+77KfE8OZQrq
	 /XYbRwDrpOtsg6Ift0bjbl3cWeyGH7dWBozQEY/dnmBQITDjpGI0QsklibliN13B16WwD
	 op8Dbo/XBexAdUzoSHy/0nMOUltyfMwD9Vwt/OKp6Dpw5QfptMv4HvmdHOd8Ah3yos6bb
	 uHkac+LroK4wYJN5voj4oprlcUjtXRIJ1wi4pPFmBtWKnA6Sf9pxoTuvPxL3thPsXcpKQ
	 YzqyeL5ec9u9amjkgXILokIgt7QEvZAhyN5lLcPcuIgpU7ndP5ZPRkx9eUDrUL9uLCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648519;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:
	 Organization:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=YvmzW1AKbIitbY4s8oJGdS6oIqQ4h81zPlAQH1XghDo=;
	b=WxEiA3gNiJrDg5nPIVmgZsYQfpoaKAnIuV9qbzXO8VuicjDLNLPL8o9fSjsYe4cjTCA8
	 2xm/a/49zO9GQ71JdYqXefFdQEpwwln/gAKlY6dJcv+EtcQKPxFZckdX9XEwBdMWJx3wn
	 ND8WIuRI7bY7S433Ckl3OQ5/jnW+9DzTCW0J4zKINtw+Q68S73DHOgPQ454tD51qOpN4A
	 pCgP+k5p8bdVCf4YWgGLRot38EcwkyjZNGaEbt/kL3q/5sVTqTQPjeq3MAqqaRpdfocLC
	 n3fjWpkuYuxBERT3Iuw4GWnuQgf/l4mqeYyz7/+qECBSNoJuaScsa+eTdK9ldglxB+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EdGEniab;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF798606A31D;
	Mon,  7 Dec 2026 13:01:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF798606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EdGEniab
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796648519; x=1828184519;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=YvmzW1AKbIitbY4s8oJGdS6oIqQ4h81zPlAQH1XghDo=;
  b=EdGEniab+oNsL1gHiYENm5HLig9Uy4OxQabL28jXy4ithg5IY23hnIG6
   fS23K35CArJhek/MYtPXY7yXyn4TFv6r/qmAgD+vRLR3Wdp21X+yEos1u
   BYMgGdRtuA8kjHpbwTSeBPTBXoyBiRP9xtcwRywSP8JYQ13/88ZALIdEQ
   RCJd0X9BpcYCytmoCd5OnaD6uCF4ZBjoLKmDCna35ttpmIiWB1WmKhXeT
   g3RfV3Ma4LWuGKe1mL25wPiFnTw3u6z+vbDzOvlknpnHFrvN5yd7CF2FG
   pFBevp1IgfCLZWRqgmSoH0xwypQ6Kz+EESgpW8Xw4eJnV37DCqm+F6DK+
   A==;
X-CSE-ConnectionGUID: 0kRdslgqSX+GH2y6358MzA==
X-CSE-MsgGUID: ZpYCDtO5Rj+08aztsNDtDw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5447331"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5447331"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 05:01:42 -0800
X-CSE-ConnectionGUID: +Lr51EXFRoeWZlfq2k9SXQ==
X-CSE-MsgGUID: fSmEmQmDRSKgbAOFGvAqcw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14714373"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO kekkonen.fi.intel.com) ([10.245.245.228])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 05:01:40 -0800
Received: from kekkonen.localdomain (localhost [IPv6:::1])
	by kekkonen.fi.intel.com (Postfix) with SMTP id 3D94511F8C5;
	Mon, 07 Dec 2026 15:01:38 +0200 (EET)
Date: Mon, 7 Dec 2026 15:01:38 +0200
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6 krs, Bertel Jungin Aukio 5, 02600 Espoo
From: Sakari Ailus <sakari.ailus@linux.intel.com>
To: yusuhao <ryusoohow@gmail.com>
Cc: Bingbu Cao <bingbu.cao@amd.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Tomasz Figa <tfiga@chromium.org>,
	Qingwu Zhang <qingwu.zhang@intel.com>, linux-media@vger.kernel.org,
	stable@vger.kernel.org, yusuhao <2025461029@korea.edu>
Subject: Re: [PATCH] media: ov2740: release OTP buffer after NVMEM removal
Message-ID: <axauMmPpvliIKysF@kekkonen.localdomain>
References: <179646974929.118577.2587417512317364517@gmail.com>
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
In-Reply-To: <179646974929.118577.2587417512317364517@gmail.com>

Hi,

On Sat, Dec 05, 2026 at 11:22:29AM +0000, yusuhao wrote:
> From: yusuhao <2025461029@korea.edu>
> 
> The OTP buffer is allocated on the first NVMEM read and retained as a
> cache.  It is allocated with kzalloc(), while the containing nvm_data
> structure is managed by devres, so the buffer is not released when the
> sensor is removed.
> 
> Register a devres action before registering the NVMEM device.  Devres
> releases actions in reverse order, so the NVMEM device is unregistered
> before the cached buffer is freed.
> 
> An AI assistant found this leak and drafted the fix.

You'll also need to review the output before posting a patch.

> 
> Fixes: 798f1a6b0efc ("media: ov2740: only do OTP data read on demand from user")
> Cc: stable@vger.kernel.org
> Signed-off-by: yusuhao <2025461029@korea.edu>

Is that how your name is spelled?

-- 
Regards,

Sakari Ailus
