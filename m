Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796931089;
	b=LyHvIy2tECekAw1osduG4h1OHzu9wb88XeMkQiIdNuYYMY7aOYVfrdRFkOP+fLpK3K/n
	 FpK6nv16pUeJOO7Z9J6nFs2ZiBdoxBjeAfksLMVv5m+Ab2zpAtveQUCiWQwLCuyoKHKXy
	 qu26UtsLHodECQ/D9I1apKYt2Gj6iOQ6DqX2q8EDso+3eV/3wfoe/9c9Yo9WYl/9KHsuL
	 BN1zHgCjznQMbxRRRiUF8Wn5yom/ENCFXlA/lGCiLWww1+2XAGjJgEiRddL2yv5yiik9r
	 o85m6HetenHIrZnH2p79DFSAwstrczBs7mAiFHsDMnads4hAhk07OM5Ith7q5Ba6mvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931089;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Nzp3ig21HSEh5npdUklyp8MSU2FJG3JnnWRPaYckW7k=;
	b=nDKmlCZCqgcZWsFRwnN4m/TRCIqOz1kzMlebWH7m991GXGfXq+52kgvRgfEzjvb42hOz
	 C+xqDZI0la8Rg8J93Cs6dYnAAOcqhVOwqOKG12rIMFSW7J4LHHBu8gpPBiM1nyCo4HRB1
	 h0o7jvkVQqjVMJHvFFmzgebB7n/icznVKFe2CchKIQ7Z2/Q/k2xJ22jcjZlPZuSaNVk7D
	 TPKFCjqzL0M3jxow/VgqkAgG6dZcfxk92+KqMw7ZWuuZs5Ck1/454JJs46sA+xzcWotUu
	 raJOG1Z1BCHxEpGKW3MKdSvRawzUol5QkxEewCxboi1i6/uWkHJK32lrcxJXSEzl0fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iml0DqPU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60A1E606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 19:31:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iml0DqPU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B3951F0092B;
	Thu, 10 Dec 2026 19:31:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796931088;
	bh=Nzp3ig21HSEh5npdUklyp8MSU2FJG3JnnWRPaYckW7k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Iml0DqPUDWDoATn5cDLNfPVxD/GrArsJPOlf6HFFbKqoZlljEOoZNXRZmNqugI3RB
	 SNz40Vt02VhhGaZf1j2feSocR/Bu8IsZtCH2iUPlDF71FHylR8WKl9KGe1wBJpYwAN
	 gS0jpkWf0Qpo6fXAzpEGWDxk/tM5EXHcMKS00i7yZl/ZTIBKocCcGukNhnFOgS9nTe
	 eQs6BzAbNRU6k4o9MjkT1wcCJsZ+e/g+DB69nludHzKZVMQO+khH1JiJMH0I4WWN7N
	 uFXjrc1prQAzLarDF6oDkrJWMjr8zipFXgvOV1M6SEYBT6g2gUBgjpGSp+aw01KoX2
	 hGuKnmSOWjwrw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Jia Jia <physicalmtea@gmail.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] vhost-scsi: reject feature changes after endpoint
Date: Thu, 10 Dec 2026 14:31:26 -0500
Message-ID: <20261210193101.110856-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121017-sasquatch-slobbery-4d4f@gregkh>
References: <2026121017-sasquatch-slobbery-4d4f@gregkh>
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

From: Jia Jia <physicalmtea@gmail.com>

[ Upstream commit 42bc45df5905e2b7dccb72adaf7730f66cfbe03f ]

vhost_scsi_setup_vq_cmds() runs from VHOST_SCSI_SET_ENDPOINT and allocates
each command's protection scatterlist array (prot_sgl) according to the
acknowledged VIRTIO_SCSI_F_T10_PI bit.  The command pools are not rebuilt
when VHOST_SET_FEATURES changes that bit later.

