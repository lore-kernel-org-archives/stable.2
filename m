Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257505;
	b=NH8tkROXgjRjK8yfNzwXX9EUB6O6kYKFwHGZ/UQed6eRKSylGVbO9Wy53+NrO6t92ZyY
	 UpOeZjoEYfgh+5/rq8DdLItO+93xYjxbP10K50xVyM1DLONh0P93LCFtUADpfPXGxYuvr
	 v+eYQCQ3t6HxDnWY2/o6guukiXnjh4yySkaQbkHQRQfHuzpIfFbRAbFKL75dX89KGdxY9
	 JsQED9gkNtk7n8p6MaqCIbPgfqrg0ZI2AU65R+p9JJdBsmoMvGdeDb3UO1/ulgwF/f56j
	 HuJ7Q9pdeUZxKwKGiWtBKL8Ikt6IjfIyajX4aBdSCBoWb8c/TExqqywbHRB30fyUjEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257505;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=P1BoxoJdNBYRusVEjop2kfaDRUtLAj8nYlTm8HeX55I=;
	b=wpMcUtiuyWSSHDOep+IApf17hcDLKFRkhw4bgdRjgX9PXFIObvriUgY3JwuHvW55we4H
	 sAPfGckmqR6E0cVpw4mQ/bR6Hbf1StLZ8ATEgcxz3ebwlnr4G5b3e0CKyyXUJpHanUD/u
	 75wMZY1kS2VIOSc4P9UuHKZLI3cTuA94tvKjPFWeRShe/qCQyqmsjqlcZFW+08Om9kYe4
	 3IKV93m1BuDyiWMOmWr+u6SIkXzGtCnX1UqJZpJVTLpifsdlBJJmHYsWr07oXekMkFShg
	 Qgd/RqjqS0VTy+H/WSQ4YG2EiIUlqFgJP4G4N4Pr3855eGMP5wHeTbuo8Nhlpt3nC0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Uw9rDV0b;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73966606A329;
	Mon, 14 Dec 2026 14:11:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73966606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Uw9rDV0b
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797257505; x=1828793505;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=P1BoxoJdNBYRusVEjop2kfaDRUtLAj8nYlTm8HeX55I=;
  b=Uw9rDV0bNweW4dnIGqMKatQINqJqVzSl9sRTrSCFmvUaBQSMOLA7tjqk
   +RV/C/QcYeqWzXWY7tH3lejiosWG+MsVUV48gzwKfrS85xy3Sl1HZXrFa
   7yaMJjbBHKvYUY9LMBccqazy4ahn0fLqejAfRRoHsa36X1ST0TIaatysW
   Ft679opzvJHgqUnh41J2+vtWjVdSnpVKJLpWU09pSWbhEbvohDbdnJQDm
   hGZTJJc73Z6uA06hHAs5BJjENElr6XNfvzFeG56W+hKIg7OMmPVWOpLEb
   0iWV0L+RyS7hOqs6D84LhBU93Mu6w9r8uTdTy1bqQg2bZu+zXUuXqOkHJ
   A==;
X-CSE-ConnectionGUID: cZ733f1GT6ydGhq0Tp/oRg==
X-CSE-MsgGUID: pRgcWuh7TkCfqnCNh7/HKw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6169515"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6169515"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 06:11:44 -0800
X-CSE-ConnectionGUID: 6NsgwFW6Ti2qpZYXsuV49w==
X-CSE-MsgGUID: 7CiufrMfRPO+j0YKHHpRhA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16860052"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa009.fm.intel.com with ESMTP; 14 Dec 2026 06:11:42 -0800
Received: by black.igk.intel.com (Postfix, from userid 1008)
	id 3DA889B; Mon, 14 Dec 2026 15:11:41 +0100 (CET)
Date: Mon, 14 Dec 2026 15:11:41 +0100
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: Max Andreev <drunkbatya.js@gmail.com>
Cc: Badhri Jagan Sridharan <badhri@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	stable@vger.kernel.org, linux-usb@vger.kernel.org
Subject: Re: [PATCH] usb: typec: tcpm: clear vbus_charge after FRS
Message-ID: <ax_5HRfYHgftrUyg@black.igk.intel.com>
References: <20261210111741.79633-1-drunkbatya.js@gmail.com>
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
In-Reply-To: <20261210111741.79633-1-drunkbatya.js@gmail.com>

On Thu, Dec 10, 2026 at 11:17:40AM +0000, Max Andreev wrote:
> On FRS TCPC stops sinking and starts sourcing VBUS by itself.
> TCPM finds out about it through the TCPM_SOURCING_VBUS event
> and sets vbus_source, but nobody sets vbus_charge back to false
> and calls power_supply_changed().
> 
> This is another part of the same problem as commit 863c74a0a63c
> ("usb: typec: tcpm: fix missed frs_sourcing_vbus() call during FRS").
> On FRS TCPC switches the power role on its own, and TCPM needs to
> update its state to match. That commit lets the TCPC driver know about it,
> while this one fixes TCPM's own sink flag.
> 
> The port's power supply still reports being online with the old
> voltage and current, even though the port is now sourcing power.
> On Pixel 11 Pro XL the charging session is not closed and the
> battery defender state is not reset, this makes charging throttle
> after the next attach.
> 
> Clear vbus_charge together with setting vbus_source.

I'm not sure I understand everything, but let's wait for comments from
Badhri. The change looks very straightforward.

Thanks,

> Fixes: 8dc4bd073663 ("usb: typec: tcpm: Add support for Sink Fast Role SWAP(FRS)")
> Cc: stable@vger.kernel.org
> Signed-off-by: Max Andreev <drunkbatya.js@gmail.com>
> 
> ---
> I'm also not test theese changes on mainline, but tested on Pixel 11 Pro XL vendor
> kernel 6.1 with the same vbus_source and charge handling flow as in mainline.
> ---
>  drivers/usb/typec/tcpm/tcpm.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/usb/typec/tcpm/tcpm.c b/drivers/usb/typec/tcpm/tcpm.c
> index b95946d42162..c966138dedfa 100644
> --- a/drivers/usb/typec/tcpm/tcpm.c
> +++ b/drivers/usb/typec/tcpm/tcpm.c
> @@ -7194,6 +7194,10 @@ static void tcpm_pd_event_handler(struct kthread_work *work)
>  			    port->state == FR_SWAP_SNK_SRC_SOURCE_VBUS_APPLIED) {
>  				tcpm_log(port, "sourcing vbus");
>  				port->vbus_source = true;
> +				if (port->vbus_charge) {
> +					port->vbus_charge = false;
> +					power_supply_changed(port->psy);
> +				}
>  				_tcpm_pd_vbus_on(port);
>  			} else {
>  				tcpm_log(port, "Discarding sourcing vbus! Invalid state %s",
> -- 
> 2.47.3
> 

-- 
heikki
