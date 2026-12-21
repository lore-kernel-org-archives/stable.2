Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861230;
	b=w2olKR9c+5xV0uuS0wRbbsrKjPh/Tde+bRktR8d/Sa95fRZBoQGP3MJ7rnyFWkhgW2G8
	 004bPPPZBq6BVZ71M235+8bykmRrxZjEfD190JPh8JUMeLlrdxZ/5x5gSXgLtxrOLKriy
	 I8LmUsintfGxQAt2wWlRCUliwkPwmRzNEe4jA3EAPGbnxECqTy2Mh3W5x6EdrCOld4bev
	 9M9+bKusBAoRAbp+Q00eINKLSklOxals00pkrqsjU7cFH8pASJ6ifq/vDAJzyDKk1dE1W
	 5m8Mr8sr9Ow0RDkGtYSoNU9XNvi0kzbhzGViciWzJN+lkDDHyWy6LJ2sIq4nKA0wPvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861230;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=DBNGp033BmWEOVlhKBX0L9brE7IpfnMtnZSO/qJRbBY=;
	b=o2W87tVP1WNV/6l47ixrrLlmXhse4/KuzXrJBHXPzYRCe52jyKwTakD7ru93yWjvMvIb
	 /e89siBr7WfzB1rS70iQPhVmaONFuhGKru0jxiFPhbe3IfD/UA+noT7qOkQLmrGFROvHT
	 KIN4UyEO3d2eqjD/A7j3c2oCMCsqyhyXkNoJ2OLv6eWlQyTgrbMAapMKgfPcntUqacTeJ
	 ggCMSNn4FDzyh0VUH3liTmvFcWL9qBM46Pot7J8HuHZSti4T3G+gyUYV5JYyzzpbYoQsV
	 AmVaFK4I06R5vGzULRrwXPGnynYr3Q867gOSdvIn7l4hdOTNfPB5qb5Wgws8gGsnXPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DDMpEOQz;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4EBD606A31A;
	Mon, 21 Dec 2026 13:53:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4EBD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DDMpEOQz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797861230; x=1829397230;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=DBNGp033BmWEOVlhKBX0L9brE7IpfnMtnZSO/qJRbBY=;
  b=DDMpEOQzq05WocA+U9O+LYjEXkRAlDgOXdTnYgWRlrvqLNMm0nCN9tgm
   xw4/qlSasp63+y22xn1qYiwZ/sEsPLDVEbRfNn9Pu//CleGsMSUuilm4U
   5LMOwXnd1b08PkS7P+QL3tr8t3cUaCnOPRfB+//+T4lR4AXKI/1OTzEhq
   HT6/FjDpbYg0eMiSjlyK/TJnLYKtzMQf5x29N73/bWjXUg9Tl1c/pk865
   +fos+e711827USLD5rGp/k5rXglIAtC99OdEaIRrW0KIw+jBSwmtYKmtN
   zoRCs/4fxmIixrUemHNAVt7NAo4eVnpp1LpGEkJx1jQbB5MZ4jBfUbSyS
   A==;
X-CSE-ConnectionGUID: 0Xe4C+ctQx+jMcNCxNnUzg==
X-CSE-MsgGUID: ja9v/a0hRci9GjxwP9WBSw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6812498"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6812498"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 05:53:49 -0800
X-CSE-ConnectionGUID: AK+Na+ygSta9BKelPDPanw==
X-CSE-MsgGUID: zX+7UkokQO+XQrdJH1Fh6Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18519386"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa004.jf.intel.com with ESMTP; 21 Dec 2026 05:53:47 -0800
Received: by black.igk.intel.com (Postfix, from userid 1008)
	id A2A1B99; Mon, 21 Dec 2026 14:53:45 +0100 (CET)
Date: Mon, 21 Dec 2026 14:53:45 +0100
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: Madhavadas Pottekkat <madhavadas@google.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
	Benson Leung <bleung@chromium.org>,
	Andrei Kuchynski <akuchynski@chromium.org>, stable@vger.kernel.org
