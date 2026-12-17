Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519529;
	b=2L4GXxp3VW9lyJSVJAoaY2DHL3Y8D7BzxjVB6lpShYsd1FUnRqswGcvKrDjXaVZ13pDO
	 07rOHKnqgIOjET18yL4sM7FWDS2ULC4EX4EEr/ril4UsGNkJX7S3tx70JG6BByNwDlpvQ
	 pyirPcTCNom82G3mfFEkFxEGmzwees+7Da9oOzn/PzUxV04zPnD/MAX7BHkPjCXUx5nHf
	 IzQ7VZMKqGTH4dY8ElaTv1s+4b6c2aX646yOimjbhgHXDXtnAgZX979bBWzbFRtphsfhn
	 hdO556cVlSgQs652eopbPtWxGSrVkJq+2LnCkY8kdKgHVwc3rFqpO9BlmKPJ/etd+4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519529;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=UtbB76/xso63JQtsfryZDam7sBUSmCAtHKO69huubVc=;
	b=BtiZvgi15fAGVNClq6Zu0B/PBrMO4OmBfG/ES/1W+nzEG4QTX1j4fcG7YBpTquO4jyqP
	 sNLMhuaY6cvBSGkABEgqLRQaqJm0n83OFSJzRKqYpBQONIoOoPM0IQPPG7mGXRxHhh84F
	 AOweHYWdj7hTW2iQk6jUqKSDYnariQquPuLvp+FmVLPBklvVoLo6gL5BWEFnLJwkNZ8wZ
	 emaK1eetI4Id8RlURw0E1s4bbRZcEzF/C+KGwcghVspiTXZtmXHwYQvnnBBsKBw15MnXz
	 WsaMyjblY97NRsSshBhKtgSNuv9AKIuL3H090tg6OSj9qLZpSOP/QF05rVOtXKIN/9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IJN5uDso;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A968606A332
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 14:58:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IJN5uDso
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EED81F01564;
	Thu, 17 Dec 2026 14:58:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797519528;
	bh=UtbB76/xso63JQtsfryZDam7sBUSmCAtHKO69huubVc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IJN5uDsoY20kakZ4kV/lkwNxnXmNwux3Exmif79NE97dI5RX6cnKdsu49GJJefm7a
	 dPotbt9T5WCltM27xpRsXsEjmtfkSn+XGPjweish0uvNbQ1k9mnBW0htHXyeeqp/Gq
	 qe5Q+qQvNGWP2Y5QuyXNAKbTybeAlAYRbWCXhJSWzXCxKB8ganq5e07ZjvqfIg2OYZ
	 nsfLQrFAbedEeXojlD4SCv5gfLsuu3aQ8jtPrT7vNdHY7vxtJhVPXKyYoSPtFgp7uD
	 aYY7Uh8fysZVhn3d5bcJ3CPyFPAlADecDKc29elx6V8fJf6yDx5WCrV8XnWuuU4M2g
	 tBnxpZDA2ruzQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Guixin Liu <kanie@linux.alibaba.com>,
	Christoph Hellwig <hch@lst.de>,
	Hannes Reinecke <hare@kernel.org>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] nvme-multipath: delete the ANATT timer after draining ana_work
Date: Thu, 17 Dec 2026 09:58:46 -0500
Message-ID: <20261217145806.3021754-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121651-anyplace-charm-0a31@gregkh>
References: <2026121651-anyplace-charm-0a31@gregkh>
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
[ sashal: adjusted the removed line to match the existing del_timer_sync() call instead of timer_delete_sync() ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/host/multipath.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/host/multipath.c b/drivers/nvme/host/multipath.c
index 98d2aa5fb3946..3b8257cef6c03 100644
--- a/drivers/nvme/host/multipath.c
+++ b/drivers/nvme/host/multipath.c
@@ -778,8 +778,8 @@ void nvme_mpath_stop(struct nvme_ctrl *ctrl)
 {
 	if (!nvme_ctrl_use_ana(ctrl))
 		return;
-	del_timer_sync(&ctrl->anatt_timer);
 	cancel_work_sync(&ctrl->ana_work);
+	timer_delete_sync(&ctrl->anatt_timer);
 }
 
 #define SUBSYS_ATTR_RW(_name, _mode, _show, _store)  \
@@ -971,6 +971,7 @@ void nvme_mpath_uninit(struct nvme_ctrl *ctrl)
 	 * resources.
 	 */
 	cancel_work_sync(&ctrl->ana_work);
+	timer_delete_sync(&ctrl->anatt_timer);
 
 	kvfree(ctrl->ana_log_buf);
 	ctrl->ana_log_buf = NULL;
-- 
2.53.0

