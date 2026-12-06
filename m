Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796544358;
	b=eZkukClY3J+1GF9Q/shZvrC//j9fIwIXtvbJoH8YoU4iPOt3A7Jn7lNDUgx5MQ9wvGet
	 +4eLfnbuuNoER2Dhk0d0s/bZ0yKUYI7ViUElR+b18sgzRP4tlNxwbHrGoplisYNo33IW1
	 LyawVrT+jTwHxBw4Z1XMVpfhwTzsRcTIf4UfHE7VzDHnvcz19gkhHEfKZQ8rTkb8GsI87
	 uTW6Sk46DJkEaI+cpF4XLVCU4RuupzmbPFrQvaaDq6NtvJQzilxgWdKAbfoFqnzT/k0w3
	 AwPPxYJLJSB2PycgZiq9SnF96VnpNDTjjdjY/uGNMgBkAA7IKTvXrC00aTaNVMvSeXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796544358;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yxjyx9bU9LsGzhWSYjiKWm7o7hEC/ULyF2Js+e3ytqw=;
	b=dGCQUzlgfPfEqPv8ZcBC4NTvKz4Kb/qzA4q+6N8T4MvR6biqPSpvzgyen8dFebbifFFO
	 E5PjT3S9bDvea9E7jXOOuKeb4uLId4lrFLHdsAYwMFtWl4zhA7wgrA7dPYmPVBhPiMZ1z
	 oEWIR/E0+r6URN5Pvmep3UedhQYO/0ltElD96kIoftH6J3JTa82foe6vR9FBOlyriHLM/
	 NR9HCGud+RFfM9TGIyQoYplW6216bCf9XHsG6ueuLXgoCFc+8rsvP80gj2nOcpdyDqtjP
	 HRgb4ZT2Zw43fbQHD9OikB7SxtikNzT9mb/QrNmmCwc+fpnJo1dely3lAada3MCEggQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=PIkXlSG0;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=aeG2vjvB;
	arc=none smtp.remote-ip=125.209.209.73
Received: from cvsmtppost106.wmail.worksmobile.com (cvsmtppost106.wmail.worksmobile.com [125.209.209.73])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B157606A31F
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 08:05:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B157606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=PIkXlSG0;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=aeG2vjvB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796544355;
	bh=qIpYg+8XG6REU4U56wHE0tbpO21h7v3yrSNf7V3JdBk=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=PIkXlSG0Fe+pI34YZ+tyZz3DLyvWUIs0Gv5y+g9ZsFJQivAZ4MYkA51Xk2xoOG2xn
	 PSxkI90epsvIRGHKeh2Ka8+4N1aqKsVBaE9beatI36QhuIQiJ6uNezk3UMBlH7udFs
	 yIp2mmmnwjzNRll/iJDpkR0FAfGRDTqKkw+CfhNGAkv6YTccSh2dXIRV2i2ipGk87b
	 TvyC7AXPfXXES6/dh/2VK6GVYNRzf46xiW1FSIol23uMlvWAkmVWyqF/Hu7MFJPOz9
	 HU+/0VezwLmH5QA+RWUsJHu/UxajNo/jvdyrIziMqnB10cUd9Qwaxfu3KLpt9jhX8P
	 rkorlUSfWTTrQ==
Received: from kr1-hmac-real-1 ([10.174.201.129])
  by cvsmtppost106.wmail.worksmobile.com with ESMTP id 4S25obXzTkyGyTcpMGdk+w
  for <stable@vger.kernel.org>;
  Sun, 06 Dec 2026 08:05:55 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796544355; bh=qIpYg+8XG6REU4U56wHE0tbpO21h7v3yrSNf7V3JdBk=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=aeG2vjvB9A+85Eog8tNJ2JdJy6EkI/Ag99Dg8XI7uYV//kigH2Zzplpi5XRg1JTD0
	 YeVleyPJhrQqAQogxALGyCgjijIEhSwCjgWl0VV3zuYrs93SP/EmkhFWDaSXc+1bZn
	 Tf8pyo1ZvKek9S44PMqUqxv3xR5mHjxKFYlb8wvGWMKaNqv0yhWfOKzCXcvEeAFpCF
	 oSdmLu9/WNDIpJ7rBgx20MsfiOcMVA9deO1dgioRqDZzg5mtYt3hhLIJpGEPm++s8Y
	 +vyQbwdXmkgYFVZFwYC9qXjnv7Vot4KgllUQYgwc8gJOpCM6PTgDjc2zjiFgamM6mS
	 ifr9hlyc4eNnA==
