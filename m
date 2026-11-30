Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046468;
	b=YvV1XFQGFagvsGvH0WvU+lOCVx0ONLsUBHCD+sXB0Ob+o9pRKUKGqoHkTxd4mot9QiiB
	 BfgYvFZOTXgmb6pwoQAutf0tC0VmnFgE12Yg+XvVtpgEt7CM8c2vnf515JcRpKOPxkHxF
	 GG5MdV8fAy2tsFHLajjfVlG0iFW0NsYXdzak3f8LGuXJEa1C7M7aEseIZLh3fgr1mZ+az
	 B74sbLZldEvnpmj3DWgeL+XU78C8Un+YbXZ2Dx9beGBZfVD5IanpXs2jo+poBbJJKfyre
	 LVGjnWlvv9yZp/PCkHfyz5DocDxq8rwRe+zof3Amkv+mGU7xD7j1HKC/+eXngnfzlUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046468;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=NMnS+9N9GeeH91tPJV2wqnoklgtNls/yih/PHNn1Sx4=;
	b=Hd37EPA56KzTUm8cudErWeyyIks8sb5t0GnENGJT4UlM/gEo1tvSh/+veREH9aHnk/br
	 LuqgW43nqsLJ0UwXPRJ+RALvFOORljGZTRYw7h042aTNYbdg6imeE7OfppIu0iO8lVdi0
	 I/rQrSFy1BbkNvz9BDL0TswCvDeWEV9Vm2m9exNyZgsOUQ39ltvrayMCDBZ5vUZgZeAsr
	 1jQlPc6xJ/mKiSD5IsNy3Djmhwaz69IF0tUlZvgYbu01XJo314rSCQfBConEBSvwhZAcZ
	 vHXikXykBMppOcMO3vhb6+XuRMP4krYPTj5EMg333oVuBjtjPZlav0glTLHhsVgDrmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=U2jx0c2u;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC08A606A320;
	Mon, 30 Nov 2026 13:47:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC08A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=U2jx0c2u
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796046468; x=1827582468;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=NMnS+9N9GeeH91tPJV2wqnoklgtNls/yih/PHNn1Sx4=;
  b=U2jx0c2uhWvrnx/v4xUwYu80HcgFugwHZnZzhiQXi8b7lXZYPwxd+FM0
   up8elRq5OjDuQtjuShFO7KcFcjE7FjBu2CfVjWMg160/XvuXv5pyOVtYc
   dCuC6KrPptXno3JQCG0haUH+3Ios2vWgnZxtkI/5/B/+P4m7+usnn1y9d
   99ZlBEBIxmF8AV5N9K/LxnRuMOYxKr2BzhTfeqzGNWR7ivoVO8DyhuQ3I
   BnAkwkjfW1Kr07K40VcDCynCd8TSHdh/JdaSVVF9PSBqlzCXkzfJ8wdME
   NElvBkLqbeXiHHDuV9UsdNG1PxPV+IfFEs/zq5hEKQ96WgM6DIeQ9tGk2
   w==;
X-CSE-ConnectionGUID: dSESlBeoSfyRD3kXKLAZAA==
X-CSE-MsgGUID: Hfj/lyLrRrSjeH8WxRFbqg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4721016"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4721016"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 05:47:47 -0800
X-CSE-ConnectionGUID: V8p/ednQRtKxx47Ns2m6UA==
X-CSE-MsgGUID: J1Sn+tSbTfqiw0jwGsuu9g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="12930104"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa004.fm.intel.com with ESMTP; 30 Nov 2026 05:47:45 -0800
Received: by black.igk.intel.com (Postfix, from userid 1008)
	id 2D1FD99; Mon, 30 Nov 2026 14:47:44 +0100 (CET)
Date: Mon, 30 Nov 2026 14:47:44 +0100
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: aiyengar1990@gmail.com
Cc: Badhri Jagan Sridharan <badhri@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Heiko Stuebner <heiko@sntech.de>, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 1/2] usb: typec: tcpm: Don't cut a pending state delay
 short on a re-queue
Message-ID: <aw1-gEcCXWg8UgkG@black.igk.intel.com>
References: <20261126-tcpm-attach-reboot-v3-0-1c97dfa5024a@gmail.com>
 <20261126-tcpm-attach-reboot-v3-1-1c97dfa5024a@gmail.com>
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
In-Reply-To: <20261126-tcpm-attach-reboot-v3-1-1c97dfa5024a@gmail.com>

On Thu, Nov 26, 2026 at 09:19:21AM +0000, Arun Iyengar via B4 Relay wrote:
> From: Arun Iyengar <aiyengar1990@gmail.com>
> 
> A re-queue while the work runs applies a pending delayed state at once
> (the 100 ms ErrorRecovery took 6 us). Re-arm the timer for the time left.
> 
> Fixes: 3ed8e1c2ac99 ("usb: typec: tcpm: Migrate workqueue to RT priority for processing events")
> Cc: stable@vger.kernel.org
> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>

Reviewed-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>

> ---
>  drivers/usb/typec/tcpm/tcpm.c | 5 +++++
>  1 file changed, 5 insertions(+)
> 
> diff --git a/drivers/usb/typec/tcpm/tcpm.c b/drivers/usb/typec/tcpm/tcpm.c
> index 51e5c72799f2..565073b4ca93 100644
> --- a/drivers/usb/typec/tcpm/tcpm.c
> +++ b/drivers/usb/typec/tcpm/tcpm.c
> @@ -6572,6 +6572,11 @@ static void tcpm_state_machine_work(struct kthread_work *work)
>  
>  	/* If we were queued due to a delayed state change, update it now */
>  	if (port->delayed_state) {
> +		if (ktime_after(port->delayed_runtime, ktime_get())) {
> +			hrtimer_start(&port->state_machine_timer,
> +				      port->delayed_runtime, HRTIMER_MODE_ABS);
> +			goto done;
> +		}
>  		tcpm_log(port, "state change %s -> %s [delayed %ld ms]",
>  			 tcpm_states[port->state],
>  			 tcpm_states[port->delayed_state], port->delay_ms);
> 
> -- 
> 2.55.0
> 
> 

-- 
heikki
