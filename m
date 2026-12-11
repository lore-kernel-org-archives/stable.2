Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000804;
	b=Jvxu2Vc4n7EGjWG8OO6oriO8B0aKGkQqDFnrnigkKDklY6fqPYvDQWaQvXhIVDJXceZ6
	 tef13995rkRymiqFHF4Son3Ycz8uOux6ojO1YKpFtVv9gdyUd6F+gM1D0FkjDGeUL3EqL
	 l/5a4Yc3eGFr4V0SKhcY8fBa1fm0a8vkK4139AB69OPkAiK/DO3ZDJt17hqmlogUA9Zfp
	 sY8ckinCkLQfMjHtgDWB1K8hMVe/TgbTg2nGss4ChePNZ4ncVqfMofjemAMkJYQBHW6Ku
	 TfqiPmvNRIGgpfrAWRMCfF3cO2BZ/bKixbLNYSe/Uk1K8hxS8zFjcL3J6wC8fhgMTaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000804;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=SV9wUE/uLoWIVomVJkBow4G4NOu/KWU8MIxtNyCswDg=;
	b=o9Ms9jpF8AlueNX6tzboeh6rSUzi0dDtNSMBC9We3rZnet1j5DrLQrfm2dAEbNR0Iqsd
	 jofXRIO270hOsuJLU1EWAMDnFq1F0lfXKaEcqTXAb+drQVkNBBcoynr0V8GHFnMtjisQ+
	 1lxSKONT9AiR7uwEtdstWvXaKNQsS5UOqDDW2ce/2xbmOnaLVF2AzxhEUh5W0MV/e8b4F
	 nZhg716PaE9V4Ua3yHJP/TaszsaDQmp8Ux0gQqn7t0uOsA5c9DOsS9KB5ngEOKWb9ExDF
	 m7azq+U7X5md8fZYTHpedNeAJfwL90K9aLiTNs+1H6IfAxTyp6lRBQVMB1S4IyS3okw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AuWTVQ7n;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94472606A698;
	Fri, 11 Dec 2026 14:53:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94472606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AuWTVQ7n
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797000804; x=1828536804;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=SV9wUE/uLoWIVomVJkBow4G4NOu/KWU8MIxtNyCswDg=;
  b=AuWTVQ7npZYCWP7rzE/Ir9Cx50vG+S5DOu+U550LgmzAKAPsaTXovamX
   LvZpMpAOrTmI3rlYl/C+oGM8GTkyUjdhCZ9LvKQuScN3O7dcn//GzgkdI
   zgtjs2bkVgwAjLVhiq+OnN7snVRgTqDeHRjEaLVIrrv6sfqGTQ35qt+Po
   qPCn7YIX23kVmx9pc/cXaaZIt/AnSEZPLFQ/P0I2OUVCvJqrRFv0vmtaH
   vZ8JWsEJ+CesLnQcKwRnj4ClPaDHdx0evQAtlbOUCr/d3M3x74w1SN6sw
   3tXohXBiZrzFulz9tP1sSzkhgF+tu07htQO3tqxHhOUV/Elwg0QfkcWMZ
   Q==;
X-CSE-ConnectionGUID: l9FDknnCQSGl4XRIMfxskw==
X-CSE-MsgGUID: s4Y+zbjvSqelGzJHY485qw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5946385"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5946385"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 06:53:23 -0800
X-CSE-ConnectionGUID: D2dBDQOsTwivowzn2V3fuA==
X-CSE-MsgGUID: +AtelXCYQ1W3E5+04EkCAw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="16291294"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.215])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 06:53:21 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Fri, 11 Dec 2026 16:53:16 +0200 (EET)
To: Praneeth Balasubramanian <praneethb2002@gmail.com>
cc: Hans de Goede <hansg@kernel.org>, Frank Seidel <frank@f-seidel.de>, 
    platform-driver-x86@vger.kernel.org, LKML <linux-kernel@vger.kernel.org>, 
    stable@vger.kernel.org
Subject: Re: [PATCH] platform/x86: hdaps: Hold hdaps_mtx when changing the
 axis inversion
In-Reply-To: <20261204184825.1686301-1-praneethb2002@gmail.com>
Message-ID: <a4db767f-0df1-afaf-f63e-f5e831634fa6@linux.intel.com>
References: <20261204184825.1686301-1-praneethb2002@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Fri, 4 Dec 2026, Praneeth Balasubramanian wrote:

> hdaps_invert_store() sets hdaps_invert and calls hdaps_calibrate()
> without hdaps_mtx. The comment above hdaps_calibrate() says that callers
> must hold the mutex, and hdaps_calibrate_store() and
> hdaps_mousedev_poll() do. hdaps_calibrate() reads the axes with
> __hdaps_read_pair(), which runs a refresh/read/complete sequence on the
> embedded controller's I/O ports and then applies hdaps_invert.
> 
> A write to the invert attribute can therefore interleave its port
> accesses with those of the input poller. The poller can also use
> rest_x/rest_y while they are being recalibrated, or together with an
> hdaps_invert value they were not measured with. Both lead to wrong
> position reports.
> 
> Take hdaps_mtx around the update, as hdaps_calibrate_store() does.
> 
> The missing lock was found by a static check that turns the locking rule
> in a function's comment into a Clang context-analysis requirement on its
> callers.
> 
> Fixes: 860e1d6b46bd ("[PATCH] updated hdaps driver.")
> Cc: stable@vger.kernel.org
> Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>
> ---
> 
> Notes:
>     This was found by a compiler-based check, part of research at UCSB SecLab.
>     The locking rule stated in the kernel-doc comment of the called function
>     was turned into a Clang context-analysis requirement (__must_hold) on that
>     function, and Clang 23 with CONFIG_WARN_CONTEXT_ANALYSIS then checked every
>     caller. An LLM was used only to turn the comment into a machine-readable
>     rule; the report itself comes from the compiler. The patch and changelog
>     were drafted with Claude Opus 5.5. I reviewed the patch and take
>     responsibility for it.
>     
>     Testing: builds without new warnings with W=1 (x86_64, clang 23,
>     allmodconfig). Not runtime-tested; I do not have this hardware, and I
>     have not observed the race myself.
> 
>  drivers/platform/x86/hdaps.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/platform/x86/hdaps.c b/drivers/platform/x86/hdaps.c
> index f11f726d2062..993d9889fbf9 100644
> --- a/drivers/platform/x86/hdaps.c
> +++ b/drivers/platform/x86/hdaps.c
> @@ -435,8 +435,10 @@ static ssize_t hdaps_invert_store(struct device *dev,
>  	    invert < 0 || invert > HDAPS_BOTH_AXES)
>  		return -EINVAL;
>  
> +	mutex_lock(&hdaps_mtx);
>  	hdaps_invert = invert;
>  	hdaps_calibrate();
> +	mutex_unlock(&hdaps_mtx);
>  
>  	return count;
>  }
> 

Hi,

Thanks for the patch. I've now applied this to the review-ilpo-next 
branch.

It would be also useful, in addition to this, add lockdep_assert() calls 
to functions that explain their context only in a comment, so any other 
violation can be caught by lockdep.

-- 
 i.