Subject: Re: [PATCH v3 1/2] usb: typec: ucsi: Handle GET_ERROR_STATUS as a
 bitmask
Message-ID: <aykvaZN48Yx_Ywg7@black.igk.intel.com>
References: <20261217185756.3837321-1-madhavadas@google.com>
 <20261217185756.3837321-2-madhavadas@google.com>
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
In-Reply-To: <20261217185756.3837321-2-madhavadas@google.com>

On Thu, Dec 17, 2026 at 06:57:55PM +0000, Madhavadas Pottekkat wrote:
> Per the UCSI specification, the Error Information field returned by
> GET_ERROR_STATUS is a 16-bit bitmask rather than a single enum value,
> and a PPM may set multiple error bits simultaneously (for example,
> UCSI_ERROR_OVERCURRENT | UCSI_ERROR_CC_COMMUNICATION_ERR = 0x90).
> 
> ucsi_read_error() currently evaluates the returned value with a scalar
> switch statement. When multiple error bits are set, execution falls
> through to the default branch, logging "unknown error" and returning
> -EIO instead of reporting each set condition and returning an
> appropriate error code such as -ECOMM.
> 
> Evaluate all defined UCSI_ERROR_* bits with bitwise checks so every
> active condition is logged, specific errno mappings (-EINVAL, -EPERM,
> -EOPNOTSUPP, -ECOMM, -EPROTO) are preserved for both single-bit and
> composite error masks, and zero or unknown error bits are logged at the
> end before returning.
> 
> Fixes: c1b0bc2dabfa ("usb: typec: Add support for UCSI interface")
> Cc: stable@vger.kernel.org
> Assisted-by: Google Gemini
> Signed-off-by: Madhavadas Pottekkat <madhavadas@google.com>

Reviewed-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>