X-Session-ID: sRMVLA1ZRFimXZhURc+XCA
X-Works-Send-Opt: w/YXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjApYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: eqYwFxMlFqJZ+HmdFxvw+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp101.wmail.worksmobile.com with ESMTP id sRMVLA1ZRFimXZhURc+XCA
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Sun, 06 Dec 2026 08:05:54 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Viacheslav Dubeyko <slava@dubeyko.com>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3] hfs: clamp catalog key name lengths during comparison
Date: Sun,  6 Dec 2026 17:05:54 +0900
Message-ID: <179653694340.214440.12479717968527317326@skku.edu>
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

The catalog key comparison trusts the embedded Pascal string lengths.
A corrupt length can make hfs_strcmp() read beyond the fixed-size name
arrays, including on paths that copy keys through hfs_bnode_read_key()
without calling hfs_brec_keylen().

Clamp both operands at the format's HFS_NAMELEN limit at the comparison
boundary. Report the catalog corruption and recommend fsck.hfs when a
length exceeds that limit. This preserves valid fixed-size catalog index
keys, whose outer key length does not describe the embedded name length
exactly.

The malformed-volume reproducer reports:

  BUG: KASAN: slab-out-of-bounds in hfs_strcmp (fs/hfs/string.c:87)
  Read of size 1 at addr ff11000011bd1ace by task test/115
  hfs_strcmp (fs/hfs/string.c:87)
  __hfs_brec_find (fs/hfs/bfind.c:78)
  hfs_brec_find (fs/hfs/bfind.c:147)
  hfs_readdir (fs/hfs/dir.c:103)

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Suggested-by: Viacheslav Dubeyko <slava@dubeyko.com>
Cc: stable@vger.kernel.org
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
Changes in v3:
- Report overlong catalog keys with a ratelimited corruption message and
  recommend fsck.hfs, as suggested by Viacheslav Dubeyko.
- Include the decoded KASAN trace and add Cc: stable@vger.kernel.org.

Changes in v2:
- Replace the record-size equality check with Viacheslav Dubeyko's
  suggested comparison-boundary fix.
- Clamp both embedded name lengths to HFS_NAMELEN, covering keys read
  through hfs_bnode_read_key() while preserving fixed-size index keys.

Before (decoded with scripts/decode_stacktrace.sh; unreliable frames
removed):

BUG: KASAN: slab-out-of-bounds in hfs_strcmp (fs/hfs/string.c:87)
Read of size 1 in hfs_strcmp
hfs_strcmp (fs/hfs/string.c:87)
__hfs_brec_find (fs/hfs/bfind.c:78)
hfs_brec_find (fs/hfs/bfind.c:147)
hfs_readdir (fs/hfs/dir.c:103)
iterate_dir (fs/readdir.c:114)
__x64_sys_getdents64 (fs/readdir.c:404 fs/readdir.c:389)
do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)

After (the v2 fix, retained here): no sanitizer trace was emitted and the
same reproducer completed cleanly.  The new corruption diagnostic was also
observed.

v1: https://lore.kernel.org/all/179619831256.1663618.8521911735854986516@skku.edu/
v2: https://lore.kernel.org/all/179636379461.1106205.15423253231491526241@skku.edu/
Review reply: https://lore.kernel.org/all/179643157798.1720718.7241695804078445905@skku.edu/

The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

A reproducer is available on request.

 fs/hfs/catalog.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/fs/hfs/catalog.c b/fs/hfs/catalog.c
index 76924783b136..5235189566bf 100644
--- a/fs/hfs/catalog.c
+++ b/fs/hfs/catalog.c
@@ -171,6 +171,7 @@ int hfs_cat_create(u32 cnid, struct inode *dir, const struct qstr *str, struct i
 int hfs_cat_keycmp(const btree_key *key1, const btree_key *key2)
 {
 	__be32 k1p, k2p;
+	unsigned int len1, len2;
 
 	k1p = key1->cat.ParID;
 	k2p = key2->cat.ParID;
@@ -178,8 +179,14 @@ int hfs_cat_keycmp(const btree_key *key1, const btree_key *key2)
 	if (k1p != k2p)
 		return be32_to_cpu(k1p) < be32_to_cpu(k2p) ? -1 : 1;
 
-	return hfs_strcmp(key1->cat.CName.name, key1->cat.CName.len,
-			  key2->cat.CName.name, key2->cat.CName.len);
+	if (key1->cat.CName.len > HFS_NAMELEN ||
+	    key2->cat.CName.len > HFS_NAMELEN)
+		pr_err_ratelimited("corrupted catalog key, run fsck.hfs\n");
+
+	len1 = min_t(unsigned int, key1->cat.CName.len, HFS_NAMELEN);
+	len2 = min_t(unsigned int, key2->cat.CName.len, HFS_NAMELEN);
+	return hfs_strcmp(key1->cat.CName.name, len1,
+			  key2->cat.CName.name, len2);
 }
 
 static int hfs_cat_validate_found_cnid(struct hfs_find_data *fd, u32 cnid)
-- 
2.43.0

