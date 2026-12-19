Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797648488;
	b=l1BF4/u8zRiTggQ+GvIHyTyFrsuxhlQ1Sl+l0w30EdD3b4+dPN7pQAEo7Z55v5bVLUSn
	 b2N+tG1Tdc/xqgwr+TwcDnElHddqK5teRg5A8h8/4rgk0ZkHWIjK9e98rM0VsDJuA+wNj
	 YA4IzwJI4ryOw3aoJAu9jnYrvlRG9ZNucH3HeE9SUZeQE4QvNU8XbMMa3oQDw1OGUnMgB
	 D1o25c/rrkRBkOkOzExHRPNj4PIALXqBIYt0q9kA2Z7YrKYURe0vJYbg4MuLTWV3WVhfz
	 Gg7fDi1UOBpnPbO/DX6zkV2sQcbDT8GjyR1KoJ0sEwnjwLQehB4E4KNQf07byBgCv/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797648488;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=rgT0JgI+dE0XdZJkrmsjyZY2XvWxXsZTqXXh3qxPD1Q=;
	b=F1I8bbPRB6l140i9OZXCoCrRlJQ3xxVk80uquI+tBDgB18izpPOoUfy38JtdN7YXWue5
	 ujraosT3YDog0cVhuYGEmb/N8XCOK2QFPE3eefvRFxHDXtu4zLjdtGk3F2Xpo89+0X+1G
	 /TiWLmlyyqMi657r8h/LM2Q/u9OoxMpNZCg3PZHWrIpthWhK4soQcKFALyOWaL8jcMVDM
	 4pHcE+Vl/vs6eIv255Vi1IkOZeuNYjRYOLwO2Xyv5IuSckWmGRciAnSmANKnlbdxcnsxp
	 E0Odz6a0hEuvbmGXFAqmEV0wPemjdDhv7NuQo8UHNqFl1m3cLqVUdgzH0NQGkYALkLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QUE0wJsG;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38316606A32D
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 02:48:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38316606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QUE0wJsG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797648487; x=1829184487;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=rgT0JgI+dE0XdZJkrmsjyZY2XvWxXsZTqXXh3qxPD1Q=;
  b=QUE0wJsGpTU9exZ09kqQp07EPB6YkWXSkYN34w2F72JZJ8Q3uvC18lN6
   V8uXOWC1fgM5tpAamZ/H4ZufIdkRTVeceIPIwfqSUUzmyzr+w/ByaO/ss
   +swr4oorF7MkMpWlpc3xDfrKbopr+w6uH2mEuyqVkRd+lO3aMYRZVq5qo
   y5U2UpVp8YNO0s1qZMA+wYIKKSAO/M6j4mL/6CCb9FbvU4raaN2vOz8ng
   tC8AyvVmsuA2vjSLN906RQvd8LSVq4sxTW17FDhZweMtFqlfZ9uZVNA27
   uXA0U4he4iEbItrUIcdT0ujPGY50+kYE93d+7AVf9KkywNuZO3IF6/AUo
   Q==;
X-CSE-ConnectionGUID: 9dAOYVQdQWq0aeF95fPstQ==
X-CSE-MsgGUID: 4M4TQ+opS2mlgRc3Vh8Zig==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6737616"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6737616"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 18:48:06 -0800
X-CSE-ConnectionGUID: +Mi6D1GiTmSzmtFOFvr82Q==
X-CSE-MsgGUID: jYD+2mLPQh2tbkwxVn0AYw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="20147591"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 18:48:04 -0800
Date: Sat, 19 Dec 2026 03:48:01 +0100
From: Raag Jadav <raag.jadav@intel.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Thomas =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Ramesh Babu B <ramesh.babu.b@intel.com>,
	intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
	anshuman.gupta@intel.com, badal.nilawar@intel.com,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 2/2] drm/xe/i2c: Prevent IRQ race and UAF during
 xe_i2c_remove()
Message-ID: <ayXwYV_FBxtsUVMl@black.igk.intel.com>
References: <20261217144218.428160-1-heikki.krogerus@linux.intel.com>
 <20261217144218.428160-3-heikki.krogerus@linux.intel.com>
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
In-Reply-To: <20261217144218.428160-3-heikki.krogerus@linux.intel.com>

On Thu, Dec 17, 2026 at 03:42:18PM +0100, Heikki Krogerus wrote:
> xe_i2c_remove() runs from devres while the xe interrupt handler is
> still installed, but nothing waits for a handler that is already
> running:
> 
> - xe_i2c_irq_handler() reads xe->i2c twice, once in
>   xe_i2c_irq_present() and once for xe_i2c_handle_smbus_alert(). If
>   xe_i2c_remove() clears xe->i2c in between, the handler dereferences
>   NULL.
> - A handler that is still running can queue i2c->amc->work after
>   xe_amc_exit() has freed i2c->amc, or touch struct xe_i2c after
>   devres has freed it.

This looks can be fixed using disable_work_sync()? xe_i2c_irq_reset()
already guarantees that the IRQ will not fire while xe_amc_exit() does
the cleanup.

> Fix this by having the handler read xe->i2c only once, and by having
> xe_i2c_remove() first disable the I2C interrupt (with a posting read),
> then clear xe->i2c, and then wait for running handlers with
> xe_irq_synchronize_irq() before tearing down the AMC. The wait is
> skipped when the I2C interrupt was never enabled, for example in boot
> survivability mode, where xe_irq_install() is never called.
> 
> Because xe->i2c is now cleared before xe_amc_exit() removes the AMC
> alert sysfs file, make amc_alert_reason_show() handle a NULL xe->i2c.
> device_remove_file() waits for running readers, so struct xe_i2c and
> i2c->amc stay valid for a reader that saw a non-NULL xe->i2c.

You can simply protect amc_alert_reason_show() with drm_dev_enter/exit(),
this'll make sure the reader is reading from a valid device.

Raag