Although virtio feature bits must not change after feature negotiation,
vhost_scsi_set_features() currently accepts such a request after the
endpoint is active and updates acked_features.  Enabling T10-PI after
endpoint setup therefore leaves prot_sgl NULL while the I/O path follows
the new feature bit.

For a 129-page protection payload, vhost_scsi_mapal() passes the missing
first chunk to sg_alloc_table_chained():

  sg_alloc_table_chained(table, 129, first_chunk=NULL,
                         nents_first_chunk=inline_sg_cnt)

sg_pool_index() then hits:

  BUG_ON(nents > SG_CHUNK_SIZE);   /* 129 > 128 */

The kernel reported the following call trace and register state:

  Call Trace:
   <TASK>
   ? __sg_alloc_table+0x1d8/0x250
   ? __pfx_vhost_run_work_list+0x10/0x10 [vhost]
   sg_alloc_table_chained+0x59/0xf0
   ? __pfx_sg_pool_alloc+0x10/0x10
   ? vhost_scsi_calc_sgls.constprop.0+0x43/0x60 [vhost_scsi]
   vhost_scsi_handle_vq+0xf02/0x1700 [vhost_scsi]
   ? __pfx_vhost_scsi_handle_vq+0x10/0x10 [vhost_scsi]
   vhost_scsi_handle_kick+0x37/0x50 [vhost_scsi]
   vhost_run_work_list+0x8e/0xd0 [vhost]
   vhost_task_fn+0xe1/0x210
   ret_from_fork+0x348/0x540
   </TASK>

  RIP: 0010:0x4
  CR2 = 0x4
  RSP: 0018:ffffc90000dbf940 EFLAGS: 00010202
  RAX: ffffffff82396810 RBX: ffff88811dc28b80 RCX: 0000000000000000
  RDX: 0000000000000000 RSI: 0000000000000820 RDI: 0000000000000081

VHOST_F_LOG_ALL is a vhost-specific runtime feature and remains the only
exception.

Reject changes to any feature other than VHOST_F_LOG_ALL while the
endpoint is active.  This preserves the existing runtime log toggle while
preventing feature-dependent command resources and data-path state from
becoming inconsistent.  Userspace must clear the endpoint before changing
any other negotiated feature and set the endpoint up again afterward.

Fixes: bf2d650391be ("vhost-scsi: Allocate T10 PI structs only when enabled")
Signed-off-by: Jia Jia <physicalmtea@gmail.com>
Reviewed-by: Stefan Hajnoczi <stefanha@redhat.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Message-ID: <20260726144314.1652934-1-physicalmtea@gmail.com>
[ sashal: Placed the feature check after the existing log-access check because the surrounding dirty-log bookkeeping is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/vhost/scsi.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/vhost/scsi.c b/drivers/vhost/scsi.c
index b8ab7f6642da1..e3a994f83fee5 100644
--- a/drivers/vhost/scsi.c
+++ b/drivers/vhost/scsi.c
@@ -1986,6 +1986,7 @@ vhost_scsi_clear_endpoint(struct vhost_scsi *vs,
 static int vhost_scsi_set_features(struct vhost_scsi *vs, u64 features)
 {
 	struct vhost_virtqueue *vq;
+	u64 old_features;
 	int i;
 
 	if (features & ~VHOST_SCSI_FEATURES)
@@ -1998,6 +1999,14 @@ static int vhost_scsi_set_features(struct vhost_scsi *vs, u64 features)
 		return -EFAULT;
 	}
 
+	old_features = vs->vqs[0].vq.acked_features;
+	if (vs->vs_tpg &&
+	    ((features ^ old_features) &
+	     ~(1ULL << VHOST_F_LOG_ALL))) {
+		mutex_unlock(&vs->dev.mutex);
+		return -EBUSY;
+	}
+
 	for (i = 0; i < vs->dev.nvqs; i++) {
 		vq = &vs->vqs[i].vq;
 		mutex_lock(&vq->mutex);
-- 
2.53.0

