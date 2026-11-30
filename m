Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796049100;
	b=LIY0IugM/VaX2dvYBhfIFgGFcSR5J82P+2EokIVckjRTuiVtzaK8sGdln39rTGcbxBMo
	 UkHepdpkPvajU2msCPeZTFfw9G64Rqe2JR9+7ZvcLNEPo5immzIjd9nYcffIYIEkxfCyz
	 uEAvZv5wrdOeeZASq5+c8joPfONzQxa2IV7kMzAYNzG+ueZSnL6p3N+3gbaRcbx+oFw+/
	 szUJZWn9J6WXXIktdCaY8Pp5IHn1TW/AS70Fw+vlpJauDVeq0V1YpAE0WBc4286FXNvsp
	 961+v2VOxgOjAPYXnb59hdGl043R+E6fR9JWWWZjZguRv+98xF0JmAdf1qw9w6iZXXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049100;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=rejmHCNiKas/EMRxC6mGxTTQb5mQ1+Db8bvw8eyHuxI=;
	b=3iYRrRJJ8ZX0Hwe71IeExUgLMgTH9b2dj1SXd27sfD3oXToQv085w2RIXDqwtyg0Ywxl
	 AgQqiXrDHftQArdqRGu4HWMebEPmB0K3NRyrQUOFFt3hxEy4he926L8+PzkCB5r0mzhHB
	 Cj0/mPuGqkqe016qJSImOhN1yn6tGlKKaL1Xhl9pg3K6MbGq4h3jEI09fK5SeaZKnFcRL
	 xItZzm/gqvIwFs7A2eiGnT0XVry/7SKUheLErqJy+NqqTfrazJVoXZ4oJd+pimfPnpu29
	 NAoWQTLdAgF9wWRl4Buv6JQwrNkIFdGD4Lm3axswHZt90+rjkxb+BcrsQ1+7GvV6wLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jdJ+ioYN;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4BFD606A31C;
	Mon, 30 Nov 2026 14:31:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4BFD606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jdJ+ioYN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796049100; x=1827585100;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=rejmHCNiKas/EMRxC6mGxTTQb5mQ1+Db8bvw8eyHuxI=;
  b=jdJ+ioYNFxMtrBKAh6ohC1DdGWGUPEo9gYokQKrwv7lM1Tm7eFneCAUx
   /PAZCPhFLW/RgaZSskYWXu+nm5jwbF0/6NPATugiF1lLslYd23rwz/EPs
   t7QTSaun5/jJUku5cbwvlG6r/4kfnmGk3Ze92wzHg2yvxA+Q+KC1bWROR
   0cQQBlGV+ewGVVyMiB5r0iCgCQYDkbgxKxbhGcgkK82dieKTI5cLqZl/K
   9tmAA4vAoPTcL4i3JqNOHp28CrX2VUHVtHJtXGIYbFtVQbR+JEFk7mjwJ
   bAmgvR//JCZhc0eAWXsWwtxSodJiNozuCuCsTXXQmif3FMWwoznxHggIU
   w==;
X-CSE-ConnectionGUID: 3nbRh6B2RhOdLOv5xF8M1g==
X-CSE-MsgGUID: AkAiu9w6QpuSA1NnhzHE8g==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4883423"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4883423"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 06:31:39 -0800
X-CSE-ConnectionGUID: 7H5ohB1aQdihalvGI6h9MQ==
X-CSE-MsgGUID: +xZlvIP6SQSwvhthxwZf2A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="12977770"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa002.jf.intel.com with ESMTP; 30 Nov 2026 06:31:37 -0800
Received: by black.igk.intel.com (Postfix, from userid 1008)
	id 62CC998; Mon, 30 Nov 2026 15:31:36 +0100 (CET)
Date: Mon, 30 Nov 2026 15:31:36 +0100
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: memoriaru@foxmail.com
Cc: linux-usb@vger.kernel.org, badhri@google.com,
	gregkh@linuxfoundation.org, stable@vger.kernel.org
Subject: Re: [PATCH usb v4] usb: typec: tcpm: exempt Soft Reset from the SOP'
 MessageID duplicate check
Message-ID: <aw2IyJVORX2mavpJ@black.igk.intel.com>
References: <tencent_443620EAE95525A375BB2D8A653406630A07@qq.com>
 <awBIRnc9lBkdVhEK@black.igk.intel.com>
 <1795204201.patch.tcpm-v4@foxmail.com>
 <tencent_39EF7AC456CEB2270310851AD0ECB4891206@qq.com>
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
In-Reply-To: <tencent_39EF7AC456CEB2270310851AD0ECB4891206@qq.com>

On Sat, Nov 28, 2026 at 03:17:00PM +0800, memoriaru@foxmail.com wrote:
> From: Zhang Hewei <memoriaru@foxmail.com>
> 
> Hi Heikki,
> 
> Gentle ping on this one -- I understand things are busy.
> 
> Two small follow-ups from my side:
> 
> 1. Greg's patch bot pointed out that the v4 patch mail lacked a version
>    changelog below the "---" line; that feedback is valid and I'll
>    include one in the next revision.
> 
> 2. On scope: the responder-side SOP' Soft Reset handling still cannot
>    tell which channel the reset arrived on (tcpm_pd_handle_msg() has no
>    SOP* type parameter), so a complete fix is a slightly larger series
>    than the current one-liner. Happy to prepare that, or a rebased
>    minimal v5 with the changelog added -- whichever you prefer. If you
>    would rather pick this up internally, that works for me too.

It sounds like this patch needs more work. Please take your time,
and prepare a complete solution.

Thanks,

-- 
heikki
