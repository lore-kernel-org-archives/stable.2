Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004774;
	b=3Fo7dADfDy6hNfZEMFbiGXvVNjHUJ/Pw7I9OSVTcif7PyW9pAVr4o6db0wFS0fmt/z1G
	 BLELb0XX5lBss2g+sWIV7Z2tBNeFOokpmkhOXSHb0uvwZGMUl9EBubsLretqgHXHLPS4y
	 bXQPscxJmVa8JQEYkNXsYQmGlKrgHc1rcnK6h8ZJYV7BVaLycRJfRIKTyhi2yGGsV827Q
	 BMsE2y7ipF7dkbkSchngvqJkaaWurZymwgdy8c96Rn+fsS3p2z5zPv8yBa7DwFa58MW9E
	 M4WEu65dOVdYcdVUMAD4AYTk7wYAe0bflorD+N0qOapHYNBopZ2MfFvIll0XXZL/T5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004774;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=QQv3ycIl6hgoRuNU/WIk4wI/tAw9LOjTL7SEt90AGD8=;
	b=zQBwy1UyIDFqiwA+s0GQr/9eNh8pM1A+1N6Vc4+mhi6PegAERP5n+t9tO194W+Ey6QPT
	 u/bVOJd+FeKCuzzlXj9yHz2NrFwRZ9IoWLgguVK2vG3yJV04pI1EXno/Ud/vjPJjeV05B
	 rZlgDpBDQhoUxak8Zbp1Hq0lNw8VHj/o1cShznoTDz6C/Y2hn2wmv1O+54JOo9+c06w1x
	 CDZNvAVQIBLwUYkXCexHk4+vzRzBKTr1RAGfG9APs71fPkjuPitGS3tGbQuQ/kPzGlxbt
	 u6WBOPq7j0NXAB9PCB5cK2/dgKQnHfESBzeZ7o+SR/YigoxoZTdpyWwTOjXPR+7ysJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kI7fwvvd;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60E18606A327;
	Fri, 11 Dec 2026 15:59:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60E18606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kI7fwvvd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797004773; x=1828540773;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=QQv3ycIl6hgoRuNU/WIk4wI/tAw9LOjTL7SEt90AGD8=;
  b=kI7fwvvd0TvcpizclcQrxGUHn4HeE7U1T+vd6Hhib7v4PY6F/V0vdH0J
   lB1C3WlJXjC6apf9aqBStd5BOasq2acaYKBqXT/6IhcU1AN3zCEQ3hZAm
   JHA4s6KLDfYnkqisrUn6oU+1e1uYUqoGFReoQFe4oB9TDeFnYRJUSSOUU
   9PKC7bddgKeCyHRKJoeNgx5LP2Qg5cosxQvQSEhX5KZzXM6WridLRJJLn
   6Eew/M3hHfVGYUbzTykxl9fNVOw83iZX1lrSh3xObxmVHgE9HqVhnKI40
   xr3o5T61SUX4i6j0ZUdiqwCvYTsupvZKkFEPFS2e5Lps2La5YXaCwteMd
   Q==;
X-CSE-ConnectionGUID: prvRbqxDTfyE/uEyLLhLLQ==
X-CSE-MsgGUID: jo3kE3qnSCWG6hxg3Ub+gw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6102413"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="6102413"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 07:59:33 -0800
X-CSE-ConnectionGUID: RMzVM155RsywT2+tNqSkfg==
X-CSE-MsgGUID: /gbD7OytTiitkJDkKrK3Lw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15788040"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost) ([10.245.244.222])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 07:59:31 -0800
Date: Fri, 11 Dec 2026 17:59:28 +0200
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
Message-ID: <axwd4HgdEOmnbM7u@ashevche-desk.local>
References: <20261211134857.3855305-1-lee@kernel.org>
 <20261211134857.3855305-3-lee@kernel.org>
 <axwNBH5cO91KjnaU@ashevche-desk.local>
 <b51ec0cf-e56d-4e26-9f95-4cc558ccb2b1@enpas.org>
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
In-Reply-To: <b51ec0cf-e56d-4e26-9f95-4cc558ccb2b1@enpas.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sat, Dec 12, 2026 at 12:32:34AM +0900, Max Staudt wrote:
> On 12/11/26 11:47 PM, Andy Shevchenko wrote:
> > On Fri, Dec 11, 2026 at 01:47:45PM +0000, Lee Jones wrote:

...

> > > -	for (i = 0; i < frame->len; i++) {
> > > -		frame->data[i] =
> > > -			(hex_to_bin(elm->rxbuf[datastart + 3 * i]) << 4) |
> > > -			(hex_to_bin(elm->rxbuf[datastart + 3 * i + 1]));
> > > +	if (!(frame->can_id & CAN_RTR_FLAG)) {
> > > +		for (i = 0; i < frame->len; i++) {
> > > +			frame->data[i] =
> > > +				(hex_to_bin(elm->rxbuf[datastart + 3 * i]) << 4) |
> > > +				(hex_to_bin(elm->rxbuf[datastart + 3 * i + 1]));
> > > +		}
> > >   	}
> > 
> > We have hex2bin() for this
> > 
> > 			... hex2bin(&frame->data[i], &elm->rxbuf[datastart + 3 * i], 1);
> > 
> > which also checks for the input correctness.
> 
> Okay, okay, you should go fill a lottery ticket, because after all these
> years, you've made me concede to hex2bin. You're far from the first to raise
> this, but maybe you can be the last :)
> 
> 
> For the record, here's my previous explanation why I refused to use
> hex2bin(), for readability:
> 
>   https://lore.kernel.org/linux-can/20220317211822.7d74b49c.max@enpas.org/
> 
> I still think that calling hex2bin( , , 1) for every single byte of payload
> is unnecessary overhead, and it breaks with the code pattern of showing
> exactly how many ASCII bytes it looks at, because the "1" actually means
> that hex2bin parses 2 bytes. But if there was a clear comment saying that
> this parses *two* ASCII bytes, then I think that's okay.

Thanks for sharing that link. Indeed, I noticed the delimiter issue with
hex2bin(). I can dare to suggest to have some kind of hex2bin() with delimiter.
In that case we also can reduce mac_pton() and similar cases. In radical cases
we even can require the delimiter to be validated.

> Lee: Feel free to include this change in a v2 of your patch, and I'll review
> it. Please don't forget to add a comment that states clearly that hex2bin( ,
> , 1) will consume two ASCII bytes received from the ELM327.
> 
> If you do this, then please don't touch any other uses of hex_to_bin(), only
> the payload parsing that Andy highlighted.

-- 
With Best Regards,
Andy Shevchenko


