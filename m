Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745215;
	b=Jpar7NjjgstcABw5EjCmVH7Xu6BPEGCab8dBLeB7RfsQlqufWMevn5Quz14/Ti9u/AIT
	 fIXvT94iM3EMMrHYlG+zjGybrE6xxCliRSyZArFdMnDa0qHj6I2rhTuzKkOqoPr08ArMH
	 krt/ud9Gvhrqt6L5JOSqKphMMwTUfC6lCm+aL1MX3L/sOdKnWVM/XNjfobgTSroNbDZfi
	 9bHvBiDBBtqLWifbLJWr0QjhixgD+7LV3qXCKrUtwrIz88wl2acpMpDYJunavD/uxTnuy
	 FrPj1hoA3vxPgJgfroctHstSFa2DNACEX6mRxy3RylCJGyAAffFgZmttKeH6ukS2T0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745215;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=mXpn/2r+RZx9uvWV7Yctxdn/Sk3DZPFJyryEtX9od+I=;
	b=TzPxRS3Y15Tr0kYeKCMOYTe/HSKi5eBnIYlNVMe+uOXJPSEiJ8fwBgWssAsfasNwdTR1
	 r/1wzlIfu5juERP6fwFgWN6PAF2nhCJEAko26UNllJMyPwrYS+S1DbEzY9bIrH2tgdLGi
	 v280yvXmxiiUebyb0n/sK+MPSYANSE7OnMi4zNXrmCjVApMbiTUG3v6/qB8dz7NXjBkHs
	 gbELVHhApGMBJgpjyAxZQ8K4EF8weC0T00+7W2Ti0KrnLxAu+gs5Zu+mib49H/9eTP1dU
	 wAWILgF2Zp3oIDBFDlPcrFW68Jah49GdhtqRd3dAqL/qf+rWdWVz7KHb3Rtd5vmLsNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IjnemFl4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E25A606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 15:53:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IjnemFl4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F3841F00A04;
	Tue,  8 Dec 2026 15:53:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796745215;
	bh=mXpn/2r+RZx9uvWV7Yctxdn/Sk3DZPFJyryEtX9od+I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IjnemFl4Mw4Lgs+b6UVNv+PLDQuqP7QhuBTmZOAsVmEtjUWxCkdebSJnYVOhbAWxF
	 uqTpkQdXeP3znB+af9Qsi0NDMi4XT/L+h0rQmieoNmYnMJw/SGP+oqdXOW8IYupGVv
	 lqDPfC1QWp2IhCWqzD3QKa/547xxtHK/5wye18qzv3WkxQUmKKgrOHvmxjaNxcSPeQ
	 nJr+UO3aVSP8YWm0B3LBXRZFnIzQeY9LuzkWMDHvWvpdS7ghaMnL07r8SyxWfYi7dB
	 NypheI+j5/QijYMz0iPRllijpSb3UOBgy/Zrya8vG80s82fAqbDZ9zYEQv3H0haNEh
	 4jMfj+MTa0KcA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Guixin Liu <kanie@linux.alibaba.com>,
	Christoph Hellwig <hch@lst.de>,
	Hannes Reinecke <hare@kernel.org>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 2/2] nvmet-fc: skip hostport handling when the LLDD provides no hosthandle
Date: Tue,  8 Dec 2026 10:53:32 -0500
Message-ID: <20261208155326.2719776-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208155326.2719776-1-sashal@kernel.org>
References: <2026120734-aftermath-displace-8a62@gregkh>
 <20261208155326.2719776-1-sashal@kernel.org>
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

[ Upstream commit e1aad0f1130a4057dff78f392f31d934c8b3bbad ]

nvmet_fc_alloc_hostport() returns NULL when the LLDD does not implement
the hosthandle abstraction, but the association lifetime code assumes
an association always has a hostport:

  - nvmet_fc_xmt_disconnect_assoc() reads assoc->hostport->invalid
  - nvmet_fc_target_assoc_free() drops the hostport reference
    unconditionally
  - nvmet_fc_invalidate_host() compares assoc->hostport->hosthandle
    while scanning the association list

The first and the third dereference were introduced by removing the
NULL checks on the assumption that an association always has a
hostport, and the second by inlining nvmet_fc_free_hostport(), which
dropped the pointer check of the inlined helper.  A Create Association
failure on such a transport then crashes the target.

Restore the checks: skip the Disconnect Association exchange, skip the
hostport reference drop (there is no reference to balance, the
association never took one), and skip hosthandle matching in the
invalidation scan.

Fixes: 50b474e1faff5 ("nvmet-fc: remove null hostport pointer check")
Fixes: 88517565b5929 ("nvmet-fc: inline nvmet_fc_free_hostport")
Cc: stable@vger.kernel.org
Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Reviewed-by: Hannes Reinecke <hare@kernel.org>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/target/fc.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/target/fc.c b/drivers/nvme/target/fc.c
index 02d11097decce..77b639fd7e591 100644
--- a/drivers/nvme/target/fc.c
+++ b/drivers/nvme/target/fc.c
@@ -483,6 +483,8 @@ nvmet_fc_xmt_disconnect_assoc(struct nvmet_fc_tgt_assoc *assoc)
 	 * message is normal. Otherwise, send unless the hostport has
 	 * already been invalidated by the lldd.
 	 */
+	if (!assoc->hostport)
+		return;
 	if (!tgtport->ops->ls_req || assoc->hostport->invalid)
 		return;
 
@@ -1191,7 +1193,8 @@ nvmet_fc_target_assoc_free(struct kref *ref)
 	/* Send Disconnect now that all i/o has completed */
 	nvmet_fc_xmt_disconnect_assoc(assoc);
 
-	nvmet_fc_hostport_put(assoc->hostport);
+	if (assoc->hostport)
+		nvmet_fc_hostport_put(assoc->hostport);
 	spin_lock_irqsave(&tgtport->lock, flags);
 	oldls = assoc->rcv_disconn;
 	spin_unlock_irqrestore(&tgtport->lock, flags);
@@ -1533,7 +1536,8 @@ nvmet_fc_invalidate_host(struct nvmet_fc_target_port *target_port,
 	spin_lock_irqsave(&tgtport->lock, flags);
 	list_for_each_entry_safe(assoc, next,
 				&tgtport->assoc_list, a_list) {
-		if (assoc->hostport->hosthandle != hosthandle)
+		if (!assoc->hostport ||
+		    assoc->hostport->hosthandle != hosthandle)
 			continue;
 		if (!nvmet_fc_tgt_a_get(assoc))
 			continue;
-- 
2.53.0

