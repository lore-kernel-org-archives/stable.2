Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798658810;
	b=3KKJaVfE1+J+MCpJeR46jMD5OkN1i5e1BfApTGBc4IhIKcARRAzcK0SzVBD7ZSoydPp6
	 UqAqTE1AT8QECH2E32PCxuHluAGWC2k3jvgpeFkljOMQ4japD11hmrcJJ7y7gVx31aypx
	 EWmLzjOLGnkViogHTYonOuT8L8hoWjMbtUtXyYzuPL339CAwPCZ0b2TZFTArDmoZUfY9F
	 c48R57wwDa2nRzdr5/SQGs5dHlG0GK42to7+4QfFtwQPXrKFVkrUBc5FDjl3v8e8dRC8G
	 mtLoMMGlIDRASze6Q1MTkV9FabLupZkAVW7xtVLtspUAHNhdYD7ibJZPxiGengAR2Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798658810;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=He978OKnvVjBn+s/i+E3C+d7iSHfUMYWbGLDBc3QTqA=;
	b=hANbzJy2VYZM1e3X++Yq+xIo1fiPme8gmLlEBjtZEqNjsYeoAYohPqWtvip1Ta1E9WX9
	 B5KaPLWDxxDJkEF+OiAKG0hH46fEXnSPoGdSv08ftsxPGhM1ZDRM5RJa7afDhoANoK4BG
	 BwDVJOYLtKwjBQJsKF0cbCkepK5eht3tMk7uUYl1dB9DTD9+8ETQkwOQ8cRyoalsQXgo9
	 tpljt7B4Oco0Kvh8E1tkcl/9gTZWbDN5l3OrrKNMkKp3SfKW0h5Hp65okVxAFJvkCC+cU
	 jBJRSgteZxpgwsS6DQcLD0yKtUh9UFniFUXUuEk6cwZvAbrMQczevvmiOo0MuA3R2fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Jf5LlYdN;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B125A606A683;
	Wed, 30 Dec 2026 19:26:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B125A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Jf5LlYdN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798658810; x=1830194810;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=He978OKnvVjBn+s/i+E3C+d7iSHfUMYWbGLDBc3QTqA=;
  b=Jf5LlYdNtq/N4A+55V4zpLEIJCghfvVcMk/gAZOQQWbP5N/J2TWpkzJn
   2nWofH0YluqxlcsLVzd4WWxyv46TpyNP+FbbQ1WctdkYO9uKkcuwwmIy3
   lGnZyGZcVqt5RPwBFGMtg3BXksGkgXTkQSyRRC3zI/inj4bXN84P6qX5L
   vpQOaIDcfTwQWjMxUba1N7Yn2Xz1Q/l5TY7x93uCKhOpA8HZsMfLFIhaj
   zqOU8YMOewaidaoGUvBlmMJ1wFXiULb5hKG3mozr99yS57FHk4VRWsMdx
   +p8Y0xvR2zVYlihJBLEpdpQid9uV1plxZNg/ukn68qKHk9OvJmTnT0mLe
   A==;
X-CSE-ConnectionGUID: MoXXkp9SQUmOe7SpI7DClA==
X-CSE-MsgGUID: JmKerrIpRxaKa8iOj0bdnw==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7723721"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7723721"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 11:26:49 -0800
X-CSE-ConnectionGUID: oG1qt6wbTDCd/GjN7vk4Bw==
X-CSE-MsgGUID: yl0O9ngNRaSyz6dxE6/X1A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20719839"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.244.114])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 11:26:47 -0800
Date: Wed, 30 Dec 2026 21:26:44 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Sasha Levin <sashal@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>, linux-gpio@vger.kernel.org,
	Kent Gibson <warthog618@gmail.com>, stable@vger.kernel.org
Subject: Re: [PATCH] gpiolib: set desc->gdev before the device is added to
 gpio_devices
Message-ID: <azVa9J9Dq1hKBND1@ashevche-desk.local>
References: <20261228165332.448997-1-sashal@kernel.org>
 <azN4qaUddhx-5WD0@ashevche-desk.local>
 <20261230001116.1580350-1-sashal@kernel.org>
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
In-Reply-To: <20261230001116.1580350-1-sashal@kernel.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 29, 2026 at 07:11:16PM -0500, Sasha Levin wrote:
> On Tue, Dec 29, 2026 at 11:08:57AM +0200, Andy Shevchenko wrote:
> >On Mon, Dec 28, 2026 at 11:53:32AM -0500, Sasha Levin wrote:
> >> Fixes: fa17f749ee5b ("gpiolib: unify two loops initializing GPIO descriptors")
> >
> >It seems to me that the code is plain revert of the above. Can we make it clear?
> 
> It's not quite a revert. The loop which that commit removed ran right after the
> device was added to gpio_devices, so putting it back there would still leave a
> small window where desc->gdev is NULL. The new loop runs before the device is
> added.
> 
> The window came with e348544f7994 ("gpio: protect the list of GPIO devices with
> SRCU"), and fa17f749ee5b ("gpiolib: unify two loops initializing GPIO
> descriptors") made it longer. I can spell that out in the commit message.

Ah, okay, please add a couple of words, indeed.

-- 
With Best Regards,
Andy Shevchenko


