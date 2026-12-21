Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839559;
	b=siM3XVGGE+Y6o0NJ8q+asX7jRFxABJQFJUdDlDdpvshRbY9UOwaTljdrZ+btt72KL9IQ
	 T7nNqnw1RDlH/M+3BxgHRHUniXt7fRaZoevMfJIHpqU32zTl0hMtu+ddt1xWyCBCa1t8J
	 31g6EA/ZoxOOwGBOUYfn74n5tTXpxDOOaacW2kXyx/xA5CzURh1KKXUanqOo+J4QvElva
	 vcu2otsNS7llBRKU7Vye3hfYQqoBhBzbm36jepbOuKObf0FaxXnKn/HlgXWgSU9mtZQIW
	 a7SyXe58PbW1340RtzZzed7kFmaZ008X710AzrAVyAaxn7YTiTXCK2fg2f3JjTUm9CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xBCvaQmNEF83sD0TOUiwzaLATrHE1cBM7HYVZE46/Fk=;
	b=YkArkMqquE+WvuslakZPCMNAOaHLgjnOMHtBvQX154PmuCK04be8X09QNIh3UFA/NmTp
	 W660ZKwctXC1q9SpuDE3cxY4FiuGFs5kusVY4SzvQVzk05T/DvyvWsWMkrmYZiEFl3NjC
	 +ftO1m0tmJF9SQXsQbD86uox633f7wrB5433udnb4xWE280Fj/q7njx2iOzfYt6loOMO6
	 m4lis7FJZwDaFEzQTC4ffBRxGuZtqB8jxIbkvEmTvzYIg6z3h17jRXDLS4uh95Ch5u8ZL
	 aInbiUt1WfPghbsU6tXVWEYCudl7Np0TY5jYWeWor9kd43v3UR0FueF2rbQxBYVAGvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=WqTbyZan;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60F4B606AA74
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:52:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60F4B606AA74
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=WqTbyZan
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so683615f8f.1
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:52:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839558; x=1798444358; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xBCvaQmNEF83sD0TOUiwzaLATrHE1cBM7HYVZE46/Fk=;
        b=WqTbyZanCvOCm6KAJov5rl2gmVpZNp4T3CUVlDx6xcl5vuekGct022TEm4+GwcxIXA
         IuI/IoYLaqKijCaShoIQ3CVG13kFPytJaSoRPv0vOlf5AwFN+DSe9SqEVWZfNdsYWhkA
         n2OAVEdsrR+PQwc4y/Y0wn6eit7Sy+vIqFkHQ1X4LH6aEKwdqu1DO10XtNyJ3Y/zxASP
         cuagfbQKvcBFdexm/EPcz/fDUqZ9Qq+gXlxjzC7RPGWfu/W62S7tUe/+EEPPdSP5LpQ8
         9mkrV1dNYqIRmBVtWDTD3z5Gx0WidmR9gAN/mLAJpBFDkhcvs2IGDxC5s60nn6zOeHcY
         900w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839558; x=1798444358;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xBCvaQmNEF83sD0TOUiwzaLATrHE1cBM7HYVZE46/Fk=;
        b=CSLqrLrVtTkxbKDo4HNqb3QumKVdv4kPeKMjkoXj3y71a471qjaZPRljlUqi7lrCzt
         sTFy4CcLr8a9rlbK+9kgr37X4DuUFN5aAV7CbfRNUfMDHoI2f1/GcDa4Xb44LafuHP68
         OCEed7A9/KZIUZ/ysUSxv9KKOBQhrDkv5fafldZprxd65ElaV0p1AWBBl2AsMNNAfj+k
         Hp33t1zdSSssGMhj6ZBEHnot2vKR50Ozw1/MulPNHYGWZa1Ff21uUCjLPcFkOfhm07mj
         EJxW2WYvjTbdFpvFoI1OBWGZq6IyC0IV56pUTSjM3Yw6mx6rmBREdhntSAUztRZzj1ef
         paOQ==
X-Forwarded-Encrypted: i=1; AL+hErFbOJ3xDKPZUUQJIn/dRG28L0dl3qxQLKopdjtjUWwXjrVSxhcfCUs6MIV7E/vUs4gkc2a23Mo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVISauq8pg4nLkKcuZB+aJVHxXQDnCH0ifpPWUu4ZqDvu3qnl0
	Eky02CJM/J/7PeQT24QJ6niNS1JgfeZbfmaFzSfoNMK9d6tpbx4xxZgvKOJ9TN8VQrs=
X-Gm-Gg: AZFdTZeh88yNDZQkaNCp/DtaHY3nCwmi14ua4cmtvfWWMoZmQw45VSnHT49FnLwDhfm
	t0WCFXdwgVgqdS33Z6xlY6DY/GZLIkohY2e1SBeSRkCgO3CCxrEQxqwsOiN92J95UTa1cNmofrP
	i1JUyEndoVzc2y4t7F2h305A0T4kN9wSWKz38U23Y+Z/BBrQnUgcd9HWtv3dBtrvlg5QsehyLQO
	y3ldObd8rG3UB6gOXPK3RMTQf/bhVeEfVeDr7xJI7B468U1gTSnTM6j9yH8FdPdhYqG+QGAVyQh
	LYNODiEuW8GlVwoB5YqCiE2fazdehd2J/4lRQRWvmBos9yNO2ss9ProjS4YOh9Tq881iYRpHjp8
	pGBj7dgLYOCUFjJ+gGD9b0SP+G6nDmk6qrYoTMV8a9neYAGqLZXrUcP5Hvp5BvvdU03bMQOY8Ii
	my4rzQ2+iEPDKSs8SQVxET0rJNuSKgHlJHCzMCzXy9oqy9mZETkBvRJeATaC4swa7C029vkwmIn
	rDMfkNLOSSVmiZeEPSeTW9DPr37TYj07PccIyiVACxaW0QoUKvrLRbD9NQY7O8Gc2XABrL+UAMd
	bOh3lIK5y9dj5poRAb/Vme07Kex/fJUnDG//pz4OwFqUDc0gxkpzxtmZc540F7HOKCjjurwF8Br
	ip3N3vwR+j7Wpx6M1pgHvapvGfDKJwL82uV/8mLVhwagb9y7qEQ==
