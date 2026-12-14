Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276786;
	b=tm/ALyO+ItPl9My8Sa1nljtL7udKowlr2LESU8YqKPG3aXcbO6tVf03fAZkqPPyaiZUe
	 9XXZl+OBIOP9SSQXuaE9+mwKHVLxtaEmenrsK3WoCZFNTGkwtWMeotTiC477lORukeJmB
	 IjyPAr2fYhF68W9Dy7mwBs73OrAN9W4M/jeozOffPvkbd8lAYP3rBrwzdvq0O9RHY/GcT
	 TVBM5uR7V5m7c2jhrtn17f1QMVrTBDPWPxrp+25g2UHxB92stQR2sT92qc/uy6fLR3pmx
	 cynvpk78j3Nly1zvIN687yLFdZ/RZyEZ/q+evy7zPNIcpS1BQavC+GwHFIO126Q7NTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276786;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=g36coQQqiVk82ny99slgdas6qVuiqRj1zT5i0NDqVt8=;
	b=x1WLKIT9DGPQRR2Re/dcXN8Dwyvfe9f5gdvKXrQ3Yd2sFXgGzzMNWM8DtPitEn/Lafem
	 5zTAKXGxrvqE6HQofn+s3aOoo+x3cqi47S0n4TI33sEzn876BdNHBZicrkuYCf7qMb9mX
	 2L0fWboyvp8A3Mkj4KSL0OimSSQnGNWWtyJkhEuE7dqBbdELbGRjHRsOl9PLySYJNw/KX
	 n01F+MjNCGgr0W7dKzcEHZnX5Uq0pSyzYUZcBZt9JSImuIEqyypl/dXtUalt5Ru/OUOrs
	 BOSm4iv0bD0igPezW/FN51khxXjni+VPHiCw/SqI/J0LdX7R1dhekHkR6xh9JPJpTHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lbOKRjE1;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E38A2606A31D;
	Mon, 14 Dec 2026 19:33:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E38A2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lbOKRjE1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797276787; x=1828812787;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=g36coQQqiVk82ny99slgdas6qVuiqRj1zT5i0NDqVt8=;
  b=lbOKRjE1RdSWm9FFMtZiXlgyIlfwQ9FOhsdghmZ8beYrWvQingORx75R
   mSDKaiYc/rz8tGe7VynXmqLTUVPOb6cvOgbbz2UpOlIMJ6c/peSpWMuUG
   rS/Exv7FuQfOJWAXnj56Qjq6+S67cV06B68xlOmXJ9a4FYtNfS+6dB3AA
   FCpoYJCfbYPJZam8xenjIBZj9yv/mxByFXKJGeFup12v8fAbojqqHwrkE
   BOI8fQDc0IrAuo+wjLrUwqKQ5O0hHJk/hhprkloRFBiSvW1nlkqVM+cb3
   XE/mzYfsneOC2egV2U0xZVyjEdCFh+p1oyRf7ekbjwDrbw8L5hoinhAhK
   w==;
X-CSE-ConnectionGUID: 53+7LqLYQEWDRLsUcmv4Qw==
X-CSE-MsgGUID: Itr5stCxTWS/Ykl5YxUPoA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6309518"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6309518"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 11:33:06 -0800
X-CSE-ConnectionGUID: x8YS0X3/RKa/2MECZDZFPA==
X-CSE-MsgGUID: tJXsGzbZTe+bQRKI5g/Oxw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="18467553"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.206])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 11:33:02 -0800
Date: Mon, 14 Dec 2026 21:32:59 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Alexey Charkov <alchark@flipper.net>
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Emanuele Ghidoli <emanuele.ghidoli@toradex.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	bui duc phuc <phucduc.bui@gmail.com>,
	Potin Lai <potin.lai.pt@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-gpio@vger.kernel.org,
	linux-doc@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v4 2/5] gpio: pca953x: Re-check level-triggered lines
 after their handlers
Message-ID: <ayBEa72RIKTqoOkb@ashevche-desk.local>
References: <20261214-pca953x-level-reenable-v4-0-8ad94586bc57@flipper.net>
 <20261214-pca953x-level-reenable-v4-2-8ad94586bc57@flipper.net>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261214-pca953x-level-reenable-v4-2-8ad94586bc57@flipper.net>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 14, 2026 at 07:09:31PM +0400, Alexey Charkov wrote:
> The expanders only interrupt when an input changes, so a level-triggered
> line still active after its handler raises no new interrupt, and sits
> unnoticed until another input changes. A FUSB302 behind a TCA6416 that
> handles its interrupt in the IRQ thread stops getting interrupts within
> seconds of a burst of USB PD messages.
> 
> Rescan the inputs from the handler while a handled level-triggered line
> stays enabled, as a level-sensitive interrupt controller would raise it
> again. Stop once the expander's own interrupt is disabled, as
> disable_irq() waits for the handler, and rescan on resume instead.

> +		scoped_guard(mutex, &chip->i2c_lock)
> +			ret = pca953x_irq_pending(chip, pending);
> +		if (!ret)
> +			break;

This tempts to get some issues in the future as it's fragile against moving the
piece inside the scoped_guard(). The better approach is to have a wrapper that
issues guard()() and calls pca953x_irq_pending.

...

> +			/* Unbinding frees the descriptor under RCU */
> +			guard(rcu)();

Oh, this looks like a hack.

> +			d = irq_get_irq_data(nested_irq);
> +			if (d && !irqd_irq_disabled(d))
> +				rescan = true;
>  		}

...

So, do I understand correctly that the same issue is basically for any I²C
expander that emulates level triggered interrupts?

-- 
With Best Regards,
Andy Shevchenko


