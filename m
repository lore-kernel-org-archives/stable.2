Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797629401;
	b=UaENaJRsz2Nbq8phDbA2JIqujQ54+p6t4UTVWW2BuNwd56b2JxyfhHXwu/5wSwH27lLV
	 55XcE/ykDg7/PzMBLmrUvDBCyTRosyNHE34yyPmLJfh11HKkOydRKtjGBAvM6L9hQSX2z
	 K5p8mv6Nn0uVRssOseBHIuqSyXBEGJcRsiMpIHaNVNlS3DB82jDJgJ5kFFOYlR3vhqBc1
	 CmaA7XZxxTBqQtfF7M0ZqBsDLMVkx6EP3JuHlrSNin0vy+8PkPOeJ/pu5X7swIdrJ0DuN
	 v3Lwh/0vVAPH6v7peuDpb3He9DBJXhLcqDQj7C50a0Qu84vZHrt2LGpr10ZQzWfWh2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797629401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fmRXeV0OHpcqpLf3u2aAsyIvA+uciW+tY9VwWVMCmsI=;
	b=EuALqAC5qYhUbjGxMbm085B15bLGszGjfTHwwAqaSpcpsAoVYFQ4Kp3mfzxot7W2DF9j
	 OKG37nu18P99kX8pQ6aJCJaULNbJ/r/O9oVu6FAREAy0y93bFdW0dl+XGXxf05gJhm1Yz
	 gL2xOxmbECE+u9rhaxHHEEEDH9RwzfzrEd0UbCsrpv1n6YPrGYFhjlNp3EnwJQce0nKQA
	 Tk4HiO5uQ+7E5lpBcmKeGqp963SQYFOqDLpcKciWaX6k6tkoxJUwdKHdqKv0TsSQSRby1
	 kYFxbw/RlvYpLt8uEsF72T/lFMgH/kwnsfAff2TMs78jhYMc5MVKPgUqsZdPeaEMWZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sEG5RYu4;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BC3C606A32E
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 21:30:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BC3C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sEG5RYu4
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ee4098b973so325221f8f.2
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 13:30:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797629400; x=1798234200; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fmRXeV0OHpcqpLf3u2aAsyIvA+uciW+tY9VwWVMCmsI=;
        b=sEG5RYu4p3pIWB3Fsy1pwLyIdRTMu0l+/TJyNMUCvYJRSIwIu9K9yUGpUkZFTxIYRR
         3edkq0qFGQbYfzCG/mNGMjNsVSaG5dDYVOLns+8VY4la0Ie4ZjgcLkfihhZDXSv28lvo
         TEiMoW94uZiaCT2hxlRSRDx6aoBJYH1Az2OP24KrKHvk7CV8z6l029mCiOF0XYDEa42g
         gOfWnzxGDu/LN8+emwrNjzEd4RMmKuHAizj36TXBF3kqQCUmEIkUdPhoXt+m2j7kSiOp
         ReTfDikc/Q+YsBH/rzFXBlG8kPtJvIL8QHKkqAqgUUfGKvNRuplmCs+yW9ej/Y4wp6ll
         dcyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797629400; x=1798234200;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fmRXeV0OHpcqpLf3u2aAsyIvA+uciW+tY9VwWVMCmsI=;
        b=wEW6Upjb8SVjmIlpIalc4dMFSKhi3JvOlfBctGbaH18BrUYFSx8CgcjW+fIPO7GqbH
         RtxQHD9uIbObRRp9RA2QvBcMpJaKULUmwqEL6JGA4+0NCKm4e3348uXPHsUH4iRoV/3Y
         yDZBjGXQYXqC29qUsvFi6kg+QOloByGAc1EaT3xL0T4uk5MjkwNKNhiFUV0uueAA+qFe
         a+2bt9DRaHSR7CInHCXjX9XnsjTvKH6IW1mOYTZlDqYPHaGeh1kK/SgBeOBUiqYTX78y
         WOGGRIotI6JAntLvQNyySne/UQhsz2KnQbT2agznVOJyyrb2poyTRfR+PdwdqrYRQXZK
         s1mQ==