X-Received: by 2002:a05:6000:2305:b0:4d1:73e9:44c2 with SMTP id ffacd0b85a97d-4eee3f6ee8emr9798739f8f.54.1797839557824;
        Sun, 20 Dec 2026 23:52:37 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:37 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 17/64] ceph: don't wait for I_NEW inodes in readdir prepopulation
Date: Mon, 21 Dec 2026 08:51:22 +0100
Message-ID: <20261221075220.308494-18-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221075220.308494-1-max.kellermann@ionos.com>
References: <20261221075220.308494-1-max.kellermann@ionos.com>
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

Since commit bca9fc14c70f ("ceph: when filling trace, call
ceph_get_inode outside of mutexes"), handle_reply() instantiates the
target inode before taking s_mutex and snap_rwsem, and keeps it I_NEW
until ceph_fill_trace().  On the way, handle_reply() may take
snap_rwsem for writing to update the snap trace.

ceph_readdir_prepopulate() and readdir_prepopulate_inodes_only() run
in handle_reply() with snap_rwsem held for reading, and get the inode
of each entry with ceph_get_inode(), which waits for I_NEW.  If an
entry is the target inode of a reply from another MDS, both workers
deadlock, and other MDS workers that need snap_rwsem then block.

Get the entry inodes without waiting, and skip an entry whose inode
is being instantiated or freed elsewhere, as for the security xattr
deadlock; ceph_readdir_prepopulate() drops its dentry so that it is
looked up again.  A new inode is inserted with iget5_locked() and a
compare function that matches nothing, so that it never waits; the
insertion is refused if a matching inode exists.

Fixes: bca9fc14c70f ("ceph: when filling trace, call ceph_get_inode outside of mutexes")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/inode.c | 62 +++++++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 60 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index 6c0cf7e57fd1..9992d144a814 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -220,6 +220,55 @@ struct inode *ceph_find_inode_nowait(struct super_block *sb,
 				 ceph_inode_match_nowait, &vino);
 }
 
+struct ceph_ino_nowait {
+	struct ceph_vino vino;
+	bool found;
+};
+
+/* Matches nothing, so that nothing waits, but notes a matching inode */
+static int ceph_ino_compare_none(struct inode *inode, void *data)
+{
+	struct ceph_ino_nowait *m = data;
+
+	if (ceph_ino_compare(inode, &m->vino))
+		m->found = true;
+	return 0;
+}
+
+/* Refuses to insert a second inode */
+static int ceph_set_ino_nowait(struct inode *inode, void *data)
+{
+	struct ceph_ino_nowait *m = data;
+
+	if (m->found)
+		return -EEXIST;
+	return ceph_set_ino_cb(inode, &m->vino);
+}
+
+/*
+ * Like ceph_get_inode() without a new inode, but returns NULL instead of
+ * waiting for an inode that is being instantiated or freed.
+ */
+static struct inode *ceph_get_inode_nowait(struct super_block *sb,
+					   struct ceph_vino vino)
+{
+	struct ceph_ino_nowait m = { .vino = vino };
+	struct inode *inode;
+
+	if (ceph_vino_is_reserved(vino))
+		return ERR_PTR(-EREMOTEIO);
+
+	inode = ceph_find_inode_nowait(sb, vino);
+	if (inode)
+		return inode;
+
+	inode = iget5_locked(sb, (unsigned long)vino.ino,
+			     ceph_ino_compare_none, ceph_set_ino_nowait, &m);
+	if (!inode)
+		return m.found ? NULL : ERR_PTR(-ENOMEM);
+	return inode;
+}
+
 /**
  * ceph_get_inode - find or create/hash a new inode
  * @sb: superblock to search and allocate in
@@ -2072,7 +2121,10 @@ static int readdir_prepopulate_inodes_only(struct ceph_mds_request *req,
 		vino.ino = le64_to_cpu(rde->inode.in->ino);
 		vino.snap = le64_to_cpu(rde->inode.in->snapid);
 
-		in = ceph_get_inode(req->r_dentry->d_sb, vino, NULL);
+		in = ceph_get_inode_nowait(req->r_dentry->d_sb, vino);
+		/* being instantiated or freed elsewhere */
+		if (!in)
+			continue;
 		if (IS_ERR(in)) {
 			err = PTR_ERR(in);
 			doutc(cl, "badness got %d\n", err);
@@ -2279,7 +2331,13 @@ int ceph_readdir_prepopulate(struct ceph_mds_request *req,
 		if (d_really_is_positive(dn)) {
 			in = d_inode(dn);
 		} else {
-			in = ceph_get_inode(parent->d_sb, tvino, NULL);
+			in = ceph_get_inode_nowait(parent->d_sb, tvino);
+			if (!in) {
+				/* being instantiated or freed elsewhere */
+				d_drop(dn);
+				skipped++;
+				goto next_item;
+			}
 			if (IS_ERR(in)) {
 				doutc(cl, "new_inode badness\n");
 				d_lookup_done(dn);
-- 
2.53.0

