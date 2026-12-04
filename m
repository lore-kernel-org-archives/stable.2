Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384179;
	b=sdJRrm1HQxxmvRbsSZsne7IuYxQjKrV29v+T8xqYU0zSSSXUvzeGrvrRR1Tn57O6lXwp
	 tLwuSK5E3ebjDJZtETCgJcYuLJgZVhm6T0lYpkm0fFtFdjNpSOy1uQDb+jIsj29w3fE+Q
	 QlA9fzuCmc6c6/l9vQM299aKwvaXdScRfmqnY8CMkkvLiCWf0bZ4nYvsYdeRZ7Ecag8eY
	 C0b+5beqexfNAfe4DfunTSRLDFGAurwJK+MVQEijbnaAnWp9cm7ZLCHDyJHchKCRYoAOA
	 V/rLWHPF+apwMlhI9+xUfiKAgFd0bZYuqiRs/zJ7fWleP2Ia/uW8HMf0vJvp7MLfmAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384179;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=1nG2rEBziMDvsoHa7Jzd94jDyf1BCvqs8mnWspz2HYY=;
	b=Rf06SmXmoTvsc9u/oLT6moMsY01t3+rAz/MyooGsAp5nzfZd/3u44ZsnXZksuTGxuuXC
	 aYH26M5oMk/gsnKle4iFUMf6OAhlzfevaeuIH/7wn/dHu5y54RY0xU5wiwi4ONadRsRk3
	 p43HRphslntrx/oOkEQa2jVBjs17QgM95uaYUiwFfxEIMIpcNfvQaRKD/n7IdIj226gqf
	 zg5G6zNIHqSm9gx56lJ+pH+8qJ2n26kKPLUUs8OtSPEtIcD5o/0Nko7jUCPdE+iZynQLb
	 Jjp6D6IutXEVRyxbNU8+QS7BMXeys6F8W2/muKzrldijMavemx3qRqeZQf0llE7AWgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=d5Z9YRrB;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60381606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 11:36:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60381606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=d5Z9YRrB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796384179; x=1827920179;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=1nG2rEBziMDvsoHa7Jzd94jDyf1BCvqs8mnWspz2HYY=;
  b=d5Z9YRrBNjHXOnZSi/3Ec/+zXqWg9mPWLXceZFj5BkVEzqCDyUM7PlX3
   P6jAOZObnQqR/IklEWTLfHM5/YjdbiM1Eob5ClWyfAxMkQsOeysOQe6rS
   Mji8ifFAznMt1oFbsFVP427zBSIr2/yFrdCPy54yrV1lGDiczobqHf3Tm
   XnNXPHuvDP/KenYaK5othMjKEJdYkMBoFR7Bx0cAebfq3Np5MNh63VYvK
   0NwXvMGF7r2sYHKHa6wTjh/mM/jIyR0EdtQq2vAx/jcUlP54MtFTX46W/
   MKRR/ZrB0r7bZrRXtbom9ELWA2jKtUMLeZi6kDLohEkvOxQHZVhqSY/7O
   w==;
X-CSE-ConnectionGUID: zuqGm1QRTv2ldVmMVVPnZw==
X-CSE-MsgGUID: ZV2rCfLqRbCX59iW6KjgTg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5337628"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5337628"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 03:36:18 -0800
X-CSE-ConnectionGUID: Yifu53FVT36tiyCip98K+g==
X-CSE-MsgGUID: ouDrE2CnQamCcMVhbUF1zQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="15816191"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO [10.245.245.12]) ([10.245.245.12])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 03:36:15 -0800
Message-ID: <a3acd96f-c79a-44eb-9a0c-d179ee09b9b5@intel.com>
Date: Fri, 4 Dec 2026 11:36:13 +0000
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
Subject: Re: [PATCH v3 1/3] drm/xe: Undo pinned BO eviction on suspend failure
To: =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 intel-xe@lists.freedesktop.org
Cc: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, stable@vger.kernel.org,
 Natalie Vock <nat@pixelcluster.dev>,
 Arun Pravin <arunpravin.paneerselvam@amd.com>,
 DRI-devel <dri-devel@lists.freedesktop.org>
References: <20261203104715.270111-1-thomas.hellstrom@linux.intel.com>
 <20261203104715.270111-2-thomas.hellstrom@linux.intel.com>
Content-Language: en-GB
From: Matthew Auld <matthew.auld@intel.com>
In-Reply-To: <20261203104715.270111-2-thomas.hellstrom@linux.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 03/12/2026 10:47, Thomas Hellström wrote:
> Pinned VRAM BOs are evicted at suspend by copying their contents to a
> backup object, while the BOs themselves remain in VRAM. Pinned kernel
> BOs are additionally moved to the evicted lists.
> 
> If suspend fails after some or all pinned BOs have been evicted, either
> in xe_bo_evict_all() itself, for example due to -ENOMEM when allocating
> a backup object, or in a later suspend step, nothing undoes this, and
> the device continues operating with the stale backups. That causes:
> 
> - A subsequent suspend skipping the BOs on the evicted lists, and the
>    following resume overwriting their VRAM contents with stale data.
> - The backup objects of pinned external BOs being leaked through a
>    reference cycle when the BOs are later unpinned.
> - A subsequent PM notifier prepare step hitting the
>    xe_assert(xe, !bo->backup_obj) in xe_bo_notifier_prepare_pinned().
> 
> This has been an issue since the initial driver. Before commit
> 86f69c26113c ("drm/xe: use backup object for pinned save/restore"),
> pinned BOs were instead moved out of VRAM, and with a failed suspend,
> the GuC would continue to access the freed VRAM through the GGTT while
> the CPU would access the moved copy. This patch only addresses the
> backup object scheme.
> 
> Add xe_bo_evict_all_undo() that drops the backup objects created by the
> eviction and moves the pinned kernel BOs back to the present lists, and
> call it on failure in xe_bo_evict_all() and on failures after
> xe_bo_evict_all() in the system- and runtime suspend paths. Backup
> objects pre-allocated by the PM notifier are kept and released as
> usual by the notifier.
> 
> v3:
> - Rebase onto latest drm-tip
> 
> Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")
> Fixes: 86f69c26113c ("drm/xe: use backup object for pinned save/restore")
> Cc: Matthew Auld <matthew.auld@intel.com>
> Cc: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
> Cc: Matthew Brost <matthew.brost@intel.com>
> Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
> Cc: intel-xe@lists.freedesktop.org
> Cc: <stable@vger.kernel.org> # v6.16+
> Signed-off-by: Thomas Hellström <thomas.hellstrom@linux.intel.com>

Reviewed-by: Matthew Auld <matthew.auld@intel.com>

