Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796589478;
	b=z3Nk1uu3sAjhO9iytbTehME9G6fe423xkautyeeyz/h1R9ygsZU+R+220IRFeXeZGHQd
	 GVOjBd60K+2GGU7eI0QFUYc193wJXTFemRpBNv6k7q497GluGkGNWzylZit4t7FfiaaIc
	 B1GIBH+7o8dj3xtF/3BkuBmb6rxUXUduBLMnfojpOGM9QfUIpTxgFgr+1ByNSHquFXKZ+
	 whv5Ns76+GNGhk55ahtdYtmk4FuwgFfT9orN+MuwLW+/cMELNvUnWcBpXliw5JFaM2a+t
	 YUQkEFlaf7y76D4KtbzuY6XNalyqHKbZMDYo8k4NDre+JgOXXjrZrBpKVx4RovhCsMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796589478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gWkxCSRtbrTkMY/EPM1Chzm/DwDntiymX/yXto0U6fo=;
	b=oTYTrJ/zHBTJ5TZuntxeqWSC53BxSONzN6nK39jBGx6yQ7SJj68dT4jjXVxKDFOWsSbS
	 LYxE7V8CDc0F1/QtKBCLnVpMXb5u5nFI7re01mEHBxMcNipFeIhYYgC8/J2us6nn/p+GG
	 yN1z/Vp4BdWzuo1JQfen4gB0C3rmBoXlZZP2yKhfZxPcwN153w6ktCyUu943Kzenof+DS
	 iigau5NMJfWuaWGfUvv/jSkoBSIRC1+z0XZVzc9LrDmITiS/sSOku8etuAPknXPQb2g/G
	 igfYeptN4TrqDdvZ0c26zdi1P9TN6CTcRUkwnIVJTvBbgtzZBHT5vSQ1JsQTyo+7yHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nyl7sH2K;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1DD5606A31F
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 20:37:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1DD5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nyl7sH2K
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so1592083f8f.1
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 12:37:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796589476; x=1797194276; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gWkxCSRtbrTkMY/EPM1Chzm/DwDntiymX/yXto0U6fo=;
        b=nyl7sH2KYdpEXU/LQ30hGdTRf9ogueT9Iz6PxBNIqDub1ceoYKBJhPLCVFIQ7MfLNu
         jBujnHJgpgswacWJUvQpXWzRNv5c611TTnZ72yDfK2QzTwry+519EOt/icdHl59CDRnR
         ZDFOoZ+ychG/AY8XkyVM6cmi0xmzYrKyA9ATLoL4FCb3UxsOji4achWHVYaIkIXeY4cC
         lfUrV0JqstSevj6A5tCOqJeVEyDjdCaJwTi8BKkyn40gGLld4bWADMKYErYe5O39iGPi
         9yk3RJOJbAZR+JaVK94IRYpfyNf+iHHHFfhroZDeHknmj7kdvUR+F/zuhKoijooabiyH
         qN3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796589476; x=1797194276;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gWkxCSRtbrTkMY/EPM1Chzm/DwDntiymX/yXto0U6fo=;
        b=RSBWizkp3zbtl7Nl8xeIMTpZKdClYhkKyVgQ0ZI26SfVMAhQilI+dWDNnKTN+nkFoQ
         yHUVWfD8CYF5gYVdLnVAyqz0YqG9bdkjtySFejNejF9DPq+2zm4iItmTHJtii0rn7MiA
         szKlnP6BmDVKuMZIYWQOqGjoF+tSM4LZi03o/SSmlDrZsWu7rpth0okd/a8WCNVPUYbP
         sWwfryKUoT9YjTzPnyRiauB/aVcjxs+y/zAFXppxXqkCSpgM8Rq9/rKO6xzFyuQZkKbA
         VNHqIYlLBxYrI0QsKVJ1nLBlFpRvMPzLeZJiYJuJJBClLBfxPF63d0eleVnIi24lG6Xh
         ehug==
X-Forwarded-Encrypted: i=1; AL+hErH1JSVwS50k9Q08lBVOP2UO/u1fKAQT5froTGs8J7o+Z/Fxt+M534Q3ZHwG6lu0lIkklJqxAYA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGzrk7StcxITFe50Oq/auXADlDVW4xL4JcWCw87+ewR4UTcaPd4
	wTMNcnKKR3yJAzDcvSJydJbdI2/OFGhTImHoPqnTluGCduh4Bsj4k8I=
X-Gm-Gg: AZFdTZceQVp8Nn9gJLXADnFgoIjDq7tJ4S/yCvMuOmbX8xglQn6Vcx5vOxE4DC/vSf7
	K2LNtx5Vj22apgfB5g5++aevC7QqGuGoHaH3mYhw0PSRXNgdJjEIc5R7UkZKOHA4CrriZIGATxm
	1yUTujrkc/iCtJRLF8Et7cDjejixGUvZnmYufNskslfiovwJcl9kKM6qyzxCfJ21JGU4kN1XpvD
	b287a1RzT8Tlo9+QvW91jYjuxiOdkHAZjfaUUhQCaUDai/0VWdkVJGcoDVzjKgfQ8JV8E9LiKK4
	S85/kUGTipJ+zkkvsqVjGq0TjPdsv+etYiM6d16ZQahtCDYhIm+9YMyAk9ax01sL6T6CxH38Ke8
	T/4jzQwSRhje6gJ/RxT3HCUo+anNreCJFDZyElw/Zqf/8gAalj7Q8ig+5EbUKO4oofgx5atrcIM
	ANgAhnus3WARjX2cxD4BxERsDs6X8KsR74bn2s9S+j1EjKgk045f8iLCl3EwRZVV9MVYDWRyCuR
	RojsXgItjQ7EOTFjBxK7yGNmno7Hav16RiQciBn7Cf/NhN4riL5r0TfBG89gZmYvid1Wi5zQH1G
	HTulSLHzpVZOZIGVyv9Vu5iW4wMeUYLXPvmg
X-Received: by 2002:a05:6000:2f87:b0:490:71a7:6f51 with SMTP id ffacd0b85a97d-4d1ea5a8a51mr16275197f8f.45.1796589475809;
        Sun, 06 Dec 2026 12:37:55 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435dbccsm20098173f8f.47.2026.12.06.12.37.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 12:37:55 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: David Woodhouse <dwmw2@infradead.org>,
	Richard Weinberger <richard@nod.at>
Cc: KaiGai Kohei <kaigai@ak.jp.nec.com>,
	linux-mtd@lists.infradead.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>,
	syzbot+44664704c1494ad5f7a0@syzkaller.appspotmail.com
Subject: [PATCH v5] jffs2: skip inode cache deletion when xattr refs are present
Date: Sun,  6 Dec 2026 20:37:46 +0000
Message-ID: <20261206203746.3410073-1-tristmd@gmail.com>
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

jffs2_del_ino_cache() triggers BUG_ON(old->xref) when an inode cache
entry still has xattr references.  This can happen during unmount:
generic_shutdown_super() calls evict_inodes() before put_super(), but
jffs2_evict_inode -> jffs2_do_clear_inode -> jffs2_xattr_delete_inode
only clears xrefs when pino_nlink == 0.  For inodes with nlink > 0
at unmount time, xrefs survive past eviction, and the subsequent
jffs2_del_ino_cache() hits the BUG_ON.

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
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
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

