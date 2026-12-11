Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000462;
	b=l/smXuNmqg4eQvlxXpshHmXZXF1lebTsa0MZkqLidk1z2jxFNhilFt//8udlB5lhkf2c
	 H0TlZgrOeNgbDCxFmXHYNKlqEtmoVqGN1Ec778m3TU47FlI8FwPEKTnIMLQcqO4cbrpLv
	 PJ9/GeDDuVGf0BiM/vWC3GDVljQFJd6wTlGAfYy1r+16bw0K/tnX0VUcoftd5uur2NsZi
	 PMxJ4dT/ugwqge3RIkuQAa0v5by3WUjga73jS78+H7dzK4ky/90Fjhod55A7BBfS/7ita
	 u6+V8t5jIToiKeo2EJ7drGr7ozUqEUt7KT0yarfZucgGo1+15UWq/GN2ArxXSNJ1i5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000462;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=OE7NTY12hcfd5Ve2bnEx1kaGSe8YDs6URBcU/hV487Q=;
	b=HCM6Lszb0K0OrSnnsWITJoTOrCB4yg1lMTkqFtR4aTWPB3IWPvRNl7V5FrOdSL0PKbPE
	 OK5zvMg8FZNEQSiRbhxt1O8wnQMOOEv1c3gXsxF6sHvioQ7rsCAjgKOPIeQz7iiGts/Ab
	 rrxGjtU4/5iZ1YrlnW/tK0oV/LFX227qWwjEOJU4C/2R1oHVQjVo6ni+harNVzBOu7wdv
	 h54khI3RDJNlOAZMWpTyuqYFF4jUbDuyc7T3e4QXTvr5N1vAOk7+7WzvZ289oowoqkt7a
	 u8ubstugo3lsevbrt0Ikn0zyfATTjoj78Mwo5TNYwiRo6Ge/5cuyApmrnIjpSKPHYWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Pz2sD6Kq;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE706606A327;
	Fri, 11 Dec 2026 14:47:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE706606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Pz2sD6Kq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797000462; x=1828536462;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=OE7NTY12hcfd5Ve2bnEx1kaGSe8YDs6URBcU/hV487Q=;
  b=Pz2sD6KqAjNcP+3vuP4Zz73m33A03MdT/w2zC45W9S8lQ9LwlBz0WLP5
   +3oWb0rK/6b9Ed1RjMWv+fRlqQ2/aMEKjva9j1in7FMtuayZ4EuMtljJ+
   Iq1KJlQVcyODdS87OMZRCgsknmh1JinduglhW9CyjypX9AAjoCa7pQiB6
   XB4H5ETA2BLfwCAu0MSobUqIQoAzRdJB6210siIsG32ScdH70On7GL9Ym
   BBrdH9rpsBCvP2wyrFe+XXN18vTXLHdWjOc2eL7zrUYEQ/yk0FBQQ+XSe
   O1T5/9VzYbGpKr/410XM9n1Bh//wWCUVe+314wcsd+mR9Yf+3ey8kgT4b
   A==;
X-CSE-ConnectionGUID: xFrNM5T4R4G2TXC9d6tG2g==
X-CSE-MsgGUID: 07QHE4f4T4SXzA5mD39bYQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5970960"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5970960"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 06:47:38 -0800
X-CSE-ConnectionGUID: uTAlXWtBSJ+i3dUEl55zIg==
X-CSE-MsgGUID: ajV5/PW7T96nTh+dJL9WnQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="16438417"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost) ([10.245.244.222])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 06:47:35 -0800
Date: Fri, 11 Dec 2026 16:47:32 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Lee Jones <lee@kernel.org>
Cc: Max Staudt <max@enpas.org>, Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Oliver Hartkopp <socketcan@hartkopp.net>,
	Laurence Culhane <loz@holmes.demon.co.uk>,
	"N. van Kempen" <waltje@uwalt.nl.mugnet.org>,
	linux-can@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 02/10] can: can327: Validate DLC and skip payload copy on
 RTR frames
Message-ID: <axwNBH5cO91KjnaU@ashevche-desk.local>
References: <20261211134857.3855305-1-lee@kernel.org>
 <20261211134857.3855305-3-lee@kernel.org>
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
In-Reply-To: <20261211134857.3855305-3-lee@kernel.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 11, 2026 at 01:47:45PM +0000, Lee Jones wrote:
> In can327_parse_frame(), elm->rxbuf[datastart - 2] may be a space
> character (causing hex_to_bin() to return -1, which wraps to 255 in
> u8 frame->len) or a hex digit above 8.  Because RTR frames bypass the
> subsequent line-length check, the payload loop then writes up to 255
> bytes into the 8-byte frame->data array, overflowing the skb.
> 
> Reject negative hex_to_bin() results, clamp the DLC using
> can_cc_dlc2len(), and skip parsing payload bytes when CAN_RTR_FLAG is
> set.

...

> -	for (i = 0; i < frame->len; i++) {
> -		frame->data[i] =
> -			(hex_to_bin(elm->rxbuf[datastart + 3 * i]) << 4) |
> -			(hex_to_bin(elm->rxbuf[datastart + 3 * i + 1]));
> +	if (!(frame->can_id & CAN_RTR_FLAG)) {
> +		for (i = 0; i < frame->len; i++) {
> +			frame->data[i] =
> +				(hex_to_bin(elm->rxbuf[datastart + 3 * i]) << 4) |
> +				(hex_to_bin(elm->rxbuf[datastart + 3 * i + 1]));
> +		}
>  	}

We have hex2bin() for this

			... hex2bin(&frame->data[i], &elm->rxbuf[datastart + 3 * i], 1);

which also checks for the input correctness.

-- 
With Best Regards,
Andy Shevchenko


