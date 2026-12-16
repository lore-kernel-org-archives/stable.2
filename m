Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416606;
	b=LNJwy8zDXJBtzpS4WTZUOBNgvyhjv6UYh26EM/JfxH2ocyp/WXoXwoteMCc279OLXIWy
	 yOaEYXVkXB0WDDQcRShgIOg9MlNWyESgKmDjMxFJjxc6h5MOi9DtHbrjYyaJanpACoTv8
	 vwBsueKEgwMZFR9UIT1C6bpmYNl6kcmsJpVN89s79KQ3mAIRQJsdq3lBxz1bPmI+/4cAe
	 m16ucaqn7yicXFa9JcOJMum/2nhxlqEZA53leo2KHCVKIYbu+Z3K1gcCu4rf2QvU5+N+V
	 gS2FlQTwWpfERj/wzzyBAKQTQjDXPcMyjIdGk+2KHjBwPCgk0e5RSlZ2tMA1ldBOslg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416606;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=/9dPIKrHI5HrLlpfmPREPOrthx8arLhuhgDL56OrXVc=;
	b=AHzgDCDCVbiaEheMOHo25Jn6o8wqba4gfIXtbe37uFTtX8dU1dQbWayUiYb1oBr4/LpZ
	 cZbwLJtkVH6FsFXsqXOJ7BunRKVWcHv1bVCF52b8P4uUSbrnJaBdmgltqzTUkEbfN40+1
	 DKz0ilOsbvLuYdgZkFBrePwIdQKZCL6O9EJg5MiBFLnzlSWfgvdYwYafi3sU44jIEZoeD
	 rpQI5z/aoQVdkkvfNuUTIuJ6IhqqUWLClfZ10QrxkDQdMoiOy/KKHPZuAJjCghO1DlYbD
	 lnDMieKYo5vdEcHljLRv8hzT4Du8eTqXkbkeo4dAQAQ7D00gh4FT8ll4PHWkimLO0uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OQITx3YF;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 741DE606A31F;
	Wed, 16 Dec 2026 10:23:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 741DE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OQITx3YF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797416606; x=1828952606;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=YX5uRrwnID+aTJuI8A94NCJm1Vu8NcoZ/oEBCjx0UbU=;
  b=OQITx3YFVAX2VhmAO5zdJffaGcesLXO88MzMvYoC1V13LgKjHjJBogQJ
   9E3yE3Qzlyy93C8B1Pez/dJRCsAU0RgGH/kodAPcPv5LH0Cyu1IacyAgY
   iEgvS8ozdbuL7hz6OMtJG9m/kEPhalU85eT/EUdXLSz0AgHCPd7xbJTLt
   YdLDyBaWeu9Hi2t+hLBemMRu9E9qtcn0uVP1Ys+h6tktMxNYYCbXouJq/
   2WtLfk0n2QZAwgInVTzH9OwvrULBR6mxjqOerAnM63MhWZ7tSke2BIzUx
   uZchdBpTI5iK1dzXff4yBC9P9Ruj8+yPmBeBhHyGrdiKgBt1nO1/J6S0p
   A==;
X-CSE-ConnectionGUID: e72/SJm+TSyOSiR1hyEMQg==
X-CSE-MsgGUID: tMdi8ulkTs6eA+EhibK/KA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="712121"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="712121"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 02:23:25 -0800
X-CSE-ConnectionGUID: NdIE7Uc9QdKbDkY05BS82w==
X-CSE-MsgGUID: xY/Cs2psRxWG1v7IkpS5Bg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17546261"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa009.fm.intel.com with ESMTP; 16 Dec 2026 02:23:23 -0800
Received: by black.igk.intel.com (Postfix, from userid 1008)
	id 19F3599; Wed, 16 Dec 2026 11:23:22 +0100 (CET)
Date: Wed, 16 Dec 2026 11:23:22 +0100
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: RD Babiera <rdbabiera@google.com>
Cc: badhri@google.com, gregkh@linuxfoundation.org, kyletso@google.com,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] usb: typec: tcpm: stop VDM state machine and skip CC
 updates on detach
Message-ID: <ayJmmix8z5syh3DH@black.igk.intel.com>
References: <20261215005556.1027675-2-rdbabiera@google.com>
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
In-Reply-To: <20261215005556.1027675-2-rdbabiera@google.com>

Hi RD,

I noticed that sashiko-bot found some issues (I hate that I have to
always dig out the sashiko report separately), so I'll nitpick a
little about the commit message :)

