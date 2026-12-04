Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796403192;
	b=4gmcd4bYm0qzfFvIO2meMOzEVl3jyxPDytsa8b4qvN1a8aiKl4ySQItOyeBF4YKkyCTJ
	 XI2jsg7Ybyrt/bFekMN+MJ4+NfUB7XXH+Ki679BvE6rJ4SXV4gWpJLpp1X/GNJi4P87J4
	 KvixW818R3KJduiEqKP1xhT8Uy+JnhSfYdX276QjZT4jQlsurf1cz04qb8nTs04/MvPPz
	 8aWwju6+hgokgcqCujs+9WTy04zs52IlsuhpMTmDvSm3k7c28GXnim3r28Gf+8pUzu9SX
	 QIli5nBMOfiKr6Z3rkf7qZ0yR3HSfeTsQxtYDy0AV5VO+xc1rzQce7uL89jndvalIrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796403192;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=z4kHb+n9EPFXKL4Y/BMcGPVOa5jUmUXqAlNtJp/slIk=;
	b=mseZs9RQqQg8/NUgO/yE6Yk8yxo2NVoV6tbVmRuv+rWAjxskSPoZhYxmCbytManHMc2P
	 kYGjaE3Ij2MrLAxJNzjB7x7yFmh/TVt0MqYyOMVKU7kyh/i3FB7dreOiCF0DEDF1bijIW
	 xFoIATDgrTvfeY7l7KXPS+on3ImKuisGWojTAwQ76g4ID4o9i6C9TUVPRKCo+F6LkM3T4
	 K0Q25YVc/OlFcWpttcK1uiFAHW1Zl4SnUqmMzhzL28a9zFiaNvWouB8sY9aePhtuhXYNY
	 oB+uENnr3O8OdshHJzrYWB5bCgtGMb/fejomUtH5VPyYhGo28q61+3N0j+epar3BM5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lkyYutz9;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63C0E606A322;
	Fri,  4 Dec 2026 16:53:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63C0E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lkyYutz9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796403191; x=1827939191;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=z4kHb+n9EPFXKL4Y/BMcGPVOa5jUmUXqAlNtJp/slIk=;
  b=lkyYutz9fBzu/TlrS8TtIq+ALfiqMNrkXMdiqsRs6QyVU8ZNN+XRkYnL
   AXEW0JB1KQKhmUTry+dkUVIFB1LgYB7LCcbXDVLbxcyZHR74oNhpgnekc
   LnJN1xIWKKo7VOkK6zsTpCBdDrs8fMXalVTOl91ro1T0t2z1+RFcSzJoJ
   9r4MUkzJUz6ZWTycvvWizl2IOV9Oi+2F3bctMOG/c8B8FALry72n8/6iA
   UAZtURdj0z6Qqm1D74ds6mZc9GQBnCc2/sl7TJskc/GK4+6d8Q3me4uf5
   cY37JCv25A+BFFv97N2pLXAYkNBIOXosu2HngIgNLhQmDbZxMyKem8RFs
   A==;
X-CSE-ConnectionGUID: huh9DTigRiiwGd4juDGtSA==
X-CSE-MsgGUID: f/12H5ywSy2HVgqdJJO4Ew==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5296013"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5296013"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 08:53:11 -0800
X-CSE-ConnectionGUID: +FqI7qH7Qy+NY+pCbbC0wA==
X-CSE-MsgGUID: vyDJC2IlSrmcaWP6HVrSag==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5596527"
Received: from szadworn-mobl.ger.corp.intel.com (HELO alaakso-desk) ([10.245.246.15])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 08:53:08 -0800
Date: Fri, 4 Dec 2026 18:53:03 +0200
From: Antti Laakso <antti.laakso@linux.intel.com>
To: Lee Jones <lee@kernel.org>
Cc: israel.a.cepeda.lopez@intel.com, hansg@kernel.org,
	sakari.ailus@linux.intel.com, andi.shyti@kernel.org,
	gregkh@linuxfoundation.org, wsa+renesas@sang-engineering.com,
	linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 7/10] i2c: usbio: Validate full reply length in
 split-read loop
Message-ID: <axLv7--ooI1r-es8@alaakso-desk>
References: <20261203183214.1939736-8-lee@kernel.org>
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
In-Reply-To: <20261203183214.1939736-8-lee@kernel.org>

On Thu, Dec 03, 2026 at 06:31:11PM +0000, Lee Jones wrote:
> In usbio_i2c_read(), the split-read loop checks only whether
> usbio_bulk_msg() returned a negative error code before copying rxchunk
> bytes from rbuf->data into msg->buf.  On a short USB bulk reply, stale
> bytes remaining in the reused i2c->rwbuf buffer are copied into
> msg->buf and leaked to callers.
> 
> Validate that usbio_bulk_msg() returns exactly sizeof(*rbuf) + rxchunk,
> matching the non-split path.
> 
> Fixes: daf161343a39 ("i2c: Add Intel USBIO I2C driver")
> Closes: https://sashiko.dev/#/bug/linux-68c6624e-612b-4fc9-94f7-ecb3df8ff838
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---

Tested-by: Antti Laakso <antti.laakso@linux.intel.com>

>  drivers/i2c/busses/i2c-usbio.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/i2c/busses/i2c-usbio.c b/drivers/i2c/busses/i2c-usbio.c
> index 12a4154860a4..063577cc0ddf 100644
> --- a/drivers/i2c/busses/i2c-usbio.c
> +++ b/drivers/i2c/busses/i2c-usbio.c
> @@ -103,8 +103,8 @@ static int usbio_i2c_read(struct i2c_adapter *adap, struct i2c_msg *msg)
>  					     USBIO_I2CCMD_READ, true,
>  					     rbuf, len == 0 ? sizeof(*rbuf) : 0,
>  					     rbuf, sizeof(*rbuf) + rxchunk);
> -			if (ret < 0)
> -				return ret;
> +			if (ret != sizeof(*rbuf) + rxchunk)
> +				return (ret < 0) ? ret : -EIO;
>  
>  			memcpy(&msg->buf[len], rbuf->data, rxchunk);
>  			len += rxchunk;
> -- 
> 2.56.1.911.g883d8bcb20-goog
