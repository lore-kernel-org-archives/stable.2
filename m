Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829053;
	b=OmNNlYlW57EyPk5MsDUoUGp7TdO6fRqSry/t7i9ISgERe6izYpf8pV3jypd098zHXnmk
	 ea4/mBKhT9dJZzlLA8kM3eETyetLr94BSPj+tW+GRQZH21gSE43MqY4UFMVO2amImQCv6
	 TNRVgTq8JNgb49pnJEl56RkkNk+Yjd/Bx9ibp7mj7CAJXfAbSKzd2NNZuqjyuWGZl2gXg
	 W0FjUY/o4DPEb+oGQwy4havqOyDj1gGFs9L4LV2IEWNNkbJEdmp3YHAUxc2QPfFkHqau1
	 s3rIFbU/MDb4/siW30G12hR8qn1LGTodwY8Etxhlw1eB62NDMNFIqXUK7dGO4lXC+Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829053;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=H4eazKOodTKHv4isIvbWvzUm0/BiBgq00r34Sgt+fjw=;
	b=r7bAE4ydLJBEN/7Vs5U+o0+eSHmg6Q3u4c/x3bBCEbnUVPmJM4fvIJ7iZaHH2hOJKOkj
	 6ngrs01ymHX4p93a1hqNAI8psDE/yLjNl5/ELRWAriSxkHHlIxMqeM4uG+icsb4Km2/Lr
	 lsb+NKlE+xW7YaDotptA9/KLa0P7V95etJuXua7s7ntTyIxuJotSUQcd468xfqJXFUBDE
	 E1ICfK4wLZXoO1hS658e6aU0FMaVEEFNHWyQ3wUKofI78T4twwI39eRhAKsZ03YVOngJB
	 Znd6RfEohKDF6vOUJzxjP+2hVjT7HOh6H44NYVzj4rHNf9rFTMVwcthEiixmxSne8Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Fr1AOJ7G;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5563E606A32D;
	Wed,  9 Dec 2026 15:10:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5563E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Fr1AOJ7G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796829054; x=1828365054;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=H4eazKOodTKHv4isIvbWvzUm0/BiBgq00r34Sgt+fjw=;
  b=Fr1AOJ7GloIRvqK+Rbt8U9QWw7RU1rp0OK93XOEAWYjLgDxIXwUd9iei
   MxvRmcGbRL9UmbbAWpWP6tE8BpZ2NM9himarwe1Qo3WhT6R27XihiE1XX
   kmoQoVHO73zqcfQr9U+I7mbSU2HUmjLWJ1Vp/4DftafED0zvhMbRtrFCt
   zJOS1/STlLvmXDRsm2kKPq9oBxZCL8WSuHm524ci8sxmUtutzEkqj3iIJ
   Cr3TnODqdxE+y/8njRaGO5NtrFZQG0Tj4+1Jqp1VxxsSAeM4KOoEcjehw
   3oM+q9MWh6NmULExuBmN7i5EyosMhXSovS/kUJ1/QHQLmLpCask6LRw60
   A==;
X-CSE-ConnectionGUID: 8XUJeOstR1OBRndoP5+SRQ==
X-CSE-MsgGUID: x2Qh3+OPS4iwfDrBU+mxdQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5809746"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5809746"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 07:10:53 -0800
X-CSE-ConnectionGUID: ly/bAo/uR9+EpVZIu8owAw==
X-CSE-MsgGUID: 20X9mAJlTq2JsSiyrG+MnQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15315131"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.67])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 07:10:50 -0800
Date: Wed, 9 Dec 2026 17:10:48 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Alexey Charkov <alchark@flipper.net>
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Potin Lai <potin.lai.pt@gmail.com>,
	Emanuele Ghidoli <emanuele.ghidoli@toradex.com>,
	bui duc phuc <phucduc.bui@gmail.com>, linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 0/2] gpio: pca953x: Re-check level-triggered
 interrupts that stay active
Message-ID: <axlveP__WUTct3uJ@ashevche-desk.local>
References: <20261209-pca953x-level-reenable-v2-0-cc0431b9484c@flipper.net>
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
In-Reply-To: <20261209-pca953x-level-reenable-v2-0-cc0431b9484c@flipper.net>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 09, 2026 at 03:37:07PM +0400, Alexey Charkov wrote:
> The pca953x-family expanders only interrupt when an input changes, so
> the driver's emulation of level-triggered interrupts misses a level that
> is still active once its handler has run, or once its consumer enables
> it again. On a Rockchip RK3576 board where the interrupt of a FUSB302
> USB PD controller goes through a TCA6416, this loses messages in most
> USB PD negotiations. With the FUSB302 handling its interrupt in the IRQ
> thread [1], the driver stops getting interrupts altogether after a burst
> of USB PD messages.
> 
> Patch 2 makes the expander read its inputs again after handling a
> level-triggered interrupt that is still enabled, and when one is
> enabled, as a level-sensitive interrupt controller would raise it again
> for as long as it stays active.
> 
> Patch 1 fixes a deadlock that is already there: suspend calls
> disable_irq() with i2c_lock held, which waits for the IRQ thread, which
> takes i2c_lock to read the inputs. Sashiko found it in review of v1,
> which made it far easier to hit, and patch 2 relies on the fix.
> 
> Patch 2 does not cap the rescan. A consumer that returns IRQ_HANDLED
> with its line still active storms on any level-sensitive interrupt
> controller as well, and a cap would drop a level that is still active,
> with nothing to retry it for an expander nested behind another one.
> 
> Tested on a Flipper One with the FUSB302 interrupt going through a
> TCA6416: Ping floods from another board at either power role, suspend
> to RAM woken by a single Ping and under a Ping flood, and USB PD
> negotiation with an iPhone 17 Pro. With a 50ms delay added after each
> nested handler to widen the window, v1 hangs in suspend under a Ping
> flood, and v2 does not.

Do you need to add anything to the documentation?
Documentation/driver-api/gpio/pca953x.rst

-- 
With Best Regards,
Andy Shevchenko


