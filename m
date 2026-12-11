Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002850;
	b=tWtV7qqkjTWY6QFVYbEickJzDqTV5ftkU5QZyWLYn6YVJ8Wb2r1rnnW/q89QroTgZYas
	 lU+zLzchtVm7srcO+9zt8onUdEok9URa/nhrEfg4j68BOLFK/hNzirDxEXGk9yz/k17Oj
	 +og+DNpAltCbp27JBTS/9Q1L0toMagIiohJ1TrRwnMiF3HbsFtp8FhPwA0t4NK+uT1IO+
	 6bwv6/eYhfdwDpwOIm+lmQXYgvmjZbHmsWrxaO/TsVas3ThQTDDrH9MMUvVExwqPqTCw6
	 N7kKd0fsphu2foT7KqebxkpcN+JEcJINEpgIShsYgBi3OUH5B5T+E0fMWvsRELYVc3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002850;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=s3XzEQM5tMddBqAmU3/ygyBCe/k4RiXqnPtvyXJSCY4=;
	b=xfZwtx0piDRVHdw3vThSC9gmOybvoRq8BCYL2FO1GiPSFhaxygkdoKmOFenURvgHmCWV
	 rRn2+lIal6u0M2vpXn9TfjqJkb8x+LyOBSgrigy/SiEp/oeggFgKRGZdgUDMKgSu/Uw50
	 1L3+Bt/5tq9iWYvQIxugr2LtyMgM85S1YbOpWhiJ+5WwtGsVxzwibLRUexSurbQcbhTYr
	 yO99c0dGqGQDW87uqW0L7yVJIgMhDhDDrnzLyF79rR9aJAN+ceIZUed3Y1MKaNF68E/ci
	 j4KPCFIfQmV41rU3gEH4aGR5UuTShslSJgy0ycsM/v9JbFUZ51wlXZFC7gOIQBwjNsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=h0dLj99x;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17D6A606A33A;
	Fri, 11 Dec 2026 15:27:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17D6A606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=h0dLj99x
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797002850; x=1828538850;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=s3XzEQM5tMddBqAmU3/ygyBCe/k4RiXqnPtvyXJSCY4=;
  b=h0dLj99xFStBKM6wkmu/7Bh9D50I7PTCCpOZVFWzrHQjkt8ZllEJt7Z7
   F3fj2FWkTRZrNrStl7iulGaqpJLpRwdMObL/xG8AiikeFb+JDgchyLTGO
   UbX5Y6AOn/KR2uayccqWIwq3zXfT/DIF2XvI4nFhJ4uofOV1ZME6Sm8st
   6XnMIIFR/R4mQnl0R/SyLTv92MyZBrXPAyG4XuY+WXsEwKxpa7oJGbky0
   KzTIC2MCbnssEmr7EOx6y8MEfVJ6YL+s4DfKO1KynT1O+yV9Y8h7wQz/O
   7/A9VMEnUxh8jimB4DwwABz4cfDP17Llfn8e0eDXu5qQnp+1DhNpaHmWo
   w==;
X-CSE-ConnectionGUID: m3kaqlVySvutve1BvH3LVA==
X-CSE-MsgGUID: 0WL5ib5wS4qK4kahljdzGw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5949188"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5949188"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 07:27:29 -0800
X-CSE-ConnectionGUID: YKHW3hZYQViBP0aezCHzSQ==
X-CSE-MsgGUID: bBwFYs4jSmu1zfEXIeW0OA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="16010667"
Received: from jf5300-15a101203tc.jf.intel.com (HELO meta-crater2c.jf.intel.com) ([10.54.113.49])
  by fmviesa007.fm.intel.com with ESMTP; 11 Dec 2026 07:27:29 -0800
From: Daniel Byrne <daniel1.byrne@intel.com>
To: Vinod Koul <vkoul@kernel.org>,
	dmaengine@vger.kernel.org
Cc: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Frank Li <Frank.Li@kernel.org>,
	Dan Williams <djbw@kernel.org>,
	Ruoyu Wang <ruoyuw560@gmail.com>,
	Zhejun Huang <zhejun_huang@linux.alibaba.com>,
	Changyul Lee <lcy8047@gmail.com>,
	linux-kernel@vger.kernel.org,
	Daniel Byrne <daniel1.byrne@intel.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 4/5] dmaengine: idxd: unlink a channel under dma_list_mutex before removing it
Date: Fri, 11 Dec 2026 07:21:37 -0800
Message-ID: <20261211152138.597608-5-daniel1.byrne@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211152138.597608-1-daniel1.byrne@intel.com>
References: <20261211152138.597608-1-daniel1.byrne@intel.com>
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

The unbind of a work queue unlinks its channel from the dma_device's
channel list after the core has unregistered the channel, and without
dma_list_mutex. A channel request walks that list under the mutex and
may hand out any listed channel without a client, so it can still take a
channel whose sysfs device is gone and whose idxd_chan the unbind is
about to free, and the unlocked list_del() races the locked link of
another queue's channel. The quiesce that precedes the unregistration
kills the queue's submissions, not the channel's presence on the list.

Use dmaengine_device_channel_remove() in the unbind. It unlinks the
channel under the mutex first and unregisters it afterwards, which the
core can do and the driver cannot, since the mutex is private to it.
After the locked unlink no walker under the mutex finds the channel.

A client that took the channel between the quiesce and the unlink still
holds idxd_chan across the kfree(). This is a broader lifetime problem
of a channel unbound under its clients, and is left for the change that
reworks the unbind for channels that clients still hold.

Fixes: e594443196d6 ("dmaengine: move channel device_node deletion to driver")
Fixes: 397862855619 ("dmaengine: idxd: fix dma device lifetime")
Cc: stable@vger.kernel.org # 5.13+
Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>
---
v3: the core helper moved to patch 2 and is called
dmaengine_device_channel_remove() (Frank Li). This patch only converts
idxd now. The idxd change is the one of v2's patch 3. A second Fixes tag
names the commit that first had the unlocked list_del() in idxd.

New in v2.

 drivers/dma/idxd/dma.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/dma/idxd/dma.c b/drivers/dma/idxd/dma.c
index ca73fb81849f..a7d996739b1f 100644
--- a/drivers/dma/idxd/dma.c
+++ b/drivers/dma/idxd/dma.c
@@ -312,8 +312,7 @@ static void idxd_unregister_dma_channel(struct idxd_wq *wq)
 	struct dma_chan *chan = &idxd_chan->chan;
 	struct idxd_dma_dev *idxd_dma = wq->idxd->idxd_dma;
 
-	dma_async_device_channel_unregister(&idxd_dma->dma, chan);
-	list_del(&chan->device_node);
+	dmaengine_device_channel_remove(&idxd_dma->dma, chan);
 	kfree(wq->idxd_chan);
 	wq->idxd_chan = NULL;
 	put_device(wq_confdev(wq));
-- 
2.43.0

