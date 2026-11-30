Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796029534;
	b=J6ajmbls18vepQa4DRPHftZLD1ujvnULgohXMGZypPJ8DthQwQ0wxFV/WbrAU814QSVP
	 uOUatjAqtYwdVhOFAqzSiAvSKax5pS2Xol5P5XAZ6FuN82QYHn+yxyaIv2qgBCnQlMk2d
	 MnrSZ44Y5MmPUiavzzivlde4TiPI/2DBZl0snQkJVsHLLH+UztLlpkQh++S0gUDHazNWc
	 4bHmrhzneazbzMiqAAz96RXEPa0qIUcBJoH3amP9q0y7KG42VGL2Zj9dSxTjjFIhq9+tC
	 jT5qsNkiBiYbaRZCvgwSsmVNvKuPgdHuYf48B4SGodS/iHWheul1O5mJLG1pnijMJRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029534;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:
	 Organization:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=2N1sipJimnzVeza8FcogLrRCc7tG0csAbWB1aORNF4s=;
	b=LcLyCjWcIqFkOVKIU5dhZDWAds6lOUghw568TlG2sqrMCaDh0jJfNJKGfF2COTdVTRFR
	 790kPQ9kpfEpXV2Ir30xflAZHlPu2L9+FBjeYEeGA1MTOqk9D3cXiEZ8rKzxAXsjKusaR
	 itOCBS3csOb5Ey8reS0On7YBniadn6lM052NB5jODC+ZA+iZWwh8VqqDWCyjt0/o9MsMO
	 EcoRdsEi/JrCZIaY/USdas6Zq7uE6tfYBbWMUG+SvSHhbABDWc6HuFil9ZEZYL9uOAB4S
	 7TMAjOxzrDTxnCYAh6aAnRwZf2+MXodPSWji5EO5Wtzj+OwhfMtwA5rRcuGXpql5Jmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D65MgCRl;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 767B3606A31C;
	Mon, 30 Nov 2026 09:05:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 767B3606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D65MgCRl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796029534; x=1827565534;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=2N1sipJimnzVeza8FcogLrRCc7tG0csAbWB1aORNF4s=;
  b=D65MgCRlJKrVlkWafXaXQdxvaBEnfNzWgc16Q63lzjoq3hNBMYIh2llk
   ac4nxCgYvhm9ktM0ihxfnvDbACdWKdstG4Icbm/YcLBoJsJGWYyf9QKTF
   ISjwz1tUxU7RY/91lkpHBZ27Ph4e3Ti0ABTvoXtja29EQ+1KEV9INttyu
   FA43yvIhTDehy7RaZosdNP3DiuPssISarcD2j1YIX2HUtU5tQLjZsmVDY
   KRXHueP5no0Alc02pgVjF0NtBvuO3nyfRjoSF3QYwVjw4j7ArlMLKfgOm
   Di2TMSazsS4AKT6RRYazHFYJqNib5l8Z5vcCWHujv3MsS9+N+yldUgex+
   Q==;
X-CSE-ConnectionGUID: TukKxLTJQA2kdtDpVZpvUQ==
X-CSE-MsgGUID: qddk7G3/RzS37GvhiOkG+Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4839492"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4839492"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 01:05:33 -0800
X-CSE-ConnectionGUID: 3RG7P5OlTraiFQ8OSgn16w==
X-CSE-MsgGUID: 2q33vE3nSjGK5XBXNb8IPw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="13205778"
Received: from mkosciow-mobl1.ger.corp.intel.com (HELO kekkonen.fi.intel.com) ([10.245.244.62])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 01:05:31 -0800
Received: from kekkonen.localdomain (localhost [IPv6:::1])
	by kekkonen.fi.intel.com (Postfix) with SMTP id 7952111FBCC;
	Mon, 30 Nov 2026 11:05:38 +0200 (EET)
