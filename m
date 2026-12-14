Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255444;
	b=a69e2RrKMfwhsHzl+9Fd4mGjHOpal7uv1OIuEr1/MJypSkxO/EZUHTfAApWgcIGHHYz3
	 JoiWSQDJAWfcz7xoKTgp5jIMxuR8cJme8Ot7d0KnBYcksQFewBqgJ0mbhSJtEjSUMv/RY
	 cOYzN99tMjbyoYVs616eapR1qbl/gCmCz3w+tQL3vLBm3136GiFGcDh2ctnAvh04NqJ4t
	 XdULuhL6JwdPclfwuP/R5o9SZRkIQGPM1uNiaAl+wECR+PQdRT7eriTQwjyA4eKshgs2h
	 u9cfdXlPmfb/V1W3f+3MLRnKQjBGKzMXyd4qMI6J2007kD6arPoCDEWknXiYGYcK02g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255444;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=O2PnmsfrGG9H6GZB0IGtehF76XAnXSOeJYGVZlosC14=;
	b=G5T9in5QzTugwr4Kp1nud2mWKPHPy4J4wFFThmxj6m7lsx69rPImEQ9V6UT/2usQXHkQ
	 RwsdN0Bv7onAc9aNXjh1aC+C+RxNVlIned1XqKqcsqDWUEkrvWFJ/wjgFQ7YxaT/PH6M7
	 38WQhYD82Poshdzd4flYADcRcxfWH6LE31iXgDkLjTlweUUWDiEsNQt81hjJ6xK46UDdU
	 PbIYd/JHw9Xe9UC1bvfmtVggcePIhUkg8FOp40m1aTUCkiLV9eFnJzcBADJSuvc4LXnOs
	 K+rGKJRnS8hOWi4f1SttS6ORXdj8KHx+oPLlSYQ2bLU4bAklL83BgENdw5mR+A5wC8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="CmrfuQy/";
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99C10606A336;
	Mon, 14 Dec 2026 13:37:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99C10606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CmrfuQy/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797255443; x=1828791443;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=O2PnmsfrGG9H6GZB0IGtehF76XAnXSOeJYGVZlosC14=;
  b=CmrfuQy/kQ8+vN/q7pvDjSU43I103gVL9vS4neTNZqCDnrJZIUafd7IK
   NlN69P00T8qIZlD0gugCaWnr65OF9V2iT9dF39E4l5TuNNjWXy0KZ5IHK
   eid4wNDbPi712AGUlMUj3Pm9xSy2L75QUmpS7GmWBK8njpWFub0jWxFdo
   2jrQWl44qOHO/EqGvRnTsyjV2n5TrbMVS0M4H/TcLwlVnoKTOKjjxq4jF
   mSgSlVJ1MVL0NI5ckb054XSBzKWu91aP05jPeguN/IMAmrpX31mT4uofx
   WDjz+g9fMlju4o+CPq5hG2r2Bl8jzqmStY4k+qwHGVcq7EFrzBb2nU19j
   w==;
X-CSE-ConnectionGUID: 2oWYhN+dQZCsJBNF75HcyA==
X-CSE-MsgGUID: FhVKV3WIQ+u9YInwJsksbQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6156493"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6156493"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 05:37:23 -0800
X-CSE-ConnectionGUID: G3pirWRcRD6qfeZjgNkrGQ==
X-CSE-MsgGUID: Ow0TqcbGT/m8wRI4kPBHMQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16850998"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa009.fm.intel.com with ESMTP; 14 Dec 2026 05:37:21 -0800
Received: by black.igk.intel.com (Postfix, from userid 1008)
	id 6228C9B; Mon, 14 Dec 2026 14:37:20 +0100 (CET)
Date: Mon, 14 Dec 2026 14:37:20 +0100
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: =?iso-8859-1?Q?Iv=E1n?= Ezequiel Rodriguez <ivanrwcm25@gmail.com>,
	Fan Wu <fanwu01@zju.edu.cn>
Cc: linux-usb@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Huang Wei <huangwei@kylinos.cn>, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v5 1/1] usb: typec: ucsi: acpi: fix use-after-free on
 remove
Message-ID: <ax_xEHWVyUjWEI7t@black.igk.intel.com>
References: <20261209021812.1453332-1-ivanrwcm25@gmail.com>
 <20261211150705.2915536-1-ivanrwcm25@gmail.com>
 <20261211150705.2915536-2-ivanrwcm25@gmail.com>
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
In-Reply-To: <20261211150705.2915536-2-ivanrwcm25@gmail.com>

Hi,

On Fri, Dec 11, 2026 at 12:07:05PM -0300, Iván Ezequiel Rodriguez wrote:
> ucsi_acpi_remove() frees the UCSI instance before the ACPI notify
> handler is gone, so a late notify uses freed memory. Removing the
> handler first does not work: ucsi_unregister() waits for command
> completions that only the handler signals.
> 
> ucsi->ntfy cannot gate that. ucsi_unregister() waits for ucsi_init()
> via cancel_delayed_work_sync(), and ucsi_init() assigns ucsi->ntfy
> before the wait returns, so a cleared connector-change bit comes
> back. quiescing is private to this driver. init does not write it.
> 
> remove() sets the flag under notify_lock and drops the lock before
> ucsi_unregister(). The handler stays up: completions still run, and
> the connector number is masked off so ucsi_connector_change() is not
> reached. The handler is removed next, which flushes kacpi_notify_wq,
> and only then is the instance destroyed.
> 
> notify_lock publishes the flag to a handler already running. Holding
> it across ucsi_unregister() deadlocks: that wait is completed by the
> handler.

