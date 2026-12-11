Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003979;
	b=2gbiOuWEJTrzI0Fnmlba/98yj5+K+gkZ9lpfDNnRaJa5RsCOsfVyviMQy0SzgxIuS9+o
	 qp0yKXMvIcUH5fhDeLlWaDtOy1W+Dvwl3QShiP2F5ZMrHyJ9hq6WNR9aiDeU1JbS3GxsY
	 o0cZkbDYprZyreK7HPpUR1dKLSPlRNeg2IYYeJbD384PlyELzFFzmfORJqx7dPttNgdM9
	 O4H+jLMt9N6pVXWVijP5rvmYtXT5TGuEPpVGx1D7aAOunGjut2J/X1spcXPWrMXFQ9D1I
	 jp3Izb5OgqGaLX4L0uQthaYBkcWBEVOoeNRw4q+B5lTSle/MlwV830QgE5R+hGyZSSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003979;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ebnkZFIDsN+fWUG0FC/ESJv9Dvs4r3Ta6JB/C/WT4i4=;
	b=4HXjgjWojL3mpiWHpVKI+9zgnNfV9VPPuMtTXMFna6OsJOH3/nmXIIMhvGK+S/aEQ52o
	 eiiGw4HZ2u/qlnIUbp9wFjIB6lp2cX9eXS06NU9pU4Qjm/wfaOPYn2DmUvTB0taMh3Yim
	 avJzYKyDxBEpfxLd78fdUg5ltR9k1ErU+xAAvtb2jg75XdXIbcuQCByG1NbPWXwxpEETw
	 W0a1AD3nz0vLMg1My1NkDwtI7WSM0D1jSy8zpcJB6HIQva9v787MK2XdPsgZBo6lgAt2+
	 +q4Zjn2Lz8I9q39zRe5rpkM50JD429DIqxPTTSLZBmtRFGFqC2DS8aztH8ioAqrcQew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=W1A2LEww;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5723B606A6A8;
	Fri, 11 Dec 2026 15:46:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5723B606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=W1A2LEww
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797003980; x=1828539980;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=ebnkZFIDsN+fWUG0FC/ESJv9Dvs4r3Ta6JB/C/WT4i4=;
  b=W1A2LEwwNiXji5HAKKcOOhfvfO4toNNJ+tv4n+UcdmyGBy9QWPXKGWGH
   How29UVo4GDQXK6QIm3QcS0dlqy6xJIlNSqG7PRAn2oNOdOkD44TCW0JY
   gAV5haDooR2YLQFInWFKqrulJ5Ju37JspmKNB4DSJdjMZzWL1l1MetRzj
   X0dHU1kkPqX8PMg8I62/+w5zWf3+nDbV+YLqqbEJZxDXoNqELz2BiK6Dx
   REfWqSiawZt+d3UIN/QkebUANFBrPYBLPWfCqi/4jCEV9iz1JGelUJ5Mf
   4gTyi3lhmRmLcjOFqvS2NNUZo4q6DX8U4VN7DiYDsOMM0yFG0htoKwtHf
   g==;
X-CSE-ConnectionGUID: Hmxoxh/WQpS71oCdXOFvsg==
X-CSE-MsgGUID: rUTlmWxTQka1IodW0ZoELA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6005774"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="6005774"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 07:46:17 -0800
X-CSE-ConnectionGUID: 4KHGxXvKR8S4W9FnORe1/w==
X-CSE-MsgGUID: ghyLLqpbTOmlMtjVJi4iQw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="16009963"
Received: from jf5300-15a101203tc.jf.intel.com (HELO meta-crater2c.jf.intel.com) ([10.54.113.49])
  by fmviesa008.fm.intel.com with ESMTP; 11 Dec 2026 07:27:04 -0800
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
Subject: [PATCH v3 08/10] dmaengine: idxd: read the event log size under its lock in the setup
Date: Fri, 11 Dec 2026 07:21:11 -0800
Message-ID: <20261211152113.597556-9-daniel1.byrne@intel.com>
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

idxd_device_evl_setup() allocates the event log and its bitmap by
evl_size(), which it reads before it takes the event log lock, and then
gives the device evl->size, read again under the lock. event_log_size
can be written until the device is enabled, which comes after the
setup, and the store takes no lock. A write between the two reads gives
the device a log larger than the memory behind it, which it writes past
once it has logged more entries than the old size holds. A write after
the setup changes the size by which the log is walked.

