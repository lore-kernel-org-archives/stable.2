Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796288432;
	b=hpZkYdGO44XWY/j3vTZR077iuucBxIGvxusr0o8GfrUm1LDodFUL3jkXuraevWD8fjHQ
	 zm6FqVjCIYG2hHpQA/ieqT6qycoFUBBcoCm88LwUhE5RrOg3r0varQsC42t1GPZ9yikAs
	 733PLtFKjKisiL+roiYJCysFQTcOmoO66jFlPO2gwoAjsIR96rYNIYi4wtPvTIHtvEcbF
	 C/bYKB+RO0455zpQ9JTx03sFSketPsPn71SlFT7IL7Sz7ikZisb3SrIFEgsltPOp+4mlN
	 3jUreASSCixNvecWeN3d0ErGgAUg2nTxQGklWuifY7WsVaVBKMpkQ92XZqKMKu47XIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288432;
	h=DMARC-Filter:DKIM-Signature:To:Subject:X-Mailer:Cc:From:Date:
	 Content-Type:Message-Id:Mime-Version:X-Lms-Return-Path:
	 X-Original-From:Content-Transfer-Encoding;
	bh=eb+rj5L+yxMHWK9Sg6xXDshFJafjxzNTfggzj9f+ivQ=;
	b=1a/fjpCE2RHMXxT73CguRSDDMu/02NMkYQdK/ZraO54CB181F00G59vgZ1Av7dIxfy2O
	 VG3/+PpE6RFjugX73heD1NRKquCiE/jJaWAKY1VMVBXBcwPlIDL8DCKrH4oligdDZCxTl
	 IqvhfbidioiM9dTaxAei9Lw8Vny3P3cKiNN+QJzM74WSMyOPx0IRuq9gYQJma0koWeAkz
	 sC30CAiObaWJwCYXwT3hRtslH9X2zTjn4UFczzhjO4+1vrvgOX3MOTLzuu/MipAE8dNhQ
	 yO6Emh5n/hjrd4NqrlxMKoVTY7HUWnE1wb9uxEijHSMAfnpw/ruFvqzmW9tldH/RPBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=fJek2pd7;
	arc=none smtp.remote-ip=209.127.230.112
Received: from va-1-112.ptr.blmpb.com (va-1-112.ptr.blmpb.com [209.127.230.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3141606A32C
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 09:00:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3141606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=fJek2pd7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796288426; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=eb+rj5L+yxMHWK9Sg6xXDshFJafjxzNTfggzj9f+ivQ=;
 b=fJek2pd7RUpSUk0Dshyr2wzqOfTppxn+tlZT2bt9pK5wl3g/GwUMVyOdS+bFIQsBPQuhEd
 s7oPKc99RfjMglAFQfFH+2ow64EGSay5grmYh1oXLliccyZxhw26nOce/jKgDQ5WcI6uRj
 7I5wdjoFyLPqYeSiyYU5denbpoMF3fNTeRNlsZdsnjTxXKlbwCE09rrvnfR/4qaEQO5qlY
 gfU1xAHIAccfczKCaKEwZisz4hDEXS9mbLce+9zbznPOPCU6C4oaMtVURB6N/lg5ItJJ5O
 FizzenU8wgoU1HB5B+eWUTBk3Vn2oTg/5zu44e9V0Ds7LWMgTFD/IJEhgzsODg==
To: "Theodore Ts'o" <tytso@mit.edu>, 
	"Andreas Dilger" <adilger.kernel@dilger.ca>
Subject: [PATCH v2 RESEND] ext4: cancel dirty accounting for folios without buffers
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Cc: "Baokun Li" <libaokun@linux.alibaba.com>, "Jan Kara" <jack@suse.cz>, 
	"Ojaswin Mujoo" <ojaswin@linux.ibm.com>, 
	"Ritesh Harjani" <ritesh.list@gmail.com>, 
	"Zhang Yi" <yi.zhang@huawei.com>, "Zhang Yi" <yizhang089@gmail.com>, 
	"Muchun Song" <muchun.song@linux.dev>, <linux-ext4@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
From: "Jia Zhu" <zhujia.zj@bytedance.com>
Date: Thu,  3 Dec 2026 17:00:09 +0800
Content-Type: text/plain; charset=UTF-8
Message-Id: <20261203090009.16730-1-zhujia.zj@bytedance.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Lms-Return-Path: <lba+26b112fa0+0d8fb9+vger.kernel.org+zhujia.zj@bytedance.com>
X-Original-From: Jia Zhu <zhujia.zj@bytedance.com>
Content-Transfer-Encoding: 7bit

Since commit cc5095747edf ("ext4: don't BUG if someone dirty pages
without asking ext4 first"), mpage_prepare_extent_to_map() handles dirty
folios without buffer heads by warning, clearing PG_dirty, and skipping
them. ext4 cannot write these folios because there are no buffer heads to
map and submit.

That recovery leaves dirty accounting behind: folio_clear_dirty() clears
PG_dirty but does not undo the accounting charged when the folio was
dirtied. We have seen this in production as Dirty/nr_dirty staying high
while Writeback/nr_writeback and device write IO stayed near zero, with
many writer tasks blocked in balance_dirty_pages() throttling. Thus the
warning-and-skip recovery can still become a dirty-throttle DoS.

Use folio_cancel_dirty() so dropping PG_dirty also cancels the dirty
accounting. Then cycle the folio through writeback state so the generic
writeback helpers update the xarray DIRTY/TOWRITE tags.

Fixes: cc5095747edf ("ext4: don't BUG if someone dirty pages without asking ext4 first")
Cc: stable@vger.kernel.org
Suggested-by: Zhang Yi <yizhang089@gmail.com>
Reviewed-by: Jan Kara <jack@suse.cz>
Reviewed-by: Zhang Yi <yi.zhang@huawei.com>
Signed-off-by: Jia Zhu <zhujia.zj@bytedance.com>
---
Resend notes:
- No code changes since v2 (rebased onto v7.4-rc4+, commit ca20d5a011d3).
- Collected Reviewed-by from Zhang Yi.
- Previous submission:
  https://lore.kernel.org/all/20260626100740.52455-1-zhujia.zj@bytedance.com/

Changes since v1:
- After folio_cancel_dirty(), cycle the folio through writeback state so
  generic writeback helpers update PAGECACHE_TAG_DIRTY/TOWRITE, as
  suggested by Yi and Jan.

 fs/ext4/inode.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index 07a62d8569d3..2716b859f759 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -2913,7 +2913,15 @@ static int mpage_prepare_extent_to_map(struct mpage_da_data *mpd)
 			 */
 			if (!folio_buffers(folio)) {
 				ext4_warning_inode(mpd->inode, "page %lu does not have buffers attached", folio->index);
-				folio_clear_dirty(folio);
+				/*
+				 * folio_cancel_dirty() pairs the dropped dirty
+				 * state with dirty accounting. Cycle through
+				 * writeback state so the generic writeback
+				 * helpers update the xarray tags.
+				 */
+				folio_cancel_dirty(folio);
+				folio_start_writeback(folio);
+				folio_end_writeback(folio);
 				folio_unlock(folio);
 				continue;
 			}
-- 
2.39.5
