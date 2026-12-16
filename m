Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419941;
	b=IzLVDhYvsUPiTpULUtzPTEdMpvgZnC3f9m8WV3w2yM5biTrkf5RGNum1AmyVMmTCOQAO
	 2grNIq7906hijh+SquGldI73HF0ZVG/c+SpA0ncmlsbxEiHNR+HkdlS1oLQrvMO1gcUVB
	 rtG/NU70evBCqPuUDRI810g5GsIDZWiirM3ln2eUexIL6wjnzP7MJukPRdL9BgMYIIUnv
	 YI+YqfKaJIMiQqmBw2Wqe3DICghV8hTOoRK7HAI4i1RMdumBilqtuxK7GNVAxwqhehkKD
	 eEcBl7jKFaALuvxe7Ua22LLMZuaFvb+GtdDnWuprArOxpXEDP6R6GchZTh+XchvZRhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419941;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=2bdUJm9gqcirgMK3RI6RXBaHj/ff1wQXH36H62IQgL8=;
	b=w+el0YJUcZdQcQ0m0eXoOQML4FBQMoJFuUbkrZ18bZJ2azj/6+5PzL8RoDTosfr1XFhw
	 HNgH/1U1Ww5NLeuks2PKtmkDoskGMhRria1fD+y+5YKskOJhfSVcTrBWcirhELXgFI/HI
	 F7PeG/yabxuqVIwoG1THn3hJJJICrB3nLQ1Frb4wFb3rg/YC5brddyKp48NK0wjcGQv/j
	 +RIc7A4yFsuouz8gX3sINeMXUMpwGmGWxE4YfisOBXnMUjpmu4eMMFDbWJXjB3CVePrmJ
	 4FNnC/adO8/PWSpKF71nrwZDep3lIB1QZP9sOvNXIdu/C5OIFGqLC/JIewNeiVl1Fbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Wzmw/lI3";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 722FE606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:19:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Wzmw/lI3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD7131F00936;
	Wed, 16 Dec 2026 11:19:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797419941;
	bh=2bdUJm9gqcirgMK3RI6RXBaHj/ff1wQXH36H62IQgL8=;
	h=Subject:To:Cc:From:Date;
	b=Wzmw/lI38bFwcyA2qgtS/EjrTy7cnJ0/dEKrbpCcBVGAU3L12ErI8fQCpoi9HTegK
	 s5wPLT2WHcF4CwG9dEDIQ1Js+nVS6LqjyMm/c2eLF5i0pK6pRbflglbLE5k1ML4WzK
	 qyX6QnO1EFhjRQtDbPCndLGb1TeJ0dp6OHtBfAGE=
Subject: FAILED: patch "[PATCH] nvme: limit Write Zeroes to 65536 logical blocks" failed to apply to 6.1-stable tree
To: ankit6791@gmail.com,kbusch@kernel.org,kch@nvidia.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 10:41:58 +0100
Message-ID: <2026121658-anemia-smite-1a7b@gregkh>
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
git cherry-pick -x 49a768272ae1445714efc6ab2b23f9de1398d61e
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121658-anemia-smite-1a7b@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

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

