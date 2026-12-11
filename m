Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002850;
	b=p5Zrl91acC/X4xItXYJmbDiOPoxJfYq5WWYokQBRUFosKh+XzcSZumIPGQbuGKBrwitP
	 Qh/jmKPzZrt4FcF3PQypWMeBr6ub+v7BarL4Vvmd39VcfJIWeGDguf6Q/0AdyfO7/6vM+
	 K3mOqWDTUs/ou488MWgnQbUbw8MXWJL0ZNsDC7A6vBqSaOFtQPxIqSQJzJO6hL1SS/wjb
	 IwxMne6qmph1ZKDhOrRK9AI7BrjmZVF1Owab1vlQKcGb2vPlRvajmEfWr5OTbkVwX9HyV
	 CMz1Q4g63KPsDu6WmkTKUU8gQx3jyiSqrOzJMlt6Kak/YaVE8mgTrUWBosIWvxJ9iqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002850;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0TDv6aBvbqj2g5vmFxBgnzbyBGOOTMbzqlk8EDVb9dE=;
	b=yYpX9Ye2RPnch4kRHbPZlvv5Fm2rEdYYIxfOqNdzcnlKNajlNr5M2OHrJ0EbHYMlwoZ8
	 5w4hgW46vqcBb7iiHRRQlXScG97WjP1lMXGYnXYOHfHq/nfhmd56UQYEKNZBFrlGeaCwY
	 cLTAi8ugI+TETQJ04+TXcPmEywTwfIx2nD5iEd79toEy80Kxb7n/+9M7MOG5IwlaV9j6a
	 c8ngT2+rcYz8Z9lgeIV7KbRpF2kj0s5fcx6Rd/YPB+e8mCb/op2wufYhaFXb+zKtkmNu4
	 M8rxqJRev2oiUSaIq0oPLkfhvEsrfLWYRrDndM4q6qlnHtFz85zXIJXdZF+EhSml0sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=g2MVTS0E;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EB5B606A336;
	Fri, 11 Dec 2026 15:27:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EB5B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=g2MVTS0E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797002850; x=1828538850;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=0TDv6aBvbqj2g5vmFxBgnzbyBGOOTMbzqlk8EDVb9dE=;
  b=g2MVTS0EYntjgMtgvOmFT8K5+lgxcM6tZ2BzBn7k0WKveQeSohfQEbDh
   ZDLM+9la8THlLNSV3VLL/uJvR8uocw2md3+TnEk6KBWkh8IPzbgkn78LM
   xu4u83JyIQjSnApVyOuO+CxiazKwFItMuZd9gFBzeVIshQnfdO9FC5g1O
   kZo16+K/XoIWNN835kQKNhM/SLnHD4nSnj1WCX6osELzdh6S6z3Zn7T94
   4dMoVu/s80gZ1okK8+aqEPi5DnNEmU+fDbdEUzAYY0gVLsNalES9h4WEL
   nsHT2Y3Aooc7z5ljmAVrHWihHTtyi2ytlQNR64JAEDvDwbgAqGq52WwuE
   A==;
X-CSE-ConnectionGUID: yOFNFhq8TbO0F/py01HoNA==
X-CSE-MsgGUID: kW98VRJCQC6AIlY613gYHw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5949184"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5949184"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 07:27:28 -0800
X-CSE-ConnectionGUID: 2mQO5+tTQ2S/H/txGb/H0g==
X-CSE-MsgGUID: Yh1oNgZyQfmG49ZfDZhJ6w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="16010664"
Received: from jf5300-15a101203tc.jf.intel.com (HELO meta-crater2c.jf.intel.com) ([10.54.113.49])
  by fmviesa007.fm.intel.com with ESMTP; 11 Dec 2026 07:27:28 -0800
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
Subject: [PATCH v3 3/5] dmaengine: idxd: list a new channel only once it is complete
Date: Fri, 11 Dec 2026 07:21:36 -0800
Message-ID: <20261211152138.597608-4-daniel1.byrne@intel.com>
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