On Tue, Dec 15, 2026 at 12:55:57AM +0000, RD Babiera wrote:
> When a Source initiates a Structured VDM in VDM_STATE_READY, it
> transitions to VDM_STATE_SEND_MESSAGE and arms vdm_state_machine_timer.
> Similarly, when a partner responds BUSY, tcpm_handle_vdm_request()
> transitions to VDM_STATE_WAIT_RSP_BUSY and arms vdm_state_machine_timer.
> 
> If the port detaches before that timer expires, tcpm_reset_port() clears
> port->attached, port->pd_capable, and port->vdm_sm_running, and
> SRC_UNATTACHED / SNK_UNATTACHED subsequently restarts DRP toggling.
> However, tcpm_reset_port() does not cancel vdm_state_machine_timer, does
> not reset port->vdm_state or queued VDM fields, and leaves
> port->pwr_role set to TYPEC_SOURCE.
> 
> When the stale timer later fires in TOGGLING, VDM_STATE_SEND_MESSAGE
> transmits on the disconnected port without checking port->attached,
> fails into VDM_STATE_ERR_SEND, and calls tcpm_ams_finish() (and
> VDM_STATE_WAIT_RSP_BUSY calls tcpm_ams_finish() directly). Because
> port->pwr_role is still TYPEC_SOURCE and port->pd_capable is false,
> tcpm_ams_finish() calls tcpm_set_cc(port, tcpm_rp_cc(port)), overwriting
> TCPC_ROLE_CTRL with static Rp and clearing DRP while TCPM remains in
> TOGGLING. The port can no longer detect source-only USB-C chargers until
> an Rd-presenting partner attaches or the system reboots.
> 
> Similarly, neither _tcpm_pd_hard_reset() nor HARD_RESET_START cancels
> vdm_state_machine_timer or resets VDM state. An incoming Hard Reset
> transitions port->state to HARD_RESET_START in event_work before
> state_machine runs, so an already-queued vdm_state_machine work item can
> still execute ahead of HARD_RESET_START on port->wq, or a pending VDM
> timer can fire during Hard Reset recovery and clobber port->ams or CC
> while PD communication is disabled.

Okey, so if I understood that correctly, there is a race condition
where the VDM state machine timer is left running after a port detach
or a hard reset, right?

The fix is to introduce that helper where you cancel the timer and
reset the state machine.

I don't think all those details are necessary in the commit message,
so please consider making it a bit more shorter. I think it's easier
to get the details by looking at the code, at least for me.

Thanks,

