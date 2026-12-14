Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241752;
	b=ruy9qQz5XL8foK96hE1D7uRusG353mTQazubAhRurZJF2lPejoV0Sd/N4CuYpoTUpmJz
	 osedppXHnse6ntWmiMZUjaYjUi0E8iyMFUuYHWr+C8kHacwi3tEnhwNV+odmb2WBqexbu
	 HuEZ7Kz0IyqyK2DFP5sMVuntJXAmHRtguy+oz3mj3kfa4QnUSX2zlwKpHa1x6uLRPLbo1
	 ivX0KjmPgSewPYFeod2PFwm3Xc+B+RM3CwW2Ez6dfzrijMTpSLTiIHKAoSqVXgYUvk58Z
	 sMme1sTo1JgIyKgROwq38t2SWH+KsO5n31z28IFRjS/elGfLRZ35mimdwrkAiqvFEHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241752;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=IC9Iealbnv8aW1LIBrCguDYbwE8xRkunAiLUQNWLmas=;
	b=J6r66KQwyJQuOKNduLmRU0XIdG9OtcFS4PCoQgBw+ITsU3l+RHHQAjYZc8MUsvVc2gji
	 2ADW/b5XxMK9pR7RCJT9vyF9yUBOei51wRiQTFwogpYN56QSO1ADwVrzcibhXT7P/j6ci
	 05mCCeCPidM26wI8KzwhqZhA68vQVRWhOeACOslkqBP8CCDkrkNr8PgFNtoUlS8B8RLqU
	 aMx+sd6JfCztKrbT9kl9ZAJLx/7AetsVYGJ4XXb1yVj8irb2UJ46Feca5Si50xOqvP1Xm
	 EYOuN+xeqylKyQzFi8n3QMYcDIYKelYBZjZ7EYstkrkHU7BS2cY+lGj7HXojTntNEUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i+ovVL8c;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40C23606A31D;
	Mon, 14 Dec 2026 09:49:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40C23606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i+ovVL8c
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797241751; x=1828777751;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=IC9Iealbnv8aW1LIBrCguDYbwE8xRkunAiLUQNWLmas=;
  b=i+ovVL8cAND7PQHKIMQxr993Ll/Vp4t3kNTbtaobdK81JTS+GXq2ZLcY
   XINWdUIKls9AXeP9OdPKnIY1xPN1gqpd0+NvkCMvJHuNvaAI/fx9JA/0A
   nHZ6DZT8tIXWKjIJAgR9bhEkhy+Xmc2qMa6sQ6YNNP+4oXeOVWW/GZND3
   DlFMWzaRZU6e9O/Z6TRrMHiKj/2C9ryoayPhwqLX1OiDGqFG3cg7Ebu2o
   bOtlTvarxTTp4D6TCdXZun1FeBm2gh9V+eGGLz/ByrpDr08htxpxxASfV
   ZEw1xSPsz/1zLfa0cLJ6q9VSOnof8KUSLv4VmNAeEHIq18rrrcyJ6XpAL
   g==;
X-CSE-ConnectionGUID: EIXgvc3tQK6YwNzr1sZ4Ww==
X-CSE-MsgGUID: xjoZq1B1QyOkfseDZZPh+w==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6373860"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6373860"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 01:49:11 -0800
X-CSE-ConnectionGUID: 1tZhHXUjQhCaVIR2OTbpgQ==
X-CSE-MsgGUID: +Y6CPAq0QVqvvzg/EAVYzg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="17048707"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa006.fm.intel.com with ESMTP; 14 Dec 2026 01:49:10 -0800
Received: by black.igk.intel.com (Postfix, from userid 1008)
	id 9807D9B; Mon, 14 Dec 2026 10:49:08 +0100 (CET)
Date: Mon, 14 Dec 2026 10:49:08 +0100
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: memoriaru@foxmail.com
Cc: linux-usb@vger.kernel.org, badhri@google.com,
	gregkh@linuxfoundation.org, stable@vger.kernel.org
Subject: Re: [PATCH usb v5 0/2] tcpm: make responder Soft Reset channel-aware
 and fix SOP' MessageID handling
Message-ID: <ax-7lDN6Lbq3AqTh@black.igk.intel.com>
References: <tencent_443620EAE95525A375BB2D8A653406630A07@qq.com>
 <awBIRnc9lBkdVhEK@black.igk.intel.com>
 <1795204201.patch.tcpm-v4@foxmail.com>
 <aw2IyJVORX2mavpJ@black.igk.intel.com>
 <tencent_36A647948CD791B60C962519DE290C80A609@qq.com>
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
In-Reply-To: <tencent_36A647948CD791B60C962519DE290C80A609@qq.com>

On Sun, Dec 06, 2026 at 03:59:31PM +0800, memoriaru@foxmail.com wrote:
> From: Zhang Hewei <memoriaru@foxmail.com>
> 
> Hi Heikki,
> 
> On Mon, Nov 30, 2026 at 03:31:36PM +0100, Heikki Krogerus wrote:
> > It sounds like this patch needs more work. Please take your time,
> > and prepare a complete solution.
> 
> Here it is, as a two-patch series.
> 
> While preparing it I found that the responder side of Soft Reset is
> mis-handled beyond the duplicate check my v4 targeted: a Soft Reset
> received on SOP' resets the SOP MessageID counters, sends
> PD_CTRL_ACCEPT on TCPC_TX_SOP, and tears down the explicit contract
> with the port partner -- none of which targets the cable plug.
> 
> Patch 1/2 fixes that by tracking the receive channel (mirroring the
> existing tx_sop_type field) and handling the two channels separately
> in the SOFT_RESET state, so the responder now mirrors the per-channel
> handling that SOFT_RESET_SEND already has.
> 
> Patch 2/2 is the v4 duplicate-check exemption, unchanged in content,
> rebased on top of 1/2.

I'm sorry but I can't see those patches anywhere? Maybe there was some
mistake when sending the patches - the mail references look odd in the
mail header, and I also see a duplicate of this mail. Can you resend
the series?

Start a new thread, don't try to reply to anything. Let git-send-email
create the thread:

        git send-email --thread --no-chain-reply-to ...

Thanks,

> Both are needed for a cable-initiated Soft Reset over SOP' to work end
> to end. Each patch lists its changes below the scissors line. Both are
> build-tested with CONFIG_TYPEC_TCPM=y.
> 
> Best regards,
> memoriaru

-- 
heikki
