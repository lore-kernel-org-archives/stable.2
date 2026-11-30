Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046608;
	b=mmHcKUlcPrkmAlXhpSz9UAIF8RkZsKcqfPyeB9wRbZ3h56800Dq8wzSXilx318DEH4TQ
	 0NgM30KMKahn8fenYFIMYxLjQKygiY3eiMiyNYD60uPUxN0y9LD6NkthcnXodjNMM8H3m
	 /flwo4fymyZXNqol2HZUOjJPpnajHnkNQLxe5E5sW8+1mIHaDfAtRa/olAn8bInL/TvyP
	 tARwDJnQOhqMozDwCPh3QvjWztd07j64TbpD2cMVuZJHoit4D57uM9spjr7Z4FSlfJDl7
	 IwFa9o5aEtjJSdnQdGni+TTQ+GR3qZvKr43zhyot9exoe2uavlgESZ6nvB536mAtG3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046608;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=IrBXcgMtQZpwvGlGJA61YWwYw/GjYkP4DEyZJiXixRQ=;
	b=NJht4n0t5W+ZPmiUhvbRBYVsyZTVo0yOk4+0Oh+PJ9bzhGCUF7Of+h+NPAut9h0A5fST
	 m2MotHfLXH4ctRZ8AA2f9t3PMXVn5fBS1N9acrpVdQdtSZEYMAbKgL8BsisUk+FksxVXw
	 QkMt7RUgXGunLJqxHyqvoi2NbJBBghYXMVYg4EGJhLOXS1NEEQWpyfUggmd8YbxMXd7mT
	 rCZ2C+V0a8KfeKKTDppuHMImOkGFCwmUTOHY4fg5BUaC/APCEXd4P7u+YhZZn/I+Ahlhz
	 fugfy64zIwSZHGrC6bAPPpMqOBLCtJvI8leL2lIkwIuQ0YUGrHWWvysX+IkzOB7nP0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SI7g2W9T;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C81D606A320;
	Mon, 30 Nov 2026 13:50:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C81D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SI7g2W9T
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796046609; x=1827582609;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=IrBXcgMtQZpwvGlGJA61YWwYw/GjYkP4DEyZJiXixRQ=;
  b=SI7g2W9Tt5Y4BD0BC7amIoLTFVqvy1uUQQcoY92LQ4vW147qQSTL/wp3
   2OlwAgOsuPOQcFSkHfTEq3FbfEWbToJIeBRdbnDwf9BSxyW0iOL72iDFI
   CA11eig3yDpaxJv1EMKtkLeRbVuZJCZIO1yTz/qYvviCB+twS0xukUHKG
   gKg/7/E7ACRocpO2pOjz91JXm+mvBKXZtG8BSriJAhRsZpgTE2IwOXDeM
   huHg919Ebj1vY2KsNFmL0rfFKtcRpCEWPNP5a1dXgpImRaeij0HopgVDl
   gQN+K6tJyJmQ/Diqdl9QpjeMuCSWpPoHxRwsYazfDhtfz9oM5u48svtXU
   w==;
X-CSE-ConnectionGUID: 9JX7a2UjRcajTaOgcUKCaQ==
X-CSE-MsgGUID: z+eSU2wfToirrkMKotICyg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4865311"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4865311"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 05:50:08 -0800
X-CSE-ConnectionGUID: vnDSKvkuT5eOl/hLgVJ4sg==
X-CSE-MsgGUID: jbLTForzScGjgTeNDWvzmg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="12793757"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa005.jf.intel.com with ESMTP; 30 Nov 2026 05:50:06 -0800
Received: by black.igk.intel.com (Postfix, from userid 1008)
	id EB87D99; Mon, 30 Nov 2026 14:50:04 +0100 (CET)
Date: Mon, 30 Nov 2026 14:50:04 +0100
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: aiyengar1990@gmail.com
Cc: Badhri Jagan Sridharan <badhri@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Heiko Stuebner <heiko@sntech.de>, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 2/2] usb: typec: fusb302: Toggle with the default Rp
 current
Message-ID: <aw1_DMDVso5FPSdd@black.igk.intel.com>
References: <20261126-tcpm-attach-reboot-v3-0-1c97dfa5024a@gmail.com>
 <20261126-tcpm-attach-reboot-v3-2-1c97dfa5024a@gmail.com>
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
In-Reply-To: <20261126-tcpm-attach-reboot-v3-2-1c97dfa5024a@gmail.com>

On Thu, Nov 26, 2026 at 09:19:22AM +0000, Arun Iyengar via B4 Relay wrote:
> From: Arun Iyengar <aiyengar1990@gmail.com>
> 
> The FUSB302 does not detect some sinks while toggling with Rp 3.0A.
> Toggle with the default current and set the requested one on attach.
> 
> Fixes: c034a43e72dd ("staging: typec: Fairchild FUSB302 Type-c chip driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>

Reviewed-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>

> ---
>  drivers/usb/typec/tcpm/fusb302.c | 12 ++++++++++--
>  1 file changed, 10 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/usb/typec/tcpm/fusb302.c b/drivers/usb/typec/tcpm/fusb302.c
> index 83bd287dadc7..64d02cc0ecae 100644
> --- a/drivers/usb/typec/tcpm/fusb302.c
> +++ b/drivers/usb/typec/tcpm/fusb302.c
> @@ -97,6 +97,7 @@ struct fusb302_chip {
>  	/* chip status */
>  	enum toggling_mode toggling_mode;
>  	enum src_current_status src_current_status;
> +	enum src_current_status toggling_src_current;
>  	bool intr_togdone;
>  	bool intr_bc_lvl;
>  	bool intr_comp_chng;
> @@ -942,10 +943,11 @@ static int tcpm_start_toggling(struct tcpc_dev *dev,
>  	}
>  
>  	mutex_lock(&chip->lock);
> -	ret = fusb302_set_src_current(chip, cc_src_current[cc]);
> +	chip->toggling_src_current = cc_src_current[cc];
> +	ret = fusb302_set_src_current(chip, SRC_CURRENT_DEFAULT);
>  	if (ret < 0) {
>  		fusb302_log(chip, "unable to set src current %s, ret=%d",
> -			    typec_cc_status_name[cc], ret);
> +			    typec_cc_status_name[TYPEC_CC_RP_DEF], ret);
>  		goto done;
>  	}
>  	ret = fusb302_set_toggling(chip, mode);
> @@ -1357,6 +1359,12 @@ static int fusb302_handle_togdone_src(struct fusb302_chip *chip,
>  			    typec_cc_status_name[cc2]);
>  		return fusb302_set_toggling(chip, toggling_mode);
>  	}
> +	ret = fusb302_set_src_current(chip, chip->toggling_src_current);
> +	if (ret < 0) {
> +		fusb302_log(chip, "cannot set src current, ret=%d", ret);
> +		return ret;
> +	}
> +	rd_mda = rd_mda_value[chip->src_current_status];
>  	/* set polarity and pull_up, pull_down */
>  	ret = fusb302_set_cc_polarity_and_pull(chip, cc_polarity, true, false);
>  	if (ret < 0) {
> 
> -- 
> 2.55.0
> 
> 

-- 
heikki