Date: Mon, 30 Nov 2026 11:05:38 +0200
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6 krs, Bertel Jungin Aukio 5, 02600 Espoo
From: Sakari Ailus <sakari.ailus@linux.intel.com>
To: Elkin Cruz <elkin@google.com>
Cc: Hans de Goede <hansg@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Antti Laakso <antti.laakso@linux.intel.com>,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
	llvm@lists.linux.dev, irogers@google.com, stable@vger.kernel.org
Subject: Re: [PATCH 2/2] usb: misc: usbio: validate endpoint maxpacket sizes
 in usbio_probe()
Message-ID: <aw08Yowm9UFW7jNf@kekkonen.localdomain>
References: <20261125222828.1452483-1-elkin@google.com>
 <20261125222828.1452483-3-elkin@google.com>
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
In-Reply-To: <20261125222828.1452483-3-elkin@google.com>

Hi Elkin,

On Wed, Nov 25, 2026 at 10:28:28PM +0000, Elkin Cruz wrote:
> usbio_probe() allocates ctrlbuf, txbuf, and rxbuf directly from the
> USB descriptor maxpacket sizes without verifying that each buffer can
> hold its packet header. A malformed USB descriptor with a smaller
> maxpacket size causes unsigned underflow in length checks and buffer
> overflows in usbio_ctrl_msg() and usbio_bulk_msg().
> 
> Reject devices whose control or bulk endpoint maxpacket sizes are
> smaller than sizeof(struct usbio_ctrl_packet) or
> sizeof(struct usbio_bulk_packet), respectively.

I'd use another error code to signal this, e.g. -EIO or -ENXIO. -ENODEV
really says there's no device, and in this case the device is there (but
happens to be behaving somehow badly).

> 
> Fixes: 121a0f839dbb ("usb: misc: Add Intel USBIO bridge driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Elkin Cruz <elkin@google.com>
> ---
>  drivers/usb/misc/usbio.c | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/drivers/usb/misc/usbio.c b/drivers/usb/misc/usbio.c
> index 6142a32c18a9..c9f22b600333 100644
> --- a/drivers/usb/misc/usbio.c
> +++ b/drivers/usb/misc/usbio.c
> @@ -591,6 +591,8 @@ static int usbio_probe(struct usb_interface *intf, const struct usb_device_id *i
>  
>  	usbio->ctrl_pipe = usb_endpoint_num(&udev->ep0.desc);
>  	usbio->ctrlbuf_len = usb_maxpacket(udev, usbio->ctrl_pipe);
> +	if (usbio->ctrlbuf_len < sizeof(struct usbio_ctrl_packet))
> +		return -ENODEV;
>  	usbio->ctrlbuf = devm_kzalloc(dev, usbio->ctrlbuf_len, GFP_KERNEL);
>  	if (!usbio->ctrlbuf)
>  		return -ENOMEM;
> @@ -609,6 +611,8 @@ static int usbio_probe(struct usb_interface *intf, const struct usb_device_id *i
>  		usbio->txbuf_len = 63;
>  	else
>  		usbio->txbuf_len = usb_endpoint_maxp(ep_out);
> +	if (usbio->txbuf_len < sizeof(struct usbio_bulk_packet))
> +		return -ENODEV;
>  
>  	usbio->txbuf = devm_kzalloc(dev, usbio->txbuf_len, GFP_KERNEL);
>  	if (!usbio->txbuf)
> @@ -620,6 +624,8 @@ static int usbio_probe(struct usb_interface *intf, const struct usb_device_id *i
>  		usbio->rxbuf_len = 63;
>  	else
>  		usbio->rxbuf_len = usb_endpoint_maxp(ep_in);
> +	if (usbio->rxbuf_len < sizeof(struct usbio_bulk_packet))
> +		return -ENODEV;
>  
>  	usbio->rxbuf = devm_kzalloc(dev, usbio->rxbuf_len, GFP_KERNEL);
>  	if (!usbio->rxbuf)

-- 
Regards,

Sakari Ailus
