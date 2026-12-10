Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796931968;
	b=VF+M1X5saes79xIGdC0lXDqDe5XLC24kuQgX/3XiMpRnFdIImBz73h9PgcYFGRti72k7
	 cgFsKzoUY4V5FezVT+y12JAjnJbX2pq+iBXxokJbQrKCR83GFehuJQXQi6AyhhN7mBkFB
	 /1OiMg5HuoRXBoWLGUtXfo19tbKnEd6RfHXk2xfHZjBIGtourwDlFiZnOBanfJpfw9m2x
	 KTyzgPH+BDDu7q+cUfArV2fGkwi0PRmtDg1IeXXFJimxQ8SQ+dQSmTgfI/gFh/tpCMlAy
	 nrKHhma9iYnXQfLrvwfoIIWiw0bg6tykMm/rkFo1FQa3fIxtXv6TEuflEmV51ZXUhVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931968;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=XRrO0bVLUfE1juxkQDd22rmmvpNSt7Ki8o5YA21JVJ0=;
	b=tMyhonIobWj+LK60qTupaFtNrLvxbI9zJJtQ1RNrP+KYAl0ox/e7I10Qw/J1nLLG5G1G
	 QIcNiElmhQB5OaDoutw/oQ9EfNdeWq2yOutylBJd50e+2uKr3Ss7YZ6EKDz2sCE5qmqPa
	 WLM6cVXiTYpVS3Oh0My96LQeUJf+QDkfKpEOQawbDOuC0N4G3XHfwNMffZnPQKY3Bky83
	 WoMNRXXRR9uAwfTxT5Vf5TUAAnsHs55qijU1yMGoSJA8Z4PSjuTO1UyZRJSVBla7yh40g
	 D6TOUg5FxQwhWNqrNf/a+A970fGCZcGzlRdDX7Qm1FZcvNbTFneKtzKB1jjxh+sCqhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MsdbHU9I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1AE4606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 19:46:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MsdbHU9I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6B511F00936;
	Thu, 10 Dec 2026 19:46:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796931968;
	bh=XRrO0bVLUfE1juxkQDd22rmmvpNSt7Ki8o5YA21JVJ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MsdbHU9ICDXGHdZRSsNYfxNf0YWzyopDHme0OtcZfLsupRdTq3waQvZ9KRxa4TOzn
	 Yvrog7iryfCC19eQYmVx/xAaBZ5SXja2Sbdf3Qm7CKsK6z5TeXUtaNHHqBQAQIEDKn
	 BXfEZZzhWtD1hPe2qkS8sn4Zf3fVQXj7b4/yXBHuISNR8TO7qaitN+qJLCeNWwv3AI
	 On1wb3XtM6eFOPlL+wopEyqc32424GKaSOvo8uL4w7b3Ea1pQv7dhMIYBDmL6fosT5
	 5jxJVhbqZHKMZgwHXRUu5CFCoypLCjJJFL8LJD3gNJSLe/svqiXwrADCExKYdiHNBM
	 KDkKwmpqTV74A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Jia Jia <physicalmtea@gmail.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] vhost-scsi: reject feature changes after endpoint
Date: Thu, 10 Dec 2026 14:46:06 -0500
Message-ID: <20261210194542.230113-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121015-flanked-vessel-4dca@gregkh>
References: <2026121015-flanked-vessel-4dca@gregkh>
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
[ sashal: Placed the feature check directly before the virtqueue loop because the surrounding code lacks the zero-queue guard and logging-state setup. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/vhost/scsi.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/vhost/scsi.c b/drivers/vhost/scsi.c
index 45e750b177a2e..233f270494bd8 100644
--- a/drivers/vhost/scsi.c
+++ b/drivers/vhost/scsi.c
@@ -1920,6 +1920,7 @@ vhost_scsi_clear_endpoint(struct vhost_scsi *vs,
 static int vhost_scsi_set_features(struct vhost_scsi *vs, u64 features)
 {
 	struct vhost_virtqueue *vq;
+	u64 old_features;
 	int i;
 
 	if (features & ~VHOST_SCSI_FEATURES)
@@ -1932,6 +1933,14 @@ static int vhost_scsi_set_features(struct vhost_scsi *vs, u64 features)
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

