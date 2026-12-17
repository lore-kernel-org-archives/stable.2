Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797475295;
	b=He/EeOZ6uudBuhdoUH2aHWftm2iN4fcairtYxnV7DKT0qpnZ+6SiV99zHwfUVA9ipMn/
	 tnH5/uw64nKQG71Rs+t3A9qzuHRR78GkqrbIPpd+urWcs4Aa5jZJzrTcIdMoFsXstA5aF
	 sIBXRC7jKCTQJO1r/hSBGDsL5kfpMsEOtdEoy8fCvTuJIycQTsJTJguOS0UMI6qNG70bn
	 aguW53m4IrN2kZOGRPxpw0DSNJjDVGz61Mr5OZIRPzaogh80LjqcprFmjtug+1YgQarCw
	 4GZVtUU7ULymf5MnMxWO29x+uJYAso1ACV/EvdjpvKQhCriYGHts9dMhfF8IIlBtkMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797475295;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ouYf79D9nUbEFDJPmmFvlCPoxcChkkgddbdcGPuO8TY=;
	b=Xx0FUSCuMOCzWT9lzvv5infQw2BigJJRJ0JozPy1Hl2atiyN2HdweIWw0jk4Ij0l8XYf
	 LPnvczlHEhVFy5pyVFrr14xJm65W/nWufpAgmE5oN/qE6ejWdWtOEJ9Rqlq8IyQCg36Np
	 lVJVOx0J4e3RNDBJX0QYG2s1IVWbvHbK183yfEvZ8TnB6/TOKqvXCweyRJN19eWOjsdvI
	 uzdvPSe6ZXWIZcn/5xotk+AfjmdhpIQi80/YI4UeOPXTTljJFoBd4bXAr5YxmOca/wc2o
	 EV6UxWWVLLzRKFAT+hsvG1GvmCduUxcHmB8w/8xSJrARStnr+kccabAWTh9xE3fa9Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JYgMQv5D;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D99B8606A320
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 02:41:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D99B8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JYgMQv5D
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-49412eb1474so103809f8f.3
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 18:41:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797475293; x=1798080093; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ouYf79D9nUbEFDJPmmFvlCPoxcChkkgddbdcGPuO8TY=;
        b=JYgMQv5DEjA/gOABrxSks9FPrdi9wbLZT1Jv7Jjc+6jiiA+TklIYJkoM5cujzGcLOk
         txZNZEl35C0njzmFp/3YBFv6vA6R1PXUc5EX2MGbFmjohFJ2MOqhkfmZmA/9NmQRm+cp
         8oOHXnUKltHsCTlMXjXubnxNrOkFAXa2sAFAK7hqxCqwA1L2CW1n19l1OeRfu5tcLJPI
         CGnHT02Yjk5PiIucqlB5ao+r5WHT3at8ZxipMVz3KzN0HRc3EwEFMgAgmrt7xDQfW2Co
         nSyMQ/Uh+Whytc2oo4OwnDpLbP8H/LMxNY8yBm9vmBby91Z10nBe5DRZ3DUMFmBpVPkN
         dJdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797475293; x=1798080093;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ouYf79D9nUbEFDJPmmFvlCPoxcChkkgddbdcGPuO8TY=;
        b=jGFm/zR7nzdaQdn9CjGCS0yTiHynQiX2UihiUArBQ6TdhfWvziyhnrtaDDO6C63TUA
         24oePsvgHdFDFWOp4YMijU38ITn3GDp5DVqctIOs44HCoFGGaKFe1l8GYThe4gpNAh2W
         Ecmhnxk4Oiscj6vJklqg4RODSrtou/xzxBOnVUxDBDu3b6HN11wYGe5FBzGtZl6WWFTQ
         /iqp7J3AXncVdo9O9vHHLovxqB7DjM+tK+P2Y5WA7QK/KzcLjFcclcAgX7EZWjC/UiCs
         DWhFUMGnGuRp6BBlnhEtvY9Hc8n4yCme8IL2CP5W8fiAnbiO+BSryvS3ESvkE5fxCnh4
         EP8Q==
