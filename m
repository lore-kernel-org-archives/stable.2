Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797990500;
	b=Fp0TDBkqPboWD3+tskkVopZsTIuAYbRb/IKTH/jtPQbotqQW0NtKfy42qnM64QYpMDx2
	 P5Quyc6FSr/h6bBdjy3NlUg2OmyJUm2Yt2ZutKoZ/bhtYKtRb+ZeFnJ1YKnRoIyxsMP7v
	 dFA3F/tt7P1JVJLzkOOG4jcEt/8jAiqgR0ZU8ss651DSxgkDAnRQetvewDy4KEpJRlV39
	 10qNfevdn7YwZK3ABUN2hc1GAJHIiplaiWU8qjUurOTZaPHUlVCvm95khjQCbtyeeYAN/
	 zbmG4CV44egO3VCULdBBmPFAA2B4eytYH4uDFapRcg1qg4nQ2N0mZjdUAEyDw6NfauQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797990500;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gDUjpsKCDKY9mWWQ+5w/gHN4qRucXyoiTzeiJVbvlRM=;
	b=f/08owfbzae4jMa+lbEXYeN+s0RY0wbOSLqfGCRus56RqR34Apnxzd9tW+REQ2/8GwgG
	 yFxkSDCDEs9qnyv77tmJIDtkBifGmeHKoMc/P2KEcN7LQkADDjuMXbV30vE5ZdfH40phQ
	 2v2ZA/zTMgpslRb8c3zKSWyLObdhN7FnkiBV4nxTX8kBi+EBQvLeT1QZBawNwUL1P7D7z
	 SY/mHQDsIbQXuRmyPY0sPDZFrWEzB7Y0OW+8zvfXiv26JtRwGQovn9HA1y+yWS5Abk/Ez
	 5zybQydO9N6nMGbWEx7plGt6vIj6a+na8djZFc5OA92nSG3XohcnwlRCKliEQ/nIzDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iGaO7qzK;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BB92606A33A;
	Wed, 23 Dec 2026 01:48:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BB92606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iGaO7qzK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797990500; x=1829526500;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=gDUjpsKCDKY9mWWQ+5w/gHN4qRucXyoiTzeiJVbvlRM=;
  b=iGaO7qzK6PAwZKcVaJhrAY3uTpW6ldzDHb3cWSeyiaobcU7Vcx06Uk23
   MOc9/VFVKBTtGKqk6RTijwjwiQZ2hExbc53aAewkuC7SlOsKEW4zMy0nY
   MyA7iWrXaaJFJMY1DoqMqc7epVe2JfsdeQv+VkNZ6IAaVlCuO5sXng7qe
   PUAiTgIoPNJKf3Cezc9boxjiNG4GuR4HMhUnP+obLQqKBZkMzuV0FAgOv
   DnMCyy/X0MrePRDq1x5nwoWPEdl/gWEDvTu/xXSHSdd7s47ESjs4hHVNU
   V0OhW4p/iJ2BrbcGQ1CfXfeUE/y97HGswkZf8WSA+FiMGO8E57PL4RL+e
   w==;
X-CSE-ConnectionGUID: KGNgnpqGT3ulZU6Et2ocnA==
X-CSE-MsgGUID: SARIVt+tS06RyaNO97328g==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="236807"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="236807"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 17:48:20 -0800
X-CSE-ConnectionGUID: eXFDHpjGSVWOgW45/aaMXg==
X-CSE-MsgGUID: XkzKHhf6QJ2f2q++uCdJIQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="19431725"
Received: from jf5300-15a101203tc.jf.intel.com (HELO meta-crater2c.jf.intel.com) ([10.54.113.49])
  by orviesa001.jf.intel.com with ESMTP; 22 Dec 2026 17:48:20 -0800
From: Daniel Byrne <daniel1.byrne@intel.com>
To: Dave Jiang <dave.jiang@intel.com>
Cc: Daniel Byrne <daniel1.byrne@intel.com>,
	Vinod Koul <vkoul@kernel.org>,
	dmaengine@vger.kernel.org,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Frank Li <Frank.Li@kernel.org>,
	Dan Williams <djbw@kernel.org>,
	Ruoyu Wang <ruoyuw560@gmail.com>,
	Zhejun Huang <zhejun_huang@linux.alibaba.com>,
	Changyul Lee <lcy8047@gmail.com>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 2/5] dmaengine: add dmaengine_device_channel_add() and _remove()
Date: Tue, 22 Dec 2026 17:43:04 -0800
Message-ID: <20261223014304.3414200-1-daniel1.byrne@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <dd0732e0-55ff-4753-983d-11e08335f4a9@intel.com>
References: <20261211152138.597608-1-daniel1.byrne@intel.com> <20261211152138.597608-3-daniel1.byrne@intel.com> <dd0732e0-55ff-4753-983d-11e08335f4a9@intel.com>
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

On Fri, 11 Dec 2026 23:06:45 +0000, Dave Jiang wrote:
> Doesn't this also need a Fixes tag?

Hi Dave,

It doesn't actually fix anything on its own. It only adds the helpers
that patches 3 and 4 need, which is why I gave it the stable line.

But checkpatch does ask the same question, so in v4 I will add the
Fixes tag that those two patches share:

Fixes: 397862855619 ("dmaengine: idxd: fix dma device lifetime")

Thanks,
Daniel
