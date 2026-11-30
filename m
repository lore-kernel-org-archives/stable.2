Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796026969;
	b=fByFCkucwPDUcg404s03tgQsq/DopUYSUY5vdNjwvfIGwgRKB7vGt9lAG5tl+/dOuqkS
	 oRsWAjp0Ri+OA95w0icwU86GzGbj1UbjJQkee5OnHY4de+daz3aNr6CIGV8OMzHDAXQgG
	 y31JCACrlbMI+COA3fkA0NINWy8A6lQWTHYrKJhbuPzUASG7TitrU7WvdKC6EHSRI60KF
	 2SHbUDYb0icmVbkPt2MNbMjb49KYBKmv7oNv3KhPNT0/N6NbX7dqFfH/C8/OmaUz4MpkE
	 rtd4mUaRc1YBPRQOhfCh5cCZqT064sBAtfhhlGFsjW/KGWLv6d9ftiG4BB300ZCaUyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026969;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:
	 Organization:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=B/IfRxx1lbGTtkyVcuuIQo4sfWtk1nOYO8HRfLremso=;
	b=h2/0QrTeHOSL169fzV4T9G+b9zWayvvZPZghYvaeEyHF1cnihzjaWRd8zp+m8O230bm0
	 OfLdNmEPoAJ8vGzHl3lTV61P+UFrXcvqDFB3LsfX/bptUmOxjpeFkd+zb3jomJ0m9Kabf
	 GdIjF6ieahQZabFEG1ajWqJQFWNpyxphmXM1TTylCPohDDJGsDLVE1gfx/DbHTck7rpA4
	 d3gEsnVe2QgzDtz4Etm6UMNJ781CjKGxNLKwiEEYoX2Nb4LhAJfH6Mi3QBYr4dHKxRj61
	 snTmVyl34Hg6wLyUsj9pLPrTLueJaZjbheqKHlZMKuc2sdh3rqr+MOEXBrT9jgxbthQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gAHpBMMq;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC160606A320;
	Mon, 30 Nov 2026 08:22:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC160606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gAHpBMMq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796026969; x=1827562969;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=B/IfRxx1lbGTtkyVcuuIQo4sfWtk1nOYO8HRfLremso=;
  b=gAHpBMMqqjz/L8R3GXan7IIQBRLP6BILhSNbvxbJDooL5+3WrH59ZpJI
   lnUHU/x90zUrdPjKg7H/fqgL/84VxREMjxnbxHAm1wPTLVfk3h3yhzpLd
   f+Of2d08iRWtbYPLMsKwhbXzoWr4konJj4TLpuDWj86HA18bkYbiLksbQ
   DprdY3CwDO0kSp9nGQpfi/k6szWDzyArBblNit+rXmBCGo2cYw0/xXErO
   vLqyOdgpWvVz8NWv3pEZauvsClU3Sn/oaUTdBMDXwpJ+thrBab+svuk5A
   vI/9tU6f2rlY+YfwtUKBEIGhiULxzS3p9yF9Z38/GP1pOcrnmI5tFsdxD
   Q==;
X-CSE-ConnectionGUID: 2s/4Kz2kQu2XpwoJY0WFUg==
X-CSE-MsgGUID: InmFPwWMTnioN/zf6JTuRA==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4726493"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4726493"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 00:22:48 -0800
X-CSE-ConnectionGUID: shnhQvoCRkGITVCIfk4p3A==
X-CSE-MsgGUID: eQnw3+CmQ/OaKRYoTv+kwA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="13404673"
Received: from mkosciow-mobl1.ger.corp.intel.com (HELO kekkonen.fi.intel.com) ([10.245.244.62])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 00:22:46 -0800
Received: from kekkonen.localdomain (localhost [IPv6:::1])
	by kekkonen.fi.intel.com (Postfix) with SMTP id 83EB411FBCC;
	Mon, 30 Nov 2026 10:22:54 +0200 (EET)
Date: Mon, 30 Nov 2026 10:22:54 +0200
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6 krs, Bertel Jungin Aukio 5, 02600 Espoo
From: Sakari Ailus <sakari.ailus@linux.intel.com>
To: Sun Xiaoyi <sunxiaoyinjust@163.com>
Cc: linux-media@vger.kernel.org,
	Michael Riesch <michael.riesch@collabora.com>,
	Gerald Loacker <gerald.loacker@wolfvision.net>,
	Mauro Carvalho Chehab <mchehab@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH] media: i2c: imx415: Report the supported frame size in
 set_fmt
Message-ID: <aw0yXtaPyib4Y3D9@kekkonen.localdomain>
References: <20261128151301.e2e2826046a249b1-1-sunxiaoyinjust@163.com>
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
In-Reply-To: <20261128151301.e2e2826046a249b1-1-sunxiaoyinjust@163.com>

Hi Sun,

On Sat, Nov 28, 2026 at 11:13:01PM +0800, Sun Xiaoyi wrote:
> The IMX415 driver enumerates a single frame size of 3864x2192 on its
> source pad. However, imx415_set_format() copies the requested width and
> height into the pad state. A request for 641x481 therefore succeeds,
> and a subsequent G_FMT reports 641x481 for either TRY or ACTIVE.
> 
> Use the same pixel array dimensions as imx415_enum_frame_size() when
> setting the pad format. This keeps the negotiated size consistent with
> the only size the driver advertises.
> 
> For the test on my RK3568 board, I chose to compare the same eight
> requests on the IMX415 source pad before and after the fix. The sensor
> wiring and power configuration stayed the same.
> 
> Before the fix, TRY and ACTIVE both returned the requested dimensions
> for all six requests with non-native sizes. With the fix, all eight
> requests returned 3864x2192 with MEDIA_BUS_FMT_SGBRG10_1X10 in both
> states.
> G_FMT on two independently opened file handles confirmed the result.
> Testing covered format negotiation only. No frames were captured.
> 
> Fixes: 14cd15e7a1e2 ("media: i2c: add imx415 cmos image sensor driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Sun Xiaoyi <sunxiaoyinjust@163.com>
> ---
>  drivers/media/i2c/imx415.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/media/i2c/imx415.c b/drivers/media/i2c/imx415.c
> index 7bb27bdf1446..31527794f846 100644
> --- a/drivers/media/i2c/imx415.c
> +++ b/drivers/media/i2c/imx415.c
> @@ -1029,8 +1029,8 @@ static int imx415_set_format(struct v4l2_subdev *sd,
>  
>  	format = v4l2_subdev_state_get_format(state, fmt->pad);
>  
> -	format->width = fmt->format.width;
> -	format->height = fmt->format.height;
> +	format->width = IMX415_PIXEL_ARRAY_WIDTH;
> +	format->height = IMX415_PIXEL_ARRAY_HEIGHT;

This isn't quite right still: the driver supports several different output
sizes, which it selects from at probe time. There are probably other bugs
related to this in the driver, too.

>  	format->code = MEDIA_BUS_FMT_SGBRG10_1X10;
>  	format->field = V4L2_FIELD_NONE;
>  	format->colorspace = V4L2_COLORSPACE_RAW;
> 
> base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
> 

-- 
Regards,

Sakari Ailus
