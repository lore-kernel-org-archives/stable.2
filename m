Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004891;
	b=NwNOurgmOGb1gWFJHk9VMK+hANlNO6QtnQUp2ie0MKoghPGx68Yw0Cs+w1OQbydzUWYJ
	 3en+k9HYQKEP5XomRkFg2aNiGvBZQxck2JlVrMY4b7xbST4A/DTnww8LJ692m+uoEhY3A
	 bywfuhYqJWsz2/pRV0tv72ZKQZGNlhBha1b9ao8rj1rQi2fi3HXHX7BK4u1G2tJK8vqjb
	 QePod4+fdiuXOlmHx1HR0paA77oCKpU8j95y9OvcA25QtnhzYs5TJ0mIVJkPse9+0ZjU3
	 fYjFQJea+51WUEwO+3jOFcAcEqwNYjtYAXlvXu64T0ldVIWM4T70IImPSLPDkoAG8/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004891;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=DGd8m33hwY2M5IVZIRDxQLAZipNzEO2heUOd0YT6KWM=;
	b=3Goy5tnr0fFjkO7B/AFCbT10RnD9idCdPsqsVxAKe/2i+SQIGMmh7TP/iQCbI7NmqTEO
	 fq/ZytxzBFpv2Ux4QmSAYKSDkJiNnVa+qXBmOwNEAgMGkcuCE2duMIP2N7oEsThzV98YM
	 shmFCdmrSATQ6aIjzCwXj86a4Im/GgW8a/woYZN+gemixPLl78F4AUXlxL9roPa/cZEF1
	 C+v2bc0wOOOpgdsfoqJc0h/W7b4qC1jAv/gurjhPDSSDzfqh0X7zgS05ylWX+/csNO5tU
	 UU01qE5yLGpT+w2T7jOrpNeEOiZZdhiL9rgYg5ILst+oPqidDCvUXN/YH022BmZKAjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nfLvXwEM;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 059AB606A33A;
	Fri, 11 Dec 2026 16:01:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 059AB606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nfLvXwEM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797004891; x=1828540891;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Rh5aizm7zm6Q8LtCZk7jtI7sg/F6BRV5Ufy1kA+1j1c=;
  b=nfLvXwEMKHA1/xNV8bZybSvaxARbf+v2gY0ge3fVXiywjDPu/laKPhfT
   bjXY0ELYNoF77xzUfT8VpChz2TxniBiB96qjnX9vP1qZFuS25X2qyXDEA
   gvUis086XIUuikyeLvXHT5nR0XawufybG+kWOxyhxXGbf8PdmQMSma9Qt
   L7mNUUOpVYcOsMiyc4KOU8yT/Je51xVdZCwAzUAGUE2BWL41G5Ys3hq98
   JLOBcWsAcjAZFvVkyzHHoMOPdUnvbJCKzAGNWHgS0cAGPaUKwQ3QBC5Lq
   uROGcLNVio/S6Z+/jCdxmRx3skWQzmoqLyzw/YdfSFI/FjdnMegK54K+z
   A==;
X-CSE-ConnectionGUID: jVnloov0RH2rF3D3crIB0Q==
X-CSE-MsgGUID: P61s5Zr1Syy7Fp6Q0BV1YQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="786102"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="786102"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 08:01:29 -0800
X-CSE-ConnectionGUID: ZuMikYS/SpusqhhFPQMVuQ==
X-CSE-MsgGUID: V/wIo6gOTSqtM8CtU+6bVA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="16015622"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost) ([10.245.244.222])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 08:01:27 -0800
Date: Fri, 11 Dec 2026 18:01:24 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Max Staudt <max@enpas.org>
Cc: Lee Jones <lee@kernel.org>, Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Oliver Hartkopp <socketcan@hartkopp.net>,
	"N. van Kempen" <waltje@uwalt.nl.mugnet.org>,
	linux-can@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 02/10] can: can327: Validate DLC and skip payload copy on
 RTR frames
Message-ID: <axweVDdlgBjBd6hA@ashevche-desk.local>
References: <20261211134857.3855305-1-lee@kernel.org>
 <20261211134857.3855305-3-lee@kernel.org>
 <axwNBH5cO91KjnaU@ashevche-desk.local>
 <b51ec0cf-e56d-4e26-9f95-4cc558ccb2b1@enpas.org>
 <axwd4HgdEOmnbM7u@ashevche-desk.local>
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
In-Reply-To: <axwd4HgdEOmnbM7u@ashevche-desk.local>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 11, 2026 at 05:59:32PM +0200, Andy Shevchenko wrote:
> On Sat, Dec 12, 2026 at 12:32:34AM +0900, Max Staudt wrote:
> > On 12/11/26 11:47 PM, Andy Shevchenko wrote:
> > > On Fri, Dec 11, 2026 at 01:47:45PM +0000, Lee Jones wrote:

...

> > > > -	for (i = 0; i < frame->len; i++) {
> > > > -		frame->data[i] =
> > > > -			(hex_to_bin(elm->rxbuf[datastart + 3 * i]) << 4) |
> > > > -			(hex_to_bin(elm->rxbuf[datastart + 3 * i + 1]));
> > > > +	if (!(frame->can_id & CAN_RTR_FLAG)) {
> > > > +		for (i = 0; i < frame->len; i++) {
> > > > +			frame->data[i] =
> > > > +				(hex_to_bin(elm->rxbuf[datastart + 3 * i]) << 4) |
> > > > +				(hex_to_bin(elm->rxbuf[datastart + 3 * i + 1]));
> > > > +		}
> > > >   	}
> > > 
> > > We have hex2bin() for this
> > > 
> > > 			... hex2bin(&frame->data[i], &elm->rxbuf[datastart + 3 * i], 1);
> > > 
> > > which also checks for the input correctness.
> > 
> > Okay, okay, you should go fill a lottery ticket, because after all these
> > years, you've made me concede to hex2bin. You're far from the first to raise
> > this, but maybe you can be the last :)
> > 
> > 
> > For the record, here's my previous explanation why I refused to use
> > hex2bin(), for readability:
> > 
> >   https://lore.kernel.org/linux-can/20220317211822.7d74b49c.max@enpas.org/
> > 
> > I still think that calling hex2bin( , , 1) for every single byte of payload
> > is unnecessary overhead, and it breaks with the code pattern of showing
> > exactly how many ASCII bytes it looks at, because the "1" actually means
> > that hex2bin parses 2 bytes. But if there was a clear comment saying that
> > this parses *two* ASCII bytes, then I think that's okay.
> 
> Thanks for sharing that link. Indeed, I noticed the delimiter issue with
> hex2bin(). I can dare to suggest to have some kind of hex2bin() with delimiter.
> In that case we also can reduce mac_pton() and similar cases. In radical cases
> we even can require the delimiter to be validated.

FWIW, also have a look at
https://lore.kernel.org/linux-usb/20261201024415.3340593-1-liuc63@xiaopeng.com/

> > Lee: Feel free to include this change in a v2 of your patch, and I'll review
> > it. Please don't forget to add a comment that states clearly that hex2bin( ,
> > , 1) will consume two ASCII bytes received from the ELM327.
> > 
> > If you do this, then please don't touch any other uses of hex_to_bin(), only
> > the payload parsing that Andy highlighted.

-- 
With Best Regards,
Andy Shevchenko