idxd_register_dma_channel() links a new channel into the dma_device's
channel list before it registers the channel, and sets the channel's
work queue only after that. The dma_device is registered when the device
is enabled, before any of its work queues, and a channel request walks
the channel list of every registered device under dma_list_mutex and may
hand out any listed channel without a client. A request that runs while
a work queue is being enabled can therefore take the half-built channel,
and the allocation callback dereferences its NULL work queue with
dma_list_mutex held. After that every channel request and release hangs.
The link runs without that mutex as well, so it races the walkers.

When the registration fails, the channel is unlinked again before it is
freed, since "dmaengine: idxd: Remove channel from list on registration
failure" [1]. Until then it is on the list like any other, where a
request can take the channel that is about to be freed, and the unlink
runs without the mutex as the link does.

Use dmaengine_device_channel_add(), which registers a channel and only
then links it into its device's list, under dma_list_mutex. The driver
sets the channel's work queue and initializes its descriptors before the
call, so a request finds the channel complete or not at all, and a
channel that failed to register is never listed. An enable whose
registration fails still fails, and has nothing to unlink, so drop the
list_del() that [1] added on the error path.

The unbind still unlinks the channel without the mutex. That is fixed
separately.

The hang is reachable since v5.13, where the channel became an
allocation of its own whose work queue is set after the channel is
listed. So this is for stable too.

Fixes: 8f47d1a5e545 ("dmaengine: idxd: connect idxd to dmaengine subsystem")
Fixes: 397862855619 ("dmaengine: idxd: fix dma device lifetime")
Cc: stable@vger.kernel.org # 5.13+
Link: https://lore.kernel.org/r/20260709062303.4167624-1-ruoyuw560@gmail.com [1]
Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>
---
v3: the core helper moved to the patch before this one and is called
dmaengine_device_channel_add() (Frank Li). This patch only converts idxd
now. The idxd change is the one of v2's patch 2. The last paragraph of
the changelog gave the wrong reason for v5.13 and is corrected.

v2: dma_async_device_channel_add() is declared in
drivers/dma/dmaengine.h, next to dma_async_device_channel_register() on
the new base, instead of include/linux/dmaengine.h; the helper itself is
unchanged. idxd_register_dma_channel() drops the list_del() that
"dmaengine: idxd: Remove channel from list on registration failure"
added to its error path, since a channel that failed to register is
never listed. The message describes the failed registration as it is
after that patch, with a Link to it, and no longer describes the -EEXIST
id reuse; of the unbind's unlink without the mutex it now says that this
needs a core helper, where v1 pointed at a later rework of the unbind.

 drivers/dma/idxd/dma.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/dma/idxd/dma.c b/drivers/dma/idxd/dma.c
index f2c03f3cf192..ca73fb81849f 100644
--- a/drivers/dma/idxd/dma.c
+++ b/drivers/dma/idxd/dma.c
@@ -278,7 +278,7 @@ static int idxd_register_dma_channel(struct idxd_wq *wq)
 
 	chan = &idxd_chan->chan;
 	chan->device = dma;
-	list_add_tail(&chan->device_node, &dma->channels);
+	idxd_chan->wq = wq;
 
 	for (i = 0; i < wq->num_descs; i++) {
 		struct idxd_desc *desc = wq->descs[i];
@@ -287,15 +287,20 @@ static int idxd_register_dma_channel(struct idxd_wq *wq)
 		desc->txd.tx_submit = idxd_dma_tx_submit;
 	}
 
-	rc = dma_async_device_channel_register(dma, chan, NULL);
+	/*
+	 * The dma_device is registered already, so a channel request may
+	 * take the channel as soon as it is on the device's list. The core
+	 * links it only once it is registered, and everything a client
+	 * reaches through it is set up by then. What follows serves the
+	 * unbind, which cannot run before this probe returns.
+	 */
+	rc = dmaengine_device_channel_add(dma, chan, NULL);
 	if (rc < 0) {
-		list_del(&chan->device_node);
 		kfree(idxd_chan);
 		return rc;
 	}
 
 	wq->idxd_chan = idxd_chan;
-	idxd_chan->wq = wq;
 	get_device(wq_confdev(wq));
 
 	return 0;
-- 
2.43.0

