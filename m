Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829482;
	b=tGI3BFcr8OF6Dxqk6YNqW0u9sy0FLWs9CDzqwYNoSB7SenBkMPwAESzlvrxK2Y9vqNs0
	 EcEoCNSwJCUGs1Xt8lPpa0t/FJK+rvN2lGEfV4KWJpb1Z4Tnz+Lq6SxeHJktnRJ+QP5Pu
	 Sf7csWn3GnQPBGijnoXevg7eZmoXsJUxCFDacgKP7WzjhA9AXKgIAz+zRQiPtDvFWOAmq
	 /T8ERvr5+DmuZvsRdnJE+zUyI2YYFvoWNRiAoqlo6sQjffRaErjwRPpVIfUPCui/X2Tjv
	 HNiHXs49YLI3X6tMT156HtTFtS9m0NVr5u5TakJglA12Z8nNFGoAkP9UzGcxmJj9z3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829482;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=scrWNPbb7AFicxgB5C2XwdzPtuMWWb5i6a/ZEZ0owh4=;
	b=MdF0Lv8bTyjq0v9EzMijM2RHoFPrlvDCA7qqiIAHmcnEY75aH5RnP8KHd/+j7kLpMgVf
	 qKg0j0H5GD5ZLntEUrTuLl/H1aF+exK1KH2e3OHYmnol1ldgvKHgc3aAooL8u/SjxgHaX
	 hQxyM3/cGYFkFcDPPSFM8q48BqJTgjAbPpsHAt6J/XRGqRc61bcwMFShTR5VMapWxGUny
	 k57mI1lXCF2gEPtmZzSSAI6qypJrghfjEvuhRjWQUFFN/rkUw9M4xykAGmfsgxjRi5iQ+
	 0c7/ZKSaBHstKkZONDP/MzCCAPNfkcid/0ip24+8P/W/bPXbYlRuwiKR4V0PXezi18A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Hju0fUXU;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1003606A32D;
	Wed,  9 Dec 2026 15:18:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1003606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Hju0fUXU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796829483; x=1828365483;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=scrWNPbb7AFicxgB5C2XwdzPtuMWWb5i6a/ZEZ0owh4=;
  b=Hju0fUXUPXpd4Zseg1D+AY/RkkHCOhrfuYb3JkXEp5xsNO53d1eNBnGE
   AX4ktO1giNKDUUV+FzQPlU/Ta8PCJskCC6l34bRoo+swwibmPR2BwMMxR
   3Us9kkpFzwvlP+kdPYAqpzdGDiMcLzPAZZiPcbRSV91l/r2KJlbrTM/Ya
   BBcZB8ViOchN11mdvuf3i9dhI3cgKi8/MSJ+PTUtJUu26g5OeOW/0mqcj
   T6zeR05AFCsuJ6QNvX+JeS6l9OEXWkt9aqfRNw9UB/r9BMUI+gMhoiBLs
   pQedxx+ea2jY84IJs+M+e2WNrRowUuGWCLTxcA0GghLDShJE2NSimF9gp
   A==;
X-CSE-ConnectionGUID: xbCxABvlQmG3DXf1N1ieAA==
X-CSE-MsgGUID: qCnYJcDjSDa0zzk9jvRmGg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5692125"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5692125"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 07:18:02 -0800
X-CSE-ConnectionGUID: bWp0+zllT1SP9Dhi+2xsTQ==
X-CSE-MsgGUID: 0ju6zXsmQCOrobBJD0iJNw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15177442"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.67])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 07:17:59 -0800
Date: Wed, 9 Dec 2026 17:17:56 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Alexey Charkov <alchark@flipper.net>
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Potin Lai <potin.lai.pt@gmail.com>,
	Emanuele Ghidoli <emanuele.ghidoli@toradex.com>,
	bui duc phuc <phucduc.bui@gmail.com>, linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 2/2] gpio: pca953x: Re-check level-triggered lines
 that stay active
