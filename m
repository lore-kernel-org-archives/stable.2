Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797990497;
	b=OA4skfspQjaV3PCg3xxmBQxIndmjvX/DDVuARAEq7N1MAMWS26GdYY0Z37EMsRKB9Zpz
	 QNm/EKiDdoMu0kF+y4tmob2GLOFyyAsw0P4zgYYdb3q3HIZRCFTQbMljTz1K81ERRjb3V
	 qH8NiJk1PNas/BimkNxqacwGPYqFRg8dH7Z8eBGBvIfPlZxEu+lTj3E6LcOX2r3xPG7rk
	 ik7pVUPDhYrol8skEtxUtlNuoNojbdLpWptOEoLZJRPWh34yQGTurgZN2eZzChLSCrTPU
	 IZUbGIvNC9w4u39RwCtl0gPY5aPbs3zXowDXx44L0OVL6QFX6GBTGVMkdR1EyG4J+6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797990497;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GUNRE5S4mKq53p4wcbuS+EVH1xLRZVI1E2M4dY3n7Cs=;
	b=iJjuHfjph8NMH0KILlVadRVGE53A/g+5I4YAZH/JV96HEW6g84Wa/DF5YlPZl9sWw4Cs
	 4Boauzj4Oe5+11KfYqdUaPYknKz6TbEhnsqd4eR98NUe69asIvOHn4SUU0bKzz7nG6GXN
	 FsSAorRH+bQo7lH+bABLtrcT/4LfmptYVITkSk6FGk6lWx19oWAwIJ0iNetVoSvM/+Olh
	 y/Abx9kGbhHXo9XX/49rzcyCa57zVVxXsBUKHnO8UnmdKPczSWkMn13Dtz5JlB0QJjdfQ
	 oVFmjGYQlt6FY076HoQ6xrEYF0/42rBtQLt6kwBMXTmTuYiV5hoskIqTbWAlQtTfi6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GM2M9i33;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4501E606A31A;
	Wed, 23 Dec 2026 01:48:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4501E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GM2M9i33
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797990497; x=1829526497;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=gpZlon5rwiMUejl0XIlbs2DblkkEBVhsdZfJG5sBLZA=;
  b=GM2M9i33O62pgIBdTwdr1cKbuhRL5+aCw0HW80FSs6qbpRcedd+3ZzG9
   HWr1xXbBtQ1qj0YtqI6lue6gEpyg+iCX/bszCmAsUlMPFeryIzPtLBYPY
   JCFpXQGTlnhuHbEw4bEe1C2LaTLf3jDxoDoWn6Tek6P4SPNAvtGdSEKS0
   hRmhsS5R92zUf/vhVMVAdcleFCSzhyYgABJpnk93Q7WCa1gXeap5cXJrf
   Xesbla4gLBSXu0MzBzQlKOInA4iltPxLHSEJidHKGxgCZYtl+nqhS1Kt+
   eyaplcoVsMcalKB+du4UWJ5l/1rh65kxrnfGxmI/BqLl/tRl98jXCaTV2
   A==;
X-CSE-ConnectionGUID: 8QELcwXOQiyZSOrR3sjcuw==
X-CSE-MsgGUID: ypAWFhVvSzGV7d/sF6ibug==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="236789"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="236789"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 17:48:16 -0800
X-CSE-ConnectionGUID: BhS+vrGDTxaaD2Aa12KejA==
X-CSE-MsgGUID: /eQQfgmRTeerqfWiTitv2A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="19431697"
Received: from jf5300-15a101203tc.jf.intel.com (HELO meta-crater2c.jf.intel.com) ([10.54.113.49])
  by orviesa001.jf.intel.com with ESMTP; 22 Dec 2026 17:48:16 -0800
From: Daniel Byrne <daniel1.byrne@intel.com>
To: Dave Jiang <dave.jiang@intel.com>
Cc: Daniel Byrne <daniel1.byrne@intel.com>,
	Vinod Koul <vkoul@kernel.org>,
	dmaengine@vger.kernel.org,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Frank Li <Frank.Li@kernel.org>,
	Fenghua Yu <fenghuay@nvidia.com>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 10/10] dmaengine: idxd: test a queue under its lock before quiescing it
Date: Tue, 22 Dec 2026 17:42:58 -0800
Message-ID: <20261223014258.3414152-1-daniel1.byrne@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <95d66ffc-6502-46c8-8dfe-73bae3d1d06f@intel.com>
References: <20261211152113.597556-1-daniel1.byrne@intel.com> <20261211152113.597556-11-daniel1.byrne@intel.com> <95d66ffc-6502-46c8-8dfe-73bae3d1d06f@intel.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Fri, 11 Dec 2026 23:53:34 +0000, Dave Jiang wrote:
> please consider:
>
>     dmaengine: idxd: recheck queue state under wq_lock before quiesce

Hi Dave,

Thanks for the review, and for the rewrite :)

I used your subject and changelog for v4 with a small change.
The sashiko review found that a queue that reads enabled under the
lock does not always have a live wq_active, so that part now says that
the recheck cannot land in the middle of an enable or a disable.

> That is a huge comment. A general comment on comments and also commit
> logs for this series. I'm guessing their are AI generated as they are
> excessively wordy and typical of an agent. Can we simplify and
> condense them?

Yeah, after the local sashiko reviews I used an LLM to help write
them. For v4, I revised the changelogs and comments of both series.

> scoped_guard()?

Will do.

Thanks,
Daniel
