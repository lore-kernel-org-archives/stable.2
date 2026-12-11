Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002849;
	b=nv6piM3ndQJe22gmTaB/Mv8kBx0IIjNYIA6tIRNGcxJZn6hSJ6EGGUFeKSxHjFittsKE
	 a1QW3+QzZhcvxG2LMrPvzzxkvo+V4epRj19QOMEjd8zGbK66qIRstP+sNULydOofmKtzx
	 LMSqds6w+b0jsnNeiD8R8vbqQM95XcDC1aFkhcPV0EVgWoAcGgnavoRjEtTyTgfLI5cn4
	 r0nipZ9SmxHFvrxjnVqHUFEkvLxoVgQx4N4Jnap4l7Tukkdm++t+aNnh6k4f3OmAI6Qp2
	 2L62UDdEMI7LGKWy5SHUjGJRlebWkffx8GQS0ZINyPTWa1RfYnPXXcgMbCWcflFNLaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002849;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UEb4Qv3JW6F29xXNYDqluazLoiOP+AUgwS679B9HliY=;
	b=z7NQN1gH7G8RHzyC8XYoSWDv9ftY8LLJgT8cpLo93gtUOCKYhHCpG6qAO2lmVwfD7111
	 qAXnYktg8lBsFhJV9jnUrKwrhjEsWxz01WUdQ42npJkl6sCoajrTYDn+ubq/sNH/OmnYv
	 /x26KLhFQ2laEIjowEF/BitQKOvnaHjrRLpqpXUsNWYQ2M2HsWrsLoKnPZUo42I3Qribt
	 S8hQfC7NiVuInh2YbLwUiUGtGNO4RYlqCyg52YdGVHOa61xBZzXTTJDdJ4jvZcEiNk+V6
	 U2CzveYa77Xv0ohWM+Cmt5lBzFykb5SBmIWtzRlvbrgRfetwJ4Fki9KDSIvOnxFWlyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZoxhKrNa;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81597606A329;
	Fri, 11 Dec 2026 15:27:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81597606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZoxhKrNa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797002849; x=1828538849;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=UEb4Qv3JW6F29xXNYDqluazLoiOP+AUgwS679B9HliY=;
  b=ZoxhKrNaKJLpiH8gqrk2WI+t0uOZd+ZskLFPJ8VYFLAMNKP4haAF0RSi
   UAaNrp+f0jCVtdZhssjqBjQ+IGRk/r25kKP7LoU3Hswd/xz3prTPYEccA
   v00EDMZkmRZLgkpAGu1yXPdnxVaPP7tPM//zr5qvOdF+TWEyWZEZ20YR4
   BMxxB4NW8OdL/f2+43X7AJQ9rGWd3RXzVDd2Ea9lTcaoEY4Csbdg/xchB
   EWztLjr7NmHpwZPmfqbqd0PscvMvfkR9ZsLmeYOcKVsoL6qMSCZlAja9H
   5x0/G/Yezh0UBjuej6zzZE2mLgAoHPysUbK4iE1ohoRc8uv3hXdzY/BeB
   Q==;
X-CSE-ConnectionGUID: kP+5gfE+RRKBp9f56pGwTg==
X-CSE-MsgGUID: FEffFSspQJ+bpjH3cEQQDQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5949179"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5949179"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 07:27:28 -0800
X-CSE-ConnectionGUID: K5zU6oE2Qhm8CFYdlFJIyQ==
X-CSE-MsgGUID: hnIaMYEDQ1aI751dhuiKCA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="16010661"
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
Subject: [PATCH v3 2/5] dmaengine: add dmaengine_device_channel_add() and _remove()
Date: Fri, 11 Dec 2026 07:21:35 -0800
Message-ID: <20261211152138.597608-3-daniel1.byrne@intel.com>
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

A dmaengine device can gain and lose channels while it stays registered.
idxd does that for every work queue that is bound to its dmaengine
driver or unbound from it. A channel request walks the channel list of
every registered device under dma_list_mutex and may hand out any listed
channel that has no client. Such a channel therefore has to be linked
only once it is registered, and unlinked before it is unregistered, both
under that mutex. A driver cannot do either. The mutex is private to the
core, and dma_async_device_channel_register() requires its caller to
have linked the channel already.

Add two helpers for it. dmaengine_device_channel_add() registers a
channel and only then links it into its device's list, under
dma_list_mutex. dmaengine_device_channel_remove() unlinks the channel
under the mutex first and unregisters it afterwards.

They are new helpers rather than a change to
dma_async_device_channel_register() and
dma_async_device_channel_unregister(), whose contract leaves the list to
the caller. virt-dma's vchan_init() links the channel for stm32-dma3,
the only other caller. That driver has the same window between the link
and the registration and is left for a follow-up.

The helpers serve DMA_PRIVATE devices such as idxd's only. The channel
list of a public device is also walked under RCU alone, and its channels
hold references for the dmaengine_get() users, which the helpers do not
take. Unlike the existing pair they do not call dma_channel_rebalance().
The channel table holds no channel of a DMA_PRIVATE device, so the call
would clear the table and build the same one again.

Nothing calls the helpers yet. The idxd fixes that add and remove a
work queue's channel with them are for stable, so this one is too.

