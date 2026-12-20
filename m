Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797796435;
	b=xECdefHI5jL8LWuDXMkV9e15G3xAZNM+qFyIWp4GBhj3Ky/tHGWwZIqKnb7u/JOb1uqo
	 /27cchPrgKzH/wXTL2fhXoWYxykCPaohTP3qn5JfiQHk0f+MS6giW9vfsnBZRrRHEuUGb
	 MTIALVOV339EYK0L2ZhY1J7qRC8COxSyondh0WNqQK3M8y9ohgvOJck/AUvj9f1KNPYvL
	 bzm7GWf1fugjDaH9JO+Sk/kw0wN4Elvw901yO4ZZ9S477SjlTvRGWh5YYtP3ajO58mSok
	 2pHW+DNOf5mIBNXFfN1ObDWrb4YUyWsVM1PqVEmGmHT+mDRZU6RC1jHVyeftXY7lulA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797796435;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ie23kmYXOW6HBhcNzsx9J5uxVCzPwxv3OTkS46tACyY=;
	b=RT1DbF18AombYFQCVEj3pmUvIxZB/CKaKldbSWTJv4iZDY+apfiB8lGZi+gz9D8xnZBH
	 IrY3yyev+sgt3Z16Qc7cwYU26cJjSE4V8QuoAoEEw9RK5VfNsHYBgBZ1y4xms12MkM3zc
	 RuIR/2vdj8U9V+T8kJLVU56OMj0Ksyb1hBXzrpcCyTjOdVcZmk3r/r9ftM9TqZRw6cSzy
	 MGAEeIAD50EEH2HipZi6hSzbWwvylBsdJ+k2qa60gX+uOhOx7H0hDew7HcocB2cxVbWHd
	 EYSiA9f3XBGqUdKPv44veTeC/PAhZcXOVH9YKMZWZpf7jRkNAwRcoaKgKhbQM/HeACQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hi+8RzS8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA222606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 19:53:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hi+8RzS8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3BCB1F000DB;
	Sun, 20 Dec 2026 19:53:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797796435;
	bh=ie23kmYXOW6HBhcNzsx9J5uxVCzPwxv3OTkS46tACyY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Hi+8RzS8zSlW41ESmqSKjAGtFdnw9PlS5RPV8ZsCqotmsWTlrzOvErldarjjTzXSH
	 Tk6rnGDjLlnCHa74RAY3xvEbhZxZTpBt9O5Txcc4WFzxneipgnItXi/EFd24g4A7HJ
	 N1rdc3P5VEUDDYWYMenZAGpI6ac7eZwu43Vo18hRRSol1SDIPS9FMOxihdj0lMP5L/
	 H4GVPprC+nlqODqsFxEd9Ar/OUUrRQPiZDs7sUoE4/jCwa4uIMA02JqrphrnGfOS41
	 Gu//7LeQOxKZ1uSHMyYGShRmDMJgMetP03qs9IKhlFmypaTbOPIKJ/fIoU43jGYwER
	 PUZ+k8Blz9MWQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Vladimir Petrzhikovskii <vladimir@dfb.sh>,
	Nikolai Kalinin <nikolai@kalinidze.me>,
	Dragos Tatulea <dtatulea@nvidia.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] vdpa/mlx5: Bound the KLM count of the user MR
Date: Sun, 20 Dec 2026 14:53:53 -0500
Message-ID: <20261220195321.678402-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122035-mustang-rice-5e9d@gregkh>
References: <2026122035-mustang-rice-5e9d@gregkh>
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
[ sashal: Inlined the max_klms() calculation to fit the existing synchronous mapping code. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/vdpa/mlx5/core/mlx5_vdpa.h |  2 +-
 drivers/vdpa/mlx5/core/mr.c        | 20 +++++++++++++++++---
 2 files changed, 18 insertions(+), 4 deletions(-)

diff --git a/drivers/vdpa/mlx5/core/mlx5_vdpa.h b/drivers/vdpa/mlx5/core/mlx5_vdpa.h
index 869219529ff12..9b54edf9c8aea 100644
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
index f102b9ff967b8..fb3aec7059417 100644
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
@@ -369,8 +372,10 @@ static int create_user_mr(struct mlx5_vdpa_dev *mvdev, struct vhost_iotlb *iotlb
 	u64 pe = U64_MAX;
 	u64 start = 0;
 	int err = 0;
-	int nnuls;
+	u64 klm_limit;
+	u64 nnuls;
 
+	mr->num_klms = 0;
 	INIT_LIST_HEAD(&mr->head);
 	for (map = vhost_iotlb_itree_first(iotlb, start, last); map;
 	     map = vhost_iotlb_itree_next(map, start, last)) {
@@ -383,8 +388,8 @@ static int create_user_mr(struct mlx5_vdpa_dev *mvdev, struct vhost_iotlb *iotlb
 					/* We have a hole in the map. Check how
 					 * many null keys are required to fill it.
 					 */
-					nnuls = MLX5_DIV_ROUND_UP_POW2(map->start - pe,
-								       LOG_MAX_KLM_SIZE);
+					nnuls = DIV_ROUND_UP_POW2(map->start - pe,
+								  MAX_KLM_SIZE);
 					mr->num_klms += nnuls;
 				}
 				err = add_direct_chain(mvdev, ps, pe - ps, pperm, iotlb);
@@ -400,6 +405,15 @@ static int create_user_mr(struct mlx5_vdpa_dev *mvdev, struct vhost_iotlb *iotlb
 	if (err)
 		goto err_chain;
 
+	klm_limit = min_t(u64, BIT_ULL(MLX5_CAP_GEN(mvdev->mdev, log_max_klm_list_size)),
+			  MLX5_VDPA_MAX_KLMS_INLEN);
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