> ---
>  drivers/usb/typec/ucsi/ucsi.c | 74 +++++++++++++++++++----------------
>  1 file changed, 41 insertions(+), 33 deletions(-)
> 
> diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
> index 9e453d216c16..dbf3a80c9561 100644
> --- a/drivers/usb/typec/ucsi/ucsi.c
> +++ b/drivers/usb/typec/ucsi/ucsi.c
> @@ -168,6 +168,21 @@ static int ucsi_run_command(struct ucsi *ucsi, u64 command, u32 *cci,
>  
>  static int ucsi_read_error(struct ucsi *ucsi, u8 connector_num)
>  {
> +	const u16 driver_bug_errors = UCSI_ERROR_INVALID_CON_NUM |
> +				      UCSI_ERROR_UNREGONIZED_CMD |
> +				      UCSI_ERROR_INVALID_CMD_ARGUMENT;
> +	const u16 known_errors = driver_bug_errors |
> +				 UCSI_ERROR_INCOMPATIBLE_PARTNER |
> +				 UCSI_ERROR_CC_COMMUNICATION_ERR |
> +				 UCSI_ERROR_DEAD_BATTERY |
> +				 UCSI_ERROR_CONTRACT_NEGOTIATION_FAIL |
> +				 UCSI_ERROR_OVERCURRENT |
> +				 UCSI_ERROR_PARTNER_REJECTED_SWAP |
> +				 UCSI_ERROR_HARD_RESET |
> +				 UCSI_ERROR_PPM_POLICY_CONFLICT |
> +				 UCSI_ERROR_SWAP_REJECTED |
> +				 UCSI_ERROR_REVERSE_CURRENT_PROTECTION |
> +				 UCSI_ERROR_SET_SINK_PATH_REJECTED;
>  	u64 command;
>  	u16 error;
>  	u32 cci;
> @@ -179,49 +194,42 @@ static int ucsi_read_error(struct ucsi *ucsi, u8 connector_num)
>  	if (ret < 0)
>  		return ret;
>  
> -	switch (error) {
> -	case UCSI_ERROR_INCOMPATIBLE_PARTNER:
> -		return -EOPNOTSUPP;
> -	case UCSI_ERROR_CC_COMMUNICATION_ERR:
> -		return -ECOMM;
> -	case UCSI_ERROR_CONTRACT_NEGOTIATION_FAIL:
> -		return -EPROTO;
> -	case UCSI_ERROR_DEAD_BATTERY:
> -		dev_warn(ucsi->dev, "Dead battery condition!\n");
> -		return -EPERM;
> -	case UCSI_ERROR_INVALID_CON_NUM:
> -	case UCSI_ERROR_UNREGONIZED_CMD:
> -	case UCSI_ERROR_INVALID_CMD_ARGUMENT:
> +	if (error & driver_bug_errors)
>  		dev_err(ucsi->dev, "possible UCSI driver bug %u\n", error);
> -		return -EINVAL;
> -	case UCSI_ERROR_OVERCURRENT:
> +	if (error & UCSI_ERROR_DEAD_BATTERY)
> +		dev_warn(ucsi->dev, "Dead battery condition!\n");
> +	if (error & UCSI_ERROR_OVERCURRENT)
>  		dev_warn(ucsi->dev, "Overcurrent condition\n");
> -		break;
> -	case UCSI_ERROR_PARTNER_REJECTED_SWAP:
> +	if (error & UCSI_ERROR_PARTNER_REJECTED_SWAP)
>  		dev_warn(ucsi->dev, "Partner rejected swap\n");
> -		break;
> -	case UCSI_ERROR_HARD_RESET:
> +	if (error & UCSI_ERROR_HARD_RESET)
>  		dev_warn(ucsi->dev, "Hard reset occurred\n");
> -		break;
> -	case UCSI_ERROR_PPM_POLICY_CONFLICT:
> +	if (error & UCSI_ERROR_PPM_POLICY_CONFLICT)
>  		dev_warn(ucsi->dev, "PPM Policy conflict\n");
> -		break;
> -	case UCSI_ERROR_SWAP_REJECTED:
> +	if (error & UCSI_ERROR_SWAP_REJECTED)
>  		dev_warn(ucsi->dev, "Swap rejected\n");
> -		break;
> -	case UCSI_ERROR_REVERSE_CURRENT_PROTECTION:
> +	if (error & UCSI_ERROR_REVERSE_CURRENT_PROTECTION)
>  		dev_warn(ucsi->dev, "Reverse Current Protection detected\n");
> -		break;
> -	case UCSI_ERROR_SET_SINK_PATH_REJECTED:
> +	if (error & UCSI_ERROR_SET_SINK_PATH_REJECTED)
>  		dev_warn(ucsi->dev, "Set Sink Path rejected\n");
> -		break;
> -	case UCSI_ERROR_UNDEFINED:
> -	default:
> +
> +	if (error & driver_bug_errors)
> +		ret = -EINVAL;
> +	else if (error & UCSI_ERROR_DEAD_BATTERY)
> +		ret = -EPERM;
> +	else if (error & UCSI_ERROR_INCOMPATIBLE_PARTNER)
> +		ret = -EOPNOTSUPP;
> +	else if (error & UCSI_ERROR_CC_COMMUNICATION_ERR)
> +		ret = -ECOMM;
> +	else if (error & UCSI_ERROR_CONTRACT_NEGOTIATION_FAIL)
> +		ret = -EPROTO;
> +	else
> +		ret = -EIO;
> +
> +	if (!error || (error & ~known_errors))
>  		dev_err(ucsi->dev, "unknown error %u\n", error);
> -		break;
> -	}
>  
> -	return -EIO;
> +	return ret;
>  }
>  
>  static int ucsi_send_command_common(struct ucsi *ucsi, u64 cmd,
> -- 
> 2.98.0.rc1.278.g4ba0cf19fe-goog
> 

-- 
heikki
