Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649177;
	b=0vSKtyHV+Ox729edyv8KCE0SaxWGnJWn12ednraLsw4rv6Fh6PWq0kf9f07udwH2S4oR
	 vgmIiAUUN7vfbGoLpwOfZEpb2Xcx6B+PxfIxXql20R/tkB3qhpXv0AZeLU2ssk0Y8INgA
	 mOTuD3wrRYGezHVSRt+YVCTKMrvj8pW+YkqfQ49lwwfuYK52uXr511G7TxJa/UJJI56QC
	 lOdV2rKSj6+S1Jq8/aE6ZzA8rzODBgKxB0CVyZZbffqjP+bkEQGioo+q3ngChWQtCI6Za
	 Q/X4G0tLeyLfmFT2YHgNIadaaTWwOnuWJDv0mpwElQ+xGHLPItQ9zsDdKzigH5LIp7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649177;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=k8qpRhwSpS/D8gW34TvbD05geIdYcb0/o6d02R/h6us=;
	b=xSZl/n0N2kuHAGA+i9SPKnyrDY6iwe2qj3aDa6cDnn5XXoco5F1dJ2TTlXmKzmSvV6wV
	 104oT1W12cFblf8BGqbcN3wok1uTc0b3MnR5Fdjum4eEMG638zmH6BNw0ZOZHrI1tRGiX
	 piMYSLotb8PIjavprd7e++LJyCGvG7aHK75WhfrNplsjXW8EOajaCM97rgBeRzk41ONq5
	 4kLFEGONQp4kO7rn/lxjTID1AirjtEFRGhS6njXbsqOuqg3fIvMU5eAIJpNtgtewLdhoX
	 ssiTmTnwqfzgc6pq/O5RyZDHwAfd9IOsB5gFle7dako4msmu8HXD6gqB572IBHZNdzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YhxYCyKA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 425C0606A31D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 13:12:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YhxYCyKA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C0E91F0093B;
	Mon,  7 Dec 2026 13:12:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796649177;
	bh=k8qpRhwSpS/D8gW34TvbD05geIdYcb0/o6d02R/h6us=;
	h=Subject:To:Cc:From:Date;
	b=YhxYCyKAAlPK+9HxncxUlv5FOXGtJqEp/KTkJksNOI7iy7tFUqqys7CEFVFsH9v6g
	 ZOf1VZ9vm8x1h99f+TJuG2Y8zwb564GU2dztn4m0Ngnyi7NmljLVx/KPv2WZhdmQ62
	 ER/o6GxqU73PKkDxlpyFMXna3Aaq3LbGSPnEmG2Y=
Subject: FAILED: patch "[PATCH] nvmet: bound zone append to BIO_MAX_VECS segments" failed to apply to 6.12-stable tree
To: kanie@linux.alibaba.com,hch@lst.de,kbusch@kernel.org,nilay@linux.ibm.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Mon, 07 Dec 2026 22:12:53 +0900
Message-ID: <2026120753-clay-twiddle-5e6d@gregkh>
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
git cherry-pick -x 7c1b4ba4988fb8c2f28a8d3ddc92686f25c24225
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120753-clay-twiddle-5e6d@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 7c1b4ba4988fb8c2f28a8d3ddc92686f25c24225 Mon Sep 17 00:00:00 2001
From: Guixin Liu <kanie@linux.alibaba.com>
Date: Tue, 1 Dec 2026 16:34:55 +0800
Subject: [PATCH] nvmet: bound zone append to BIO_MAX_VECS segments

nvmet_bdev_execute_zone_append() builds a single bio with req->sg_cnt
entries. A fabric host can submit a zone append whose data length
exceeds BIO_MAX_VECS pages, and bio_alloc() then hits the BUG() in
biovec_slab(), killing the target. Unlike the read/write path, zone
append cannot be split into multiple bios.

The ZASL advertised to the host is derived from the backend device
limit without accounting for this, so even a host that respects the
advertised limit can trigger the BUG.

Cap the advertised ZASL at BIO_MAX_VECS pages, mirroring the passthru
mdts cap, and reject commands with more segments than a single bio
can hold with Invalid Field.

Fixes: aaf2e048af27 ("nvmet: add ZBD over ZNS backend support")
Cc: stable@vger.kernel.org
Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Reviewed-by: Nilay Shroff <nilay@linux.ibm.com>
Signed-off-by: Keith Busch <kbusch@kernel.org>

diff --git a/drivers/nvme/target/zns.c b/drivers/nvme/target/zns.c
index cea05b4bc740..3575047dd0c2 100644
--- a/drivers/nvme/target/zns.c
+++ b/drivers/nvme/target/zns.c
@@ -34,7 +34,12 @@ static int validate_conv_zones_cb(struct blk_zone *z,
 
 bool nvmet_bdev_zns_enable(struct nvmet_ns *ns)
 {
-	u8 zasl = nvmet_zasl(bdev_max_zone_append_sectors(ns->bdev));
+	/*
+	 * Zone append is submitted as a single bio, so limit the ZASL
+	 * based on BIO_MAX_VECS as well.
+	 */
+	u8 zasl = nvmet_zasl(min_t(u32, bdev_max_zone_append_sectors(ns->bdev),
+				   BIO_MAX_VECS << PAGE_SECTORS_SHIFT));
 	struct gendisk *bd_disk = ns->bdev->bd_disk;
 	int ret;
 
@@ -565,6 +570,12 @@ void nvmet_bdev_execute_zone_append(struct nvmet_req *req)
 	if (!nvmet_check_transfer_len(req, nvmet_rw_data_len(req)))
 		return;
 
+	if (req->sg_cnt > BIO_MAX_VECS) {
+		req->error_loc = offsetof(struct nvme_rw_command, length);
+		status = NVME_SC_INVALID_FIELD | NVME_STATUS_DNR;
+		goto out;
+	}
+
 	if (data_len >
 	    bdev_max_zone_append_sectors(req->ns->bdev) << SECTOR_SHIFT) {
 		req->error_loc = offsetof(struct nvme_rw_command, length);

