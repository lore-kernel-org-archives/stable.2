Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796125845;
	b=Q2yW+zjpPftFBZmaza7iCsLM0ADDWcRXRIvEVUua+S1wSIxXeXo+2QCrNSxJEKLBiyzg
	 3TqaOYz2TUsdBmAMPIIbXfr6t5aFMyxGgVW8rzDEorQwK/OO2rMyCrirDGlorAnuk7qm8
	 DHCbYsRRW8e60+pvECV6+7QJM2PJQCWhLcDvRA9CAfTVLyMGBphdx97NQtwTfVmQRnMqZ
	 acH/vQSUkBdwmGcTeLN1U2dj3JaT3/airwRTKyRwQNzGqH+PAhe741Igxd+gLFMOsTBFn
	 8DIJqRZFc2k8VCajqByU1yXhz6XaP9uE2t2aqAnGcHdcjdcSxlho5v52j7qiP1hIuDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796125845;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WzBqMHl5hTPg9hOVp/hUJOFyx0nxTvShUBVLfnZ5HYA=;
	b=1R8B4zjxGnTR97bP7It8wi/N0+tepzbgD2I93wrrKdXf7Md3sjOj+XdJuTxH6cw0h32o
	 U8T7yh/J1D9XQcAOkNvxzgudCPeNzvpzXd4ulhFtjwypP8p5SlBiqPkn3KkbcxXu/J4pB
	 XgKflCChRCIP8C6oNGIJlg2AICF3GhbUW/cLioIBh3trrdWTGmVOq98S4wfoVLaYvUy+T
	 q0o3t0MdnsgGsYDV7T9TTotvTaUaMbE4vAAWKb+8E8B4WL6BirFjS6uDqXBuU1lKRUXbB
	 UVyOD/Tut1gYsy+5IGs8GNP5jt4a364iMCld2OF4/TgZwJima08KdRr8CqM8DeZWeDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V9Wch6xA;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81C61606A31A;
	Tue,  1 Dec 2026 11:50:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81C61606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V9Wch6xA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796125844; x=1827661844;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=WzBqMHl5hTPg9hOVp/hUJOFyx0nxTvShUBVLfnZ5HYA=;
  b=V9Wch6xABgexUazseyhYFSx/UcNcfqsB0bzLrvQqhEjM6RW9S5U+7++G
   5z5t+rgbEUbq5PkqqH0bD/Lr19Q51/I59WEaJwLcBxfH1mWACehjvOM9T
   a0SU0yj49z0teuYbdi4q42XQ/s+CXKDvlPbpXrxh9RKCUFVu0hjv3d4aT
   oqoMYAwyEYVsX0T3PGsfwUdLnbwRHOwAHQcqOrme/mkAOdI9I4iv5jyO4
   s+cBsX3QzeYEEgAcyiQbyo0+LFszP5kyAQYXBRjw+yBvd4je6hlQP/goh
   E/hoIm/PqOCcuodPfuC3afdFyXnFHuZMlPXzur6Yeknid0S2oKt1B12gH
   w==;
X-CSE-ConnectionGUID: 3rY9NcnwSiqLKkMTbSMA4Q==
X-CSE-MsgGUID: hQZ+ELsvRIGHQpAFct7A3A==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5095532"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="5095532"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 03:50:44 -0800
X-CSE-ConnectionGUID: EipBq9kaTN67cyFQCi9rKg==
X-CSE-MsgGUID: y9USrbv1ScuMEXMpT1r1bw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13165830"
Received: from jf5300-15a101203tc.jf.intel.com (HELO meta-crater2c.jf.intel.com) ([10.54.113.49])
  by fmviesa004.fm.intel.com with ESMTP; 01 Dec 2026 03:50:43 -0800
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
Subject: Re: [PATCH v2 2/4] dmaengine: idxd: list a new channel only once it is complete
Date: Tue,  1 Dec 2026 03:44:22 -0800
Message-ID: <20261201114422.2065206-1-daniel1.byrne@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <aw3q5MfjV60Y6WHg@SMW015318>
References: <20261130195203.1901143-1-daniel1.byrne@intel.com> <20261130195203.1901143-3-daniel1.byrne@intel.com> <aw3q5MfjV60Y6WHg@SMW015318>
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

On Mon, 30 Nov 2026 21:30:12 +0000, Frank Li wrote:
> Use sperate patch to add APIs

> New API should use prefix dmaengine_

Hi Frank,

I can do both in v3. One preparation patch adds the two helpers, as you
asked on patch 3, and the two idxd patches only convert the driver.

The preparation patch will carry the stable line of the two fixes, since
they need it.

Thanks for the review, and for the tags on patches 1 and 4.

Daniel
