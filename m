Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262651;
	b=jpJ62zNVZM6oD7CdtAz1ZGhD3fjgWDS3lXHH9Bf7ZOvSX6/GRFhF7a04q2ukoMPpXt5E
	 xe1z2wJ/8Ynsn6JOiziHMeEesl4lRREfWXvvJ5127Fe/QDsVPiIi5arX0vZWDqHwYPTil
	 j41QLNrP5RmBBZ1d0Zdy8jSakvyiLS/1MF6g5GNh/j0F+oNWO4xutj08pADsOiVfRRKNm
	 imYv5MR9pX9vwi5gzFr1fw7rm3PTQNFK2EQ5cIt/x8PQpf5WxY9ECocszXJH54JQCxNa3
	 rjWj9HoejMfnc05yW3hcj2bBdtogpWvzGIVqxAoFXuRqcd8NWbPR4cau60FDgJhfV3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262651;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=V0T5dW04YFoPD3yMT2beIHcytcPfWosqmjWF3mP2IhA=;
	b=M2HFBqUrUyH9uS4NVSQ2AUOrLzmX2qEy8KprMwXiDH6QM1EOqwDdIrXMPl7kxvIgN5Kj
	 GGnJn4k868kYBbWDYFWxPdy221Pe0Qwj/30bCCDqKKrv66pdDQcYTN7Mbej/9hjwFEbAB
	 5kUg5ho0ee5nAphyVc4UACMDVDSW2B9Cl8DZbEKGXflXb1gRsRGchlAc6fiqEaWN6g98Q
	 powKIu3Pxqz+SiiaoX/NkfPIMEPYx20V5zbwF6/c5bVM2GAmdeeJjDDI5PIbUK2/2ceLV
	 Vnr2Dp0mnSZC3D+Cpm0eRUjA7s/KbZ2wQg9f5I2Dxz0rdJzssjXamjBXXX1B9qXZKqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mY33S5va;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EAF8606A31D;
	Mon, 14 Dec 2026 15:37:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EAF8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mY33S5va
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797262651; x=1828798651;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=x2P9FMshQvTZnfdmXlIrpLYtdOYoVOTsCwU15JNE+X4=;
  b=mY33S5vaEFMs1HxFHuZRE6mUgEGUJIHCt8GPznwJdRKxq3NXHk9wujeF
   PjBrwhtUGc+brCz+yEapSwGcBaa0yUrWWbDj+rLq5MChDNpTOE05CIAMg
   GPThEXCByyXB+nZYPJGfOG7Hw/03ujbCPwiBd+MsTXASCOJEsQ7WDaRwc
   zJvBZ51Ri+03DpvhiTFpQWDmcbzGZjK/G/dKRnoEe+c0EIVbGPMbd6lzs
   TBh96R+EonyA74Agw1PIKjzIEsQal1ohya6m0C0JPNCRaIbnbzx65J3RA
   m4YIRMbF8smWEqvu4JuqAJxoehWUabfOWcikGKWwKLtV6mpY85EwRT4WN
   g==;
X-CSE-ConnectionGUID: llU7VqTAT2iFVRmvmCeQhw==
X-CSE-MsgGUID: Zbi8ttAIRcGoAhpJiquv4A==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="593201"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="593201"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 07:37:30 -0800
X-CSE-ConnectionGUID: FWha1gzYRLSh16yYI4uw8A==
X-CSE-MsgGUID: ZBBrv+MMRpKOz3ScEafxqQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="18327669"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa012.fm.intel.com with ESMTP; 14 Dec 2026 07:37:29 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id BFB259B; Mon, 14 Dec 2026 16:37:27 +0100 (CET)
Date: Mon, 14 Dec 2026 16:37:27 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: Ziheng Wei <zihengw03@163.com>
Cc: Andreas Noever <andreas.noever@gmail.com>,
	Mika Westerberg <westeri@kernel.org>,
	Yehezkel Bernat <YehezkelShB@gmail.com>, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] thunderbolt: hold sg->lock across attach/detach in
 tbstream_dev_make_group()
Message-ID: <20261214153727.GV210128@black.igk.intel.com>
References: <20261212040229.44424-1-zihengw03@163.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212040229.44424-1-zihengw03@163.com>

Hi,

On Sat, Dec 12, 2026 at 12:02:29PM +0800, Ziheng Wei wrote:
> tbstream_dev_make_group() drops sg->lock after adding sdev to
> sg->dev_list and then calls tbstream_dev_attach_stream(sdev, sg)
> unlocked, unlike tbstream_group_attach_stream() and
> tbstream_group_detach_stream() which hold sg->lock.
> 
> Without sg->lock, tbstream_group_detach_stream() can concurrently detach
> and release sg->stream and sdev->stream while tbstream_dev_attach_stream()
> is reading sg->stream or dereferencing stream->svc in
> service_update_properties() / tb_service_properties_changed(), causing a
> use-after-free. Similarly, the misc_register() error path calls
> tbstream_dev_detach_stream() before acquiring sg->lock.

tbstream_dev_attach_stream() first takes reference to stream and
specifically uses that reference to access it. Even if
tbstream_dev_detach_stream() somehow was run in paraller, we still have the
reference so I don't see how that would cause use-after-free?

> Hold sg->lock across both list_add_tail()/tbstream_dev_attach_stream()
> and tbstream_dev_detach_stream()/list_del() in tbstream_dev_make_group().
> 
> Found by LLM-assisted static analysis. Compile-tested on x86_64.

Okay but things like this, it would be good if you could actually trigger
it, and then verify that your fix actually fixes it, and does not cause
unintented side-effects.

> Fixes: 6db21d817b43 ("thunderbolt: Add support for USB4STREAM")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ziheng Wei <zihengw03@163.com>
> ---
>  drivers/thunderbolt/stream.c | 11 ++++++-----
>  1 file changed, 6 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/thunderbolt/stream.c b/drivers/thunderbolt/stream.c
> index 4f9a57b77..dc3e8412b 100644
> --- a/drivers/thunderbolt/stream.c
> +++ b/drivers/thunderbolt/stream.c
> @@ -1667,10 +1667,10 @@ tbstream_dev_make_group(struct config_group *group, const char *name)
>  
>  	config_group_init_type_name(&sdev->group, name, &tbstream_dev_type);
>  
> -	scoped_guard(mutex, &sg->lock)
> +	scoped_guard(mutex, &sg->lock) {
>  		list_add_tail(&sdev->list, &sg->dev_list);
> -
> -	tbstream_dev_attach_stream(sdev, sg);
> +		tbstream_dev_attach_stream(sdev, sg);
> +	}
>  
>  	sdev->misc.name = kasprintf(GFP_KERNEL, "tbstream%d", index);
>  	sdev->misc.minor = MISC_DYNAMIC_MINOR;
> @@ -1678,9 +1678,10 @@ tbstream_dev_make_group(struct config_group *group, const char *name)
>  
>  	ret = misc_register(&sdev->misc);
>  	if (ret) {
> -		tbstream_dev_detach_stream(sdev);
> -		scoped_guard(mutex, &sg->lock)
> +		scoped_guard(mutex, &sg->lock) {
> +			tbstream_dev_detach_stream(sdev);
>  			list_del(&sdev->list);
> +		}
>  		/* Calls tbstream_dev_put() */
>  		config_group_put(&sdev->group);
>  		return ERR_PTR(ret);
> 
> base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
> -- 
> 2.43.0
