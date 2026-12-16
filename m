Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425671;
	b=wBLRVOLuVS76VqlJDJLYMFIQYkgn2KVTCJkVDDcKzrra+WbV9vNq24r0MBWq9Nfvw7HR
	 MXJm9/IJEK3VJUOuJ16Xctqp8xpsJmT1X4zKUIZ1p0tsOt7CIa4tITWfHX+9QbDkoLdR2
	 +Kzb34bObJJRafCjA/7sk6EkKUIOrK5yXC+SQ5NmA4wszJH1ERk0fXuG2aEnE5RR98O20
	 xqiSAHBzIoQ6qzpiV+o/raobiyZaY+Enl1NmE98I9SX/zYtY3sA6w2e5FuxntIH2ZWCcY
	 bYcsGMI7L96h1vCRkF+GdfFCIbNYYDIr/XnKgqOrGRXo6alQARI2tK7b/5hJr5jQTBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425671;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+pN5bCKKjqO2A4RYiwn5axNienJZbuFwauZ8wSOrM04=;
	b=bMGprVyVzs9JjdYSTRt0rpORxJ5GMR2NRsrsrW9KAQVq1yzPkyytntodY9kLY6ZNH4Yj
	 KbmsOoCbiCTVQnbqu01CoAQA70foYMPiVAH6nvdlmifCMa2ENprTMuQCtwWExUOWcjRs0
	 2fICXGsYfTY9ieYLgbLMxwqvG62D6CGahsVMlG8mPw86rxN3kV+51UpdDQcKfj/nXpA4S
	 Z4aIfpR1pUPdeksTJ/GPmtD9/1AfZml+G7DYD9FD5G7BurpSVuup9hNGatbQ02fza3n/t
	 RU54Sp5offzH4K6xSakWD+paecKAMFxmq3Zjbsz6T8YnY2IsFOOONKVAVdRM2HzA6Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JefHyEyI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 688F6606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 12:54:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JefHyEyI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA6EA1F00936;
	Wed, 16 Dec 2026 12:54:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797425671;
	bh=+pN5bCKKjqO2A4RYiwn5axNienJZbuFwauZ8wSOrM04=;
	h=Subject:To:Cc:From:Date;
	b=JefHyEyIfNHxTrx5OSlFhl0ydb6MKpGwsYHnOsU7h4ZuD2RRj6e07XuPRG3sIvaYT
	 S7SnTVRWiZwvGRpLjBAb/tpap7pK4VRYKXA4yqZBo9eebeAhJbsWBkQZ9tDyb2wuhr
	 Zuc5U9AgcTJzPxP+n2rVK3MIBDrVcU4daRAirY50=
Subject: FAILED: patch "[PATCH] smb: smbdirect: don't expose DMA addresses as iova of our MRs" failed to apply to 6.18-stable tree
To: metze@samba.org,jmoroni@google.com,linkinjeon@kernel.org,pc@manguebit.org,tatyana.e.nikolova@intel.com,tom@talpey.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 11:11:17 +0100
Message-ID: <2026121617-faction-unvisited-bee0@gregkh>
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


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x bb1a167d17eba1a77efe02e128424500bd956081
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121617-faction-unvisited-bee0@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From bb1a167d17eba1a77efe02e128424500bd956081 Mon Sep 17 00:00:00 2001
From: Stefan Metzmacher <metze@samba.org>
Date: Mon, 30 Nov 2026 23:29:07 +0100
Subject: [PATCH] smb: smbdirect: don't expose DMA addresses as iova of our MRs

ib_map_mr_sg() uses the DMA address of the first page as iova of the
MR and smbdirect sends that iova to the peer as offset of the buffer
descriptor, so the peer learns our DMA addresses, without an IOMMU
these are the physical addresses of the buffers.

