Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419935;
	b=0gwXbmLbJjjx75jJ39KGDdSp5/zK/wXPmdHk3df6wcCJyOa65BU41OFsokTTGJ8Uleov
	 1XJ1K3FPO8CVKnzC4izbjg10siuSfsvax/t7tk3VZyJxvWjp7s7fgtPKwj3Y55rWlIIRB
	 UOoOvQYJbfHQbltFkrRS/+lZBtj+bn3tKKo+GA60jLFhZsMXtA+UCqnlzX3FtLhu8qqrc
	 OTmb4MwDdG8Ygsd5A8WF7Ij2f55LOyG0tQH+qc61g1pWdd5AMbeDrGjR3IeLDDSX3QP2q
	 Hvk9HCRAViGT+A79gL4InJNrPB+DjB42JUaphND95I44DmHAF/SHT1z8yz4GIRHmvIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419935;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=pXuJ3MoSzZkzTett7/J1tRlF3sGlCFlzS+G2huGgTyE=;
	b=3sAmZu4IzKP+SUVFyScRnd39NeJ0lP7Z8b9R0GHlQR1vMDr+Xt/yPD0w/Tox1Yi6icrM
	 SWA4oNDPJkEtndu3Z9hL3fCtCdITkbDL4326SNTCgjVm1GogC7RBeNx48WmPs6gaTtUE2
	 qFh3Y4r3wzgQw7mJniN8rmFKHvWDzv1siVg45DuSZSmBgkCtOq6EB8lHFjBmg7sm9/7LH
	 H4/UFsScXyKZuLfsgAIBFFPjuFAgKe1bYTm3LqBv0HwQKnGnMTsKswEqmu6PNMBnKtVbX
	 ccZiV9HW9ONRO+V9EP5Hju7T7Q+GgWFZJM+o/Wkx+bK7M/soeIGu+DjbMQSMI88Kd8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xofmTjHF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F61F606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:18:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xofmTjHF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17BDE1F00936;
	Wed, 16 Dec 2026 11:18:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797419934;
	bh=pXuJ3MoSzZkzTett7/J1tRlF3sGlCFlzS+G2huGgTyE=;
	h=Subject:To:Cc:From:Date;
	b=xofmTjHFG8gA5w2qvbnz4cRFVELWjLcdu5/wbLtWpYvOePg7JOyxrX59vimEbVKAZ
	 4q68wop4S6G8bz8b7j7MlBQqFSJHssezj5pnqhiwieBRUiEiXMHikW13l+Fytv+K4G
	 G5dlcInJKYv8lRpKSQU4kQRUIFsC+6yZSRKrt2uE=
Subject: FAILED: patch "[PATCH] nvme: limit Write Zeroes to 65536 logical blocks" failed to apply to 6.6-stable tree
To: ankit6791@gmail.com,kbusch@kernel.org,kch@nvidia.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 10:41:57 +0100
Message-ID: <2026121657-map-shorts-0af7@gregkh>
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


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x 49a768272ae1445714efc6ab2b23f9de1398d61e
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121657-map-shorts-0af7@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 49a768272ae1445714efc6ab2b23f9de1398d61e Mon Sep 17 00:00:00 2001
From: Ankit Gupta <ankit6791@gmail.com>
Date: Mon, 16 Nov 2026 17:10:49 -0800
Subject: [PATCH] nvme: limit Write Zeroes to 65536 logical blocks

With nvme-tcp connected to nvmet-tcp at default settings, the target
reports MDTS 0 and WZSL 0. A 33 MiB Write Zeroes request on a
512-byte-LBA namespace then completes successfully after zeroing only
the first 1 MiB.

The native Write Zeroes command encodes the number of logical blocks
in a zero-based 16-bit field. The namespace queue can advertise a
larger limit, either through the MDTS fallback or through WZSL. In
that case the host truncates the count when building the command and
reports success after zeroing only part of the requested range.

Cap the native Write Zeroes limit at the number of logical blocks the
command can encode. Convert that limit to sectors for each namespace
and retain any smaller controller limit. The DSM deallocation quirk
continues to use its own limit.

Fixes: b94e8cd2e6a9 ("nvme: fix Write Zeroes limitations")
Cc: stable@vger.kernel.org
Signed-off-by: Ankit Gupta <ankit6791@gmail.com>
Reviewed-by: Chaitanya Kulkarni <kch@nvidia.com>
Signed-off-by: Keith Busch <kbusch@kernel.org>

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index f43582e5f6c4..b0d3e0b6223c 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -2093,6 +2093,16 @@ static void nvme_set_ctrl_limits(struct nvme_ctrl *ctrl,
 		lim->dma_alignment = 3;
 }
 
+static sector_t nvme_max_write_zeroes_sectors(struct nvme_ns *ns)
+{
+	const size_t nlb_bytes =
+		sizeof_field(struct nvme_write_zeroes_cmd, length);
+	const u64 max_lbas = BIT_ULL(BYTES_TO_BITS(nlb_bytes));
+
+	return min_t(sector_t, ns->ctrl->max_zeroes_sectors,
+		     nvme_lba_to_sect(ns->head, max_lbas));
+}
+
 static bool nvme_update_disk_info(struct nvme_ns *ns, struct nvme_id_ns *id,
 		struct nvme_id_ns_nvm *nvm, struct queue_limits *lim)
 {
@@ -2143,7 +2153,8 @@ static bool nvme_update_disk_info(struct nvme_ns *ns, struct nvme_id_ns *id,
 	    (ctrl->oncs & NVME_CTRL_ONCS_DSM))
 		lim->max_write_zeroes_sectors = UINT_MAX;
 	else
-		lim->max_write_zeroes_sectors = ctrl->max_zeroes_sectors;
+		lim->max_write_zeroes_sectors =
+			nvme_max_write_zeroes_sectors(ns);
 
 	if (ctrl->dmrsl && ctrl->dmrsl <= nvme_sect_to_lba(ns->head, UINT_MAX))
 		lim->max_hw_discard_sectors =

