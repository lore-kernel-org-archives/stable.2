Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797796997;
	b=trg80Gqt3zvlTiW6dyv4smHG/7toLYoAK6yIP599vyBrsDErSBcoSFQHsS/W1Nu/JXjH
	 B+T/JSceqauS8/SmAvG6fA6863/hlCwhuHuzZQ0+W9+Zz6uNIIktxhO2r5REUCnlYUpp8
	 pgX0or45AKPyIs4yZiR6Uf87HZa2cvs8j7oumyVOL8DAvkDa/Dnfpu7NT8qnMyMpp8GZV
	 EHllXe2X6wMUXMfmnD/QJInkxQ1MBqS+ESUDcVbr4h6fXd9jAeDDLzTJlqRpnD8wmg3NB
	 s2d7Lgvp7VOOG3vA9zt3Yy6FROHT33O5U0jhH75XJ+rkXgC7Tpmj1gOmQJEKjaIrY2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797796997;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=YHJEeYOVPZV6p9JytvWUENrLQmp0hpHZEINMRnh5JxA=;
	b=er4RHkUPxEm8HUkNi2Lz+O9jVASDDosUMQyBcPmdbifb6MJJHgfw43gcT1QQUxdMzdei
	 cB75pjaZWm76mz2XwmNAnr3dGJikvGrEF9fpRewPsRzuqph/BAbWExyHgclwX9aCctCBD
	 QsXXLm2NLeXF7nOdVapzW4KQtHl7wQedXlCQbMS28DDh/K+BB+RZEPO6VyFF21Qvtej7m
	 TIvorQ880GslFmkreLmm6Sw/uR04S1UM3ti9y58CeZy36jUHLBzi/8Wc/9zHo9BgtvulL
	 NdwxmRIU2zl/WVBff3WbVkYL/UpnKCzqb9lKNDKooKRlPb+BYeQBI/MJN8SSdWpdCgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BdkDzCwn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32344606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 20:03:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BdkDzCwn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 123E11F000D9;
	Sun, 20 Dec 2026 20:03:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797796996;
	bh=YHJEeYOVPZV6p9JytvWUENrLQmp0hpHZEINMRnh5JxA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BdkDzCwn/fh0KNYpIFalZG2+PqYxeYWYA77ev1LXnT5+QWhs4i3+mnTPtBiTVRi8B
	 msD4cJPSy1IYjIxtvfZA0YdO8g/tfAuJjZzHpKbpK21hNaiEVRxl3fWkTMRr815qBz
	 nuELTYYlmxW4bO2hVPkLbhRiQCfDRR9bwiAgSzJjtCpC7Eh+9mwmBI6BRzKw0lJ2Jm
	 L4LCHjWQx2t504M2Jg/3MQdcRqW3FAl1p0Ig7kp56+28xwSN4PUBaSWkh7thDlj3/y
	 wqe4IbP0in5xlcKgvuEyXNRkgqyFbtTXq5n4Ncya8Sq6F7wS+BtJOvoYE+Ox5B0PTP
	 HGBK4ks8Cpu6w==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Vladimir Petrzhikovskii <vladimir@dfb.sh>,
	Nikolai Kalinin <nikolai@kalinidze.me>,
	Dragos Tatulea <dtatulea@nvidia.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] vdpa/mlx5: Bound the KLM count of the user MR
Date: Sun, 20 Dec 2026 15:03:15 -0500
Message-ID: <20261220200251.734814-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122036-veto-unbroken-ee96@gregkh>
References: <2026122036-veto-unbroken-ee96@gregkh>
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

From: Vladimir Petrzhikovskii <vladimir@dfb.sh>

[ Upstream commit 8ce544de43bf4fe732a9d45f1fbc98ef77b3a34a ]

create_user_mr() builds one indirect MKey that covers the whole vhost
IOTLB. It fills each gap between two mappings with null KLMs, one per
GiB, and never checks the total number of KLMs against the device
limit, MLX5_CAP_GEN(log_max_klm_list_size).

With a virtio-IOMMU the guest chooses the IOVAs: the VMM (QEMU)
forwards each map the guest makes to the vhost-vDPA device. If the
guest maps one page at IOVA 0 and one at IOVA 2^58, the driver needs
more than 2^28 KLMs. create_indirect_key() computes the buffer size in
an int, which overflows: the driver allocates 336 bytes, and
fill_indir() then writes 16 bytes per KLM, 4 GiB in total, far past
the end of the buffer.

For a huge gap the count is also wrong: the number of null KLMs of one
gap does not fit in the int that holds it, and rounding the gap up to
whole GiB wraps.

Refuse a map that needs more KLMs than the device supports, or more
than fit in a CREATE_MKEY command, before any key is created. A normal
guest is unaffected: memory at 0-3 GiB and 4-68 GiB needs 68 KLMs.

