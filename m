Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797785377;
	b=jwmZhKeq0+zakAjPvOBdpEKhK1C+D4GFpjWd4FcRCSiuTlMkjiXpj+7b8O6xw5XX9vf7
	 LjvjWZCeQMHgDQ35Ogt9NFVYAXoVdyImnJndyc5SiPklaXpg4Z4RXQznJZLs9dQGFpSxy
	 TX+CmnRLg4EQbnUPKjoLGPI4tDdN0if/L3+zfhH6rZp+VwYtxwrppbTM3B2cDB+fIcB1L
	 X+oza+m6Kni0tzmHlfhc6Og+oQJZpiqj1LE7wAF75X2aM63UdWT0hr8JtTdlIgKN1MGc0
	 tNN6nOyLwe1EGFOoMOg81Ag2Ypl9vtAPvzbm3IWoIybZMTSxOPt9Si4dgiZPPx+y0zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797785377;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=XLGA5wfjbvuZpJGDWwOCNvFGLZWpO1E9qzgJUffC3/Y=;
	b=xTYmtzsPBWqekD8cnyZHQYPwGwxac03RfMLpDHuwRtp+1zrJmsqMUs0FeNwPqsl1z+N0
	 uvsB6P0X4ZLFbbkSfdslrSCmA+A7eW2llH/fHFf0XWt1lUOc/Q3Cys7n2HxVHA5vZf7jn
	 WhoCNhpq5vuzJJG8yz9Pn4eSDAPT8KLw8koA7XRkMH1vrjBA/oGqY7IzLsdeNWnh7Z9pm
	 56m5QTbacqdTmZQ7mNd42erTnzsqbFRoKKxBiOxFIfI5o8vTg9yyW2adzylrPVyWyr7mx
	 nMIJmIkWVEoQqaNW1wIEVJ/M8OMXStHoA04yFDblLx9yK/zvvc1LVNuRDG4mQ8cMCvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fPvore2i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCA4D606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 16:49:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fPvore2i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEB1F1F000D9;
	Sun, 20 Dec 2026 16:49:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797785377;
	bh=XLGA5wfjbvuZpJGDWwOCNvFGLZWpO1E9qzgJUffC3/Y=;
	h=Subject:To:Cc:From:Date;
	b=fPvore2iZaYkB4v0tM8chHnHiXEXAtdIXsi7mg4Az/GMf92Xvkk6SSi4hZym1eO/P
	 5ldMQKoYddGxmLTb08+9dyBnEP5NzqImtB6sQhHWXKpsmNmGRZ4qAyD1ZA1lXVXmNZ
	 sGSiuvhL03b/DoMRapy9ltCyAWc1hnYaCgDyKZAs=
Subject: FAILED: patch "[PATCH] vdpa/mlx5: Bound the KLM count of the user MR" failed to apply to 6.6-stable tree
To: vladimir@dfb.sh,dtatulea@nvidia.com,mst@redhat.com,nikolai@kalinidze.me
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sun, 20 Dec 2026 17:38:35 +0100
Message-ID: <2026122035-mustang-rice-5e9d@gregkh>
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
git cherry-pick -x 8ce544de43bf4fe732a9d45f1fbc98ef77b3a34a
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026122035-mustang-rice-5e9d@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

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

