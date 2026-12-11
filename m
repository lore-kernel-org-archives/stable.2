Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003980;
	b=nEvz9+/6p4leEmrhcM+aVv2b4V6CuThbj+Q2gVGhG9b3U4JA3t7LYA1ui43emZTNjTH3
	 NswcOYWOxEG2y8ZMeSVxv/pR6NlBALDyNLPDqxfVY1aES2UKP8BBMn7cUECeF85Kooaci
	 oVZMaeA//dIHi/28n3TvJxAyevR24fFtWdnjwjDjvfA/+idb2fFNHpMJwgT2IsTJan7T9
	 pN+8YLGkrHpYGq4eEBEaohhIS3x8rBHkBserxToH1xX5mokAi6DHV0EjwDfC+nLvQ6gvH
	 6zlw5ThcN1jVlESt05O4I/ny3jkSoXd6UTRrQNBd2a3UsTS8Wcgm9r56VY2jpBLFWcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003980;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=99FkQEkyz53kDf+Cw4j6NCqWMhdnkLoBDNH6/kMP1zU=;
	b=ohfeq198j92NOSc+D59iCy6JLgLxlmRc6DAsT4GAtb+c3JYJ3k5SBGlGaoJG5o9MFO2G
	 jEPP3hi0ZJFvpzeCLaGyY2ZvAVv/zPWLPbc02EEEbLRXZFGjzAtcv6+YeWIqulSsjF35a
	 QwUn9zDZAweFnljAYDtx5mnCza42BNC/dVORiOxltqGeupntrvkRqNQfyu1dgd6q1rO8x
	 fRMJjHSpgi1k8ZZNw7PeWavh4fzaEMZ9/isFFnGfmBlmp/5bvQ1ScTcz2XE3Vhag8IA3b
	 Z+otovcWhZOytVX/M4trs9cBnNifNHi4+gwSDuWOWkG/WUWI8//FpXTBMZcnwWiPPJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=g4ZlNC6K;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC7C0606A33C;
	Fri, 11 Dec 2026 15:46:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC7C0606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=g4ZlNC6K
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797003980; x=1828539980;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=99FkQEkyz53kDf+Cw4j6NCqWMhdnkLoBDNH6/kMP1zU=;
  b=g4ZlNC6KTRDwTCs0IZQjRqbGw0iWvL71TlMzMjgyDQHh6fxBbBo8p7Xj
   xGbjsUPlO4FOXy9tuqhx80PHDShxwgWvq4XYO+b2nSY3SjFBkaDWl5kDH
   02LIKd3vvaknaDXzzy63GjicA7XCl6oro/S38r/P1GxNkTbqmVl4W/jwV
   BHL4VK1KzKhJyZqUdulLM/Tkg4ZRH3f+6plgjG5tPfJnM76kTwyXS9VIO
   7qIcEgs3VFDrahT/CNGk3CXbBwMPog2gg5RF5NdCvMPDz9tACMvTE6mv+
   PWjY7epPSLqbemC+tORYEVbxRhLdrYs5j3PwA3wsy36yV2jfuhdnk5bkQ
   A==;
X-CSE-ConnectionGUID: 0edy63S+QpGLdAHQ75eOgA==
X-CSE-MsgGUID: 2o5y5TDGRImfZlRervVKtg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6005776"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="6005776"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 07:46:17 -0800
X-CSE-ConnectionGUID: uS50XnpUTz+nDoUM/dW1Cg==
X-CSE-MsgGUID: 0Jg0Pcd4Tw+3CJdH5lmLkA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="16009967"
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
	stable@vger.kernel.org
Subject: [PATCH v3 10/10] dmaengine: idxd: test a queue under its lock before quiescing it
Date: Fri, 11 Dec 2026 07:21:13 -0800
Message-ID: <20261211152113.597556-11-daniel1.byrne@intel.com>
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

idxd_wqs_quiesce() tests a queue's state and type without wq_lock and
takes the lock only for the quiesce itself. The enable and the disable
of a queue run under that lock from end to end, so the test can pass
while one of them is under way, and the quiesce then runs once it is
through. An enable that failed after it had stored the queue enabled
never initialized wq_active, and a disable has released it by then.
Either way percpu_ref_kill() works on a reference that has no data and
dereferences NULL.

The halt handler calls this for a halt that a system reset recovers
from, and the interrupt thread calls it when it cannot allocate the
work item for a revoked interrupt handle.

Test the queue again once the lock is held. A queue that reads enabled
there has its reference. The test without the lock stays, as a filter.
It keeps the thread off the lock of a queue that it would not quiesce
anyway. Both callers run in the interrupt thread that also completes
the device commands, and a queue's lock is held across such commands.
The enable command of a kernel queue and the commands of a cdev open
are issued under the lock of a queue that does not read as an enabled
kernel queue, so the filter skips that queue and the thread does not
wait for its lock. Taking every queue's lock here would let the thread
and such a waiter wait for each other.

The filter does not help against a command that is issued under the
lock of a queue which does read as an enabled kernel queue. Among those
are the commands of an unbind, the ones that the enable of a kernel
queue issues after its enable command, for the interrupt handle and on
its error path, and the interrupt handle release of a terminate_all.
The thread waits behind them, as it did before. This change does not
alter the set of queues whose lock the thread takes.

Fixes: 5b0c68c473a1 ("dmaengine: idxd: support reporting of halt interrupt")
Cc: stable@vger.kernel.org # 5.13+
Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>
---
v3: the comment in idxd_wqs_quiesce() and the changelog are corrected
after the sashiko.dev review of v2. They said that the enable of a
kernel queue stays off the queue's lock. That holds for its enable
command only. The code is unchanged.

New in v2.

 drivers/dma/idxd/init.c | 23 ++++++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/drivers/dma/idxd/init.c b/drivers/dma/idxd/init.c
index 592651a96515..844a8d401894 100644
--- a/drivers/dma/idxd/init.c
+++ b/drivers/dma/idxd/init.c
@@ -1251,8 +1251,29 @@ void idxd_wqs_quiesce(struct idxd_device *idxd)
 
 	for (i = 0; i < idxd->max_wqs; i++) {
 		wq = idxd->wqs[i];
+		/*
+		 * Skip a queue that does not read as an enabled kernel
+		 * queue without taking its lock. This runs in the thread
+		 * that completes the device commands. The enable command
+		 * of a kernel queue and the commands of a cdev open are
+		 * issued under the lock of such a queue, and this stays
+		 * off it. A command issued under the lock of a queue that
+		 * does read as one still makes this wait behind it. Among
+		 * those are the commands of an unbind and the ones that
+		 * the enable of a kernel queue issues after its enable
+		 * command, for the interrupt handle and on its error path.
+		 */
+		if (wq->state != IDXD_WQ_ENABLED || wq->type != IDXD_WQT_KERNEL)
+			continue;
+		/*
+		 * Test again under the lock. The enable and the disable of
+		 * a queue hold it from end to end, so a queue that reads
+		 * enabled here has its reference.
+		 */
+		mutex_lock(&wq->wq_lock);
 		if (wq->state == IDXD_WQ_ENABLED && wq->type == IDXD_WQT_KERNEL)
-			idxd_wq_quiesce(wq);
+			__idxd_wq_quiesce(wq);
+		mutex_unlock(&wq->wq_lock);
 	}
 }
 
-- 
2.43.0

