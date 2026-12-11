Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002643;
	b=FiqM1lYRfG/29xButNagnqz3beoTt0LEgMrKiZ7eOINjuGd8Q6VrZoNk6fbD1GWf+9x2
	 5H14beVdpNUfyoJLmL9hk8RQfVHCygskseQq4zlIAjOyUIeKuKINZpHJaaHcurvnb4YBx
	 Ziec9kS4xl6hYZq5wl9WML90itAJP+mr1YRXnTndi7CcEtv35FlyNgAJN2GGMACxgafVA
	 cF9XxqpiWWlKLVLbk4rLoGvagmRWEfPxB5S+DVxsxtZxS+M8J+ZyHsd7Ta1uys2S0hiwd
	 ztczFwKKgyLn6YTw7hp4iIvmlc9dn/3qcR87u2VPhFhqGf8kY4E+gpI3gU+Yyk2wvzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002643;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=4C01cU8Eh5YdQKt2nam/f5VMC1gmNpKLJ8y5phsg5FU=;
	b=HFENgbS8v9Hc0Jn2kKtJhNlsgFpoR369Jh73y4EYlKzm02Cdey/T5czQUOJoRsiB39hT
	 /P7rX2EYRrZWsccZ0O7YDyobOuPDaXJOGsEMnfjMQMzserN27iNZDPHr6WcZvz3+RP9gj
	 Z/A6zBuI2PNnqpfqdLH86heNY0SA86qnYoKijRkPft18ahk4rp5DoPFbn8n2QNZdenPph
	 /Wku4hVFWjho5noKXTyTiV5nPt/VrHacjUFUcKUSZILy4S2rOq4q0z8UvJTMUzM5HBUOe
	 liJgCdmmDxQhIX4Y1gzDs78863Hcht52Y7wKRDooEjRLAtRJ8EgwcNFTvtoNMzcvfMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ldrHpu5J;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD349606A31D;
	Fri, 11 Dec 2026 15:24:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD349606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ldrHpu5J
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797002643; x=1828538643;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=4C01cU8Eh5YdQKt2nam/f5VMC1gmNpKLJ8y5phsg5FU=;
  b=ldrHpu5J7bcoqwz9V9SyRw8yFq+WqFKnhYa2MiNv+vsVX0OHKt0o/vYd
   j6p4aKhRRSuM0t2K8I6s/Wrcf4VUTPodj8ha38ks50IrdWsS7myTs7Z9M
   rPd3t5/KK2KlKTS2abA6AiEDuMaXwj6XF0wH8H7Q1pRO9Pqgb6pokIw8Q
   4ja0FdxW+a0L+lrMicns2k73o647sIAzFlkF3ttOOJGZJ4aSFZUoAPWhy
   ioAUDW+mn5v692XU1OXPP5dVq7ptY5DHw+otvcTVE+hMovh9kDwbzBDII
   kZIAj1+dS63FPI+gv4cSvr3iQrqB/zF1t9JFlP2zlxXdb2dORIKmOrAE5
   A==;
X-CSE-ConnectionGUID: y75yUlTmS96RKgkIUu6DfA==
X-CSE-MsgGUID: Ld4GurKpRJSxOZHehKXT6Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5900410"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5900410"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 07:24:02 -0800
X-CSE-ConnectionGUID: iAz9Us2FRrGTrzl/vqp//g==
X-CSE-MsgGUID: bRXOD4owT9aL/ZB5vOzHUA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15938816"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost) ([10.245.244.222])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 07:23:59 -0800
Date: Fri, 11 Dec 2026 17:23:56 +0200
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
Subject: Re: [PATCH v3 0/6] gpio: pca953x: Re-check level-triggered
 interrupts that stay active
Message-ID: <axwVjG6b-BKj4qwj@ashevche-desk.local>
References: <20261211-pca953x-level-reenable-v3-0-5faa8dccbddb@flipper.net>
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
In-Reply-To: <20261211-pca953x-level-reenable-v3-0-5faa8dccbddb@flipper.net>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 11, 2026 at 12:39:31PM +0400, Alexey Charkov wrote:
> The pca953x-family expanders only interrupt when an input changes, so
> the driver's emulation of level-triggered interrupts misses a level that
> is still active once its handler has run, or once its consumer enables
> it again. On a Rockchip RK3576 board where the interrupt of a FUSB302
> USB PD controller goes through a TCA6416, this loses messages in most
> USB PD negotiations. With the FUSB302 handling its interrupt in the IRQ
> thread [1], the driver stops getting interrupts altogether after a burst
> of USB PD messages.
> 
> Patch 1 fixes a deadlock that is already there: suspend calls
> disable_irq() with i2c_lock held, which waits for the IRQ thread, which
> takes i2c_lock to read the inputs. Sashiko found it in review of v1,
> which made it far easier to hit, and the rest of the series relies on
> the fix.
> 
> Patch 2 splits the IRQ handler and bus sync into helpers to make the
> following fixes more digestible. Patches 3-5 are the fixes themselves, all
> candidates for stable as one batch. Patch 6 adds a brief doc paragraph on
> what the emulated level-triggered interrupt logic can and cannot do on
> these chips.
> 
> Note that the rescan in patch 3 is deliberately uncapped. A consumer that
> returns IRQ_HANDLED with its line still active storms on any
> level-sensitive interrupt controller as well, and a cap would drop a level
> that is still active, with nothing to retry it for an expander nested
> behind another one.
> 
> Deliberate limitations worth mentioning:
> If an expander resumes while another one sharing its parent interrupt
> still keeps it disabled, it handles its active levels once, and leaves
> one still active after that to its next interrupt. A level-triggered
> wakeup interrupt that its consumer enables only after the expander has
> suspended does not abort the suspend, and is re-checked on resume. Of
> the boards in linux-next, only TQ's MBLS1028A and MBa8Mx have a
> level-triggered interrupt (from an Ethernet PHY) on an expander sharing
> its parent interrupt, and a PHY clears its interrupt in its handler.
> Only two Facebook BMCs (ventura2 and rainiera6) nest expanders, and
> nothing there takes an interrupt from a nested one.
> 
> Tested on a Flipper One with the FUSB302 interrupt going through a
> TCA6416: Ping floods from another board at either power role, suspend
> to RAM woken by a single Ping and under a Ping flood, and USB PD
> negotiation with an iPhone 17 Pro. With a 50ms delay added after each
> nested handler to widen the window, v1 hangs in suspend under a Ping
> flood, and v2 and v3 do not.

It still looks much too much of AI slop per patches 2, 3, and 5. Can you
rethink the design and try to make the approach cleaner, please?

-- 
With Best Regards,
Andy Shevchenko


