Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001571;
	b=T1IJ0WSt6htP/6mSwF31A8JszI5voNMotGjNPhxkLa+CdqNPLlv2YDq7yp+Sl+Ze2I+b
	 Dsm/g2KtRI3y7xyHtzDTFmRm0TUzfhfIdZ61iaQnbotl6kpPjpfij+n3Js914zlOqG3Uk
	 3SVjtA7rScG31clP19u2nNLiOLBnZkNutno3sJ8r977TEH8zIDWzSJNjp7Ho9KDDVIMOZ
	 B9YhAyqAs7dlkzOZobgOBs7EympMeNefKEQCxlx7yVge/9I9zZMScPl7rKqy8wQhx1jd+
	 ahWmXGCgC97ZfeN3BeOhxQ2G/XWuUy+eoUPyPHWABagO/0f70T0kLBc4UhoiURGtqqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001571;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=f4p1XfgE729zSXbSQtWdgySYfBHjs1SuJclg6JLJwe4=;
	b=olB0ktxCm66bEd41ktfrlxMNFrUdr9QEWUvUkQ1ynOiy+7lhOCkD0zD9YX8BlyiEeK+s
	 VZXHaqQ9HGMSp0Xe9T0NSZDVwiv1TLm20yF4WRXc3xVM6cz0ZZC8wNvxZaBxuf4dT+/ZC
	 rZuuChfhMUMxaFcnLWcitxtiws/CW+6Y2XafOBoKmKfYuMtjw0bheRHhmb4ZbNrPi2qJr
	 Nae8zG6qzWpKVBHjNLRIG6k35ythA7cVT4tjkbgYItLmDvEkvVW/Qdh/s5j8HV6NKpRST
	 kBoBHJ96+cS/4pAvLC7rF4jGHwQ8ZbnQoU+w6SnTyn4RGl8/JS1zI1T+izvRcXyXYRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jPDouWYi;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F257606A31D;
	Fri, 11 Dec 2026 15:06:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F257606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jPDouWYi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797001571; x=1828537571;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=QVyipKJb1UOCWftAQJjYAZhAkRqjXG2rzHNWcwO/PKE=;
  b=jPDouWYiw+euAKRPUi7fZjK6FAAGX6AxK805tks1zr1F20EVsIegXCeP
   1o4opWRxkwMEAlqNyQ2pPfIcHMl56rlOnEwUlqxIZIBhqd8Enk5ehVTN5
   XwXF/mRVuDfKbFhXEEPEgSVNDrJBViDLVMKnPuaAfA9tCXpsU/xfvrSRr
   uRivyoJqRwx/I+PIGtGqh5VJYDHOyFh+4iAbB00c4GLWbacuhbVMNiltb
   tT0fwdsL3jRmxv1X1SMkYVhHelcCl6OxU2aAQd41iXRaVCU+n9/oR+7DC
   IoTQMEjB0QFrUO6h4y87h2xg+ZwrpvQEDt3OFXpA63V26xVT4o9tMzO97
   A==;
X-CSE-ConnectionGUID: MkGimbC+Qpqcn70+WSR/ig==
X-CSE-MsgGUID: Hth+TerbS02m7B/fd8rgCg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="105241"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="105241"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 07:06:10 -0800
X-CSE-ConnectionGUID: M18UHX1fQRyimQzFvysn5A==
X-CSE-MsgGUID: U3nrJRfVSLSoVjTXyovbYg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="17849246"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.215])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 07:06:06 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Fri, 11 Dec 2026 17:06:02 +0200 (EET)
To: Lee Jones <lee@kernel.org>
cc: Mark Pearson <mpearson-lenovo@squebb.ca>, 
    "Derek J. Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>, 
    Hans de Goede <hansg@kernel.org>, platform-driver-x86@vger.kernel.org, 
    LKML <linux-kernel@vger.kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH 08/10] platform/x86: lenovo-yogabook: Request IRQ after
 yogabook_probe()
In-Reply-To: <20261207175250.1097664-9-lee@kernel.org>
Message-ID: <febbb75d-5b43-41c2-5697-9783991adaed@linux.intel.com>
References: <20261207175250.1097664-1-lee@kernel.org> <20261207175250.1097664-9-lee@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Mon, 7 Dec 2026, Lee Jones wrote:

> yogabook_pdev_probe() requests data->pen_touch_irq before calling
> yogabook_probe(), which initialises data->work.  If the interrupt fires
> before yogabook_probe() runs INIT_WORK(&data->work, ...),
> yogabook_pen_touch_irq() calls schedule_work() on an uninitialised
> work_struct.
> 
> Call yogabook_probe() before requesting the IRQ and unwind with
> yogabook_remove() if request_irq() fails.
> 
> Fixes: 6df1523fa0b7 ("platform/x86: lenovo-yogabook: Add platform driver support")
> Closes: https://sashiko.dev/#/bug/linux-6e425505-27f9-4ff2-a77c-95aac646b6f5
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>  drivers/platform/x86/lenovo/yogabook.c | 16 +++++++---------
>  1 file changed, 7 insertions(+), 9 deletions(-)
> 
> diff --git a/drivers/platform/x86/lenovo/yogabook.c b/drivers/platform/x86/lenovo/yogabook.c
> index 102f078f168d..877cf9c07fce 100644
> --- a/drivers/platform/x86/lenovo/yogabook.c
> +++ b/drivers/platform/x86/lenovo/yogabook.c
> @@ -496,24 +496,22 @@ static int yogabook_pdev_probe(struct platform_device *pdev)
>  	}
>  	data->pen_touch_irq = r;
>  
> +	data->set_kbd_backlight = yogabook_pdev_set_kbd_backlight;
> +
> +	r = yogabook_probe(dev, data, "yogabook::kbd_backlight");
> +	if (r)
> +		goto error_put_devs;
> +
>  	r = request_irq(data->pen_touch_irq, yogabook_pen_touch_irq, IRQF_TRIGGER_FALLING,
>  			"pen_touch_event", data);
>  	if (r) {
>  		dev_err_probe(dev, r, "Requesting pen_touch_event IRQ\n");
> +		yogabook_remove(data);

Should be in the rollback path, not here.

>  		goto error_put_devs;
>  	}
>  
> -	data->set_kbd_backlight = yogabook_pdev_set_kbd_backlight;
> -
> -	r = yogabook_probe(dev, data, "yogabook::kbd_backlight");
> -	if (r)
> -		goto error_free_irq;
> -
>  	return 0;
>  
> -error_free_irq:
> -	free_irq(data->pen_touch_irq, data);
> -	cancel_work_sync(&data->work);
>  error_put_devs:
>  	put_device(data->dig_dev);
>  	put_device(data->kbd_dev);
> 

-- 
 i.

