Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796417386;
	b=i12hGVrMVEeZ556Xu0rEc8WsTlIm6qwXPglgC0e5lggZK+5vkGHDfA06nxghurY/cIrM
	 t/SqIDCUh8RuXCuMd6iArqpiU+hwJ+vVtLlddShQgoM6L8ct/WEjT6xxbDPQG/ruITtpY
	 R0OuLp6WeFZGuQmhBtsYI7nzn7oCaQCRf696oM6QMd+idPsLviHv2UugVWNSBO2x3Z6ob
	 dIPb61HjSxcpielJOXch7CgCqXjg/2jt1zBT+l4enwH4+T/c6t1YEAtC1ugCk8EiH+Nu7
	 8dCYJW5wazJeJmg+EQMmeDrC9LXthUxX/TNfttT3GRVzk+b/l9jBD/rr70YbX6iFIsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796417386;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dK8RPicxlIzG+MELFW+Uk78jD++yZK2Db33WiclNDoY=;
	b=eagmlcc5mnJPec2OpXt2VyiINd2pQ1Cyig1+EKDpWao2R0WTgcYWc3Kcx+p0XoMmRTGD
	 eUshUxlzDW7PckA3o5KEQZfRuyIRJs9HhjnIAUzvt9i9y7/icwa2PBX573p2SINqgMJYF
	 YYZUzCKMoA8CGKB3q+ffUfhwn6N8RI5EgUhkVV7rpQ1VZNBV0Qtglf9hLm5vl7ZMaOpRK
	 K7Q6ZYLKVn3zi92Z7EK83zG1pNX4o/qM/UmRTMCNYJ+EYbsJUP5Q2YEi9Fsm50oeEUWf9
	 CT+JgR7S83T9WZcGkMjx/thYZq5yW78DcrUUplo2xnWqu5yLjICx9VTOeL9bG6788KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=K59MHcas;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07353606A32C;
	Fri,  4 Dec 2026 20:49:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07353606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=K59MHcas
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796417385; x=1827953385;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=dK8RPicxlIzG+MELFW+Uk78jD++yZK2Db33WiclNDoY=;
  b=K59MHcasI0MaFOZgiyiAv/Rg4SHJ0GJcIaUv5Zfi76Uk5jNFJj0oedrb
   APjZcEHBq111R1jMJU2UW7ZoY15SJFfIw/lY6Hae7etLbYCcdKmfpUz45
   P2Xs+E/JDrt4+m6KmjBdPBPhnn+oG204vAWwlFb2558uPbmsOtjvfz7D7
   5yvCt3t45VMrIdZgYcvpc59e2V9OEythGhzY4iYfDpqu3boiRXm1L+wr1
   f75MByxONe+mgA8s0Mi/siI7bPjT+auNeZMvWisbgVBZNpKbX6HrSxi4L
   Cmq3w9sr8IA5AHGBPsGGyZ7x5hU7aslI0aNMMMqLTTrv5ZfemqQvQeP6q
   g==;
X-CSE-ConnectionGUID: h2nNZhpfSyadWaCzekn58A==
X-CSE-MsgGUID: c6torJl+R7WxHHWigqKWCg==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5511467"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5511467"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 12:49:44 -0800
X-CSE-ConnectionGUID: 69dLY2/pTkecAGZWB61M+A==
X-CSE-MsgGUID: GMy+WfpeReWb4Cw8zDVvYQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="14653805"
Received: from jf5300-15a101203tc.jf.intel.com (HELO meta-crater2c.jf.intel.com) ([10.54.113.49])
  by fmviesa001.fm.intel.com with ESMTP; 04 Dec 2026 12:49:44 -0800
From: Daniel Byrne <daniel1.byrne@intel.com>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Daniel Byrne <daniel1.byrne@intel.com>,
	Vinod Koul <vkoul@kernel.org>,
	dmaengine@vger.kernel.org,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Frank Li <Frank.Li@kernel.org>,
	Fenghua Yu <fenghuay@nvidia.com>,
	Dan Williams <djbw@kernel.org>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Frank Li <Frank.Li@nxp.com>
Subject: Re: [PATCH v2 04/10] dmaengine: idxd: refuse a memcpy longer than the WQ max transfer size
Date: Fri,  4 Dec 2026 12:43:25 -0800
Message-ID: <20261204204325.3137755-1-daniel1.byrne@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <axGrfhjZ3tUwQ_JI@SMW015318>
References: <20261130194721.1900266-1-daniel1.byrne@intel.com> <20261130194721.1900266-5-daniel1.byrne@intel.com> <axGrfhjZ3tUwQ_JI@SMW015318>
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

On Thu, 3 Dec 2026 17:48:46 +0000, Frank Li wrote:
> when respin, put your s-of-b last.

Thanks, I will fix that in v3.

Daniel
