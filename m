Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384197;
	b=0PQJk0oSsYjL5Ohofv8ZizDpPirWxO99LnkxGqASr+OAo6sl9nav6Wk5zF+w/hQqx+ZA
	 2vjHDjoWZvWnhv4zVIoNuPuxLWmClh7NxCJx9i73ErlFVBd4ynihRPAuh+IKZSsob79aU
	 C4EcRXyz682FWvsQjNKXxtiUPzanU+C6SAenQ775O5ij1TlA2T6TZrC1hCDd4W4fuLrsD
	 KdB3oCgV4Gunvnru03kD/vQtzNnLk/CFd2+TYm2pT3M3KCW0xc+q3vV1evdW9rEe5LYCY
	 XdjYPhEQYDRYG26PoKIf6iYwoBZp3t1jDyzJEna7s94fDx9olWQuHCb0bWViJnv4v0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384197;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=Zdj0vZB0xO9d16oneJQorLwClgi+cBqM9ye4TtKqMyU=;
	b=yPCm/pEUQ9pBtC5OdiGOgEwFyvLiqB/rppYVSIvEa/a59kPLJMT8uJoy1Xjz6FJBwZnJ
	 tCWkT7EprJ3FWkLqmtSop+lz9Xv7Ega2lk682mvs+evYMrm/mnUYCC4JWUdovYUjobqHx
	 MpR0BwudpLsAroJzCqDp1YBGPwsxGrzIHWJq6DYi0EZwJryiuOM0aaP9BqfnS0MMbdQ8V
	 zPB8MvUbSbyY0Kg+lOxw1B2pyXPiFpGKdqHmh1I/WRXfdCJUTMDb4CmYyItvniVWeoUyg
	 oJ25nzd8VfVRM+gOd1LtexhPYZxNkHllUDeJ8ot6hVvJi2zkxNxqSca+epJFPMMHYGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f+Y8uXVO;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 201F1606A322;
	Fri,  4 Dec 2026 11:36:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 201F1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f+Y8uXVO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796384197; x=1827920197;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Zdj0vZB0xO9d16oneJQorLwClgi+cBqM9ye4TtKqMyU=;
  b=f+Y8uXVORf/valXKIts6RqfqqQ0MytZ3RCBlwk69fRAcBltIV+EcEoPR
   o7Md7q0fvhA8Nys0N/H+uv7VSt8pn/R+Mzf3N6w7PkASds5auxpqImk3C
   0ZUI3l/GZrExMX1jZ1gGjRHHTs/vDL0AnZxIukNgUp2edI3tmY7OE1maK
   0q/kcRLJ1olkxfyz+9Z5OrwjzPUH6Nh6UA0jU2wZzDc9wD+lNuy7XwQ+A
   ds4DGwZiedRdj9VcIjlQE4/7ndqyWjsBqDQj8vF+uoCOpNOovPtQnlbyV
   ucJAvAHT+8Ol7pyIoWL/mXLYPpoEjSLmlQL868GehE5W5Nv/BjV6Zfc/A
   w==;
X-CSE-ConnectionGUID: Dk7cvwe3QXyBrtywyduFuA==
X-CSE-MsgGUID: fM38lLLKQQOq9Qh5zD73hQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5374437"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5374437"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 03:36:36 -0800
X-CSE-ConnectionGUID: zj6EvGFySNO7xi5zDfqHFQ==
X-CSE-MsgGUID: LHlVv7H/S2O94vWjxMTr6w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14223657"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.10])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 03:36:34 -0800
Date: Fri, 4 Dec 2026 13:36:32 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Lee Jones <lee@kernel.org>
Cc: Michael Walle <mwalle@kernel.org>, Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 07/10] gpio: regmap: Use resolved chip->ngpio for default
 ngpio_per_reg
Message-ID: <axKlwOydWaGoR5n4@ashevche-desk.local>
References: <20261203205606.3905705-1-lee@kernel.org>
 <20261203205606.3905705-8-lee@kernel.org>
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
In-Reply-To: <20261203205606.3905705-8-lee@kernel.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 03, 2026 at 08:55:05PM +0000, Lee Jones wrote:
> When a caller leaves config->ngpio as 0 so gpiochip_get_ngpios() reads
> chip->ngpio from firmware and also leaves config->ngpio_per_reg as 0,
> gpio_regmap_register() falls back to setting gpio->ngpio_per_reg from
> config->ngpio (0) instead of chip->ngpio.  Subsequent calls to
> gpio_regmap_simple_xlate() divide by zero.
> 
> Use chip->ngpio as the default value for gpio->ngpio_per_reg.

I believe Michael already addressed this in his series.

-- 
With Best Regards,
Andy Shevchenko


