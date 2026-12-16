Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413148;
	b=SwaMhi8ttx0xYfV1M2h3uUF7rU4Z+gKzUhiBQwfprAcAHpNafF5gWoEaZv5ErJQtO6cN
	 ysxq8iAHNqGbqukPk9/1xg1FxWKof3pPK0svKaoEMAEDRrF4Lf/s13MZlrR62Zq2NM6cn
	 V6qRRZEbtnGrhVlht/3zKlHd7t+wJDsPouFgCXpUNhiRhS5+rTO6xMqWG2XB0TocIVNOA
	 GA2iUQ9629EFWjX1SsWw1HYrIr0zDcFm7G/w53LSrJoSP8z2CVBg9Z7vLeDgK6IXW7A0p
	 0uiyPwp5PpQ2HLCrpGE/T1kpFILNcQlUlr0vu9K1zYfKqX9KU1whePLWKl2CdW9rtLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413148;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=3ctPdJfhv37xStMpS/mG3OTocDNwgTFs8wrpoL8ANMQ=;
	b=dfwLoK7KhAJYwUXNiyj0DZw4P0jzgeVZW0DW32Csx0nsLRNS98jn+ZCOfybE+6YLb1xf
	 70+QuUfqDdti6nCtekVkk70Xd247ibISRTWh/ybGwkbgN5XRj+PpmVrjVw/LAa3LYb/K4
	 8f7RT+8AL3MJwPKnsOkh6Y2iQkjb4vdkur03ZRacqGGBIBtFwtXiz0HNztzzx79hu3J1u
	 4aR1ThbRu7tvHM0h/04bTzKUG15vHL9hPYxfKyjq3sPZTSA4t4zLVIh7wyVkmuThi4qPF
	 W92jMcxiGk8bXvaCiBtUgenIga8mzvgsBFGuInBhfn31AcEqc6FzwXQMyT9heguouzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ES6uA7V3;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D672E606A31F;
	Wed, 16 Dec 2026 09:25:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D672E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ES6uA7V3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797413147; x=1828949147;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=3ctPdJfhv37xStMpS/mG3OTocDNwgTFs8wrpoL8ANMQ=;
  b=ES6uA7V3Nnx/it80P/OJXDrdbqS6nILVks9kC6Y3n8x3SeOY3cEJv9yF
   VdZV5RsrrkXjmEzsGG7g9LHT5elcuD5R80nFURIyOE7+CsrcELu/Ufo60
   1ezWSiurbnmCmJ2VbAmgHevYnX6S0JS3OdBYsa/CQCklXXAYOHW1u4CfE
   nC91ExeP1r+4tD2AKWJncWqpwXEq5ynTrgv63+e7KU3Zhqc+GYbuXVfQo
   7wkt8RLrQv8cs61T5a/g9piW7BJgtZk7z6lVamhgGsjHx89lsftET7+og
   vxG3rwZuyzIg0TC6Ka9c7qcPa+Z/deHendMDVrtVgmQLjVqJT5nlbME7y
   Q==;
X-CSE-ConnectionGUID: 9p88WcEhQMqVDZvz0RwkZQ==
X-CSE-MsgGUID: zcnZfvJjQH6Z5eJI7MDfzA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6515653"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6515653"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 01:25:47 -0800
X-CSE-ConnectionGUID: +Hu2DYsuSveyKuhnx/Xv4A==
X-CSE-MsgGUID: tlwRrJ8SRcCn6XpZ82+FMA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17052196"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa004.jf.intel.com with ESMTP; 16 Dec 2026 01:25:45 -0800
Received: by black.igk.intel.com (Postfix, from userid 1008)
	id 5428399; Wed, 16 Dec 2026 10:25:44 +0100 (CET)
Date: Wed, 16 Dec 2026 10:25:44 +0100
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: "Chia-Lin Kao (AceLan)" <acelan@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Andrei Kuchynski <akuchynski@chromium.org>,
	Benson Leung <bleung@chromium.org>,
	Hsin-Te Yuan <yuanhsinte@chromium.org>, Jacob Riff <jacob@riff.dk>,
	Johan Hovold <johan@kernel.org>, linux-usb@vger.kernel.org,
	"Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH v4] usb: typec: ucsi: Fix deadlock between port
 unregistration and DP altmode work
Message-ID: <ayJZGD808VN9pddM@black.igk.intel.com>
References: <20261216045006.2076332-1-acelan@gmail.com>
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
In-Reply-To: <20261216045006.2076332-1-acelan@gmail.com>

