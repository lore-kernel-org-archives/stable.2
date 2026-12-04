Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409905;
	b=cgGFohdzkODqca5CeJXzjQB7b0VfiE9eCESu5r0pQR3M47mGeP25cQQ4J4FQr4zy9b6L
	 8XoK31dj9qk32/rNmxVkeLFMjB9EeEbjAjFBipWzO+qhacMBiRlrECdRZJPZzPezw+ssu
	 zkXRXsjlzvrjuPypzxG6vqjKyHi9MN2LfZrfB5GbTqvKmxZksVuAchQPBebLA9FBCOwOE
	 afST23WCnxdJm8a1OqBSVnMKzMh+3+NDNtHErwCX27AVd5pF1MugRXQQxLtJ+nCtceDJU
	 /lzfgd1l1vgj2bdSEbsqJQFF1tqd7zAGzSy6rtV6YGBPXBskZNa+j+2MxnmNC026ytw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409905;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=mJ3ZTaa3pcp/e97iop8ivHletSeUJA9oMZ4/DzWzO4I=;
	b=3i7RIYC696dqCNDFvplP1fg06J/yLVHbnycYxhQ+pySfP63LbxzGpS6Way9dDTU4njry
	 OUBJ6t6C012PG6wOvnKrOOiFz2qXZwMZOKsOgAPtZLgLWViJsVGDOKXsOc949JoHGOesz
	 B396GNodUS+peU5eo7B8T+kqn/+jecawkaJ8v+yf+qqyAgU/xjx6mgfvndX0n2f5we5RA
	 QfPmuRcEMlFUXJDEcgF8ZBZmfR4NTZj6i+uEd4xwc8gwt2rtZMlrnDnrrW7BYzJPFo5Hf
	 xlpFuY2Fr5YF9fTB0JsRfzLDmxXYuFe1xoXYz9FYObRcAG9je+h2OJVWv68crK/Oj7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YxigCHdH;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A68FC606A6A8;
	Fri,  4 Dec 2026 18:45:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A68FC606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YxigCHdH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796409905; x=1827945905;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=mJ3ZTaa3pcp/e97iop8ivHletSeUJA9oMZ4/DzWzO4I=;
  b=YxigCHdHn/mfNPZAlV0uuLpAKgFiuNTsVn6oh/QmZ+Q9Dsu8GPCef0MZ
   SSFACavakIf0FvE53PXyp/jVIBwa3glylhhrMz3B+SU3AiH++IQjet0I0
   kZET1L0QppnIIP2y20726+6gC/HgOa9KmD+8BYWKTtVGgzjs0ni3bFtAL
   7rzjL/rH1NARirSj8Wea5cKRL3bhcWTOEI4p0S3hrOjZSMhPqGkAArjCU
   fjKqO+bfjl3fc559NzURogNEqtxZqldUiUbdRNjdcmTFKsH1BnN2Pq99g
   sbledzGgNwV/G2CM8LPjytenTcRkC77MuHB/mQKvJqztJ4NFOlE2Ff4Z8
   g==;
X-CSE-ConnectionGUID: 81h0ux0HSWC9GoTwxpuKiQ==
X-CSE-MsgGUID: M3QYJdl2Te6JldqRunrjhw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5302273"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5302273"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:45:04 -0800
X-CSE-ConnectionGUID: E1xO/M7wQHGdYUHH+Wf4Tg==
X-CSE-MsgGUID: c5XAkjojQ8CkVqlwqiKowg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14303726"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.47])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:45:02 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Hans de Goede <hansg@kernel.org>, Wentao Liang <vulab@iscas.ac.cn>
Cc: Maximilian Luz <luzmaximilian@gmail.com>, 
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261107080730.0-vulab@iscas.ac.cn>
References: <20261107080730.0-vulab@iscas.ac.cn>
Subject: Re: [PATCH v2 0/2] platform/surface: aggregator: Fix packet list
 handling in ssh_ptl_shutdown()
Message-Id: <179640989784.24655.5155873011974406754.b4-ty@b4>
Date: Fri, 04 Dec 2026 20:44:57 +0200
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Sat, 07 Nov 2026 08:07:30 +0000, Wentao Liang wrote:

> this is a split of the single patch I sent in September, following the
> review comments from Ilpo and Maximilian. The two problems in
> ssh_ptl_shutdown() are independent, so patch 1 corrects the list that
> pending packets are moved to, and patch 2 makes both drain loops safe
> against the packet being released while iterating.
> 
> Changes in v2:
>  - Sorry for the delay in getting back to this review.
>  - Split into two patches as requested, instead of one patch that mixes
>    two independent problems.
>  - The pending/complete list mismatch has its own changelog describing
>    the effect of the wrong list node, as Maximilian asked for.
>  - Both patches carry Maximilian's Acked-by.
> 
> [...]

Thank you for your contribution, it has been applied to my local
review-ilpo-next branch. Note it will show up in the public
platform-drivers-x86/review-ilpo-next branch only once I've pushed my
local branch there, which might take a while.

FYI [if applicable to your patch], as per Linus' policy change, also
fixes are mostly routed through for-next unless the fix is for a
commit introduced in the most recent cycle or is clearly a regression
fix.

The list of commits applied:
[1/2] platform/surface: aggregator: Fix wrong completion list for pending packets
      commit: 44bf81112e56758fd338a7a20aaace2927a614f0
[2/2] platform/surface: aggregator: Fix use-after-free in ssh_ptl_shutdown()
      commit: 5a73b420516fa0ec74e6011ea4f4f3edd5eeb35d

--
 i.

