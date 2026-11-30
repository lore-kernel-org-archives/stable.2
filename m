Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796068424;
	b=jwKirVYov0OgJsS5BL120j36qoKJHkA9rSbTQe4TYsm8yRlOtmKVI7/QhjEg++rb5Hm9
	 SWtYIq9Rc5mRRiOFeBLfg2OTU8t+iHTGfKZ1oVJ0Gaja9ZJwpBK9SS8CiLR3bBOcXV+uG
	 iZ+XHKc52lPqG1Z19uhrGpQp9xJO2tzojfq4W439iWJa5vKOwpdt5V822Jns7wbl78uce
	 UxQauPhKxR/B2hDwm+F7o5mUIGGqW9rAo/o+ZWrn1536EMoAjR7z8zpW/vNG6tmxXswc2
	 MpUrUmcauMagmPMxXiNFJ+CwDXV2ubhFKsywEsMfv9qbtLKYd8ShYrQdjckfdB+OBOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068424;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=q51TqSZ2rU669efAKW9ntecko2JNNMgICAUl3vtWCHA=;
	b=ScqHhOjQiV33+s1xDm4cPB1fXdguMxqip1dUWtYPVKVE/7ZK5N1Uec3ndphlBRpRTI8c
	 0LA2ypMsZwx+mkh322dB6BsG/5x1Vc8Sve4TEHAob4ltgfoSKkhvShPWXpAn9ftbIVzPf
	 HpqmeEzCEH2t0EuuvfCTOz5hnbeZmcw4Jrrh2GtH7jfKqNHURiolSzEUKreiK2pdkSbqX
	 vsBySUogAXWm7vf0vseCblnu1CsXjuUZalAwot9GGEgqFc+NF0BWFr6lwddfLVqvpaeB2
	 z1dlqUpi1dYnBEqUFzqjIkQw/BOS7TvpHSBJyv69gZe5oe1K3c10U+2kmLacSNyfUJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="f/CvZ2i0";
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FE23606A6A3;
	Mon, 30 Nov 2026 19:53:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FE23606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f/CvZ2i0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796068425; x=1827604425;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=q51TqSZ2rU669efAKW9ntecko2JNNMgICAUl3vtWCHA=;
  b=f/CvZ2i0AgjrlB6aPb8aNP0scMl1M29NeNjbIUPh5oYoL02vdI5X43iQ
   pAtvJRMj8+h5R1km3iX8jZ3Ok+204zYcRXWAjyxdASfhskss/QDKJrX0G
   OIYRlbU6w+WkqCUDOGQvt3j+iZJ1Jg7PJuPLf56sPdB4bwhVcN8sP4ZR9
   xzJf06tzo+vXzB7tqYEzZUneODc8YIQhWhrdNgoWYTAjAEw1rltbuFLsX
   4+yqj7QqRjSiDgS/d3gKqX8kJymNSwo9iw0iWl1ha6k+ZqRILKWEvFJF6
   /cFwvQtWmxSEVe4d8GMX15EPXm6wdok2NHWf+do7nt9xdfe2kuCb3gaEb
   A==;
X-CSE-ConnectionGUID: KeCOzGwcSAKQ+9jUwEeGjQ==
X-CSE-MsgGUID: +OZ6Gcf6Qw+k39uGO3CVWg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4805780"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4805780"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 11:53:41 -0800
X-CSE-ConnectionGUID: 91DB1o/qSDWeEaqKq5GZCQ==
X-CSE-MsgGUID: jQpzYMasQxuogfym3TSojg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13036635"
Received: from jf5300-15a101203tc.jf.intel.com (HELO meta-crater2c.jf.intel.com) ([10.54.113.49])
  by orviesa002.jf.intel.com with ESMTP; 30 Nov 2026 11:53:40 -0800
From: Daniel Byrne <daniel1.byrne@intel.com>
To: Vinod Koul <vkoul@kernel.org>,
	dmaengine@vger.kernel.org
Cc: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Frank Li <Frank.Li@kernel.org>,
	Fenghua Yu <fenghuay@nvidia.com>,
	Dan Williams <djbw@kernel.org>,
	linux-kernel@vger.kernel.org,
	Daniel Byrne <daniel1.byrne@intel.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 09/10] dmaengine: idxd: free the queue interrupt when the percpu_ref setup fails
Date: Mon, 30 Nov 2026 11:47:20 -0800
Message-ID: <20261130194721.1900266-10-daniel1.byrne@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130194721.1900266-1-daniel1.byrne@intel.com>
References: <20261130194721.1900266-1-daniel1.byrne@intel.com>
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

When idxd_wq_init_percpu_ref() fails, idxd_drv_enable_wq() unwinds
through idxd_wq_free_resources() and then idxd_wq_free_irq(). Since
commit d9cfb5193a04 ("dmaengine: idxd: Fix memory leak when a wq is
reset") the first clears the queue's type, and the second returns at
once for a queue whose type is not kernel. The interrupt stays
requested with the queue's interrupt entry as its cookie, and on a
device that uses interrupt handles the handle is not released. The next
enable of the queue fails to request the vector.

Free the interrupt first on that path.

Fixes: d9cfb5193a04 ("dmaengine: idxd: Fix memory leak when a wq is reset")
Cc: stable@vger.kernel.org # 7.0+
Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>
---
New in v2.

 drivers/dma/idxd/device.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/dma/idxd/device.c b/drivers/dma/idxd/device.c
index d1a8ccc14bb4..c4959a653330 100644
--- a/drivers/dma/idxd/device.c
+++ b/drivers/dma/idxd/device.c
@@ -1531,7 +1531,13 @@ int idxd_drv_enable_wq(struct idxd_wq *wq)
 	return 0;
 
 err_ref:
+	/*
+	 * idxd_wq_free_irq() goes first: it returns at once for a queue
+	 * whose type idxd_wq_free_resources() has cleared.
+	 */
+	idxd_wq_free_irq(wq);
 	idxd_wq_free_resources(wq);
+	goto err_irq;
 err_res_alloc:
 	idxd_wq_free_irq(wq);
 err_irq:
-- 
2.43.0