Cc: stable@vger.kernel.org # 5.13+
Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>
---
New in v3. It holds the two helpers that patches 2 and 3 of v2 added
next to their idxd changes, as Frank Li asked. They are named
dmaengine_device_channel_add() and dmaengine_device_channel_remove()
now, and were dma_async_device_channel_add() and
dma_async_device_channel_remove(). They no longer call
dma_channel_rebalance(), after a local sashiko review of v3. They take
DMA_PRIVATE devices only, and the channel table holds no channel of such
a device. The rest of their code is unchanged.

 drivers/dma/dmaengine.c | 64 +++++++++++++++++++++++++++++++++++++++++
 drivers/dma/dmaengine.h |  4 +++
 2 files changed, 68 insertions(+)

diff --git a/drivers/dma/dmaengine.c b/drivers/dma/dmaengine.c
index b1cb466f376f..b923c0ab82a9 100644
--- a/drivers/dma/dmaengine.c
+++ b/drivers/dma/dmaengine.c
@@ -1164,6 +1164,47 @@ int dma_async_device_channel_register(struct dma_device *device,
 }
 EXPORT_SYMBOL_GPL(dma_async_device_channel_register);
 
+/**
+ * dmaengine_device_channel_add - register a channel and make it available
+ * @device: the dmaengine device, DMA_PRIVATE and registered already
+ * @chan: the channel, not on @device's channel list
+ * @name: the channel's name, or NULL for the default one
+ *
+ * Channel requests walk the channel list of every registered device under
+ * dma_list_mutex and may hand out any listed channel that has no client.
+ * A channel added to a registered device is therefore linked to the list
+ * only once it is registered, and under that mutex, so that a request
+ * never finds it half initialized. The driver's own state behind the
+ * channel must be complete before the call. A channel that fails to
+ * register is not linked.
+ *
+ * Only a DMA_PRIVATE device may add channels this way. The channel list
+ * of a public device is also walked under RCU alone, and its channels
+ * hold references for the dmaengine_get() users, which this function
+ * does not take. The channel table holds no channel of a DMA_PRIVATE
+ * device, so there is no rebalance.
+ *
+ * Return: 0 on success or a negative errno.
+ */
+int dmaengine_device_channel_add(struct dma_device *device,
+				 struct dma_chan *chan, const char *name)
+{
+	int rc;
+
+	if (WARN_ON_ONCE(!dma_has_cap(DMA_PRIVATE, device->cap_mask)))
+		return -EINVAL;
+
+	rc = __dma_async_device_channel_register(device, chan, name);
+	if (rc < 0)
+		return rc;
+
+	mutex_lock(&dma_list_mutex);
+	list_add_tail(&chan->device_node, &device->channels);
+	mutex_unlock(&dma_list_mutex);
+	return 0;
+}
+EXPORT_SYMBOL_GPL(dmaengine_device_channel_add);
+
 static void __dma_async_device_channel_unregister(struct dma_device *device,
 						  struct dma_chan *chan)
 {
@@ -1190,6 +1231,29 @@ void dma_async_device_channel_unregister(struct dma_device *device,
 }
 EXPORT_SYMBOL_GPL(dma_async_device_channel_unregister);
 
+/**
+ * dmaengine_device_channel_remove - unlink and unregister a channel
+ * @device: the channel's device
+ * @chan: the channel, added with dmaengine_device_channel_add()
+ *
+ * The channel is unlinked from the device's list under dma_list_mutex
+ * before it is unregistered, so that a request that walks the list under
+ * the mutex cannot hand out a channel whose sysfs device is gone and whose
+ * memory the driver is about to free, and so that the unlink does not race
+ * the locked link of another channel. The driver must have quiesced the
+ * channel. As with dma_async_device_channel_unregister(), a client that
+ * already holds the channel is not handled here.
+ */
+void dmaengine_device_channel_remove(struct dma_device *device,
+				     struct dma_chan *chan)
+{
+	mutex_lock(&dma_list_mutex);
+	list_del(&chan->device_node);
+	mutex_unlock(&dma_list_mutex);
+	__dma_async_device_channel_unregister(device, chan);
+}
+EXPORT_SYMBOL_GPL(dmaengine_device_channel_remove);
+
 /**
  * dma_async_device_register - registers DMA devices found
  * @device:	pointer to &struct dma_device
diff --git a/drivers/dma/dmaengine.h b/drivers/dma/dmaengine.h
index 42a3cfa7e597..5f36b52b6567 100644
--- a/drivers/dma/dmaengine.h
+++ b/drivers/dma/dmaengine.h
@@ -208,11 +208,15 @@ static inline bool is_slave_direction(enum dma_transfer_direction direction)
 int dma_async_device_register(struct dma_device *device);
 int dmaenginem_async_device_register(struct dma_device *device);
 void dma_async_device_unregister(struct dma_device *device);
+int dmaengine_device_channel_add(struct dma_device *device,
+				 struct dma_chan *chan, const char *name);
 int dma_async_device_channel_register(struct dma_device *device,
 				      struct dma_chan *chan,
 				      const char *name);
 void dma_async_device_channel_unregister(struct dma_device *device,
 					 struct dma_chan *chan);
+void dmaengine_device_channel_remove(struct dma_device *device,
+				     struct dma_chan *chan);
 
 #ifdef CONFIG_DEBUG_FS
 #include <linux/debugfs.h>
-- 
2.43.0