> Add tcpm_reset_vdm_state_machine() to cancel vdm_state_machine_timer and
> clear VDM state in tcpm_reset_port(), _tcpm_pd_hard_reset(), and
> HARD_RESET_START. Lift the tcpm_can_send_vdm(port->state) check alongside
> port->attached to the top of vdm_run_state_machine() and after
> tcpm_pd_transmit() reacquires port->lock (preserving VDM_STATE_DONE), and
> skip source CC updates in tcpm_ams_finish() when port->attached is false.
> 
> Fixes: 0908c5aca31e ("usb: typec: tcpm: AMS and Collision Avoidance")
> Fixes: f1fbd950b59b ("usb: typec: tcpm: Fix wrong handling for Not_Supported in VDM AMS")
> Cc: stable@vger.kernel.org
> Signed-off-by: RD Babiera <rdbabiera@google.com>
> Reviewed-by: Badhri Jagan Sridharan <badhri@google.com>
> ---
>  drivers/usb/typec/tcpm/tcpm.c | 59 +++++++++++++++++++++--------------
>  1 file changed, 36 insertions(+), 23 deletions(-)
> 
> diff --git a/drivers/usb/typec/tcpm/tcpm.c b/drivers/usb/typec/tcpm/tcpm.c
> index d839695f6f34..9bac681eb34a 100644
> --- a/drivers/usb/typec/tcpm/tcpm.c
> +++ b/drivers/usb/typec/tcpm/tcpm.c
> @@ -1122,13 +1122,15 @@ static void tcpm_ams_finish(struct tcpm_port *port)
>  {
>  	tcpm_log(port, "AMS %s finished", tcpm_ams_str[port->ams]);
>  
> -	if (port->pd_capable && port->pwr_role == TYPEC_SOURCE) {
> -		if (port->negotiated_rev >= PD_REV30)
> -			tcpm_set_cc(port, SINK_TX_OK);
> -		else
> -			tcpm_set_cc(port, SINK_TX_NG);
> -	} else if (port->pwr_role == TYPEC_SOURCE) {
> -		tcpm_set_cc(port, tcpm_rp_cc(port));
> +	if (port->attached && port->pwr_role == TYPEC_SOURCE) {
> +		if (port->pd_capable) {
> +			if (port->negotiated_rev >= PD_REV30)
> +				tcpm_set_cc(port, SINK_TX_OK);
> +			else
> +				tcpm_set_cc(port, SINK_TX_NG);
> +		} else {
> +			tcpm_set_cc(port, tcpm_rp_cc(port));
> +		}
>  	}
>  
>  	port->in_ams = false;
> @@ -1763,6 +1765,17 @@ static void mod_vdm_delayed_work(struct tcpm_port *port, unsigned int delay_ms)
>  	}
>  }
>  
> +static void tcpm_reset_vdm_state_machine(struct tcpm_port *port)
> +{
> +	hrtimer_cancel(&port->vdm_state_machine_timer);
> +	port->vdm_state = VDM_STATE_DONE;
> +	port->vdm_retries = 0;
> +	port->vdo_data[0] = 0;
> +	port->vdo_count = 0;
> +	port->vdo_retry = 0;
> +	port->vdm_sm_running = false;
> +}
> +
>  static void mod_enable_frs_delayed_work(struct tcpm_port *port, unsigned int delay_ms)
>  {
>  	if (delay_ms) {
> @@ -2981,23 +2994,15 @@ static void vdm_run_state_machine(struct tcpm_port *port)
>  	u32 vdo_hdr = port->vdo_data[0];
>  	u32 response[8] = { };
>  
> +	/* Only run VDM state machine if attached and in a VDM-eligible state */
> +	if (!port->attached || !tcpm_can_send_vdm(port->state)) {
> +		if (port->vdm_state > VDM_STATE_DONE)
> +			port->vdm_state = VDM_STATE_ERR_BUSY;
> +		return;
> +	}
> +
>  	switch (port->vdm_state) {
>  	case VDM_STATE_READY:
> -		/* Only transmit VDM if attached */
> -		if (!port->attached) {
> -			port->vdm_state = VDM_STATE_ERR_BUSY;
> -			break;
> -		}
> -
> -		/*
> -		 * if there's traffic or we're not in PDO ready state don't send
> -		 * a VDM.
> -		 */
> -		if (!tcpm_can_send_vdm(port->state)) {
> -			port->vdm_sm_running = false;
> -			break;
> -		}
> -
>  		/* TODO: AMS operation for Unstructured VDM */
>  		if (PD_VDO_SVDM(vdo_hdr) && PD_VDO_CMDT(vdo_hdr) == CMDT_INIT) {
>  			switch (PD_VDO_CMD(vdo_hdr)) {
> @@ -3137,6 +3142,12 @@ static void vdm_run_state_machine(struct tcpm_port *port)
>  		for (i = 0; i < port->vdo_count; i++)
>  			msg.payload[i] = cpu_to_le32(port->vdo_data[i]);
>  		res = tcpm_pd_transmit(port, port->tx_sop_type, &msg);
> +		if (!port->attached || !tcpm_can_send_vdm(port->state) ||
> +		    port->vdm_state != VDM_STATE_SEND_MESSAGE) {
> +			if (port->vdm_state == VDM_STATE_SEND_MESSAGE)
> +				port->vdm_state = VDM_STATE_ERR_BUSY;
> +			break;
> +		}
>  		if (res < 0) {
>  			port->vdm_state = VDM_STATE_ERR_SEND;
>  		} else {
> @@ -5190,7 +5201,7 @@ static void tcpm_reset_port(struct tcpm_port *port)
>  	tcpm_enable_auto_vbus_discharge(port, false);
>  	port->in_ams = false;
>  	port->ams = NONE_AMS;
> -	port->vdm_sm_running = false;
> +	tcpm_reset_vdm_state_machine(port);
>  	tcpm_update_vdm_discovery_state(port, VDM_DISCOVERY_UNKNOWN);
>  	mod_vdm_discovery_cancel_delayed_work(port);
>  	tcpm_unregister_altmodes(port);
> @@ -6118,6 +6129,7 @@ static void run_state_machine(struct tcpm_port *port)
>  			port->tcpc->enable_frs(port->tcpc, false);
>  		port->hard_reset_count++;
>  		port->tcpc->set_pd_rx(port->tcpc, false);
> +		tcpm_reset_vdm_state_machine(port);
>  		tcpm_unregister_altmodes(port);
>  		port->nr_sink_caps = 0;
>  		tcpm_update_vdm_discovery_state(port, VDM_DISCOVERY_UNKNOWN);
> @@ -7115,6 +7127,7 @@ static void _tcpm_pd_hard_reset(struct tcpm_port *port)
>  		break;
>  	}
>  
> +	tcpm_reset_vdm_state_machine(port);
>  	if (port->ams != NONE_AMS)
>  		port->ams = NONE_AMS;
>  	if (port->hard_reset_count < PD_N_HARD_RESET_COUNT)
> 
> base-commit: 6e5c10c060869eb99a041e35c669ad121e72ce54
> -- 
> 2.98.0.rc1.278.g4ba0cf19fe-goog

-- 
heikki
