Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256519;
	b=ncr4m79akVf58Bu72Hw4BJNX6eUy51HDHlXCZky1DzaUzBCXGflzfqbrH/jkWIIHd0d6
	 AxdoySzHrF8I3f3ZY/BjzfeNV6oYG+xzDdbyJQyMl2VXMuhm6kJ9vxjCp1ojIZVQh5sbY
	 l0/G+yDo2M5XwHuDg/O6gbzHmht98F+arnNLT1hbh/5y3EnYlG06q8yQtgehiqmvILdUx
	 cjA2lIKemaRMwble2jAzmZZ/Vlbnpfxzhsfojjbqp5+7QpnM5COJ9p828RbpUhO/2APOd
	 p+/6/KXgk8LcrXtN0BC83n3HZWvsE1g8X42YpfiByWMkm+PfPlk170ChyYgZPOwOf5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256519;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=CW4Gg7rec7UF60FdRG/XCClhasLT/GfFPq4Avk66FeY=;
	b=byP4gBW0/aQLjhDRQ/DZ7+V0M/nHyXkKEc+8cV1qm/viQRdMotphqC3vI0vnWmtQJaBn
	 AuspJY7MaK1pInnFaCz7qtV6NvgAABzVO0frkyJzLDaelYbYGwKLEkqou8XbLXFHBe7sb
	 BMMP6K8KeFxzpq0L4TVHgoq6bo0SPxnsDZgcrH8/sR8nAkqTXMfbiCcZjYv+YaH746TrP
	 ZhSVzI5wEcyR3QQqe/QUbHiiO0snHzphwfxbc5asyzs1zW+bCVuXnIjKyHeKEDwAIou4J
	 lD0IeNxup1RwgUDplH++BjED4YB/xdj86Rnmt2A1HoWIrKVK+H+OSWn3zNG/n6UDowg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HvwPTUSp;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73F31606A31D;
	Mon, 14 Dec 2026 13:55:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73F31606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HvwPTUSp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797256518; x=1828792518;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=CW4Gg7rec7UF60FdRG/XCClhasLT/GfFPq4Avk66FeY=;
  b=HvwPTUSphpRDcboK2iP0rHG9pvHhjb/aG59OHDCveTNhKc8qM3VG/njQ
   sToWjGXN9wBeYktKRc4JH2hUbsiROgsesVUMILF5rlZH7N6iW7dBj+t/5
   Mi6e+Ym5qJ8vCvNJ2jc+yNbO3GhJ+wf95wvPLq8lYOk4uAvHezecWNWmA
   6PDVGjsKMIL5N2pK64k7+0gPHBmFLXAioqhlfAE5TgcQ5FJ2AHNxnzy2y
   GmR5PXpDIBKD7gBuJ3un8GeW9SsC+pe7HX6FFtKqfjyQkiRb85d/5dSk4
   ZHqd3eIq0TPySS7l7H9/KJRDUomtK+IZP0RvwlZ9Ecl5AC8ByUjg5BvZk
   g==;
X-CSE-ConnectionGUID: TY5Frv2USe6LN2BHuhYnxA==
X-CSE-MsgGUID: DvI6rL6gQCKJwk8bEB817w==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6136723"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6136723"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 05:55:17 -0800
X-CSE-ConnectionGUID: vzxrzPk/QyqSxvLFOXRPRQ==
X-CSE-MsgGUID: VM8FPPq3RbWdNuxaZKDp5A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16673065"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa002.jf.intel.com with ESMTP; 14 Dec 2026 05:55:15 -0800
Received: by black.igk.intel.com (Postfix, from userid 1008)
	id 230BF9B; Mon, 14 Dec 2026 14:55:14 +0100 (CET)
Date: Mon, 14 Dec 2026 14:55:14 +0100
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: "Chia-Lin Kao (AceLan)" <acelan@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Andrei Kuchynski <akuchynski@chromium.org>,
	Benson Leung <bleung@chromium.org>,
	Hsin-Te Yuan <yuanhsinte@chromium.org>, Jacob Riff <jacob@riff.dk>,
	Johan Hovold <johan@kernel.org>,
	Dmitry Baryshkov <lumag@kernel.org>, linux-usb@vger.kernel.org,
	"Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH v4] usb: typec: ucsi: recover from silent PPM completion
 in sync_control
