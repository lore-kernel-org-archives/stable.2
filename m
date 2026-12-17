Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518648;
	b=K3XyJTaGHo8rE09rFGXFT98BDx4+9Vbn9uroOJ5wRptp74zijFCJBbXNAH24eA8JrSMT
	 i2X+hE835XVZdaIB34/G8s2RBBF1VARqBOkWTZrnXnJckh0D3IVSEBk5tK/tdHx20IYVs
	 l04cB1iGjavd2mR9vk8N7zmiy8SUz47zvY9PxczndIQxEUPpq6qB8GWzVJFc3Rt4iWgZ4
	 auaI/FgLYq2ZG87dhxsa/kLUp63C1GAF2dvo0nuEKj43ff57I6972nA298eUiTmQOZEkp
	 zyNsK0Y+WAyl4vO7J3/ePXE/zkQuy+iWD8CLk1ajcVQiLWBvlbv5jio+E8Fqz90U9+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518648;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ZTaS1S3a+PnP1weal4YaNKLrUSGiaTGCxYAlaajtAoM=;
	b=B7vXb3kSXJ6ozbS7eKrEXTNIZct/W6hrLKXECBhBpXlnHTgzs5rF59VwNncTXd1BAlJp
	 AibRUpRawcu0QREepIsY4pjlT0Iqpm0mkhL6Jmf/CfbhXaiLF5dqWl5MjcXRYwvRZM7K8
	 P+5jW1tiQIy9kzvYvUJML1EXmnf5lUtO/TbnCpTI6YeCTyjDEci+Z2yNivPgRS/VYEf84
	 NPupXQa/mn4pTO2Mvb/28m6KwjeId6fA1/46zM+I0EaMu91woMSGZLdcaVkhYKAo5YngJ
	 AdOqXZDnrgVW1b0oCNo0nT1LaUw8pSVr5BODUJUMufwCfAmQwnsP86LD/zSqXanQaAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="iGH1AuU/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7FC3606A323
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 14:44:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iGH1AuU/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B5B71F01564;
	Thu, 17 Dec 2026 14:44:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797518648;
	bh=ZTaS1S3a+PnP1weal4YaNKLrUSGiaTGCxYAlaajtAoM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iGH1AuU/zktUJNkQBmokoVW26T0s2yV+SjsbWQ6EqeibVgQBEq4B9fmHPVPDKQafz
	 I0NgGtOncZXtJqih5T4UCVg6IHoJP2WDDPAkfcm369VSWcAruEN63r7CHxMIpQwp+J
	 fMd9GWbXjynf4o4wrur3GhcXUAA5aJcs8pfX+FRIa5L55V9LuOvOUEQO5O9KXr0Hv2
	 pM1BZxr2zn+2UQjXFqd7LqFcZb/1hiXTEQcAV+qc3eNquWoxly+xwIhnaarwMmLVtn
	 F6faxdJ2R/gH8hhro57XOj4MoJ4BFauOAcG1YcrtUXbx2tFpG95wMODDHERGfk1S6i
	 1yDSL5jtuhCjg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Guixin Liu <kanie@linux.alibaba.com>,
	Christoph Hellwig <hch@lst.de>,
	Hannes Reinecke <hare@kernel.org>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] nvme-multipath: delete the ANATT timer after draining ana_work
Date: Thu, 17 Dec 2026 09:44:06 -0500
Message-ID: <20261217144337.2981657-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121650-last-unopened-3ada@gregkh>
References: <2026121650-last-unopened-3ada@gregkh>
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
[ sashal: Adjusted patch context for the older del_timer_sync() API name. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/host/multipath.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/host/multipath.c b/drivers/nvme/host/multipath.c
index 8e6d066132ada..05ee9cbf9f992 100644
--- a/drivers/nvme/host/multipath.c
+++ b/drivers/nvme/host/multipath.c
@@ -887,8 +887,8 @@ void nvme_mpath_stop(struct nvme_ctrl *ctrl)
 {
 	if (!nvme_ctrl_use_ana(ctrl))
 		return;
-	del_timer_sync(&ctrl->anatt_timer);
 	cancel_work_sync(&ctrl->ana_work);
+	timer_delete_sync(&ctrl->anatt_timer);
 }
 
 #define SUBSYS_ATTR_RW(_name, _mode, _show, _store)  \
@@ -1102,6 +1102,7 @@ void nvme_mpath_uninit(struct nvme_ctrl *ctrl)
 	 * resources.
 	 */
 	cancel_work_sync(&ctrl->ana_work);
+	timer_delete_sync(&ctrl->anatt_timer);
 
 	kvfree(ctrl->ana_log_buf);
 	ctrl->ana_log_buf = NULL;
-- 
2.53.0

