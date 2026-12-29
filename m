Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798535342;
	b=MSMqHW4HWe8lXXar7vpWW0iQUAWEuiYM28o015yPCwMbXupdqpc0sxr8weCR+GFyqwFo
	 y6yOIBd9CsSImNVLVWlDjZVMM22yfrflJZBsdUY94f58usNcsPRo+yB3a4VP8Vidf78a8
	 Qc2lE2t/C/J1nkVDvrs7UetYzi7npzI3uCx5MeGH7/ubzZO3N8h1oOsTXCxYW4KqFp8J2
	 2oNod2ZodctnrEpsFP4wTLO1UF8aHFah3zR7sKlHum8Ane0yrHjaQsEa0pWQy2wIFIzhs
	 cyQuuD59TRHH3SCb5Sl9+zGiwv62ApX0tlN662V65GhynIi+XgkVBWnwRWX/HlOTkwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798535342;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=4IDWVJ5nwZ+SzVW/O2szwBZvneuaM7YXh2YDZd+W8Is=;
	b=hYbpW+tkqcArHJH3a1O/P1GDJmT904jf3jcWeq3J40hQmKne6fZuEw7WwM6b3UDcrRPv
	 +tMUIxImZVykaXB8/Hb4kGlFMHJSK9LhOQ0hTPWD+i0L1HRXd3e2L6eKs2iTdZiwaoaTJ
	 ghEXtIQbzQRTLiDQ0fZfaM7Yx4R61wrrCZaiHYwnrQqP4G2tVMiZw7XhfgdAFz6+gekLV
	 jR9TyufCR1DoGcuwZCeAeHUBmns00imCey9LXg2NrjdsX+tIAzdmCDQpxYKF6CeueNCYX
	 fPkjrX4FJYec+xJJgDYfaEts++j6MazmhF9ZptFzNgkoeHTWhEOaFLS8DjAxdWupq6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=B4whC6xk;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0BFB606A31F;
	Tue, 29 Dec 2026 09:09:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0BFB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=B4whC6xk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798535343; x=1830071343;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=4IDWVJ5nwZ+SzVW/O2szwBZvneuaM7YXh2YDZd+W8Is=;
  b=B4whC6xklEGz1y/pCKS0Q/KCSTRdPXqou4S3GECpza7KIe15xahJULUI
   c5CHSWR2jGPuAeOHYAqXnvhwMFFq4sxMt/kWkn3ydcoAINnQi6U2YlaH5
   NW+2jtJDVm4lzFK8NasMGUuc1z1jP2OlGBYhpgSTuXHBzSU654hPxDHPJ
   u5jGS7fMB97Y41/x7tAp4a7vcAlRByejrX0O74GKHqhyhG+AMxmkfymvo
   E2GVOvZqiZsKzdWdfjIDlqK5Cv+IEi+60fifPqqMkjnF+xUUkuQxs+yYI
   1ZZlB3JTUHlHkqXG67j/PUlJI/GBV/PgjRC7iR7q2Hhg55VdD6Y7umU9Q
   g==;
X-CSE-ConnectionGUID: bFKRgFsRQ96jZjanticemA==
X-CSE-MsgGUID: bIhhmFNlQNyXAsrvZQU7Qg==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7467359"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7467359"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 01:09:02 -0800
X-CSE-ConnectionGUID: 973byx0pSXe3cb1KH7J64Q==
X-CSE-MsgGUID: r8QqbzMTQeu2b0DwKljFbw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="17077565"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.230])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 01:08:59 -0800
Date: Tue, 29 Dec 2026 11:08:57 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Sasha Levin <sashal@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>, linux-gpio@vger.kernel.org,
	Kent Gibson <warthog618@gmail.com>, stable@vger.kernel.org
Subject: Re: [PATCH] gpiolib: set desc->gdev before the device is added to
 gpio_devices
Message-ID: <azN4qaUddhx-5WD0@ashevche-desk.local>
References: <20261228165332.448997-1-sashal@kernel.org>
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
In-Reply-To: <20261228165332.448997-1-sashal@kernel.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 28, 2026 at 11:53:32AM -0500, Sasha Levin wrote:
> Reading /sys/kernel/debug/gpio while a GPIO chip is being registered can
> crash with a NULL pointer dereference:
> 
>   KASAN: null-ptr-deref in range [0x0000000000000558-0x000000000000055f]
>   RIP: 0010:__srcu_check_read_flavor+0x61/0x2e0
>   Call Trace:
>    gpiolib_seq_show+0x56e/0x890
>    seq_read_iter+0x45d/0xb10
>    seq_read+0x1ff/0x2e0
>    full_proxy_read+0x103/0x1a0
>    vfs_read+0x18c/0x900
> 
> gpiochip_add_data_with_key() adds the new device to gpio_devices first
> and sets desc->gdev later, in the loop that initializes the line
> directions. The list is walked under SRCU only, so a reader can find the
> device in between and gpiolib_dbg_show() dereferences the NULL
> desc->gdev. The reader dies inside the SRCU read section, so the next
> gpiochip_remove() hangs. A write to /sys/class/gpio/export can crash too.
> 
> Set desc->gdev right after the descriptors are allocated.
> 
> Found while analysing a report from slockdep, a static lock-order checker.

> Fixes: e348544f7994 ("gpio: protect the list of GPIO devices with SRCU")

> Fixes: fa17f749ee5b ("gpiolib: unify two loops initializing GPIO descriptors")

It seems to me that the code is plain revert of the above. Can we make it clear?

-- 
With Best Regards,
Andy Shevchenko


