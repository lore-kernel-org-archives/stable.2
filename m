Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407557;
	b=v19/UM0ITaiEnJgzAj+yWQeI678Ki+5Sy1xGTpeViKDjqIchda7Z2l7WyanIsRTHSUtj
	 8cvWo4/c+8AXFNcXszITh1+f6LVT1He+0tG4378X/SW4ZWuNiKRUo3l/rPi/wXeu0EdQn
	 +/e+XyFLKo0mfnDEDqEM4oIMeydb2UZcYvbIZzFC0J/TuJ9G+A+k/LxMHXjX7JAB8OYuo
	 NOTq0nu9cG9Sloqs5e/NMfN7VzjcIRrdO84sBzuqI7poZk9Rh1297sPdQ4xbj988R8Ig2
	 hhtZnbejjCTluJcbq2mWBnoi6lPf412a/BWXbXskZwUMkV0eWk/0kHVLZAeBtDxT1Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407557;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Cc:Subject:To:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=TN5d4rWjUniZ/XEQ47uH+TE9xEdPU40Znd81f9CwxTk=;
	b=p/EJF+TYgQee7ZbhxIagkB1r8xe2OkIghuoviHJviwElx98QaAUoHEhoZEnuoIZo5P+f
	 X9AS2B2T7327RlGdejDnuYErPCYw1cV5DiYwWRP6qqie63sm4I81JBaH+6lyL7Nq2Y/h/
	 ILRe2ckne/Yk17DrbQKL/4AV2rnXadCl2ktGbeStVYBgpEBVCyKVRQaMLcGuNf1lF+3Xk
	 LeKJLA5uax4W48BbBrMYFaTnB0FgTRCuYkjCcS/vr05CDJbHM3pdRWxEJK3usMWux2ONl
	 cPq2NGVahGyj+uGecajhZcxVe+0+Xz0g6c8MExfL7/o2eiAz1iAhF4LhcC4DNEswrqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PRS+k7pg;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 227F9606A31D;
	Wed, 16 Dec 2026 07:52:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 227F9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PRS+k7pg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797407557; x=1828943557;
  h=message-id:date:mime-version:cc:subject:to:references:
   from:in-reply-to:content-transfer-encoding;
  bh=TN5d4rWjUniZ/XEQ47uH+TE9xEdPU40Znd81f9CwxTk=;
  b=PRS+k7pgi22cuw+YtGMslCmeO935LKTse5E1VwnLV9G6CJPl59U6DMub
   vbovZLBSEL5uI8ZCplwveuPeV+3QdEte/Qw3ifhd++OlIj1jnKPmgFzkP
   rRCOozJzaGx+ZKi+DyLLU6fgPtRNDNQm3Rn1Fzg1u+6dJ4WWvRtbAkj8x
   vn/Ys/UmNwjxMR8GxlvYXmj14y5B0kn5JOYoJ3V0C8aUeNhawVhSl6P0P
   x8rCSxvBxhLlBdQdD5kQCuxEHiiJCukTjtwoA82x7ZyG6NDNinWBzq3ED
   zatyD65Pcd1SeKnHHpbFPOuZ4eNSsq/bMbt3eFsYBEQvL3jReNwHDgc8p
   g==;
X-CSE-ConnectionGUID: JrawhhdrR6i+EcYoV901Xw==
X-CSE-MsgGUID: w68idJLwR8SOfdqE6F20Ew==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6488561"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6488561"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 23:52:36 -0800
X-CSE-ConnectionGUID: 3tVLWOBZQ5KHY2owKsf1dQ==
X-CSE-MsgGUID: hY+4dpm5QLyyCQfTnqmXGg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="19258167"
Received: from unknown (HELO [10.238.1.144]) ([10.238.1.144])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 23:52:34 -0800
Message-ID: <cbcb6434-38d2-4492-a5b2-9a12919bef97@linux.intel.com>
Date: Wed, 16 Dec 2026 15:52:32 +0800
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
Cc: baolu.lu@linux.intel.com, Kevin Tian <kevin.tian@intel.com>,
 Peter Nouza <pe3cek@gmail.com>, Robin Murphy <robin.murphy@arm.com>,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 1/1] iommu/vt-d: Share RMRRs among functions of a root-bus
 PCI device
To: iommu@lists.linux.dev
References: <20261215053623.1221286-1-baolu.lu@linux.intel.com>
Content-Language: en-US
From: Baolu Lu <baolu.lu@linux.intel.com>
In-Reply-To: <20261215053623.1221286-1-baolu.lu@linux.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/15/2026 1:36 PM, Lu Baolu wrote:
> On an HP ProLiant MicroServer Gen8, slot 00:1f is a multi-function
> device on the root bus with only two functions, both conventional PCI
> functions without a PCIe or ACS capability:
> 
>    pci 0000:00:1f.0: [8086:1c54] type 00 class 0x060100 conventional PCI endpoint
>    pci 0000:00:1f.2: [8086:1c02] type 00 class 0x010601 conventional PCI endpoint
>    pci 0000:00:1f.0: Adding to iommu group 10
>    pci 0000:00:1f.2: Adding to iommu group 10
> 
> The ISA bridge (00:1f.0) and the AHCI controller (00:1f.2) are therefore
> not isolated from each other and share IOMMU group 10 and its default
> DMA domain. The firmware declares an RMRR (0xf1f7e000-0xf1f94fff) whose
> device scope lists only 00:1f.2.
> 
> The default DMA domain is initialized by iommu_dma_init_domain() for
> the first device of the group, 00:1f.0, and only that device's reserved
> regions are carved out of the IOVA space. As a result, the RMRR range
> stays allocatable although it is identity mapped in the domain. AHCI
> then gets IOVAs inside the RMRR, which shows up as
> 
>    DMAR: ERROR: DMA PTE for vPFN 0xf1f80 already set (to f1f80003 not 167119001)
> 
> on older kernels, and as failed FPDMA commands with "Emask 0x40
> (internal error)" on newer ones, with silent data corruption under
> write load in both cases.
> 
> intel_iommu_get_resv_regions() already reports RMRRs for every device
> downstream of a PCI bridge. Do the same for the functions of a
> multi-function device on the root bus that share an IOMMU group, and
> hence the default domain, so that whichever function initializes the
> domain reserves the RMRR. Compare the IOMMU groups rather than test
> ACS as pci_device_group() does, since ACS quirks may sleep and the RMRR
> scopes are walked under rcu_read_lock().
> 
> This covers devices present at boot, where bus_iommu_probe() adds all
> group members before setting up the default domain. Handling
> late-joining devices dynamically attaching to an already initialized
> domain will be addressed separately in the core.
> 
> Fixes: c588072bba6b ("iommu/vt-d: Convert intel iommu driver to the iommu ops")
> Cc:stable@vger.kernel.org
> Reported-by: Peter Nouza<pe3cek@gmail.com>
> Closes:https://lore.kernel.org/r/ 
> CAGvcwsDdKSZe0reeuT0eQabaSbM6+KAfwFimxiqhvKrjD2nQeg@mail.gmail.com
> Closes:https://bugzilla.kernel.org/show_bug.cgi?id=221713
> Suggested-by: Robin Murphy<robin.murphy@arm.com>
> Signed-off-by: Lu Baolu<baolu.lu@linux.intel.com>
> ---
>   drivers/iommu/intel/iommu.c | 33 ++++++++++++++++++++++++++++++---
>   1 file changed, 30 insertions(+), 3 deletions(-)

Queued for iommu/next.
