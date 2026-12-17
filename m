Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519253;
	b=XQSyC3M2Hg+eT+Fsy9VCMq1WXt6lFUgSf3PqJSjyB8JALfJvPkooaThTypFq7OzoQsou
	 ik+iD0EHCFKUItvDGC1uiEEsY/GMeBgJ4F+E+qsOMJNpk0UEYnZKi+G2nutEuv5+1hn6Y
	 a2R0kGIr/85ZBX/nevoDVA27dJYQBr2RVzlA64ouR49+dx2nkgXEw8BPOvMzIvVseLDd+
	 7FUe1pzsAGi9hw3iUj/dAPdxMSZcgcB+QKgW+4E1IWRxbzb6Iw4npG4Wc8jqKLCAEaMx7
	 gDls9LzJCFwTvOHMc9UIpbIkMgZfZOpCnnUJxQoNAtTK8PquOx5Ctzpz4yVS3PSBXYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519253;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=EiuCNKqm2681IpYsThyPQM9w85ygKCC1/2Ipc7/FyyA=;
	b=tS64flaWIAeSikDv/YU1Q3Q6sh240DosXQfNN0ftmCCOOxeoAJuSZHOm3PJHz97PdCi0
	 apufZSdj7MhoQ/29nbKcZP+x4vQY7mxt6faXOnWXROp2s2cyOyZC0LrZheHZBkZHV6Rma
	 2IsXRG8Rc6ZHrPqwWI0KCqVHxCpY9LPyqBGaG1OcPmjYvr8DujcdIPp+yvNb5bwfpTJ6s
	 /HhZJy1tqK5beWV7EhyHT/I79Bsfmawb8p1xhXA/zQwcwRKHyBl/1HqAwPYtaf7a31pU2
	 bYAAmaFLhuKyz2+rPvPyweNJG+zI1Y/W4dZzP+a7eycv6UGFbPKrNjSASaS6AYPl3jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iojt4x0q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F0A2606A32D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 14:54:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iojt4x0q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2F791F00936;
	Thu, 17 Dec 2026 14:54:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797519253;
	bh=EiuCNKqm2681IpYsThyPQM9w85ygKCC1/2Ipc7/FyyA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Iojt4x0q9cnfYpmX0FKtwq/K6v2Rb8U0jTxtWhCpkH37BgeAA/iQH0soQYziwZSkz
	 1BU27hG2h+fqH83dNDxPMxFDtoactQWlQpmMHZOxdtYlYFT9fQL5u0WBGflOsN7L6e
	 YDiLvTwEideZqA6d7sMrplXdNamoM16BjwzVBwZOEseeEdeZrxSrpNF4RDwUPj8hFn
	 bO5mgk+1xz6wf2XCndNAsiqcBNAvO8e50UEkl7U3aDKmLkMfGtRZgMm7S8bHjmF8tj
	 wlAHAYRlKnLV/uxcZB0PP3NEvT1oK45jqy85X7Tik8kdu8XDo25zMSPiVy3NAhMjBv
	 /zdK8OaUgTY5Q==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Guixin Liu <kanie@linux.alibaba.com>,
	Christoph Hellwig <hch@lst.de>,
	Hannes Reinecke <hare@kernel.org>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] nvme-multipath: delete the ANATT timer after draining ana_work
Date: Thu, 17 Dec 2026 09:54:11 -0500
Message-ID: <20261217145341.2998603-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121650-stucco-detract-ab9b@gregkh>
References: <2026121650-stucco-detract-ab9b@gregkh>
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

From: Guixin Liu <kanie@linux.alibaba.com>

[ Upstream commit 083775310ce4fa21fa80f82b852f85de05f30329 ]

nvme_mpath_stop() deletes the ANATT timer before cancelling ana_work.
An ana_work that is already past its controller state check can still
read the ANA log and arm the timer after the timer was deleted. The
controller is then freed with the timer armed, and nvme_anatt_timeout()
dereferences the freed controller when it fires.

Cancel ana_work before deleting the timer so it cannot be armed again.
Also delete the timer in nvme_mpath_uninit() after draining ana_work:
commit 9b657c565984 ("nvme: stop asynchronous event work before ANA
teardown") added the work drain there because ana_work has multiple
producers and nvme_mpath_stop() is skipped once ana_log_buf is NULL.
The timer needs the same treatment before the ANA resources are freed.

Fixes: 0d0b660f214d ("nvme: add ANA support")
Cc: stable@vger.kernel.org
Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Reviewed-by: Hannes Reinecke <hare@kernel.org>
Reviewed-by: Nilay Shroff <nilay@linux.ibm.com>
Signed-off-by: Keith Busch <kbusch@kernel.org>
[ sashal: Adjusted the removal to match the existing del_timer_sync() call instead of timer_delete_sync(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/host/multipath.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/host/multipath.c b/drivers/nvme/host/multipath.c
index 26af8a75bc650..57f7016d55920 100644
--- a/drivers/nvme/host/multipath.c
+++ b/drivers/nvme/host/multipath.c
@@ -889,8 +889,8 @@ void nvme_mpath_stop(struct nvme_ctrl *ctrl)
 {
 	if (!nvme_ctrl_use_ana(ctrl))
 		return;
-	del_timer_sync(&ctrl->anatt_timer);
 	cancel_work_sync(&ctrl->ana_work);
+	timer_delete_sync(&ctrl->anatt_timer);
 }
 
 #define SUBSYS_ATTR_RW(_name, _mode, _show, _store)  \
@@ -1113,6 +1113,7 @@ void nvme_mpath_uninit(struct nvme_ctrl *ctrl)
 	 * resources.
 	 */
 	cancel_work_sync(&ctrl->ana_work);
+	timer_delete_sync(&ctrl->anatt_timer);
 
 	kvfree(ctrl->ana_log_buf);
 	ctrl->ana_log_buf = NULL;
-- 
2.53.0