X-Forwarded-Encrypted: i=1; AL+hErHJayLfscCgnAnFZE6UuefFnCiKRXMdJgUT32BBMohSy8BR4RBI6snha5ocd65ImoKui9OuGj8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEnS6atthNAHRlqXNEP8TXnnjHZUHhd3jjfN2ImpE59OEe43yqe
	pvdBnk7sU/80ylEZiD851KPEe/DuWluBQx3mHEoNpySfI+hn9Ghv0Xg=
X-Gm-Gg: AZFdTZdQcmyx6mUK/CnUVa/3EMoSK2AwLVFdTNAy2tQWxHR5zW/e1KExy010iWad1yr
	YSslgcgTuyeF0VUsMe3NMS/KdNKXJN2jIfttJp/qUjejjh7N9pKasFMfRMhX+9/ai9/s4CCauKe
	L/vue3JaSZ9pB8Gv8ZHHDxqS2OE7C4QbdKVH41raORyErKkEKxmVBm9ceCuG0ZlRMh71Pb/fnWG
	KS+Vc2ewZ03wMH9vvG7s5oDvILd8Lxuq1JUOtyYN9P6JtHBOuLbolVuKImTCGDqByqZjJmW7b4U
	gPc+0lnlQVxVi/CVRR+AwRd+TmaDmUBIoBfC43PX0kbyMRVbvLaeq3SmFLX54iElTyV1cWk4xLc
	2aGSfUB3gzq0eU+VbuPNTpz4wkez/kVF8lsVwuUQF/7J44AkvgyOViTaepSmtGtZwIu3lCwKOHX
	ivW9PgvGGoLeDXEomZPL6aSIoNsrkYuS+bxw8Cdne8iYIbvc76EEbDQPthvBOg8zXRPt/y9Cflr
	3pxoQN9Wnj/finBGef4YMwg2WLUYHufOwlpu7Zq5nCpM1Z5GUBpAKljAmzarxd7JhNAzLkV7RYK
	c6IGIz0drNzYDMV5BOVCvcUxo1rVZDGvkJjt
X-Received: by 2002:a05:6000:24c8:b0:488:7787:469d with SMTP id ffacd0b85a97d-4ec1cdfb29emr872799f8f.25.1797475293085;
        Wed, 16 Dec 2026 18:41:33 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm9242001f8f.28.2026.12.16.18.41.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 18:41:32 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: David Woodhouse <dwmw2@infradead.org>,
	Richard Weinberger <richard@nod.at>
Cc: KaiGai Kohei <kaigai@ak.jp.nec.com>,
	Md Haris Iqbal <haris.iqbal@linux.dev>,
	linux-mtd@lists.infradead.org,
	stable@vger.kernel.org,
	syzbot+44664704c1494ad5f7a0@syzkaller.appspotmail.com,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH v6] jffs2: skip inode cache deletion when xattr refs are present
Date: Thu, 17 Dec 2026 02:41:22 +0000
Message-ID: <20261217024122.3982295-1-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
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

From: Tristan Madani <tristan@talencesecurity.com>

jffs2_do_clear_inode() calls jffs2_del_ino_cache() when the inode
cache has exhausted its raw node refs (nodes == ic, the self-pointer
indicating no remaining nodes).  jffs2_del_ino_cache() then triggers
BUG_ON(old->xref) if the cache still has xattr references.

This condition occurs for inodes like the root of a freshly erased
filesystem that carry xattrs but have no data or metadata nodes of
their own; inodes that still have their own nodes skip the deletion
and unmount fine.

During unmount, generic_shutdown_super() calls evict_inodes() before
put_super(), but jffs2_evict_inode -> jffs2_do_clear_inode ->
jffs2_xattr_delete_inode only clears xrefs when pino_nlink == 0.
For inodes with nlink > 0 at unmount time, xrefs survive past eviction
and the subsequent jffs2_del_ino_cache() hits the BUG_ON.

