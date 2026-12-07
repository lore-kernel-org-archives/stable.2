Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649184;
	b=Zcb6914wNO9yUydSPEkwNcKualqn24UhT08TzbgKjrlorl55qyufudD0RM2JiAtEJPCx
	 GtXT88O0NC+NcyKrJf9VX6fET1gpZb0qcQ0R7pk360LXtIXaZYzk6iCFjc+TS4w4n3fIp
	 IFfYrnL7//vDiYeSH5TBBoyXtkl8BtHlBpaAOWaWcy8MkjDrAcinQGWPTlyGOeXc2aSf+
	 Aa2Sw72El3aRjQ/aoC8KzRQvYWJt1uO0lauVFIgOhUl8itckqIrotPSQ73QS608+pQGRs
	 +x8eKHR8i4TZKdSB/qbFdFiSS7ffAJBw7f9HiJZL0YmG7IR0HfMIMK4LpSs+LSMgrFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649184;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Xobx9iwaZjFyM2AhHPZCfTsM43lTYjVTrVEXAnenpw4=;
	b=1hvrIEE693CbBMVgsAzYsKjRmZgim+cD5+MrZuTgh7PGSVHUvK8I3l2KeGrz5+ULtDL1
	 VTpJ0f4atSZz0ngdI9x/N6hW9R3GcGzND38iGmk8O67A/qrRocOh9E0nb0X2oXP27hQK4
	 VJC1KZWhWFCCwJyQzMUbsw4iQJ2NJfoEWYHA8d/bgX/+N3r9xgdEgg3P5jAl8QezjGjPQ
	 x95H6xuR9E+URMrX6F7VTOcHvPslGoJVrhjFWa4Y6oMZ9WPxcaGcAOenhnt9mZfgLnAU7
	 f1yi8az1+m/XWKiyG0brlsqOIn4s4hbRsxE281jn/tCwvzygji8VwOgXzPEt9N7vsxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=knqV8ld4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACCFD606A31D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 13:13:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=knqV8ld4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D8671F00936;
	Mon,  7 Dec 2026 13:13:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796649184;
	bh=Xobx9iwaZjFyM2AhHPZCfTsM43lTYjVTrVEXAnenpw4=;
	h=Subject:To:Cc:From:Date;
	b=knqV8ld4Y+Dbv+isgFd158dqdDSOikR7LL+gGMRIY6NbmGw45bNX5UU46JStGR5r7
	 0CgKTsssshFdKzSnI5NrvG1JYSHA7pR2m4MMKZV+NFqB9gz1Kwbxjc8AavNIuSRV66
	 b8PFsqjwxb/VFZo4Z+lo2SxBYLgY17/uVFMe3fVI=
Subject: FAILED: patch "[PATCH] nvmet: bound zone append to BIO_MAX_VECS segments" failed to apply to 6.6-stable tree
To: kanie@linux.alibaba.com,hch@lst.de,kbusch@kernel.org,nilay@linux.ibm.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Mon, 07 Dec 2026 22:12:54 +0900
Message-ID: <2026120754-deviator-growing-f23f@gregkh>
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
git cherry-pick -x 7c1b4ba4988fb8c2f28a8d3ddc92686f25c24225
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120754-deviator-growing-f23f@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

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