Message-ID: <axlxJDFl4PtrOx4g@ashevche-desk.local>
References: <20261209-pca953x-level-reenable-v2-0-cc0431b9484c@flipper.net>
 <20261209-pca953x-level-reenable-v2-2-cc0431b9484c@flipper.net>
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
In-Reply-To: <20261209-pca953x-level-reenable-v2-2-cc0431b9484c@flipper.net>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 09, 2026 at 03:37:09PM +0400, Alexey Charkov wrote:
> The expanders only interrupt when an input changes from the value last
> read, so they cannot express a level that is still active once its
> handler has run, or once its consumer re-enables the interrupt. That is
> the case whenever a new event comes in before the handler, or the
> deferred work of a consumer that disables its interrupt meanwhile, has
> cleared the last one. No input changes, the expander stays quiet, and the
> event sits unnoticed until an unrelated line on the same expander happens
> to change.
> 
> On a board with a FUSB302 behind a TCA6416 this loses the source's Accept
> in most USB PD negotiations, so the sink keeps timing out and issuing hard
> resets for tens of seconds before it gets a contract. A FUSB302 driver
> that handles its interrupt in the IRQ thread rather than in deferred work
> stops getting interrupts within seconds of a burst of USB PD messages
> instead: its RX FIFO fills up and the chip stops acknowledging them.
> 
> Read the inputs again once a level-triggered interrupt has been handled,
> as a level-sensitive interrupt controller would raise it again while it
> is active. Do that in the handler itself, as an expander nested behind
> another one has no thread to run again. Leave out interrupts the consumer
> keeps disabled, which would only spin, and stop once the expander's own
> interrupt is disabled, as disable_irq() waits for the handler. A level
> left active then raises no new interrupt, so re-check it on resume, and
> abort the suspend if it is a wakeup source, as a level-sensitive wakeup
> interrupt would.
> 
> Have the interrupt thread do the same when a level-triggered interrupt is
> enabled, so that nested handlers stay serialized and never run under the
> locks of whoever enabled it, except while the expander's own interrupt is
> disabled and its registers are cache-only: resuming the expander does it
> then, which also covers the lines resume enables before it. Hook
> .irq_enable rather than .irq_unmask, as the core disables interrupts
> lazily without masking them, so re-enabling one does not unmask it. An
> expander nested behind another one only re-checks after its handler, as
> it has no thread to wake.

Seems like AI generated novell, squeeze it to the point. All details better
to depict in the respective documentation.

...

> struct pca953x_chip {

>  	DECLARE_BITMAP(irq_trig_fall, MAX_LINE);
>  	DECLARE_BITMAP(irq_trig_level_high, MAX_LINE);
>  	DECLARE_BITMAP(irq_trig_level_low, MAX_LINE);

> +	bool irq_level_recheck;

Why is located here? Can these two lines be swapped?

> +	DECLARE_BITMAP(irq_level_active, MAX_LINE);
>  #endif
>  	atomic_t wakeup_path;

Also check what `pahole` tells about the layout.

...

> -	bitmap_zero(pending, MAX_LINE);
> +	/*
> +	 * The chip only interrupts on input changes: rescan while handled
> +	 * levels stay active and enabled. Stop once the expander's own IRQ is
> +	 * disabled, as disable_irq() waits for this handler.
> +	 */
> +	do {
> +		bitmap_zero(active, MAX_LINE);
> +		bitmap_zero(pending, MAX_LINE);
>  
> -	scoped_guard(mutex, &chip->i2c_lock)
> -		ret = pca953x_irq_pending(chip, pending);
> -	if (ret) {
> -		ret = 0;
> +		scoped_guard(mutex, &chip->i2c_lock)
> +			ret = pca953x_irq_pending(chip, pending);
> +		if (!ret)
> +			break;
>  
>  		for_each_set_bit(level, pending, gc->ngpio) {
>  			int nested_irq = irq_find_mapping(gc->irq.domain, level);
> @@ -1054,11 +1101,23 @@ static irqreturn_t pca953x_irq_handler(int irq, void *devid)
>  			}
>  
>  			handle_nested_irq(nested_irq);
> -			ret = 1;
> +			handled = true;
> +
> +			if ((test_bit(level, chip->irq_trig_level_low) ||
> +			     test_bit(level, chip->irq_trig_level_high)) &&
> +			    !irqd_irq_disabled(irq_get_irq_data(nested_irq)))
> +				__set_bit(level, active);
>  		}
> +	} while (!bitmap_empty(active, gc->ngpio) &&
> +		 !irqd_irq_disabled(irq_get_irq_data(irq)));
> +
> +	/* Stopped for suspend: re-check on resume, or wake up for them */
> +	if (!bitmap_empty(active, gc->ngpio)) {
> +		bitmap_copy(chip->irq_level_active, active, gc->ngpio);
> +		chip->irq_level_recheck = true;
>  	}
>  
> -	return IRQ_RETVAL(ret);
> +	return IRQ_RETVAL(handled);
>  }
>  
>  static int pca953x_irq_setup(struct pca953x_chip *chip, int irq_base)
> @@ -1402,6 +1461,16 @@ static int pca953x_restore_context(struct pca953x_chip *chip)
>  	if (ret && chip->client->irq > 0)
>  		disable_irq(chip->client->irq);
>  
> +#ifdef CONFIG_GPIO_PCA953X_IRQ
> +	bitmap_zero(chip->irq_level_active, MAX_LINE);
> +
> +	/* Lines enabled or left active over suspend; set by the irqchip only */
> +	if (!ret && chip->irq_level_recheck) {
> +		scoped_guard(mutex, &chip->irq_lock)
> +			pca953x_irq_level_recheck(chip);
> +	}
> +#endif
> +
>  	return ret;
>  }

Seems like some refactoring is needed to make this change clearer.

-- 
With Best Regards,
Andy Shevchenko