The peer just uses the offset as base address of its RDMA READs and
WRITEs, so the value is up to us, the hardware only needs the offset
within the first page in the low bits of the iova. So keep these bits,
leave the rest of the low 24 bits zero (more for a page size above
16 MiB), so that the addresses the peer uses show the position within
the MR in traces, and put random bits above them up to bit 55, which
also makes it harder to reuse an old offset with a token whose key
wrapped around.

The top byte is always 0, so iova + length stays far below 2^64 even
for a length of U32_MAX. This also avoids a problem with irdma: with
an IOMMU that allocates IOVAs top-down, the first 64-bit IOVA range of
a device ends exactly at 2^64. If that is the buffer of an MR,
iova + length is 0 and irdma rejects the RDMA READ of the peer with
IRDMA_AE_AMP_TO_WRAP (ae_id 0x10a), even if the last byte of the MR is
at 2^64 - 1, so the connection is torn down.

Fixes: c7398583340a ("CIFS: SMBD: Implement RDMA memory registration")
Cc: stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Tom Talpey <tom@talpey.com>
Cc: Tatyana Nikolova <tatyana.e.nikolova@intel.com>
Cc: Jacob Moroni <jmoroni@google.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Cc: linux-rdma@vger.kernel.org
Reviewed-by: Paulo Alcantara <pc@manguebit.org>
Signed-off-by: Stefan Metzmacher <metze@samba.org>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>

diff --git a/fs/smb/smbdirect/mr.c b/fs/smb/smbdirect/mr.c
index 6c37206474bb..dd64ec50bec1 100644
--- a/fs/smb/smbdirect/mr.c
+++ b/fs/smb/smbdirect/mr.c
@@ -5,6 +5,7 @@
  */
 
 #include "internal.h"
+#include <linux/random.h>
 
 /*
  * Allocate MRs used for RDMA read/write
@@ -314,6 +315,8 @@ smbdirect_connection_register_mr_io(struct smbdirect_socket *sc,
 	struct smbdirect_mr_io *mr;
 	int ret, num_pages, num_mapped;
 	struct ib_reg_wr *reg_wr;
+	u64 random_bits, page_offset;
+	unsigned int shift;
 	unsigned long flags;
 
 	num_pages = iov_iter_npages(iter, sp->max_frmr_depth + 1);
@@ -393,6 +396,32 @@ smbdirect_connection_register_mr_io(struct smbdirect_socket *sc,
 		goto map_mr_error;
 	}
 
+	/*
+	 * ib_map_mr_sg() uses the DMA address of the first page as
+	 * iova, which goes to the peer as offset of the buffer
+	 * descriptor. Don't expose DMA addresses (without an IOMMU
+	 * physical addresses) to the peer, the hardware only needs
+	 * the offset within the first page in the low bits, all
+	 * other bits are up to us.
+	 *
+	 * The low 24 bits (or more for a page size above 16 MiB) are
+	 * only that page offset, so in traces they show the position
+	 * within the MR plus that offset (an SMB3 READ/WRITE is at
+	 * most 16 MiB). The bits above up to bit 55 are random, which
+	 * makes it harder to reuse an old offset with a token whose
+	 * key wrapped around.
+	 *
+	 * The top byte is always 0, so iova + length stays far below
+	 * 2^64 even for a length of U32_MAX. irdma rejects the access
+	 * to an MR ending exactly at 2^64 with IRDMA_AE_AMP_TO_WRAP,
+	 * which happened with an IOMMU that allocates the first
+	 * 64-bit IOVA range at the very top.
+	 */
+	shift = max_t(unsigned int, 24, ilog2(mr->mr->page_size));
+	random_bits = ((u64)get_random_u32() << shift) & GENMASK_ULL(55, 24);
+	page_offset = mr->mr->iova & (mr->mr->page_size - 1);
+	mr->mr->iova = random_bits | page_offset;
+
 	ib_update_fast_reg_key(mr->mr, ib_inc_rkey(mr->mr->rkey));
 	if (mr->mr->rkey == mr->base_tag)
 		ib_update_fast_reg_key(mr->mr, ib_inc_rkey(mr->mr->rkey));

