Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001599;
	b=vE6Mi/ZOUtA5uFLK5xB34Ja8FyQlLE25jR+NEwu5QN8O2aaFI2vQO0YixdX/m9qvGHQq
	 Y/elNiuoxCM5E9bpOp00qtD+NG0O1+1a9ub07sXXO2HWv/aMj/13SpNmEBJn3/vKms/xk
	 nWeAmoxk9dXoKhqNnqxpPY77HmkDrMksrPx8nngE+XDa0CEvrB0CSIGJQjNpFN9luaa2L
	 stfCvX8S/f9Un71JhhTulgbcnD6U4H2fhoyasRbeC1jNyj049kwOxepBi1AVkm8F8PTvz
	 7kSpY61Bd5V1DvzzJ3j7vcUXh/3/x+qfKTAZkdfDicJH7N0kECNlia7lexqIXayS81w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001599;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=mkn8L56/A24tLKySagZo3m0aUxvpA3mQMLWJhJCc0+w=;
	b=nLp4psHwulxLn2JqToTJVCf1P+s/8in66Ua7Cj0ly2Rj3DI7C0/tgG7a5tTilSvFIzEk
	 lA7+A0WlCoITxbzcis81WewJ7hF9ptSRxK3OUQM7QPQv1Kfi7JA8mn7s7Rz8n5dGmKoZH
	 Uu3rm/Z/v3I7LLMiampAAp41cfjK3C7R2I6l6yMORgeC8utLGxgPJ+JdYNAcqyXT5x95f
	 na13A1WQUSm1qWabIgJSx+cNmPiIvrIeqa4oMfepGGN/Jy/a3bcIsd8BP4lfnwcbm0C7r
	 UGbhsvsDC0qQKcVJl5gweXzJFt01ibu0bOxZRZy8/n+MR7xqmvcGRNNrqGLz2RzNgpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S5nx6vbG;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29581606A329;
	Fri, 11 Dec 2026 15:06:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29581606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S5nx6vbG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797001599; x=1828537599;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=mkn8L56/A24tLKySagZo3m0aUxvpA3mQMLWJhJCc0+w=;
  b=S5nx6vbGKIAgftXIpujgOhOknfGwdGLzCYc4NyNddgPiWfH5u5IK2nIH
   dKxm8JhfsX8vbxgdhVP41OTzFSt35iXzt0ZcsTeMIlpux3lmH7IdyUke7
   zA4lcSpnSal3L+K7vRoC3zPkagnktEBbOnwYziZS0xdzHGifU85WvFvTo
   8ynca3OALydOeSWeT/MwUoW9meKRrghxfR9Y+Wz+EaFp4328+kkhfV5De
   1mpq77zjckxw0HuMT/3CDrSRTE5IgNYoHbMTrQUveJhFcrGcuSQPCXVPB
   bz6pwNvQAfuWtZNrT7XldGEWVP8u8I1o/jE9dslb+JXJLe6zOOT38UGtO
   A==;
X-CSE-ConnectionGUID: /NaArO4nSzGKWlWFG3OOuA==
X-CSE-MsgGUID: mqjBKZ1YRYy3g2zDnJL02A==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6097450"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="6097450"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 07:06:38 -0800
X-CSE-ConnectionGUID: B6mbpO19TKOzFRE5GQ7IJA==
X-CSE-MsgGUID: 2N88BmZgQbiK+MPA8g3YeQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="16052990"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost) ([10.245.244.222])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 07:06:35 -0800
Date: Fri, 11 Dec 2026 17:06:32 +0200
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
Subject: Re: [PATCH v3 1/6] gpio: pca953x: Don't wait for the IRQ thread
 under i2c_lock
Message-ID: <axwReOHVfbXb35LH@ashevche-desk.local>
References: <20261211-pca953x-level-reenable-v3-0-5faa8dccbddb@flipper.net>
 <20261211-pca953x-level-reenable-v3-1-5faa8dccbddb@flipper.net>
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
In-Reply-To: <20261211-pca953x-level-reenable-v3-1-5faa8dccbddb@flipper.net>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 11, 2026 at 12:39:32PM +0400, Alexey Charkov wrote:
> pca953x_save_context(), and pca953x_restore_context() when the register
> sync fails, call disable_irq() with i2c_lock held. disable_irq() waits for
> the interrupt thread, which takes i2c_lock to read the inputs, so an
> interrupt that comes in between the two deadlocks suspend, or a resume
> that fails to sync the registers.
> 
> Disable the interrupt before taking i2c_lock on suspend instead, and
> enable it on resume only once the registers are synced, so that a failed
> sync leaves it disabled rather than disabling it again. It still stays
> off for as long as the regmap is cache-only, and a still-asserted
> interrupt cannot keep the thread spinning on unreadable inputs before a
> failed resume disables it.

...

> -	guard(mutex)(&chip->i2c_lock);
> +	scoped_guard(mutex, &chip->i2c_lock) {
> +		regcache_cache_only(chip->regmap, false);
> +		regcache_mark_dirty(chip->regmap);
> +		ret = pca953x_regcache_sync(chip);
> +		if (!ret)
> +			ret = regcache_sync(chip->regmap);
> +		if (ret) {
> +			regcache_cache_only(chip->regmap, true);
> +			return ret;
> +		}

So, this can be written in more traditional pattern

		ret = pca953x_regcache_sync(chip);
		if (ret) {
			regcache_cache_only(chip->regmap, true);

First question: do we still need this since we don't call disable_irq()? Is it
just to restore from previously marked dirty cache?

			return ret;
		}
		ret = regcache_sync(chip->regmap);
		if (ret) {
			regcache_cache_only(chip->regmap, true);
			return ret;
		}

And second, with this, better to split the whole body to a helper and call it
here as

	scoped_guard(mutex, &chip->i2c_lock) {
		// find the better name
		ret = pca953x_restore_regcache(chip);
		if (ret)
			return ret;
	}

> +	}

...

>  static void pca953x_save_context(struct pca953x_chip *chip)
>  {
> -	guard(mutex)(&chip->i2c_lock);
> -
>  	/* Disable IRQ to prevent early triggering while regmap "cache only" is on */
>  	if (chip->client->irq > 0)
>  		disable_irq(chip->client->irq);
> +
> +	/* Only now: disable_irq() waits for the IRQ thread, which takes it */

s/Only now/Lock now/

> +	guard(mutex)(&chip->i2c_lock);

+ blank line here.

>  	regcache_cache_only(chip->regmap, true);
>  }

-- 
With Best Regards,
Andy Shevchenko


