Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253792;
	b=AF4i/ShOvqVKxCQi/ovLnlD6JvoZKWVT7E8erP56UYUTjt60exY2FX6rUD0LNyoBpNaI
	 bqK0oYRz622/vYdjBsmptS7Ty5F8tZprcOsK/PqQuaC2tL64dtPpQviVA/p0aK3BwAFp5
	 G+Lms7bMHaT+jP21fV8K1zjUVqxB6QixRM2EAIGN+VUDXzgrvPp/pwsSgBYFMlmQRB5DN
	 fhXyZ0YP0HL7C1F1Tmt8qL/7896yddhR3PhvqgRTE+KlL34mZCou2dS7frFxFzoKoF/Vw
	 qLzUqOw0RU3QQhGc6tej0vq9enFVnEQ6qEYe1yc+z2l/zbuBpJtFIuc3BZDACI8yW6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253792;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=iKz21DA8dCJObchdCtYvrM5EW2V0CMmTG0psmUrIbuE=;
	b=Xbru1Dy+RwHgiyTSziDUcxcdGPuhR4kWrkcQQqcJ5EDZJcEWTET6Kay+lFW2B70g3TxC
	 6A1HnLRKrGAqwRsDhBXmNqrQ6gZy2bqr1wqDT18GjAj+FUHV8uTbUQk6qIY2+wOC5ULmm
	 ltM5cZT8VpaqczFbHwK1xqAnYhotKBl5ga9/evIMcGpyXVS4lWvk57gmc03W3z0nERRXH
	 BLxjuWW52XNo3iW3SqLXJGN5Zh/FiSRYrUUnq0ypJlJv9DlBSi3Af8GtuXvKFs9HuOOqd
	 53sd7Erb6Wfex+FfucuUEMmllW8B43RZh0TMj4vwfELKYBw0ZmxRz8S2myegJt0JZFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WFd6A31I;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F25B1606A31D;
	Mon, 14 Dec 2026 13:09:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F25B1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WFd6A31I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797253792; x=1828789792;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=iKz21DA8dCJObchdCtYvrM5EW2V0CMmTG0psmUrIbuE=;
  b=WFd6A31IaJeZeAJJ/pLjPEsrPLITWnP2mYLDGRQNOr2LzXgZk5f1iCK1
   pWsEe9yo4DTG83t7jqwZGjE+Xgu92bNWMni9F6DRGmIodCpWBHpLVR10E
   b88zXswkSoatSUg+/uQ+HAidsCdiGP7viDWcixMevYM8yew2FU025y9Nv
   WaU5glkRZ08kvUAK6JhBCfamGDKyIz49IhkSfxnJYWuTSpa3amQVGgc0d
   5GmdHHhNQ190Xk75UL2la/0ehfictZDPXKVRkvBY1AUzEaUR5iUlrDV9k
   ubuBVbMj7vJWVE0uehW3qV8SWvJg4I3oCzEo0Bg7HqeRLN8mXbMyRCrHH
   Q==;
X-CSE-ConnectionGUID: 0/wdb4UXTp+7xM3HZ9JLVQ==
X-CSE-MsgGUID: J73EaIEERtyW8wW1Vwcf4Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6392874"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6392874"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 05:09:52 -0800
X-CSE-ConnectionGUID: kLvOoivlRnqq1yCxxPPPaw==
X-CSE-MsgGUID: 5IlJLEpqSIGCjEvcWXMZOg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16836971"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.177])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 05:09:48 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>, 
 Hans de Goede <hansg@kernel.org>, Hyunjung Ko <hj351016@gmail.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261116122001.3096223-1-hj351016@gmail.com>
References: <20261116122001.3096223-1-hj351016@gmail.com>
Subject: Re: [PATCH v3] platform/x86:
 lenovo-yoga-tab2-pro-1380-fastcharger: cancel work on teardown
Message-Id: <179725378344.11961.8601169788727739000.b4-ty@b4>
Date: Mon, 14 Dec 2026 15:09:43 +0200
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

On Mon, 16 Nov 2026 21:20:01 +0900, Hyunjung Ko wrote:

> fc->work is scheduled from the extcon notifier callback
> yt2_1380_fc_extcon_evt() (and once from probe), but it is never cancelled.
> The containing struct yt2_1380_fc and the extcon notifier are both
> device-managed on the serdev device, and the serdev driver has no
> ->remove callback, so teardown happens entirely via devres unwinding
> when yt2_1380_fc_pdev_remove() calls serdev_device_remove().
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
[1/1] platform/x86: lenovo-yoga-tab2-pro-1380-fastcharger: cancel work on teardown
      commit: 713a34594e22c8078d64dd9267c5577eacb30fd5

--
 i.

