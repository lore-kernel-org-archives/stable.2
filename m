Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655290;
	b=YOPSZ2RkGuGDeYBE3evyL5uwaMqQTVctDsR9XcKxrh49FOKN3v7KjmR6lvwxXUpqKuVa
	 i63L4IfnZfU4gcLRGnrIThVdhuRb+5Ry8SUoXxk9AT0tTZ13nE59Ty/rmvQL9jhEoExRh
	 LBPINJ8XgCYYqQM+hhXvqxMjR4cY1YFWZ+MvfJ1oN9ZBxieC2k4gCkehCWBFCXl9vVZ84
	 caXC7YS0/E8Yuhgstyx0L51/uSLxCWaEwsNwsayylOcmBswzVeUpJO9cXRQrEYq1H1rFf
	 PvdtlulKcuujSSy+j186lKDkFnTe5IZeOwInbvKMcc0ZQ/cRRs8GVfbGd2da/vZmGhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655290;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=9iwqH2Anuu933Y9yBKu1dTsvByLWh5zcXfvBDjr4W7w=;
	b=q+RCilZ2X3jRewF0jDbUqIIVkORhIPErMQLuo/l8vuL9N/LylaZdScidBovrchuZehzU
	 utj7T5SadhqYEpquzc8hw4I610OZkRw0ivL43c20DiXYr1Z6VWHNpIa2W/rxWQsWk0ofn
	 RTfmbJENgmgXxDsUZSI7UjB9/Q9hjZ/+7uyI4/mR57fs2ohf0y3LvmfI8Lwtci6cfNy11
	 iVjurFPvMDbwCvA1COeK5t5rfZswWTrB4UP+YgvkF3VP0x7ISbONw+EqDF90gYnb3Si49
	 3bbwpnbdcwPlboWKczA85LLhZqU4SxPnyAhx88sQAph1Hw8fbC4YjqP3TNyYvtN0M3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dBvLWXDH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C90C606A33C;
	Mon,  7 Dec 2026 14:54:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dBvLWXDH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 936AF1F00936;
	Mon,  7 Dec 2026 14:54:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655289;
	bh=9iwqH2Anuu933Y9yBKu1dTsvByLWh5zcXfvBDjr4W7w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dBvLWXDH5RGaVuG6Km/u7c++KA/F5ogSjbXjtBT2L7Y6xPsnvIchzClZ9rT5twiv8
	 Jq6YphuCZgqG6I8ms1NQmiP3i9+2U5kD7xC2B9PWxGi2Nux1HV9D5WqYk+6g3zM8AM
	 YsEk6gfp/oUVLVrEPhpRGA4rHjwlGs1C3alFNY6SkA/raZhd6fvRyYUk+xhMmgbD2O
	 QkLKzDvKRFMXl1H5TtWY/iP3InQ/zLSf5sxFxGtUhBiCD8/Ry4tjJyOOBeFtWbUeV0
	 R36e+x3frk2Z2mt+U2Zs+Q8w+usoCkEx2g9K5ts2Yq10Tyov61SwhNnpBz42e7QgwI
	 /eeYsDxdIvo2w==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Justin Tee <justin.tee@broadcom.com>,
	Naresh Gottumukkala <nareshgottumukkala83@gmail.com>,
	Paul Ely <paul.ely@broadcom.com>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	James Smart <jsmart2021@gmail.com>,
	Johannes Thumshirn <jthumshirn@suse.de>,
	Jay Freyensee <james_p_freyensee@linux.intel.com>,
	linux-nvme@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 04/10] nvmet-fc: Fix use-after-free in nvmet_fc_delete_ctrl()
Date: Mon,  7 Dec 2026 14:53:24 +0000
Message-ID: <20261207145416.3697979-5-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207145416.3697979-1-lee@kernel.org>
References: <20261207145416.3697979-1-lee@kernel.org>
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

nvmet_fc_delete_ctrl() iterates nvmet_fc_target_list with
list_for_each_entry_safe() while dropping nvmet_fc_tgtlock on every
iteration.  A concurrent nvmet_fc_unregister_targetport() can remove and
free the cached next entry while the lock is dropped, causing a
use-after-free on the next iteration.

Since assoc_list traversal now runs under rcu_read_lock() and
nvmet_fc_schedule_delete_assoc() does not sleep or acquire
tgtport->lock, hold nvmet_fc_tgtlock across the entire list traversal.

Fixes: c53432030d86 ("nvme-fabrics: Add target support for FC transport")
Closes: https://sashiko.dev/#/bug/linux-65b46c2d-ac67-49bb-8262-b05ddf6f6dd6
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/nvme/target/fc.c | 23 +++++------------------
 1 file changed, 5 insertions(+), 18 deletions(-)

diff --git a/drivers/nvme/target/fc.c b/drivers/nvme/target/fc.c
index 8530c18054f4..4ccd4a2af8e5 100644
--- a/drivers/nvme/target/fc.c
+++ b/drivers/nvme/target/fc.c
@@ -1549,20 +1549,13 @@ EXPORT_SYMBOL_GPL(nvmet_fc_invalidate_host);
 static void
 nvmet_fc_delete_ctrl(struct nvmet_ctrl *ctrl)
 {
-	struct nvmet_fc_tgtport *tgtport, *next;
+	struct nvmet_fc_tgtport *tgtport;
 	struct nvmet_fc_tgt_assoc *assoc;
 	struct nvmet_fc_tgt_queue *queue;
 	unsigned long flags;
-	bool found_ctrl = false;
 
-	/* this is a bit ugly, but don't want to make locks layered */
 	spin_lock_irqsave(&nvmet_fc_tgtlock, flags);
-	list_for_each_entry_safe(tgtport, next, &nvmet_fc_target_list,
-			tgt_list) {
-		if (!nvmet_fc_tgtport_get(tgtport))
-			continue;
-		spin_unlock_irqrestore(&nvmet_fc_tgtlock, flags);
-
+	list_for_each_entry(tgtport, &nvmet_fc_target_list, tgt_list) {
 		rcu_read_lock();
 		list_for_each_entry_rcu(assoc, &tgtport->assoc_list, a_list) {
 			queue = assoc->queues[0];
@@ -1574,19 +1567,13 @@ nvmet_fc_delete_ctrl(struct nvmet_ctrl *ctrl)
 				 * RCU keeps the assoc alive until unlock.
 				 */
 				nvmet_fc_schedule_delete_assoc(assoc);
-				found_ctrl = true;
-				break;
+				rcu_read_unlock();
+				goto out_unlock;
 			}
 		}
 		rcu_read_unlock();
-
-		nvmet_fc_tgtport_put(tgtport);
-
-		if (found_ctrl)
-			return;
-
-		spin_lock_irqsave(&nvmet_fc_tgtlock, flags);
 	}
+out_unlock:
 	spin_unlock_irqrestore(&nvmet_fc_tgtlock, flags);
 }
 
-- 
2.56.1.915.g69d5ec7298-goog

