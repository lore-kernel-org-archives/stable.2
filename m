Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796030544;
	b=s5yKL1OPZuYaIJiEk0RmmpPuv0G4M7elklVPyNTuc8YEA14DBZtY1HarxPiMfYzbpw6H
	 RrVQjF30TDQiSZOL0jFRHQqiZQylft7QBJUUY5Z6z9udzQKQQa13VhLRfdSHVvd2BEt3m
	 hNrczCrr7Er+uM5A69wojN/rnhcEqgwhNJKXMaexY4AvoUZHF5gp1ySxZrtI7qtVi7W04
	 if3dxB+gI2eihy+WRMkOJsQL5/q2q46bxt+ekVEIYTKwyTnOtZTrbHUAiXxkpf+zxjCrX
	 izx89sFfpP7P5Fu17OkZPU5slvyauxvbfAVwywrj+eaxMbVWanRD6mW/maDkpx+7fUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796030544;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:
	 Organization:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=H391r3QAfYaUXlg1Q3ZygRDvKiyiILKitTNTzEQrw3A=;
	b=B+umnEaoRiuRVoDaL+QyBRIbk1WL9LIZBzIQrfbq4qqrFbxBxixCs6nw6tGA0gkLXPM1
	 lH+Y8qqUT5oGyywefAtcJfnMHEO8HxEjn7W8G7Fu0bgfqxZxyTbDfIWLGRDyg69ENxCgC
	 mFHwPNCxcrr0V/BDoqLhhohsj2jNzIEU9zgYJM9HqV3WVtOSqTSeWeppBbD0nYfv7amzj
	 CXW8Ri4TW/WfIX53bHJk3Asbbh/dLhy1cnvup07Crz3feAn9qXqIedsxCtOwWb68HDOr0
	 TaPX0OehzK1wk6re4lrMiP+IxKr3w/zYtoZu7JRsV3gJNJfzOuQ26pP9bKrZiY1sd/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VrMpr8sv;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3267C606A334;
	Mon, 30 Nov 2026 09:22:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3267C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VrMpr8sv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796030545; x=1827566545;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=H391r3QAfYaUXlg1Q3ZygRDvKiyiILKitTNTzEQrw3A=;
  b=VrMpr8svDAim66or6qWGYz4iG5jnQ8DyaDIqJmvamfRHAiUQCQP6NXX8
   3T2Yohc1r2X462H+GlHvmFTWfsHF63Zzvn0NetUbiOes5dUS4M/4PTij9
   EnqzYE04sgSrHfkC4fKjBIBga24PSnYUPHPD9nG216FGOxWlZ3p/hulAQ
   tvxw8C6dxAg6VPdd2XPCobkUhfHqJ91qk8D7s7O0H4MqboUednubBnXkk
   i2TBKrv/s0vPGxBi7TFDelvpIdPzoWW40RZ+MrDK9vXjw38WXO6dvf0rU
   1WQ2qH2Rr32Qws0EugFHnhIWHWMrSvl1P0EzYkSmdXd5wXaHTOtVjdST7
   Q==;
X-CSE-ConnectionGUID: 4aEgCJRmTgW2Y4bHnkfRGw==
X-CSE-MsgGUID: BP1FDP5sRimg9syHCCVGbQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4914373"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4914373"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 01:22:24 -0800
X-CSE-ConnectionGUID: BPujq/RIRUijP2DiWUG0TA==
X-CSE-MsgGUID: 4Ap+qL0YRkuIHHNie5SkbA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="12875455"
Received: from mkosciow-mobl1.ger.corp.intel.com (HELO kekkonen.fi.intel.com) ([10.245.244.62])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 01:22:22 -0800
Received: from kekkonen.localdomain (localhost [IPv6:::1])
	by kekkonen.fi.intel.com (Postfix) with SMTP id B6E8E11FBCC;
	Mon, 30 Nov 2026 11:22:29 +0200 (EET)
Date: Mon, 30 Nov 2026 11:22:29 +0200
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6 krs, Bertel Jungin Aukio 5, 02600 Espoo
From: Sakari Ailus <sakari.ailus@linux.intel.com>
To: Sun Xiaoyi <sunxiaoyinjust@163.com>
Cc: linux-media@vger.kernel.org,
	Michael Riesch <michael.riesch@collabora.com>,
	Gerald Loacker <gerald.loacker@wolfvision.net>,
	Mauro Carvalho Chehab <mchehab@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH] media: i2c: imx415: Report the supported frame size in
 set_fmt
Message-ID: <aw1AVaZ2qfK6AnUe@kekkonen.localdomain>
References: <20261128151301.e2e2826046a249b1-1-sunxiaoyinjust@163.com>
 <aw0yXtaPyib4Y3D9@kekkonen.localdomain>
 <20261130091706.6c07c5e5c66c4e70-sunxiaoyinjust@163.com>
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
In-Reply-To: <20261130091706.6c07c5e5c66c4e70-sunxiaoyinjust@163.com>

Hi Sun,

On Mon, Nov 30, 2026 at 05:17:06PM +0800, Sun Xiaoyi wrote:
> Hi Sakari,
> 
> Thanks for the review. In 7cd8495c0f16, probe selects an entry from
> supported_modes[] based on the lane rate. The entries don't specify
> an output width or height, and the common init table selects all-pixel
> readout. imx415_enum_frame_size() also advertises only 3864x2192.
> 
> I couldn't see where the selected mode changes the output dimensions
> in this revision. Could you point me to the mode or register setting
> you had in mind?

Indeed, these modes have the same frame size and only affect the link
frequency. So I'll take the patch, after cropping the commit message a
little (most of this would generally go under the '---' line). Thanks!

-- 
Regards,

Sakari Ailus