I think this commit message needs improvement. The whole message is a
bit confusing to me. You are for example first referring to
"quiescing" without explaining what it is, and then you are talking
about a "flag" instead of it. You also use "remove()" and "init"
instead of the full function names. Etc.

Maybe LLM would help here. Perhaps also use some other name for the
"quiescing" flag?

> Fixes: 8243edf44152 ("usb: typec: ucsi: Add ACPI driver")
> Cc: stable@vger.kernel.org
> Reported-by: Fan Wu <fanwu01@zju.edu.cn>
> Link: https://lore.kernel.org/all/20260718021142.3146566-1-fanwu01@zju.edu.cn/

Fan, do you have time to look at this patch?

> Signed-off-by: Iván Ezequiel Rodriguez <ivanrwcm25@gmail.com>
> ---
> Changes in v5:
>   - Correct the Fixes: tag. 8243edf44152 introduced the remove order.
>     f56de278e8ec kept it.
> 
> v4: https://lore.kernel.org/linux-usb/20261209014542.1358377-1-ivanrwcm25@gmail.com/

Side note. This comment under the commit message is enough IMO. You
don't usually need a cover letter for a single patch.

Thanks,

>  drivers/usb/typec/ucsi/ucsi_acpi.c | 27 +++++++++++++++++++++++++--
>  1 file changed, 25 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/usb/typec/ucsi/ucsi_acpi.c b/drivers/usb/typec/ucsi/ucsi_acpi.c
> index 9c14f93a9340..9529613d1389 100644
> --- a/drivers/usb/typec/ucsi/ucsi_acpi.c
> +++ b/drivers/usb/typec/ucsi/ucsi_acpi.c
> @@ -10,6 +10,7 @@
>  #include <linux/module.h>
>  #include <linux/acpi.h>
>  #include <linux/dmi.h>
> +#include <linux/mutex.h>
>  
>  #include "ucsi.h"
>  
> @@ -24,6 +25,14 @@ struct ucsi_acpi {
>  	bool check_bogus_event;
>  	guid_t guid;
>  	u64 cmd;
> +	/*
> +	 * notify_lock publishes @quiescing to a handler already in progress.
> +	 * Do not hold it across ucsi_unregister(): that waits for completions
> +	 * this handler signals. @quiescing itself has to stay set afterwards:
> +	 * ucsi_init() assigns ucsi->ntfy while that wait runs.
> +	 */
> +	struct mutex notify_lock;
> +	bool quiescing;
>  };
>  
>  static int ucsi_acpi_dsm(struct ucsi_acpi *ua, int func)
> @@ -289,10 +298,20 @@ static void ucsi_acpi_notify(acpi_handle handle, u32 event, void *data)
>  	u32 cci;
>  	int ret;
>  
> +	guard(mutex)(&ua->notify_lock);
> +
>  	ret = ua->ucsi->ops->read_cci(ua->ucsi, &cci);
>  	if (ret)
>  		return;
>  
> +	/*
> +	 * Keep command completions. Drop the connector number so
> +	 * ucsi_connector_change() is not reached.
> +	 */
> +	if (ua->quiescing)
> +		cci &= UCSI_CCI_BUSY | UCSI_CCI_ACK_COMPLETE |
> +		       UCSI_CCI_COMMAND_COMPLETE;
> +
>  	ucsi_notify_common(ua->ucsi, cci);
>  }
>  
> @@ -328,6 +347,7 @@ static int ucsi_acpi_probe(struct platform_device *pdev)
>  		return ret;
>  
>  	ua->dev = &pdev->dev;
> +	mutex_init(&ua->notify_lock);
>  
>  	id = dmi_first_match(ucsi_acpi_quirks);
>  	if (id)
> @@ -366,11 +386,14 @@ static void ucsi_acpi_remove(struct platform_device *pdev)
>  {
>  	struct ucsi_acpi *ua = platform_get_drvdata(pdev);
>  
> -	ucsi_unregister(ua->ucsi);
> -	ucsi_destroy(ua->ucsi);
> +	/* Leave the handler installed: unregister waits for its completions. */
> +	scoped_guard(mutex, &ua->notify_lock)
> +		ua->quiescing = true;
>  
> +	ucsi_unregister(ua->ucsi);
>  	acpi_remove_notify_handler(ACPI_HANDLE(&pdev->dev), ACPI_DEVICE_NOTIFY,
>  				   ucsi_acpi_notify);
> +	ucsi_destroy(ua->ucsi);
>  }
>  
>  static int ucsi_acpi_suspend(struct device *dev)
> -- 
> 2.43.0
> 

-- 
heikki