Message-ID: <ax_1QtHzb20YtdPE@black.igk.intel.com>
References: <20261209035017.382050-1-acelan@gmail.com>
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
In-Reply-To: <20261209035017.382050-1-acelan@gmail.com>

On Wed, Dec 09, 2026 at 11:50:17AM +0800, Chia-Lin Kao (AceLan) wrote:
> From: "Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>
> 
> Some firmware completes UCSI commands and sets COMMAND_COMPLETE (or
> ACK_COMPLETE for ACK_CC_CI) in CCI but never fires the ACPI notify that
> would wake ucsi_sync_control_common().  The driver then times out after
> 5 seconds and returns -ETIMEDOUT, even though the EC finished the command
> successfully.

I think you need to fix the sashiko finding in any case, so can you
mention here on which system you see this happening.

Thanks,

> Fix this by polling CCI once via poll_cci() on timeout.  If the relevant
> completion bit is already set, the EC finished silently; fall through to
> out_clear_bit so the normal read_cci()/read_message_in() path retrieves
> the data and ucsi_run_command() issues ACK_CC_CI as usual.  Only return
> -ETIMEDOUT when the EC has genuinely not completed the command.
> 
> Guard the poll_cci() call with a NULL check: if a backend does not
> provide the op, skip the poll and keep reporting -ETIMEDOUT rather than
> dereferencing a NULL function pointer.
> 
> Fixes: 584e8df58942 ("usb: typec: ucsi: extract common code for command handling")
> Cc: <stable@vger.kernel.org> # 6.14+
> Signed-off-by: Chia-Lin Kao (AceLan) <acelan.kao@canonical.com>
> 
> ---
> v3 -> v4:
> - rebased onto usb-next (applies cleanly, no functional changes)
> v2 -> v3:
> - rebase and resolve conflicts against v7.2
> - Invert the post-timeout completion check so the empty "silent
>   completion" branch falls straight through to out_clear_bit instead
>   of being an empty if {} with the real logic in the else, as pointed
>   out in Greg's review.
> v1 -> v2:
> - Add Cc: <stable@vger.kernel.org> # 6.14+ as flagged by Greg's patch bot:
>   the Fixes: tag targets a commit already in released kernels, so the fix
>   must be nominated for stable.  Scoped to 6.14+ because poll_cci only
>   exists from that release (absent in 6.11-6.13).
> - Guard the poll_cci() call with a NULL check to avoid dereferencing a
>   NULL function pointer when a backend does not provide the op.
> ---
>  drivers/usb/typec/ucsi/ucsi.c | 24 ++++++++++++++++++++++--
>  1 file changed, 22 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
> index 78c3d8105522..cf5d3d2fd17a 100644
> --- a/drivers/usb/typec/ucsi/ucsi.c
> +++ b/drivers/usb/typec/ucsi/ucsi.c
> @@ -92,8 +92,28 @@ int ucsi_sync_control_common(struct ucsi *ucsi, u64 command, u32 *cci,
>  		goto out_clear_bit;
>  
>  	if (!wait_for_completion_timeout(&ucsi->complete,
> -					 msecs_to_jiffies(UCSI_TIMEOUT_MS)))
> -		ret = -ETIMEDOUT;
> +					 msecs_to_jiffies(UCSI_TIMEOUT_MS))) {
> +		u32 polled_cci = 0;
> +
> +		/*
> +		 * Notification from EC did not arrive.  Poll once to check
> +		 * whether the PPM actually finished without firing a notify.
> +		 * If poll_cci() is missing or fails, polled_cci stays 0 and we
> +		 * correctly report -ETIMEDOUT below.
> +		 */
> +		if (ucsi->ops->poll_cci)
> +			ucsi->ops->poll_cci(ucsi, &polled_cci);
> +
> +		/*
> +		 * If the relevant completion bit is not set, the EC has not
> +		 * completed the command; report the timeout.  Otherwise fall
> +		 * through to out_clear_bit, which reads CCI+data normally,
> +		 * and ucsi_run_command() will issue ACK_CC_CI as usual.
> +		 */
> +		if (!((ack && (polled_cci & UCSI_CCI_ACK_COMPLETE)) ||
> +		      (!ack && (polled_cci & UCSI_CCI_COMMAND_COMPLETE))))
> +			ret = -ETIMEDOUT;
> +	}
>  
>  out_clear_bit:
>  	if (ack)
> -- 
> 2.53.0
> 

-- 
heikki
