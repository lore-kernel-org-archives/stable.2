Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829201;
	b=zXM8LJRWdnT0r49M8DP6S/T3OGRGGyo38H5r3ITdOE0VJg2Ve7e48FIHTeTmt0Thufxy
	 HkbMrGNcAAIG5CCC/tccTkxYfSPns/H6PX4/ZUJ0XjE+5bsQHIwiPYPUJKHEIE1jEF87r
	 1szcibTq+fq0v6e3TkTpo+Bs7mUiJoXMCdaZAcGkJPmtm4185M8/9A+JU8UuxRVOxHe5o
	 /siZ+3SNm6Ix8BgVfBw1gtt/5vdhpzA/yBuwQrDJWeUOd2dTp5BUDcKgPhjPjPRz2E0R3
	 3u9YGe6Gx16BW1l+N20klqJJpnq5aVmvS1lUjAVIl+aH8Zgb61kPi+df+O9dvBZChpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829201;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=vh5CzQPcKaWnTrIswYkxQRAjYS9QCE2Ohh8SGHCYWwM=;
	b=33tUkc2CSvMSaLYOvH/ZKXy8RlINcFmz43BVaZ5u9mguavI3YLvEitD/AQyMuNwYnt4O
	 XP5mm6CyujzVyaKZHqD5Dlqcyz7vhwYS6ZD9LD9eirjPtlhM7cURqjmNKnjwpQSm/E0b1
	 9YxIVPPJTKOJvQTPigxEU6zt35MG8NBQghcqfdZGNkbkOs9OoNLR6eKQD1QuNC5+kq1L1
	 /P7EQDmSLxI9b3C8m5t7AfimUuwz5Hryoxvu1u+N/QLJ5gutPpDokLIIH4pcQVaPwNsgx
	 /GvvXjG/wlMlaxoQeCVW4FTATmD6ECjB1UxxzSTYYiwH5iG6FM/MqtyV5Jp8BnQP1jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=F5X0d+wB;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4F46606A31D;
	Wed,  9 Dec 2026 15:13:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4F46606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=F5X0d+wB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796829201; x=1828365201;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=vh5CzQPcKaWnTrIswYkxQRAjYS9QCE2Ohh8SGHCYWwM=;
  b=F5X0d+wBsURe/QkOdFx5M49RAW3yCjRy6gYoFPzuavsrHksn5LMOD7it
   pt/d0sCP3KWyRU1FYvm1CdYyzooflZhuch6DMMU/+byPaYJNsHomh8ye5
   PVZ+YMRqgoZbNusNK8nk+eBH3twP+uccxo0bSCjB/wY7b8Ypd+wdKv/n6
   7VLFWIAsxXNtsotwwgDqdChJh6taQJlQjlNx40CpfbH7bvSwt/5DNqXOm
   y3uECGbSdrl4GhnC5OD6VqVSWXWNkZyDK3HC3mCBoIjw8jtEC8rdEpA2g
   kE5lalpxhHHpHZRur6aKZGZWyoL+r7NyyktrYWBIIHpvxZGo4fMoi4+oj
   g==;
X-CSE-ConnectionGUID: wBAiholzRe+veFTqbD8QNg==
X-CSE-MsgGUID: NRrkXYu8Tm+9Zc7+0EFpIQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5721231"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5721231"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 07:13:20 -0800
X-CSE-ConnectionGUID: iWuXSAL0TNmmXQ4w0ZHHng==
X-CSE-MsgGUID: ON9+n1tdQv6A5cb8A3WAaw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15254013"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.67])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 07:13:17 -0800
Date: Wed, 9 Dec 2026 17:13:15 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Alexey Charkov <alchark@flipper.net>
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Potin Lai <potin.lai.pt@gmail.com>,
	Emanuele Ghidoli <emanuele.ghidoli@toradex.com>,
	bui duc phuc <phucduc.bui@gmail.com>, linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 1/2] gpio: pca953x: Don't wait for the IRQ thread
 under i2c_lock
Message-ID: <axlwCzshsLmEfqYA@ashevche-desk.local>
References: <20261209-pca953x-level-reenable-v2-0-cc0431b9484c@flipper.net>
 <20261209-pca953x-level-reenable-v2-1-cc0431b9484c@flipper.net>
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
In-Reply-To: <20261209-pca953x-level-reenable-v2-1-cc0431b9484c@flipper.net>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 09, 2026 at 03:37:08PM +0400, Alexey Charkov wrote:
> pca953x_save_context(), and pca953x_restore_context() when the register
> sync fails, call disable_irq() with i2c_lock held. disable_irq() waits for
> the interrupt thread, which takes i2c_lock to read the inputs, so an
> interrupt that comes in between the two deadlocks suspend, or a resume
> that fails to sync the registers.
> 
> Disable the interrupt outside i2c_lock instead. It still stays off for as
> long as the regmap is cache-only, and should the thread run on the
> restore error path before it is disabled, it only finds the inputs
> unreadable.

Can you use disable_irq_nosync()?

-- 
With Best Regards,
Andy Shevchenko