Take the lock before the size is read and hold it to the end of the
setup, write the size under the same lock, and refuse the write with
-EBUSY once there is a log. The log keeps the size it was allocated
with until idxd_device_evl_free() takes it away.

The recovery from a function-level reset writes the size too, in
idxd_device_config_restore() and without the lock. A bind that races
the recovery could set the log up between the two. Give that write the
same rule. It takes the lock and leaves the size of a log that exists.

Fixes: 244da66cda35 ("dmaengine: idxd: setup event log configuration")
Cc: stable@vger.kernel.org # 6.4+
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>
---
v3: idxd_device_config_restore() writes the size under the event log
lock too, and only while there is no log, after a local sashiko review
of v3. The comment in idxd_device_evl_setup() names that second writer.
Frank's Reviewed-by is from v2, before this change, and is kept. Nothing
else changed.

New in v2.

 drivers/dma/idxd/device.c |  9 ++++++++-
 drivers/dma/idxd/init.c   | 13 +++++++++++--
 drivers/dma/idxd/sysfs.c  | 10 ++++++++++
 3 files changed, 29 insertions(+), 3 deletions(-)

diff --git a/drivers/dma/idxd/device.c b/drivers/dma/idxd/device.c
index 83665f7d8d6f..c187ef12a5e9 100644
--- a/drivers/dma/idxd/device.c
+++ b/drivers/dma/idxd/device.c
@@ -773,6 +773,13 @@ static int idxd_device_evl_setup(struct idxd_device *idxd)
 	if (!evl)
 		return 0;
 
+	/*
+	 * event_log_size_store() and the restore after a function-level
+	 * reset write the size under this lock, and only while there is no
+	 * log. So the size read here is the one the log is allocated by
+	 * and the one the device is given.
+	 */
+	mutex_lock(&evl->lock);
 	size = evl_size(idxd);
 
 	bmap = bitmap_zalloc(size, GFP_KERNEL);
@@ -791,7 +798,6 @@ static int idxd_device_evl_setup(struct idxd_device *idxd)
 		goto err_alloc;
 	}
 
-	mutex_lock(&evl->lock);
 	evl->log = addr;
 	evl->dma = dma_addr;
 	evl->log_size = size;
@@ -818,6 +824,7 @@ static int idxd_device_evl_setup(struct idxd_device *idxd)
 err_alloc:
 	bitmap_free(bmap);
 err_bmap:
+	mutex_unlock(&evl->lock);
 	return rc;
 }
 
diff --git a/drivers/dma/idxd/init.c b/drivers/dma/idxd/init.c
index 4b827a329756..592651a96515 100644
--- a/drivers/dma/idxd/init.c
+++ b/drivers/dma/idxd/init.c
@@ -947,8 +947,17 @@ static void idxd_device_config_restore(struct idxd_device *idxd,
 
 	idxd->rdbuf_limit = idxd_saved->saved_idxd.rdbuf_limit;
 
-	if (idxd->evl)
-		idxd->evl->size = saved_evl->size;
+	if (idxd->evl) {
+		/*
+		 * Write the size as event_log_size_store() does, under the
+		 * lock and only while there is no log. A log that a bind has
+		 * set up meanwhile keeps the size it was allocated by.
+		 */
+		mutex_lock(&idxd->evl->lock);
+		if (!idxd->evl->log)
+			idxd->evl->size = saved_evl->size;
+		mutex_unlock(&idxd->evl->lock);
+	}
 
 	for (i = 0; i < idxd->max_groups; i++) {
 		struct idxd_group *saved_group, *group;
diff --git a/drivers/dma/idxd/sysfs.c b/drivers/dma/idxd/sysfs.c
index 6d251095c350..bcd74b1d948e 100644
--- a/drivers/dma/idxd/sysfs.c
+++ b/drivers/dma/idxd/sysfs.c
@@ -1708,7 +1708,17 @@ static ssize_t event_log_size_store(struct device *dev,
 	    (val * evl_ent_size(idxd) > ULONG_MAX - idxd->evl->dma))
 		return -EINVAL;
 
+	/*
+	 * idxd_device_evl_setup() reads the size under this lock. Once a
+	 * log is set up it keeps the size it was allocated with.
+	 */
+	mutex_lock(&idxd->evl->lock);
+	if (idxd->evl->log) {
+		mutex_unlock(&idxd->evl->lock);
+		return -EBUSY;
+	}
 	idxd->evl->size = val;
+	mutex_unlock(&idxd->evl->lock);
 	return count;
 }
 static DEVICE_ATTR_RW(event_log_size);
-- 
2.43.0

