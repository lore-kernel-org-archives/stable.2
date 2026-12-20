Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797785380;
	b=SHkeZScvV2aNlwZhFGsC/MZ9NkxSPkiDuiCUGqtA2OQJmu0JHQDdJiOHFZ4t74kchTx5
	 +7EeBOeXW3e/h319XxKdQfTl+vJ1hTbPVN8ciVvQeHKxJLO2Zb/f4LulDV4VbVq3tRnNr
	 Uoz5epIK1BhI75dSHg47eYNzY0B7mG1YVBJTL9/pQtjXcZmDUm8RWhoxQ2ug1C81GGzh5
	 5NRkdAlMK7QXaTrIl0fJLLVeb8t0mSXgtX+DQ3LXkXOiK/1ay+Mta5JQuJvbLFKGt/s3m
	 R/CDEH55/g3aHghFNoyi1SqDF3DnXAoqa2Va1Rhk2BjmJ9L/i4/fR6JMu8viXSSwoag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797785380;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=wXxExQhVNXJsAzkToQfyzJrf7ROuZhDiH4u4pxPRavI=;
	b=p4xyhKFD7Y4mYD2qIRnHqvosjx8ZQXWfKe+DwXJ9PM69KFFfydZTwG4jmh/EMQ9+HGFX
	 TYzN7yrKSMZVI0GG90+hsFJL/8N8Mu4w73KMF3sk1N7RY6fLaT1zaJi8vnXQ6wwLbK1jH
	 WCLlQC+ILR4pq52LP7CbKsymovF0bwrpkFZYhwuxBmczst9udPF0Im8KfKbIPTI6fBqXN
	 lzEbcvDWYdJsBj4Zzf0gtVEY9jmpVOP+yfxcgsM+wRyijWIay9h4zQXwX6jLzxdHPxqlq
	 XEVIxJKYYrTk9VNPmJTXbteC+vBSQ2gMkxiYtekJciXHXv8nzxPIZ1QfVXAYts4Ndhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NGBnwmb9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80B1F606A332
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 16:49:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NGBnwmb9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A00DA1F000D9;
	Sun, 20 Dec 2026 16:49:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797785380;
	bh=wXxExQhVNXJsAzkToQfyzJrf7ROuZhDiH4u4pxPRavI=;
	h=Subject:To:Cc:From:Date;
	b=NGBnwmb9lCPxbYst9apsWHCYuCmkC9ZiAUEOVImxKHPJA/xAYetQz8SoqOISoJEyC
	 +FrKaDFI7JNqxshDi+W+dTh+Y9tffOZ3oKNR/eeHRx7saYJEEdCwoX/t8IaI/JLl+I
	 J5cFhJcewkMmsLZ3ifZQ05elAh/QPY+lvp+z79GA=
Subject: FAILED: patch "[PATCH] vdpa/mlx5: Bound the KLM count of the user MR" failed to apply to 6.1-stable tree
To: vladimir@dfb.sh,dtatulea@nvidia.com,mst@redhat.com,nikolai@kalinidze.me
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sun, 20 Dec 2026 17:38:36 +0100
Message-ID: <2026122036-veto-unbroken-ee96@gregkh>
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
git cherry-pick -x 8ce544de43bf4fe732a9d45f1fbc98ef77b3a34a
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026122036-veto-unbroken-ee96@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 8ce544de43bf4fe732a9d45f1fbc98ef77b3a34a Mon Sep 17 00:00:00 2001
From: Vladimir Petrzhikovskii <vladimir@dfb.sh>
Date: Fri, 20 Nov 2026 14:23:44 +0100
Subject: [PATCH] vdpa/mlx5: Bound the KLM count of the user MR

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

diff --git a/drivers/vdpa/mlx5/core/mlx5_vdpa.h b/drivers/vdpa/mlx5/core/mlx5_vdpa.h
index 42f2f44b383c..1d84824ca429 100644
--- a/drivers/vdpa/mlx5/core/mlx5_vdpa.h
+++ b/drivers/vdpa/mlx5/core/mlx5_vdpa.h
@@ -32,7 +32,7 @@ struct mlx5_vdpa_mr {
 	/* list of direct MRs descendants of this indirect mr */
 	struct list_head head;
 	unsigned long num_directs;
-	unsigned long num_klms;
+	u64 num_klms;
 
 	struct vhost_iotlb *iotlb;
 
diff --git a/drivers/vdpa/mlx5/core/mr.c b/drivers/vdpa/mlx5/core/mr.c
index b0c5ff23d022..d902f7ee9ab6 100644
--- a/drivers/vdpa/mlx5/core/mr.c
+++ b/drivers/vdpa/mlx5/core/mr.c
@@ -206,6 +206,15 @@ static int klm_byte_size(int nklms)
 	return 16 * ALIGN(nklms, 4);
 }
 
+#define MLX5_VDPA_MAX_KLMS_INLEN \
+	ALIGN_DOWN((INT_MAX - MLX5_ST_SZ_BYTES(create_mkey_in)) / 16, 4)
+
+static u64 max_klms(struct mlx5_vdpa_dev *mvdev)
+{
+	return min_t(u64, BIT_ULL(MLX5_CAP_GEN(mvdev->mdev, log_max_klm_list_size)),
+		     MLX5_VDPA_MAX_KLMS_INLEN);
+}
+
 #define MLX5_VDPA_MTT_ALIGN 16
 
 static int create_direct_keys(struct mlx5_vdpa_dev *mvdev, struct mlx5_vdpa_mr *mr)
@@ -501,6 +510,7 @@ static int create_user_mr(struct mlx5_vdpa_dev *mvdev,
 {
 	struct mlx5_vdpa_direct_mr *dmr;
 	struct mlx5_vdpa_direct_mr *n;
+	u64 klm_limit = max_klms(mvdev);
 	struct vhost_iotlb_map *map;
 	u32 pperm = U16_MAX;
 	u64 last = U64_MAX;
@@ -508,7 +518,7 @@ static int create_user_mr(struct mlx5_vdpa_dev *mvdev,
 	u64 pe = U64_MAX;
 	u64 start = 0;
 	int err = 0;
-	int nnuls;
+	u64 nnuls;
 
 	INIT_LIST_HEAD(&mr->head);
 	for (map = vhost_iotlb_itree_first(iotlb, start, last); map;
@@ -522,8 +532,8 @@ static int create_user_mr(struct mlx5_vdpa_dev *mvdev,
 					/* We have a hole in the map. Check how
 					 * many null keys are required to fill it.
 					 */
-					nnuls = MLX5_DIV_ROUND_UP_POW2(map->start - pe,
-								       LOG_MAX_KLM_SIZE);
+					nnuls = DIV_ROUND_UP_POW2(map->start - pe,
+								  MAX_KLM_SIZE);
 					mr->num_klms += nnuls;
 				}
 				err = add_direct_chain(mvdev, mr, ps, pe - ps, pperm, iotlb);
@@ -539,6 +549,13 @@ static int create_user_mr(struct mlx5_vdpa_dev *mvdev,
 	if (err)
 		goto err_chain;
 
+	if (mr->num_klms > klm_limit) {
+		mlx5_vdpa_warn(mvdev, "map needs %llu KLMs, limit is %llu\n",
+			       mr->num_klms, klm_limit);
+		err = -E2BIG;
+		goto err_chain;
+	}
+
 	err = create_direct_keys(mvdev, mr);
 	if (err)
 		goto err_chain;

