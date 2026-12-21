Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865237;
	b=SRkwlhoHsqcMqVANySXcmuR/WRkdyrs4MW5n7rhqpUMncwzRXU1VWBxbHd5QiWjH0Kgd
	 rI9GD+GkqFfqyEafw5V2sCf/O3q7nFgwx5EUlVjeJ0d+P9uu9ET2ZnbGJ78dFvo7hHrN+
	 aA+OE3bHLw1gZepnIkdFJ4byY+pxhLhkcuEPwjStgyyZoqnUugGgMXY5MfJ/sVjvnfAk9
	 4Tres2/rx01OB9XQ6+2cGtHxGGgw+0tWzCWCmEzNQ00TRGvC1f6vjIcPuzsAVu87G74Ef
	 BfPeVEPTGwtuvq99o5ktquqvRgKff5FKNODF18p1MP/JxMlJUgtKUDU3VOX3tJ7q5Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xba195BA+poynI+in7LD1G5taBkrjuPQjEM2EVhhmb8=;
	b=iM38YeQNYNh/bwnGDlafkP9Bc3EmZ24xhjdCcleN4xADTa1YDsiR1bO8KaApxgpVIHHb
	 HgiUFV2dGZ9NZgv3cps+LqV0yDXRV2etF2DTYTVxcOhCR16XFxcPA2asX/B3itP0OkIKe
	 1YTU2d0KTuTdGd3ualOoJZizFiRW5yo1fxLvSCb9xCDF81BOGdMzod3kOzKMHpqrCGHUl
	 LXAtqS9JmC8+DCrLi1fX2HdBW+4dBAHaxYPawKlZdECGten+kCq6KrJRri63aUEiJFzYE
	 oGwlenJAGvyHSQJaz717E+27JjToUzfJaBGKFn0c/5Igf3GxN7pxnzJCnCRzCqm2USw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N8pRiH7n;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61AC9606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 15:00:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61AC9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N8pRiH7n
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38aad6102a7so183299eec.1
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:00:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797865236; x=1798470036; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xba195BA+poynI+in7LD1G5taBkrjuPQjEM2EVhhmb8=;
        b=N8pRiH7no1onbdHq7CLWDK7hHD9tzv9w6B4q1H8loCKSw0wGGHXw2Aa9dWRHYKYgac
         f0iuv8xZ+JZ0GE64C4RcnkA2KPh/lA8OzXq4BX0O9XrlPXQgj3teZpDfx1z7bYiGyotN
         IIeXyowXTmlMdnBl5w3kMzdFpvZfkGPKd0rWGaACRnWApt0NMqrlC/rGqUK75ztLpi+A
         JEyeF4HAR3kwMcY3dcK+JYA8c9T2cli0lThP1pALH5bYV3Ejz0Na5jCjj6ptrT46J3l5
         Rv0xEA1zW7yCm/PEr8/Yq16FsFoGP6lKOW+TucSGK4yBPnFutKtZklpJmYVjf/+0axXP
         kRFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797865236; x=1798470036;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xba195BA+poynI+in7LD1G5taBkrjuPQjEM2EVhhmb8=;
        b=oLN8URkpHlramEyRRl5p37pX2d1D0DgzF20/P2vLZfzew+R+Ru8FwIX/2Hezq99bai
         eykuwCRtrdov8rBDWN3yewGFyRseZ+PQ7L0HnvLk7+6ubbN2ckckXLy+pXeS6Z5eoiCy
         jFoxu5CbDAAI+pVdubSYQJ+09wplzfOBMoo4akRmIueXPNQaAGgSoKcTjNqQJPpab0P6
         biJEzhyyQfApBxdxpHz48sY1h/56I2Sz8h5GDlC14Q13A5aL0pKMvpZwan1N6MhNoxWL
         uiOcrVWwd8yn7b7U9PJzP+TM0OqRVcbbuVVWUVnUTePF2GtZL/LI+kzDPAC8OLGKTUC1
         0otQ==