On Wed, Dec 16, 2026 at 12:50:06PM +0800, Chia-Lin Kao (AceLan) wrote:
> From: "Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>
> 
> Since commit 7aa7d4bf9d3f ("usb: typec: ucsi: Fix race condition and
> ordering in port unregistration"), ucsi_unregister_port() holds
> con->lock while it unregisters the partner and its alternate modes.
> Unregistering the DisplayPort partner altmode ends in dp_altmode_remove(),
> which does cancel_work_sync(&dp->work).
> 
> If dp->work is running at that point, it is waiting in
> ucsi_displayport_enter() -> ucsi_con_mutex_lock(). That helper only gives
> up when the connector reports disconnected. With a monitor still
> attached the connector stays connected, so the work spins on
> mutex_trylock()/msleep(20) forever and cancel_work_sync() never returns:
> 
>   INFO: task kworker/u98:3:351 blocked for more than 368 seconds.
>   Workqueue: events_dfl_long ucsi_init_work [typec_ucsi]
>    cancel_work_sync
>    dp_altmode_remove
>    device_release_driver
>    device_del
>    typec_unregister_altmode
>    ucsi_unregister_altmodes
>    ucsi_unregister_partner
>    ucsi_unregister_port
>    ucsi_init
>    ucsi_init_work
> 
> The altmode work itself does not show up in the hung task report
> because the trylock/msleep loop keeps scheduling.
> 
> This is hit when ucsi_init() fails after the ports were registered (for
> example on a PPM command timeout) with a DP sink connected. The stuck
> worker also holds the device lock, so a later poweroff hangs in
> device_shutdown().
> 
> Clear the cached UCSI_CONSTAT_CONNECTED bit in ucsi_unregister_port()
> before tearing down the partner, so ucsi_con_mutex_lock() sees the
> connector as disconnected, the altmode work bails out and
> cancel_work_sync() can complete. ucsi_con_mutex_lock() reads the bit
> without holding con->lock, so use test_bit() there to pair with the
> atomic clear_bit().
> 
> Fixes: 7aa7d4bf9d3f ("usb: typec: ucsi: Fix race condition and ordering in port unregistration")
> Suggested-by: Andrei Kuchynski <akuchynski@chromium.org>
> Cc: stable@vger.kernel.org
> Reviewed-by: Andrei Kuchynski <akuchynski@chromium.org>
> Signed-off-by: Chia-Lin Kao (AceLan) <acelan.kao@canonical.com>

Reviewed-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>

> ---
> v4: Use test_bit() instead of UCSI_CONSTAT() in ucsi_con_mutex_lock()
>     to pair with the atomic clear_bit() and avoid a KCSAN data race,
>     as suggested by Heikki Krogerus.
>     Carried Andrei's Reviewed-by from v3; the change is limited to
>     the reader side of the same approach.
> v3: Removed the comment from the code, since the commit message is detailed enough.
> v2: Drop the new 'unregistering' flag; clear the cached
>     UCSI_CONSTAT_CONNECTED bit in ucsi_unregister_port() instead,
>     as suggested by Andrei Kuchynski.
> ---
>  drivers/usb/typec/ucsi/ucsi.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
> index e117bd7a1e61..a5532ea87922 100644
> --- a/drivers/usb/typec/ucsi/ucsi.c
> +++ b/drivers/usb/typec/ucsi/ucsi.c
> @@ -2031,6 +2031,7 @@ static void ucsi_unregister_port(struct ucsi_connector *con)
>  
>  	if (con->wq) {
>  		mutex_lock(&con->lock);
> +		clear_bit(UCSI_CONSTAT_CONNECTED.offset, con->status);
>  		ucsi_unregister_partner(con);
>  		/*
>  		 * queue delayed items immediately so they can execute
> @@ -2358,7 +2359,7 @@ bool ucsi_con_mutex_lock(struct ucsi_connector *con)
>  
>  	while (connected && !mutex_locked) {
>  		mutex_locked = mutex_trylock(&con->lock) != 0;
> -		connected = UCSI_CONSTAT(con, CONNECTED);
> +		connected = test_bit(UCSI_CONSTAT_CONNECTED.offset, con->status);
>  		if (connected && !mutex_locked)
>  			msleep(20);
>  	}
> -- 
> 2.53.0

-- 
heikki