Found by an LLM code review agent auditing vhost-vDPA backends. We have
no mlx5 hardware, so the fix is untested on it.

Fixes: 94abbccdf291 ("vdpa/mlx5: Add shared memory registration code")
Cc: stable@vger.kernel.org
Co-developed-by: Nikolai Kalinin <nikolai@kalinidze.me>
Signed-off-by: Nikolai Kalinin <nikolai@kalinidze.me>
Signed-off-by: Vladimir Petrzhikovskii <vladimir@dfb.sh>
Reviewed-by: Dragos Tatulea <dtatulea@nvidia.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Message-ID: <20261120-b4-mlx5-klm-v2-1-5b37ace483ff@dfb.sh>
[ sashal: Replaced the unavailable DIV_ROUND_UP_POW2() macro with equivalent overflow-safe arithmetic. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/vdpa/mlx5/core/mlx5_vdpa.h |  2 +-
 drivers/vdpa/mlx5/core/mr.c        | 19 ++++++++++++++++---
 2 files changed, 17 insertions(+), 4 deletions(-)

diff --git a/drivers/vdpa/mlx5/core/mlx5_vdpa.h b/drivers/vdpa/mlx5/core/mlx5_vdpa.h
index 9727b4352c40b..2615a367c3b5e 100644
--- a/drivers/vdpa/mlx5/core/mlx5_vdpa.h
+++ b/drivers/vdpa/mlx5/core/mlx5_vdpa.h
@@ -32,7 +32,7 @@ struct mlx5_vdpa_mr {
 	/* list of direct MRs descendants of this indirect mr */
 	struct list_head head;
 	unsigned long num_directs;
-	unsigned long num_klms;
+	u64 num_klms;
 	/* state of dvq mr */
 	bool initialized;
 
diff --git a/drivers/vdpa/mlx5/core/mr.c b/drivers/vdpa/mlx5/core/mr.c
index 2c0e3ae87476a..7e109b2ca626d 100644
--- a/drivers/vdpa/mlx5/core/mr.c
+++ b/drivers/vdpa/mlx5/core/mr.c
@@ -182,6 +182,9 @@ static int klm_byte_size(int nklms)
 	return 16 * ALIGN(nklms, 4);
 }
 
+#define MLX5_VDPA_MAX_KLMS_INLEN \
+	ALIGN_DOWN((INT_MAX - MLX5_ST_SZ_BYTES(create_mkey_in)) / 16, 4)
+
 static int create_indirect_key(struct mlx5_vdpa_dev *mvdev, struct mlx5_vdpa_mr *mr)
 {
 	int inlen;
@@ -370,9 +373,13 @@ static int create_user_mr(struct mlx5_vdpa_dev *mvdev, struct vhost_iotlb *iotlb
 	u64 ps = U64_MAX;
 	u64 pe = U64_MAX;
 	u64 start = 0;
+	u64 klm_limit;
 	int err = 0;
-	int nnuls;
+	u64 nnuls;
 
+	klm_limit = min_t(u64, BIT_ULL(MLX5_CAP_GEN(mvdev->mdev, log_max_klm_list_size)),
+			  MLX5_VDPA_MAX_KLMS_INLEN);
+	mr->num_klms = 0;
 	INIT_LIST_HEAD(&mr->head);
 	for (map = vhost_iotlb_itree_first(iotlb, start, last); map;
 	     map = vhost_iotlb_itree_next(map, start, last)) {
@@ -385,8 +392,7 @@ static int create_user_mr(struct mlx5_vdpa_dev *mvdev, struct vhost_iotlb *iotlb
 					/* We have a hole in the map. Check how
 					 * many null keys are required to fill it.
 					 */
-					nnuls = MLX5_DIV_ROUND_UP_POW2(map->start - pe,
-								       LOG_MAX_KLM_SIZE);
+					nnuls = (map->start - pe - 1) / MAX_KLM_SIZE + 1;
 					mr->num_klms += nnuls;
 				}
 				err = add_direct_chain(mvdev, ps, pe - ps, pperm, iotlb);
@@ -402,6 +408,13 @@ static int create_user_mr(struct mlx5_vdpa_dev *mvdev, struct vhost_iotlb *iotlb
 	if (err)
 		goto err_chain;
 
+	if (mr->num_klms > klm_limit) {
+		mlx5_vdpa_warn(mvdev, "map needs %llu KLMs, limit is %llu\n",
+			       mr->num_klms, klm_limit);
+		err = -E2BIG;
+		goto err_chain;
+	}
+
 	/* Create the memory key that defines the guests's address space. This
 	 * memory key refers to the direct keys that contain the MTT
 	 * translations
-- 
2.53.0

