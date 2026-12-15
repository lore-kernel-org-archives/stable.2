Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344568;
	b=qEVwHIw+SOFAFCAzXFjMaOH0/Pd/H4WtmKitvJH8280VjQVPC4matpV0o1MF5ysA7A0g
	 rVNU6IRvHesKaFYDIS6Hxr0+pO0bDV7lDJZgfF8e3IP4aZCm5NPtYnFRlw7c/Qniq+bnF
	 1LN8PNN0EsjO3oFCVZiPP6uE1izgiNxhyNsuXgNLDU+mCDzHpNMiJUyl0vumhiu3b7TSG
	 PzGlx0p3p3wOIYxiDZTVviw12tKdAifm5y1usX1QL8hdXRBLaaZjDD4EpoBzVfM1lnrgZ
	 2setLc9RVk9n+IOOqEJYMUKd2vHRjWQBMwoQKo5Icewu5Cg0w/RVMGEhHfyFvHmIJ6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344568;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=5L9hZISpT7Qcokx8F/QFYNLpEsvm8Tnx6mss8kNcOME=;
	b=CqBoBzW0Jj+tO/0MioZJPVq898DWSLANz8P3pfSZPeeH1RpcW5bV/lTJgqMBw3zGSsDL
	 PX/xWSkIPvzjoqnup1kG5d0/zSXZyA2NRAKvAX0KgDQFGLQfZ0Vz+01VadL3esuas2R89
	 mboEh1rSicrk4UzZKRp2/CmegIy+i/hxW0QvJgdINLl0K3KdBH9P8SMC2ISgB63g92n+H
	 tHg0EYAneP3kWyL3pyAu6CVnYdK16UH/L2ObiGoBJ6cZZAo+Rh1P4S3RuNEcEZ+1MQENd
	 Y7BCS+PK8EjElXsZJS+qlQt7K6/Xgm2YlkrDBUZGjWVzJv6pSYuYtCHOxyZ0YzE+U4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Xi1EMJ8n;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEAC4606A31D;
	Tue, 15 Dec 2026 14:22:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEAC4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Xi1EMJ8n
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797344567; x=1828880567;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=5L9hZISpT7Qcokx8F/QFYNLpEsvm8Tnx6mss8kNcOME=;
  b=Xi1EMJ8nSsgVemnKLhMVs7cwRYPjvBiVZLC0rmRyJLH5K2CJIxZUYR/C
   wNAgwKiW/q2x3bIOXeE30V1KX2GYa/Uuti6NpW71eYu/z82DxBKLLy5aH
   kOq1wnmT/iOZqsuinNb96jLEHKfvUU21+xplcNum9LRonB4b9VLX+AhB6
   0yF/HdV/S+pq824jw6M6gHDgKQdMU8EwYGurztrBElt3XoCc6xDGhu/8k
   Ml+y2WAOc/R7S3KvakKtgp2ZoKRHDS/yLnaz286JyHtVr46nV24tk/2Ic
   DNIeZA9OUmndXK0A9HZ86kNPim3piv5Kb/b0fyh10iaHk/z3gqkKRe0AJ
   A==;
X-CSE-ConnectionGUID: XQAa/RXmQKyO+Y36YNV6CA==
X-CSE-MsgGUID: vcWoVq9uRhWa5389mTXQgQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6331034"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6331034"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 06:22:47 -0800
X-CSE-ConnectionGUID: mQRituPsTZWJIEjE6npQVg==
X-CSE-MsgGUID: 5yexl6jDSR2yZ6uNQwiTKQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="16813501"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa005.jf.intel.com with ESMTP; 15 Dec 2026 06:22:45 -0800
Received: by black.igk.intel.com (Postfix, from userid 1008)
	id E4D909D; Tue, 15 Dec 2026 15:22:43 +0100 (CET)
Date: Tue, 15 Dec 2026 15:22:43 +0100
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: "Chia-Lin Kao (AceLan)" <acelan@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Andrei Kuchynski <akuchynski@chromium.org>,
	Benson Leung <bleung@chromium.org>,
	Hsin-Te Yuan <yuanhsinte@chromium.org>, Jacob Riff <jacob@riff.dk>,
	Johan Hovold <johan@kernel.org>, linux-usb@vger.kernel.org,
	"Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH v3] usb: typec: ucsi: Fix deadlock between port
 unregistration and DP altmode work
Message-ID: <ayFNMwSs7oguOCrk@black.igk.intel.com>
References: <20261215010559.1800104-1-acelan@gmail.com>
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
In-Reply-To: <20261215010559.1800104-1-acelan@gmail.com>

On Tue, Dec 15, 2026 at 09:05:59AM +0800, Chia-Lin Kao (AceLan) wrote:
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
> cancel_work_sync() can complete.
> 
> Fixes: 7aa7d4bf9d3f ("usb: typec: ucsi: Fix race condition and ordering in port unregistration")
> Suggested-by: Andrei Kuchynski <akuchynski@chromium.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: Chia-Lin Kao (AceLan) <acelan.kao@canonical.com>
> ---
> v3: Removed the comment from the code, since the commit message is detailed enough.
> v2: Drop the new 'unregistering' flag; clear the cached
>     UCSI_CONSTAT_CONNECTED bit in ucsi_unregister_port() instead,
>     as suggested by Andrei Kuchynski.
> ---
>  drivers/usb/typec/ucsi/ucsi.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
> index e117bd7a1e61..ba5aff80276c 100644
> --- a/drivers/usb/typec/ucsi/ucsi.c
> +++ b/drivers/usb/typec/ucsi/ucsi.c
> @@ -2031,6 +2031,7 @@ static void ucsi_unregister_port(struct ucsi_connector *con)
>  
>  	if (con->wq) {
>  		mutex_lock(&con->lock);
> +		clear_bit(UCSI_CONSTAT_CONNECTED.offset, con->status);

I think that you now need to use test_bit(UCSI_CONSTAT_CONNECTED, ...)
instead of UCSI_CONSTAT(con, CONNECTED) in that ucsi_con_mutex_lock()
function.

Thanks,

-- 
heikki
