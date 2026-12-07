Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649156;
	b=Mj0sjP3ez7y5oRYRg54KHxigmkn/7OUG4jXuK6gePpWb8R9Bil8q6TaYFEaefPpiLiWg
	 5swJaNNt3EdRu19av/4s09SQSGrFexHEi1d97mhror9gy+Ypgyjxcm9MZOSWSDlJW5wkX
	 seUhyDl/nf4duIotKfc+wHE+Fy2IoElLCAaeShxcngCtfHuMpF0YaI6/Q1kOM6bCXcyFl
	 fUwKCWNsI+sPcRC/Mt5PQze3MNBCkmv09FhZdJukco1vEL427x+1VI305cwMYaydPq3nI
	 nI/VqIqp0+gNafIGcDgjwH6mVJ2AhI2SNEqfb4wlXnRktr0HSpwBlkP5RLx5Q3gmGxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649156;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=zfGVkhU37RKimCjl93ezcBtlJ6P3GTKmG+junRa9Tq8=;
	b=MggF0Eb9e0DgyJpkFM/wSP/BPDUthVZdUurlempTjlfjIRMPEGuFgnJsDLTewR/E6ve7
	 6LTk5PIovpdlUBqFLrExekRGTf9cqvezCeAH8ooTc+s0TFVgXDA/Xh+kkYLpSOqAmavp0
	 G5mGLS6jH+n0OtnsULDH5MTelzvGpNXToqB+05qp5WQM8z8WXrwZycw/rlbG/fEpug8Ce
	 uKQHo+ChUX3nnEVlLavIcKwyu2VmjJLiTb1m6wApgAUn0X9d1HiQm+1bJm+C83f2kkoHM
	 GqWtC8yHuGHFDWH6OBPqb3aBwnokfgBusnxy0TTw8NqXmwT2fcCwcza3aYDDWimOwUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=id8Q+z8O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CDB5606A324
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 13:12:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=id8Q+z8O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C8C11F0093B;
	Mon,  7 Dec 2026 13:12:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796649156;
	bh=zfGVkhU37RKimCjl93ezcBtlJ6P3GTKmG+junRa9Tq8=;
	h=Subject:To:Cc:From:Date;
	b=id8Q+z8OtvgUV+utroO/DsFbQQDB4ypV637D2EESfgfJdEcWRtUiv0KtBgnUT5NrU
	 FEjFPvMNphgIwfaj+4bGBdJrjNuDOZ+3fM81x1N9sHe+YNcXKxIXIre5nSSh0shPiD
	 6y4rj5aKTc9Dj58tS4yGD0l0hK424dGt2VrvurM0=
Subject: FAILED: patch "[PATCH] nvmet-fc: skip hostport handling when the LLDD provides no" failed to apply to 6.12-stable tree
To: kanie@linux.alibaba.com,hare@kernel.org,hch@lst.de,kbusch@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Mon, 07 Dec 2026 22:12:34 +0900
Message-ID: <2026120734-aftermath-displace-8a62@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x e1aad0f1130a4057dff78f392f31d934c8b3bbad
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120734-aftermath-displace-8a62@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From e1aad0f1130a4057dff78f392f31d934c8b3bbad Mon Sep 17 00:00:00 2001
From: Guixin Liu <kanie@linux.alibaba.com>
Date: Fri, 20 Nov 2026 16:05:40 +0800
Subject: [PATCH] nvmet-fc: skip hostport handling when the LLDD provides no
 hosthandle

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

diff --git a/drivers/nvme/target/fc.c b/drivers/nvme/target/fc.c
index 5d6c1c79508a..3fb4f5b318fe 100644
--- a/drivers/nvme/target/fc.c
+++ b/drivers/nvme/target/fc.c
@@ -481,6 +481,8 @@ nvmet_fc_xmt_disconnect_assoc(struct nvmet_fc_tgt_assoc *assoc)
 	 * message is normal. Otherwise, send unless the hostport has
 	 * already been invalidated by the lldd.
 	 */
+	if (!assoc->hostport)
+		return;
 	if (!tgtport->ops->ls_req || assoc->hostport->invalid)
 		return;
 
@@ -1183,7 +1185,8 @@ nvmet_fc_target_assoc_free(struct kref *ref)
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