Rather than freeing the xattr ref slabs at this point (which would leave
dangling raw_node_refs reachable by GC), skip the inode cache deletion
entirely when xrefs are still attached.  The inode cache and its xrefs
are then torn down together by jffs2_free_ino_caches() during
jffs2_put_super().

Add a jffs2_ic_has_xrefs() helper that checks ic->xref when
CONFIG_JFFS2_FS_XATTR is enabled, so the check compiles cleanly in
both xattr and non-xattr configurations.

Reported-by: syzbot+44664704c1494ad5f7a0@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=44664704c1494ad5f7a0
Suggested-by: Richard Weinberger <richard@nod.at>
Fixes: aa98d7cf59b5 ("[JFFS2][XATTR] XATTR support on JFFS2 (version. 5)")
Cc: stable@vger.kernel.org
Reviewed-by: Md Haris Iqbal <haris.iqbal@linux.dev>
Tested-by: Md Haris Iqbal <haris.iqbal@linux.dev>
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
Changes in v6:
- Clarify commit message: name the nodes == ic condition under which
  jffs2_del_ino_cache() is reached (Haris Iqbal).
- Collect Reviewed-by and Tested-by tags (Haris Iqbal).
- Code unchanged from v5.

Changes in v5:
- Instead of freeing xattr ref slabs (which leaves dangling raw_node_refs
  for GC), skip the inode cache deletion when xrefs are still attached
  and let jffs2_free_ino_caches() tear down both at unmount.  This avoids
  both the stale raw_node_ref issue and the sleeping-after-state-change
  race identified in v4 review (Richard Weinberger).

Changes in v4:
- Move jffs2_xattr_free_inode() call from jffs2_del_ino_cache() (which
  can be called under spinlock) to jffs2_do_clear_inode() (which holds
  only the inode mutex), avoiding sleeping-in-atomic (Richard Weinberger).
- Use Haris Iqbal approach of placing the call just before
  jffs2_del_ino_cache() inside the nodes-exhausted check (Haris Iqbal).
- Dropped patches 1/3 and 3/3 from the original series; this v4 is a
  standalone single patch replacing the entire series.

Changes in v3:
- Replace BUG_ON with jffs2_xattr_free_inode() call (v2 downgrade to
  WARN still triggered syzbot).

Changes in v2:
- Downgrade BUG_ON to WARN_ON_ONCE (dropped in v3).
 fs/jffs2/readinode.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/fs/jffs2/readinode.c b/fs/jffs2/readinode.c
index 1caabff9dc910..5516779270255 100644
--- a/fs/jffs2/readinode.c
+++ b/fs/jffs2/readinode.c
@@ -1410,6 +1410,20 @@ int jffs2_do_crccheck_inode(struct jffs2_sb_info *c, struct jffs2_inode_cache *i
 	return ret;
 }
 
+/*
+ * xrefs point to their inode cache and GC reaches them via the raw node
+ * refs, so an inode cache with xrefs has to stay until
+ * jffs2_free_ino_caches() tears down both.
+ */
+static bool jffs2_ic_has_xrefs(struct jffs2_inode_cache *ic)
+{
+#ifdef CONFIG_JFFS2_FS_XATTR
+	return ic->xref;
+#else
+	return false;
+#endif
+}
+
 void jffs2_do_clear_inode(struct jffs2_sb_info *c, struct jffs2_inode_info *f)
 {
 	struct jffs2_full_dirent *fd, *fds;
@@ -1439,7 +1453,8 @@ void jffs2_do_clear_inode(struct jffs2_sb_info *c, struct jffs2_inode_info *f)
 
 	if (f->inocache && f->inocache->state != INO_STATE_CHECKING) {
 		jffs2_set_inocache_state(c, f->inocache, INO_STATE_CHECKEDABSENT);
-		if (f->inocache->nodes == (void *)f->inocache)
+		if (f->inocache->nodes == (void *)f->inocache &&
+		    !jffs2_ic_has_xrefs(f->inocache))
 			jffs2_del_ino_cache(c, f->inocache);
 	}
 
-- 
2.47.3

