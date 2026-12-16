Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415705;
	b=l3A0s1yAUwPa29vaAXzlgcMsAeEOpCcgWPOsajMFdorBdnrwdp194ewukcVW8sCdaGbP
	 VnVqW3d+0u6+ahuYR/QcFBM74kbPDe3qqFNGEaVa+uSXQsPnk/E+BBMMJRlkscgX37O3G
	 Qd3BR1ANFkF1ms5gPEy1N+qrW7XVypMsLKxtWPhI0kohuK7n9d8lGpbZZxKulrOadpj1i
	 sxwmDYAmkp8SLArHVdTlL862P4AFteiV2b0LypeQc2Ud0c8/hPjAvFNHSTArwZWr91pSg
	 IE0rTIjo9xPPz3kIea91u6BMUD+7ownhnDiks+Bc4hbftK+Hqby20rYpSenfzl8RFPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415705;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=VAxclfN6robvWJL10osd52DlS1PkOt6ndPTNl+08gUk=;
	b=kEb7TbfEPAbhfffvcgQhWL7Cu5a8M0p1D1pJeKQLJvUC+Wsu+3BpWm+NT8yKyGN/OubK
	 LEYXCBqpkXx9NxqEtTAPjxCLbximmKHo52UIbDYCIc4D/FKbvwJoaXE9VTStNnO2nej8x
	 asJAiSSnb5Ucg+UFmQ1w15Ia0o2UHEm17N4bLNeMTBxBX1xiAudcTg1tBty5D8+GyMz7L
	 NHLdXM5p8VUrcnGOalYAg8vsq5a96OtMkiqJeo8HRuqwAjF3cO9Ada9GGloZ5vvSRUuVs
	 EyDtlEmMo4I3C9CHmBpJ0PHijOzu8tnixMdn6KfBfgsM3h8v9CGWLLtg042BzVSQg+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ioVI3fde;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88B4A606A31F;
	Wed, 16 Dec 2026 10:08:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88B4A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ioVI3fde
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797415704; x=1828951704;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Hnq+rNedGvEGhV6DIAdRlr6VR7s6cP6pFu5u9Ak6v54=;
  b=ioVI3fde0J2+xBgWd4tkPcvijVikiEgmj0fFJfEw5DwixREBDKqARiYd
   KY7GDXoljcztzky22/3forKI1f8ja+6QmNPHi2CBgeG5fDsF9g7I0Ibrx
   +pNAA9eHgBsKsbKCXgiTNL5lDXlrhHWI+6swroF6/RFCCDNGYN0GRuaJh
   oo4kwF9YUGGuuORZH2QaD8mClvAozG5sEY0jTdw4h4t9mox+chTS6tsj0
   tL8NK4DRhJEKoYO1vg2fhh94eVHXDco99ikRUgCGKEvsrCbIEwXEv8n7V
   ggjdVaCP0UGREhpyoyIMkCuhmA3iK66Il9ibelrP6GJdeDB+JCdv7LNjQ
   A==;
X-CSE-ConnectionGUID: kn6MObpITJOXo0U7PqMdqQ==
X-CSE-MsgGUID: bVBl+0lbTxiw4Z8KrscuyA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="152243"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="152243"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 02:08:24 -0800
X-CSE-ConnectionGUID: ZM9WpxUITMi9+FA8zLLTow==
X-CSE-MsgGUID: S/29DktFT0ixXJa0ys8STg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="19029430"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa011.fm.intel.com with ESMTP; 16 Dec 2026 02:08:23 -0800
Received: by black.igk.intel.com (Postfix, from userid 1008)
	id ECB2299; Wed, 16 Dec 2026 11:08:21 +0100 (CET)
Date: Wed, 16 Dec 2026 11:08:21 +0100
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: Alexey Charkov <alchark@flipper.net>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Biju Das <biju.das@bp.renesas.com>, linux-usb@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 1/2] usb: typec: hd3ss3220: Use the interrupt trigger
 from firmware
Message-ID: <ayJjFcP1ZcftM1nj@black.igk.intel.com>
References: <20261214-hd3ss3220-irq-v1-0-47cf854dcb42@flipper.net>
 <20261214-hd3ss3220-irq-v1-1-47cf854dcb42@flipper.net>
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
In-Reply-To: <20261214-hd3ss3220-irq-v1-1-47cf854dcb42@flipper.net>

On Mon, Dec 14, 2026 at 03:33:02PM +0400, Alexey Charkov wrote:
> The HD3SS3220 holds INT_N low until software clears INTERRUPT_STATUS, and
> seven of the eight device trees that wire up its interrupt describe it as
> level-low, but the driver requests a falling edge regardless.
> 
> Behind a PCAL6416A I/O expander, an event that comes shortly after the
> handler has cleared the previous one gets lost: INT_N rises at the clear
> and falls again before the expander next reads its inputs, and the
> expander reports both changes as one interrupt carrying the latched
> rise. Nothing clears the new event, so INT_N stays low, and the port
> misses that attach or detach, and every later one, until something else
> makes the expander read its inputs again. On a Flipper One with a
> partner switching its Rd on and off, this happened 9 times in 2800 attach
> and detach cycles, and never with the trigger from the device tree.
> 
> Request the interrupt without a trigger type, so that the one from
> firmware applies. lemans-evk, the one that asks for a falling edge,
> keeps it.
> 
> Fixes: 1c48c759ef4b ("usb: typec: driver for TI HD3SS3220 USB Type-C DRP port controller")
> Cc: stable@vger.kernel.org
> Signed-off-by: Alexey Charkov <alchark@flipper.net>

Acked-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>

> ---
>  drivers/usb/typec/hd3ss3220.c | 3 +--
>  1 file changed, 1 insertion(+), 2 deletions(-)
> 
> diff --git a/drivers/usb/typec/hd3ss3220.c b/drivers/usb/typec/hd3ss3220.c
> index bdd4eaeca753..f8204b4a9c0b 100644
> --- a/drivers/usb/typec/hd3ss3220.c
> +++ b/drivers/usb/typec/hd3ss3220.c
> @@ -530,8 +530,7 @@ static int hd3ss3220_probe(struct i2c_client *client)
>  
>  	if (client->irq > 0) {
>  		ret = devm_request_threaded_irq(&client->dev, client->irq, NULL,
> -					hd3ss3220_irq_handler,
> -					IRQF_TRIGGER_FALLING | IRQF_ONESHOT,
> +					hd3ss3220_irq_handler, IRQF_ONESHOT,
>  					"hd3ss3220", &client->dev);
>  		if (ret)
>  			goto err_unreg_port;
> 
> -- 
> 2.56.1
> 

-- 
heikki