X-Forwarded-Encrypted: i=1; AL+hErEzrDTUGvTB9W1B4LgnKP2qRy3XsrayvSmZh0d2qTNjfJ9eidJ+lPkVf6DzOdRUjQWIKv8kUtM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvOaQnKnjyNk/NW8+GasfLAuy3WehZ//1kjyzsd+HE8buaEwed
	3id/OcGQdZJPl279tkun52A4wPNMgpx9aVHbxmi/7r3cm1kTZIvOSfM=
X-Gm-Gg: AZFdTZeWnJCRJn6IrE77zBkddTo46ipJwDqWHDsxqnVtAgqmOL1SjKqg/FmitjHtFY9
	Igq5luVrimxF07uxhYffVWjoq3xfOsFgFwzRANPBAS0alEiIysX0DJkm/kEbBNtihsVNswpFYD+
	KGp0ERxqisohHJd3xjF0H2NBhoC6DxXYm3bageeHDWD3CrSODbtgHduTmTcvFxp4mcI+TqkcpMF
	OKDV6xn5DG71ey60dTDFigrnE+MPB0HeS6UWcwrW6CUfaPHLbDv55QI75+2s/zsBGTZg8vW7Ruv
	H43cB5Ux886XgGSEjIJ2ccihjTkoNwN1BOT/JC9mntNt9sh8tCNPj5vuDDFZQOH7i45wEYobC7A
	7o/rOLV5lcOzpyAEYg2VYLomGO0W/4Oc+9KHGxZGrkVRKoN2aYcaWRnlj/DrB1h8nkLMqzz79uX
	9T7eHjEylfTkJKzQPf5FWr2WBhATQStAwj9CjTMUyVf9vr9tAnd42pOsMbRe1el7YAFiaqoru5Q
	fhosJImdGOpbvF8tHV1LZpCdX/u6DN2JYLZBszc18xJM5yDCGugEzKrKutzcgVsoW9mQwSx63ZZ
	mQDIBkSQOuhlJPUKEmkwEfHTJWwADluMCR6V
X-Received: by 2002:a05:6000:26d0:b0:4ec:b7a9:efa5 with SMTP id ffacd0b85a97d-4ecb7a9efccmr10445866f8f.23.1797629399761;
        Fri, 18 Dec 2026 13:29:59 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327e5fsm21886718f8f.38.2026.12.18.13.29.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 13:29:59 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: David Woodhouse <dwmw2@infradead.org>,
	Richard Weinberger <richard@nod.at>
Cc: KaiGai Kohei <kaigai@ak.jp.nec.com>,
	Md Haris Iqbal <haris.iqbal@linux.dev>,
	linux-mtd@lists.infradead.org,
	stable@vger.kernel.org,
	syzbot+44664704c1494ad5f7a0@syzkaller.appspotmail.com,
	tristan@talencesecurity.com
Subject: [PATCH v7] jffs2: skip inode cache deletion when xattr refs are present
Date: Fri, 18 Dec 2026 21:29:50 +0000
Message-ID: <20261218212950.2970754-1-tristmd@gmail.com>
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

Add a jffs2_ic_has_xrefs() helper that reads ic->xref with READ_ONCE() when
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
Changes in v7:
 - Use READ_ONCE() for the ic->xref read in jffs2_ic_has_xrefs(),
   which runs outside c->xattr_sem (sashiko-bot).

Changes in v6:
 - Clarify commit message: name the nodes == ic condition under which
   jffs2_del_ino_cache() is reached (Haris Iqbal).
 - Collect Reviewed-by and Tested-by tags (Haris Iqbal).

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
 - Dropped patches 1/3 and 3/3 from the original series; this is a
   standalone single patch replacing the entire series.

Changes in v3:
 - Replace BUG_ON with jffs2_xattr_free_inode() call (v2 downgrade to
   WARN still triggered syzbot).

Changes in v2:
 - Downgrade BUG_ON to WARN_ON_ONCE (dropped in v3).
 fs/jffs2/readinode.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/fs/jffs2/readinode.c b/fs/jffs2/readinode.c
index 1caabff9dc910..dbc744aeaeb1a 100644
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
+	return READ_ONCE(ic->xref);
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

