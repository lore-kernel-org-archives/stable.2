Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.250
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646949;
	b=nukYgnA8i+D7fRZk0hiR+mip5LLqBitH1df0wjT9+iAL5BSprYB7UPv0cLKOHrcq2oJO
	 DBrYHKW6GIGEw9A9v0ZnzBEArvRecrVICN21ZWti/UEYy9/s4yuthro+LnAJ8Qh3aDPAq
	 qz2utFZSCFoy/ZCguD1S5FctIa7VG8Mhhw4SXaVxGuXqQJ7Nwh9FRKxwXaOdoLUosEK8h
	 VkRQrpkKceR7V3uYHhi+Ee+BU4OjWO+ggNCrVR0NprY1UONxzKbDl0bCqXLPG27fMT3+M
	 /dX+PC9lE2cZx8Wb3e/K5c7l+OMK32bSEDp19itcydNTS+hUVzrMuoQgwldkCHo//uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646949;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=JlqZyDxTshge30dEq8YayhOBHbwayPja0as+DZKHREg=;
	b=rP876nYEGQNw7oBAAkdfd/mKkbqy5aa7EA+rRwidcljOfN0XqiUwKLCG6IpAE+z/Tdo7
	 shyYpWf4KFaxQ0Cv81aEQViaKr1i/vjWlj3zMOLqRY1UWglpDcZ4DCH0a+8qcW8Mu/DMk
	 ucC0dZXxrIg/1pBNzktbs/u5giW75J+nsZpCWd7ceMWih6nW9+qbBsBhNrmOdK2P8zCmz
	 5dhjTltGAGGJPBKxv3i2uzuYRptwkMsXtCjShOiyRhgvgF+kEsrgwILTjUGAhWzA2iL9/
	 k3q4Eapc4GBsUsupFYyPQJpPAL1NI8NCPvxpJqVpZDu1QuB/pLNSxD7uj5fLTkodBWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EzCtyjIu;
	arc=none smtp.remote-ip=95.215.58.250
Received: from mta1.migadu.com (out-250.mta1.migadu.com [95.215.58.250])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1234C606A31F
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 12:35:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1234C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EzCtyjIu
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=o7v8pcrDMHdUOUv5tgqAni4rrh8cQCqpWxdOw3zZOe8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796646947; v=1; x=1797251747;
 b=EzCtyjIuDebaGZnGpTYkMyoiWcBEQVgy8KTV7a7NH8sTXPYnR8gXlJnWXvsaMwcBi91d7OOf
 bEMrwqBP9gGylYzZ/gmEqoHCxH2X56Cxym3imWcaLgsSIK5jMQcBHiOIpcgp7mLKM24Wi8bJ0rn
 8kLMHg/AFyBja32wCdlhPYzY=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5bfe8db84f539e3f;
	Mon, 07 Dec 2026 12:35:39 +0000
X-Mizu-Trace-ID: 5bfe8db84f539e3f
X-Migadu-Flow: FLOW_OUT
From: Lingxing Guo <lingxing.guo@linux.dev>
To: tytso@mit.edu
Cc: adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	jack@suse.cz,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	harshadshirwadkar@gmail.com,
	linux-ext4@vger.kernel.org,
	Lingxing Guo <lingxing.guo@linux.dev>,
	stable@vger.kernel.org
Subject: [PATCH] ext4: fix mount failure after fast commit of inline data conversion
Date: Mon,  7 Dec 2026 12:34:53 +0000
Message-Id: <20261207123453.915681-1-lingxing.guo@linux.dev>
X-Mailer: git-send-email 2.34.1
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

When an inline data inode is converted to block-based storage,
ext4_destroy_inline_data_nolock() removes the inline data and clears
EXT4_INODE_INLINE_DATA. Some conversion paths then allocate data blocks
within the same transaction, causing ext4_fc_track_range() to record
the new block mappings. Its inline data check cannot prevent this,
because the inline flag has already been cleared. The removal of the
system.data xattr also bypasses the fast commit ineligibility mark in
ext4_xattr_set_handle(), since the conversion calls
ext4_xattr_ibody_set() directly.

If that conversion transaction is only fast committed before a crash,
recovery replays the ADD_RANGE record against the on-disk inode, which
is still in inline form. ext4_fc_replay_add_range() has no inline
check (unlike ext4_fc_replay_inode()), so it calls ext4_map_blocks()
on the inline inode, which misinterprets the inline data as block
mappings and fails with EFSCORRUPTED, e.g. "inode #12: block
1684234849" (0x64636261, the first four bytes "abcd" of a 20-byte
inline file). The filesystem can no longer be mounted:

  JBD2: journal recovery failed
  EXT4-fs (vda): error loading journal

This was reproduced consistently: on a 64M filesystem freshly
created with mkfs.ext4 -O inline_data,fast_commit, creating a
20-byte inline file, fsyncing it, ftruncating it to 100 bytes,
fsyncing again and then cutting power (simulated by killing the
VM) made the next mount fail in 4 out of 4 runs; the fast commit
area contained HEAD, ADD_RANGE, INODE, TAIL while the on-disk
inode still carried the inline flag.  With this patch all runs
mount cleanly and the file is recovered with its new size.

Fix this by marking the conversion transaction as fast commit
ineligible in ext4_destroy_inline_data_nolock(), immediately after
clearing EXT4_INODE_INLINE_DATA. This forces a full JBD2 commit,
preserving the inode format transition and xattr removal together.

Placing the check in the common inline data destruction path covers
all callers without depending on their individual fast commit
tracking behavior.

Fixes: 8016e29f4362e ("ext4: fast commit recovery path")
Cc: stable@vger.kernel.org
Signed-off-by: Lingxing Guo <lingxing.guo@linux.dev>
---
 fs/ext4/inline.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/fs/ext4/inline.c b/fs/ext4/inline.c
index acdc65ce47960..1a6f0df1f35d0 100644
--- a/fs/ext4/inline.c
+++ b/fs/ext4/inline.c
@@ -502,6 +502,18 @@ static int ext4_destroy_inline_data_nolock(handle_t *handle,
 	}
 	ext4_clear_inode_flag(inode, EXT4_INODE_INLINE_DATA);
 
+	/*
+	 * Converting inline data changes the interpretation of i_block
+	 * and removes the system.data xattr. Some conversion paths then
+	 * allocate blocks and track ADD_RANGE records after the inline flag
+	 * has been cleared. During recovery, these records may be replayed
+	 * against the old inline inode, interpreting file contents as block
+	 * pointers and aborting journal recovery.
+	 *
+	 * Force a full commit of the conversion transaction.
+	 */
+	ext4_fc_mark_ineligible(inode->i_sb, EXT4_FC_REASON_XATTR, handle);
+
 	get_bh(is.iloc.bh);
 	error = ext4_mark_iloc_dirty(handle, inode, &is.iloc);
 
-- 
2.34.1

