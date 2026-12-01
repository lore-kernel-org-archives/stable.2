Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796125884;
	b=QdemH113LxXb0NbjmOC7WnzpqqCBvRIyb7rqM/JUCQM/o97G0F7wc8zyN/U4qLl1k1rF
	 Ecxl1XNeSuAT+qUxwZT3C81mSp2btVGpAn8SF+gYXPpVsM8/JlV5orX+krJc5OckMOBWG
	 EYgDy8qGpvmyE4oSf/Eu15t0+LlpbtOEFdaR2ArHNeB5VzWjag1RVLHwrpY6hosJkU+Wv
	 PiJf8yjoc6KYp3xxkCWLZIFwwscVYX5PvwyAAeHlig3UmFaL+2g2zqFCgaDwVyT2/lKyR
	 qpmTex1DUlSUq0ec9FsRYegcV2zyUhJFpqV0ywmgyeQtIWFOm1+/70PHRCilTO7irlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796125884;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cUY/uoZruIjey/m2o6ncGikEUZ9tnHk3cD+JH9EPwxk=;
	b=LDYpKv6i83hJhgTFP8BForfuJXXtyBYYIoAX2+qZM7AtC6t7TAjwFwEagTxOWiLc/Z7O
	 I8VAN76FyNXdygD36fs0EE0+P0U5/2EQvmQXIczR2ZU8MCxipbjpTxUfA6MnG6JumkpZh
	 yNl/2ILJezG6BoD+DJ8QqVs5WEK/Zc4DBYjElh+d4ThwsR7eMPUogq3Necmo7+eoQYwtY
	 9lME7Qxg9APPzr/jY3225BAJaHr+XF+jhXK4l6tEcKLUxMKbmPz7Y9tYar92SX5y3tgMU
	 ENbtKQNcDlWJoAGbTOMSg8xp2Ia86xNiLpQSsthaFoI1Hn32wGfQxaad/Epa0tiOmQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jN4SOZsX;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8175F606A31A;
	Tue,  1 Dec 2026 11:51:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8175F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jN4SOZsX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796125885; x=1827661885;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=cUY/uoZruIjey/m2o6ncGikEUZ9tnHk3cD+JH9EPwxk=;
  b=jN4SOZsXzx+N3SOhPdOOuZKhr2fzkdZcbiBAGTcnszA+CSqhLNeaZA9e
   UUZfsM7asiE6JHNa4DCyptccay12ijwqXYEouOzc/KDSwiWWPtJLrNrDN
   5ddaToZ1FX1Y2SKmCBZoc7zkwYBDDm6eThxRL4KT7jX1wGmPe8efj3QHr
   dGa00ZkXpb0eVwDFoavan4Yuhw+hsfhi7qm5OmT/yXmg2WjsemAvvXNP2
   BMGXCkKAoTHFvUZyvgIEbDBxwC0kQ5G1gPBUQzympFGfWruZx6rg+8bIX
   EYcRCW2bebFjkxN1hg7CC5pkRNMuJWj4qvfSSo1ODqYdkABGMSi4UAI71
   g==;
X-CSE-ConnectionGUID: lV9zRB8oQtmcVDISq6ircQ==
X-CSE-MsgGUID: IhcHT5sUQyqh2wOc313c9g==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4906385"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4906385"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 03:51:23 -0800
X-CSE-ConnectionGUID: kTKKOODYSbuw5R9M9NMgaA==
X-CSE-MsgGUID: dWgnz7gtTtaKOiFZH9pSWg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13794767"
Received: from jf5300-15a101203tc.jf.intel.com (HELO meta-crater2c.jf.intel.com) ([10.54.113.49])
  by fmviesa010.fm.intel.com with ESMTP; 01 Dec 2026 03:51:05 -0800
From: Daniel Byrne <daniel1.byrne@intel.com>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Daniel Byrne <daniel1.byrne@intel.com>,
	Vinod Koul <vkoul@kernel.org>,
	dmaengine@vger.kernel.org,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Frank Li <Frank.Li@kernel.org>,
	Dan Williams <djbw@kernel.org>,
	Ruoyu Wang <ruoyuw560@gmail.com>,
	Zhejun Huang <zhejun_huang@linux.alibaba.com>,
	Changyul Lee <lcy8047@gmail.com>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 3/4] dmaengine: idxd: unlink a channel under dma_list_mutex before removing it
Date: Tue,  1 Dec 2026 03:44:51 -0800
Message-ID: <20261201114451.2065309-1-daniel1.byrne@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <aw3rZp3Oz_ZsOZmn@SMW015318>
References: <20261130195203.1901143-1-daniel1.byrne@intel.com> <20261130195203.1901143-4-daniel1.byrne@intel.com> <aw3rZp3Oz_ZsOZmn@SMW015318>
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

On Mon, 30 Nov 2026 21:32:22 +0000, Frank Li wrote:
> combine dma_async_device_channel_remove() and _add() to one prepare patch.

Yes. v3 will have one preparation patch with both helpers, and this
patch and patch 2 only convert idxd.

Thanks,
Daniel