X-Forwarded-Encrypted: i=1; AL+hErEMch6mZ8vcVZwrz35ygcDMysnd2lIagEzSPXXlGMBCTwEwlhGWMp+BpxATjfEr42J6qSTMF2U=@vger.kernel.org
X-Gm-Message-State: AB4q+uF21KgdKzZOoulP99iGEe+LAOs3Mn0kKiHNjR4gaZB195ITIMLM
	ZOFfnItQHluCb9sRthU9XfIHolriR+a6pZqlQWYjMX2nXujKEKu78z56
X-Gm-Gg: AZFdTZcueBE8l/aKtlF+B7553LgjhhuyLSEBO/Bqer52Ns9lhsiA2IvPu4hzQftZDFv
	RTeaZtmjIRG8l4x6bx5L6NWQZ0EW7+IouslHE9mwhB7+3dtONP3liERguxq54ez90Rp9U232Ue6
	4vW6OfkHqstuApmTFF8a5PVQQrp2ORb3OzBPekyTLvOSVCiGGcaR0SQ2UW0nDwSfR6Yst48sAEd
	6NnDSQwmlKf5+Xbgsf0MWEoNdeyE1PLVXRGD/0r9gn02Em0TQK621eXIw0RSj6BZrfb1FsIFad9
	aKq1/Du17b9ume1Tb3gM4v4evPuJHxLfEYY+O1fhwJ5rqF4yzmioIqmTS4Jz/KnkfprZX+299Ir
	uZ/lydyikn9IWZ4Ed0blaNEgRenqZUjlp7N0bhwQDZzwHYF/16aan1qRCi4DnA6qGzw69CJGuV6
	PB6s0JI7yz64FCQG8KpJiZ5jU3hqVxIgiCZPgt1bM+0I8ZN7dX47F9XO13SpFVYO1Y4jk+oEbMN
	25CI16350dFyBDuWJuASrfwtxhVK0hyTcvy3YGZiAdg5/kgFbLm0nS/O2P+nHivKm4oXK77/WJM
	hlhR4Srz+H1R/TGae9ebP6dU/7Z0r4it/lXfVNA=
X-Received: by 2002:a05:7301:da0d:b0:38a:a659:4899 with SMTP id 5a478bee46e88-38ad4ac3f22mr262054eec.9.1797865235738;
        Mon, 21 Dec 2026 07:00:35 -0800 (PST)
