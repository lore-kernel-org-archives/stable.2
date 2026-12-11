Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797032222;
	b=MI00jByBIX+A2RjrR85BZZrf2F8eTEyVQLk6suWPWwG8SlN7yZUxIDxmkBli3ThogpMe
	 kzzQhPgw91fMvKSi1TztXhXohXpAQx+ViMt8tf2wVJUoz5CWJjmJtzEQdbbcRTrF5tQ9G
	 ij2S2NArhvqNKaFMUQdVTIzJDzscr80JH0ZnEwrZ43qrDd7F1DukL7XpiLXgXYJF7nkzD
	 CEk9AhFbMcWAW/MiYSUwoJJsB9syP+hEyEgh4New8G0LeF5wHN0SsXPl3Qbyv+fFafB8Q
	 CXgsLCMywASNIm7CqaRBH0UDMM2Uwgp4W4rcNsJzPvHW2lwJADC4ULj1f/u5hzSuLcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032222;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=FC69ORe2gtv7Z2yskxerclhII5vlFu9zMmfcDD+nEb8=;
	b=ePoiULFD075yIHgpTcTcj/cfzwOaQy0VyintqcKOFlGbF7dlhz/UIqv1+4vNxzx2JOBZ
	 5wan4tP1uAUOkjv2DX0IP5ksLy7HM2uoWjwMzKSYxT8yot9pEzV6mFQkqZJ38OhsUDfMn
	 z+r7UuRyKRUKNpmJu+WIpHC/UT9gpHwdpPoafYxcHZwh3xdaQ4FcN2R6CDTe7KzNymwzs
	 +Xp0Tas7Ur67La8jo82/xymLp7cPWFPHwwvem214mGKsouVsvxEtjFM8NF/KQpBFRTz53
	 GgnIVD+u/JtZs6czxAiCxLNlqmVQ4Sev+2UTfZZbM59yBm4QX6ZUrMwW0jmETXM1+Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IeqfxZPo;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EC04606A31A;
	Fri, 11 Dec 2026 23:37:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EC04606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IeqfxZPo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797032222; x=1828568222;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=FC69ORe2gtv7Z2yskxerclhII5vlFu9zMmfcDD+nEb8=;
  b=IeqfxZPoz/JNJJk+RwFenpmsGQhkkV5H9y12X6mo5fbGxk9tBNmTv4ka
   hgL/BZ5cSYLMZ4QaLfoSQmHAed6j0/ymTorods8fg5u4mftHB+Oqpf9IN
   LJvlePZ+i2D+ZWSoRdVlSv6viiTW1fhrgwQ3PO8uVK0Acq23EPBGRPIVw
   UMTTp7/o5eIvoWmKCZ4gJloY6yYGsZFNopKLrxe4tBPRwGnv5E2SJtB2R
   mDmYr+SywAVevWIMgo+Dcj4b5XcI9wUrIh+u8Xz/eYQGFyor/NEWZQtUd
   HpDcAGZv6nDDocIQ/AD98QvXmlhzvnUMKTJPaZKsQAWbiv7FqIuAei+Mg
   Q==;
X-CSE-ConnectionGUID: wAv+ItrNTnaPsudxExJRGA==
X-CSE-MsgGUID: Atugj20LRZiYG+VmxxXRjQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6074856"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6074856"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 15:37:01 -0800
X-CSE-ConnectionGUID: soxLKoXvQ1yjA5jmYgMTMQ==
X-CSE-MsgGUID: s42d5TVyTAOwgcFcUnHSjw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="17636490"
Received: from sghuge-mobl2.amr.corp.intel.com (HELO [10.125.109.121]) ([10.125.109.121])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 15:37:01 -0800
Message-ID: <0e3d8ab5-9eac-4d87-95e0-bf785359ca4f@intel.com>
Date: Fri, 11 Dec 2026 16:36:59 -0700
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 06/10] dmaengine: idxd: read GENCFG before clearing the
 event log enable
To: Daniel Byrne <daniel1.byrne@intel.com>, Vinod Koul <vkoul@kernel.org>,
 dmaengine@vger.kernel.org
Cc: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
 Frank Li <Frank.Li@kernel.org>, Fenghua Yu <fenghuay@nvidia.com>,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Frank Li <Frank.Li@nxp.com>
References: <20261211152113.597556-1-daniel1.byrne@intel.com>
 <20261211152113.597556-7-daniel1.byrne@intel.com>
From: Dave Jiang <dave.jiang@intel.com>
Content-Language: en-US
In-Reply-To: <20261211152113.597556-7-daniel1.byrne@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/11/26 8:21 AM, Daniel Byrne wrote:
> idxd_device_evl_free() clears the event log enable in a GENCFG value it
> never read. The other 31 bits it writes back are whatever the stack
> held, whereas the setup path and the GENCTRL update three lines below
> read the register first. Every unbind of the device driver, and both of
> its probe error paths, therefore program an arbitrary read buffer limit
> and arbitrary reserved bits. The limit is rewritten on the next enable
> only when one was configured, so with the default of none the arbitrary
> one stays in effect until the next device reset. The read was dropped
> with the evl_en test on the remove path when the log's memory leak was
> fixed.
> 
> Read the register before changing the bit.
> 
> Fixes: ee66bc295783 ("dmaengine: idxd: Fix leaking event log memory")
> Cc: stable@vger.kernel.org # 7.0+
> Reviewed-by: Frank Li <Frank.Li@nxp.com>
> Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>

Reviewed-by: Dave Jiang <dave.jiang@intel.com>

> ---
> v3: Reviewed-by from Frank Li added. No other change.
> 
> New in v2.
> 
>  drivers/dma/idxd/device.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/dma/idxd/device.c b/drivers/dma/idxd/device.c
> index 131138483b87..83665f7d8d6f 100644
> --- a/drivers/dma/idxd/device.c
> +++ b/drivers/dma/idxd/device.c
> @@ -835,6 +835,7 @@ static void idxd_device_evl_free(struct idxd_device *idxd)
>  		return;
>  
>  	mutex_lock(&evl->lock);
> +	gencfg.bits = ioread32(idxd->reg_base + IDXD_GENCFG_OFFSET);
>  	gencfg.evl_en = 0;
>  	iowrite32(gencfg.bits, idxd->reg_base + IDXD_GENCFG_OFFSET);
>  

