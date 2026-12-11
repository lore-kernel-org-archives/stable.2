Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003979;
	b=D1BOmbb/Cas8AjqunL3l9cXFlwspX0jgeyXA07bQfSgYFtCpOBM4DjgRkW92iaw/KIHY
	 +MsWoQ01D4YwY07I5fia/p4/I/R0r3FhclSovv4DcGLwVB1oKPMmBqjEruOk4whvudhkd
	 cJ3ibbxcmxJneADOLpSv+D9iRXGdF5cA6NEOYCHWmKI70xZPVJWsl34ac4B4q2uVEYE5Z
	 qv0vqmjUQqjvAXKIgdQW4rlH+k0pJAw4Z2ADj1QkxERnlTaFC3Rp4pyHxdvFri9k76OVy
	 WFt+/6uCPfU6j31/iqma3I45XsGcPV7Myc8YWqlVVEOxWTcPt648miNAbE/A8Wj4O6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003979;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AKOQSB/TfqQyxjLXbL41KL/e9v5A9z0eiXRfOec8DKE=;
	b=LoG+YBcLFRG2otmwfqI9RfqjgaTIy+c7qBPapYcRn2hJxXJIVbm5j+yMgMVefCfgLoHe
	 QznFjnIwtl/tBqnwjkHbc5Ezce/Hg26vL0kK2+nK1/NRX1J4jzLNe13p4tBLEl7HZWiHk
	 fUfCANfJOy1UPFlgQf4Gy+89QxM/WJD4PldLirs9VKUsULACB/CoHkUPNc4ubPSDw5mJq
	 PCXN+TVvUiYfvtySWvSP8/4/M61UUSC5oHai77xZ+oG/EUEOvjlvwVCQg1jqVREZdKFGY
	 It3HT/SQVkVcstjA0wW7NRWNx5K/qvXgcPYWqi4J8FNbae5l+plOZb4um///JovJORg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Y8fGQdks;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3972606A68C;
	Fri, 11 Dec 2026 15:46:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3972606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Y8fGQdks
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797003979; x=1828539979;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=AKOQSB/TfqQyxjLXbL41KL/e9v5A9z0eiXRfOec8DKE=;
  b=Y8fGQdksTmomluX4QhPE1EL0a8Lc8knHKWkO5W8UOhmYzTaw2dsapInw
   +NHDZp6dtpapp+mQwonNyfACJsI5zvmhz7xP+BViM3kzea7P0mslwqLtO
   jH6VoGRuhzPFL1x1pnu1Bbr9rKdFqzgYcWpf0XKk/SfhtVcIiKZruFMuu
   4nzytDuH4U5K3JbweeSrTniO8Wp+IF0A8fzs8R2v90l3mhGHNfHaYAsLV
   Yv/3ODHbrfOtEQxJH0VSeMuL6pxs+C1GXOsV62XKGKyNGsEgBD1Hzh8N0
   W3ZTTYINtUkvvUTaR/q7KfscXohotV++BipQet51Ve8v5akkUFt81mLh5
   w==;
X-CSE-ConnectionGUID: vb8uqgzbRmuifkrI6ge0kA==
X-CSE-MsgGUID: kz1ZEe+0Rk+zkCGJsY00gw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6005759"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="6005759"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 07:46:17 -0800
X-CSE-ConnectionGUID: N3hX+FKpTleK5TWjzgSrYQ==
X-CSE-MsgGUID: 2EQx16mDS0+Sqlqj4ZvMOw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="16009960"
Received: from jf5300-15a101203tc.jf.intel.com (HELO meta-crater2c.jf.intel.com) ([10.54.113.49])
  by fmviesa008.fm.intel.com with ESMTP; 11 Dec 2026 07:27:03 -0800
From: Daniel Byrne <daniel1.byrne@intel.com>
To: Vinod Koul <vkoul@kernel.org>,
	dmaengine@vger.kernel.org
Cc: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Frank Li <Frank.Li@kernel.org>,
	Fenghua Yu <fenghuay@nvidia.com>,
	linux-kernel@vger.kernel.org,
	Daniel Byrne <daniel1.byrne@intel.com>,
	stable@vger.kernel.org,
	Frank Li <Frank.Li@nxp.com>
Subject: [PATCH v3 06/10] dmaengine: idxd: read GENCFG before clearing the event log enable
Date: Fri, 11 Dec 2026 07:21:09 -0800
Message-ID: <20261211152113.597556-7-daniel1.byrne@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211152113.597556-1-daniel1.byrne@intel.com>
References: <20261211152113.597556-1-daniel1.byrne@intel.com>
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

idxd_device_evl_free() clears the event log enable in a GENCFG value it
never read. The other 31 bits it writes back are whatever the stack
held, whereas the setup path and the GENCTRL update three lines below
read the register first. Every unbind of the device driver, and both of
its probe error paths, therefore program an arbitrary read buffer limit
and arbitrary reserved bits. The limit is rewritten on the next enable
only when one was configured, so with the default of none the arbitrary
one stays in effect until the next device reset. The read was dropped
with the evl_en test on the remove path when the log's memory leak was
fixed.

Read the register before changing the bit.

Fixes: ee66bc295783 ("dmaengine: idxd: Fix leaking event log memory")
Cc: stable@vger.kernel.org # 7.0+
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>
---
v3: Reviewed-by from Frank Li added. No other change.

New in v2.

 drivers/dma/idxd/device.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/dma/idxd/device.c b/drivers/dma/idxd/device.c
index 131138483b87..83665f7d8d6f 100644
--- a/drivers/dma/idxd/device.c
+++ b/drivers/dma/idxd/device.c
@@ -835,6 +835,7 @@ static void idxd_device_evl_free(struct idxd_device *idxd)
 		return;
 
 	mutex_lock(&evl->lock);
+	gencfg.bits = ioread32(idxd->reg_base + IDXD_GENCFG_OFFSET);
 	gencfg.evl_en = 0;
 	iowrite32(gencfg.bits, idxd->reg_base + IDXD_GENCFG_OFFSET);
 
-- 
2.43.0

