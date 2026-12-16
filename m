Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419931;
	b=wAE3HgvS2Lo8hPPw4dPaqXMCherK5GsKXBu3t8UgR6TBxCBb/Rzauau9p0By5JRR7y/l
	 1ad8dIFsxxzyEgiVuuhmXslV/vEAxdlj4KPabydgHRevSChikdCcRzBlhTge9JOAaKEfj
	 QZpQVEVx4VmsFEH3dxEFnlpjegCgXYHvb/oYtdh43nhDCewWhSt4GUma/xmCoCQQeRNmv
	 VtKTxwGg9OnxdkyD10n/iddxfPT17ZZ8xcW4ZIMbiQNy7Uw/sZ3sJflp0Ehr+zBHh10SA
	 BEFTzZQJ9fFOyz6aM6/UykPfeYZByoHBHCJYc+J72tTc5SNu4ap3czuQSWdUjAZ048Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419931;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Znc33L5g5vR20tP4ghm78wu6n9tc0Y8GhdOzypn3gLo=;
	b=3aa9BoddTUvq5rW8LcciIqlCibTDWr8PdSEju7Wiqu4N3fIaj2mXmxFYbYc+dEfB+vRB
	 sbbRIfdNxh7xPnL6NX5WkZV0SDyoKOk7iQ98COycdqaInJervVqXSorhMK7uMuabHepgS
	 hcdaFzg2eYgG0A6dFxBsibrWCa2yFwQhz6tkdxPYETQLuKLJ9cheDgLk4pD7TrlOM0nVQ
	 EBgbEBclLQnF5I10iAYXyCZxFAIW6yjyNYok22EOX1ngTr8c+qaZ53gvsjbxANrjEJ5Qm
	 egiB/lcox/dpysF6l0YDKOZ5Y2IWJB7/K0jvN9WnPY/zUztFPYPjaj08R2uFWjQLwyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2l5ZsjzT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8831E606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:18:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2l5ZsjzT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3DA71F00936;
	Wed, 16 Dec 2026 11:18:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797419931;
	bh=Znc33L5g5vR20tP4ghm78wu6n9tc0Y8GhdOzypn3gLo=;
	h=Subject:To:Cc:From:Date;
	b=2l5ZsjzTjWgSdsAfckcWm0mb0rT4bACKO97NBrV4ESWjoVFYjajI9SbVOcilwSL0r
	 ABbqrgzPSyVfRwRGg95B/VxmqexXxIeen7s4IBRRwfsqeRUARa+EPV1juS3YDoiWI7
	 TrGa4ZFhp+KdENm0/rXtiVXowRccm4uqsZFY2RXc=
Subject: FAILED: patch "[PATCH] nvme-multipath: delete the ANATT timer after draining" failed to apply to 6.1-stable tree
To: kanie@linux.alibaba.com,hare@kernel.org,hch@lst.de,kbusch@kernel.org,nilay@linux.ibm.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 10:40:51 +0100
Message-ID: <2026121651-anyplace-charm-0a31@gregkh>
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


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x 083775310ce4fa21fa80f82b852f85de05f30329
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121651-anyplace-charm-0a31@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 083775310ce4fa21fa80f82b852f85de05f30329 Mon Sep 17 00:00:00 2001
From: Guixin Liu <kanie@linux.alibaba.com>
Date: Tue, 24 Nov 2026 20:13:49 +0800
Subject: [PATCH] nvme-multipath: delete the ANATT timer after draining
 ana_work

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

diff --git a/drivers/nvme/host/multipath.c b/drivers/nvme/host/multipath.c
index 3685c792181b..bd27a5355bab 100644
--- a/drivers/nvme/host/multipath.c
+++ b/drivers/nvme/host/multipath.c
@@ -1074,8 +1074,8 @@ void nvme_mpath_stop(struct nvme_ctrl *ctrl)
 {
 	if (!nvme_ctrl_use_ana(ctrl))
 		return;
-	timer_delete_sync(&ctrl->anatt_timer);
 	cancel_work_sync(&ctrl->ana_work);
+	timer_delete_sync(&ctrl->anatt_timer);
 }
 
 #define SUBSYS_ATTR_RW(_name, _mode, _show, _store)  \
@@ -1647,6 +1647,7 @@ void nvme_mpath_uninit(struct nvme_ctrl *ctrl)
 	 * resources.
 	 */
 	cancel_work_sync(&ctrl->ana_work);
+	timer_delete_sync(&ctrl->anatt_timer);
 
 	kvfree(ctrl->ana_log_buf);
 	ctrl->ana_log_buf = NULL;