Received: from arch ([40.81.193.34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ad286cf01sm1094469eec.3.2026.12.21.07.00.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:00:35 -0800 (PST)
From: Shuran Liu <electronlsr@gmail.com>
To: David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	Filipe Manana <fdmanana@suse.com>,
	Qu Wenruo <wqu@suse.com>,
	Boris Burkov <boris@bur.io>,
	Zesen Liu <ftyghome@gmail.com>,
	Yinfeng Lin <lin.yinfeng@outlook.com>,
	linux-btrfs@vger.kernel.org,
	Shuran Liu <electronlsr@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] btrfs: qgroup: drop extent records for freed unwritten tree blocks
Date: Mon, 21 Dec 2026 23:00:26 +0800
Message-ID: <20261221150026.145835-1-electronlsr@gmail.com>
X-Mailer: git-send-email 2.56.1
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

When full qgroup accounting is enabled, allocating a tree block for a
filesystem tree inserts a btrfs_qgroup_extent_record with num_bytes set
to nodesize into the transaction's dirty_extents xarray. If that block
is freed in the same transaction before being written and its delayed
refs cancel out, btrfs_free_tree_block() returns the range directly to
free space without removing the dirty_extents record.

On mixed block groups, a larger data extent allocated later in the same
transaction can reuse that bytenr. btrfs_qgroup_trace_extent_nolock()
then finds the existing record and keeps its stale num_bytes,
under-charging the subvolume on commit and underflowing the qgroup
counters (causing -EDQUOT) when the data extent is later deleted.

Fix this by removing the dirty_extents record in btrfs_free_tree_block()
before returning the unwritten block to free space.

Fixes: 0ed4792af0e8 ("btrfs: qgroup: Switch to new extent-oriented qgroup mechanism.")
Cc: stable@vger.kernel.org
Co-developed-by: Zesen Liu <ftyghome@gmail.com>
Signed-off-by: Zesen Liu <ftyghome@gmail.com>
Co-developed-by: Yinfeng Lin <lin.yinfeng@outlook.com>
Signed-off-by: Yinfeng Lin <lin.yinfeng@outlook.com>
Signed-off-by: Shuran Liu <electronlsr@gmail.com>
---
 fs/btrfs/extent-tree.c |  3 +++
 fs/btrfs/qgroup.c      | 18 ++++++++++++++++++
 fs/btrfs/qgroup.h      |  2 ++
 3 files changed, 23 insertions(+)

diff --git a/fs/btrfs/extent-tree.c b/fs/btrfs/extent-tree.c
index 517078a89a29..e2beb927c353 100644
--- a/fs/btrfs/extent-tree.c
+++ b/fs/btrfs/extent-tree.c
@@ -3694,6 +3694,9 @@ int btrfs_free_tree_block(struct btrfs_trans_handle *trans,
 
 	WARN_ON(test_bit(EXTENT_BUFFER_DIRTY, &buf->bflags));
 
+	if (root_id != BTRFS_TREE_LOG_OBJECTID)
+		btrfs_qgroup_free_delayed_record(trans, buf->start);
+
 	btrfs_add_free_space(bg, buf->start, buf->len);
 	btrfs_free_reserved_bytes(bg, buf->len, false);
 	btrfs_put_block_group(bg);
diff --git a/fs/btrfs/qgroup.c b/fs/btrfs/qgroup.c
index ab382f41957f..89d0702008f5 100644
--- a/fs/btrfs/qgroup.c
+++ b/fs/btrfs/qgroup.c
@@ -2214,6 +2214,24 @@ int btrfs_qgroup_trace_extent(struct btrfs_trans_handle *trans, u64 bytenr,
 	return btrfs_qgroup_trace_extent_post(trans, record, bytenr);
 }
 
+void btrfs_qgroup_free_delayed_record(struct btrfs_trans_handle *trans,
+				      u64 bytenr)
+{
+	struct xarray *dirty_extents =
+		&trans->transaction->delayed_refs.dirty_extents;
+	struct btrfs_qgroup_extent_record *record;
+
+	if (xa_empty(dirty_extents))
+		return;
+
+	record = xa_erase(dirty_extents,
+			  bytenr >> trans->fs_info->sectorsize_bits);
+	if (record) {
+		ulist_free(record->old_roots);
+		kfree(record);
+	}
+}
+
 /*
  * Inform qgroup to trace all leaf items of data
  *
diff --git a/fs/btrfs/qgroup.h b/fs/btrfs/qgroup.h
index a29b4e216f25..7da0fe81e7ee 100644
--- a/fs/btrfs/qgroup.h
+++ b/fs/btrfs/qgroup.h
@@ -371,6 +371,8 @@ int btrfs_qgroup_trace_extent_post(struct btrfs_trans_handle *trans,
 				   u64 bytenr);
 int btrfs_qgroup_trace_extent(struct btrfs_trans_handle *trans, u64 bytenr,
 			      u64 num_bytes);
+void btrfs_qgroup_free_delayed_record(struct btrfs_trans_handle *trans,
+				      u64 bytenr);
 int btrfs_qgroup_trace_leaf_items(struct btrfs_trans_handle *trans,
 				  struct extent_buffer *eb);
 int btrfs_qgroup_trace_subtree(struct btrfs_trans_handle *trans,
-- 
2.56.1

