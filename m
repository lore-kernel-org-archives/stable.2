Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596745;
	b=onDVpHuWMv3eQfjXAcaO97k7zcBytTxE5tqAZluZGJy3F0gQrO7YZ18QYvj7zN6NjXj0
	 hppBx80Q1TCZvGGsyDYV8VinBPeIXO+poZA4C/ppLDDYPqp2O6r9NNhkbOnZsZOUFtsFX
	 bFkBp1C/xN5gH/tSi4b5m6FEL6oXdzY55T2xzU6L3momxMf2B//2ZjJpL3d97XcsqitxO
	 YBCcpobx6ixN3+ThJo3yJSOnUFbm+FFdPqKMfAmLaqCAkfPlJ2FwmX+03JYypQCcwFBqn
	 SeRmNwTbRbfJtasoPpq2uK+lk50+EKReISGD3j91sn0gFAzWXjbedNrW9Y6UckhTRTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=26pe11AzMSlHjkX9l0CK1Rn80SetwH/xZ1v89PADpUU=;
	b=K2E/DsA9seWWyILz/gZWoed0cru4Ff3ZaLrzrSHQr7vfJduyCx5K6n4Wo50S/cMei2gU
	 eKs/YgAavaZxtCTzpR+bOeC2e8pCwnXIzneAEazHyW7qYHYXQqjlE6Sobo5JBRdROa1sR
	 48kPhyX/SavlqUQ3RgynJWOsYuh126fTD66w9wd5zVKqt2FV4lZLLt/FlocnPftrC5sV7
	 oX2ToC+bZoM/J5KA3eKpZubQrOcDHFksWbbCP+qZ8mhV19B6hNyrtB0SYFhHKbbI+NUgw
	 RmqE3sBuz0lvYdeRKJRdre+RPr8C1LQNsSUrs9JHHYKe9Fm5qcUxCACRYlADMgP2ZLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=XZJUDOMV;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7972F60A6F45
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:25:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7972F60A6F45
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=XZJUDOMV
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so15387245e9.3
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:25:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596744; x=1798201544; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=26pe11AzMSlHjkX9l0CK1Rn80SetwH/xZ1v89PADpUU=;
        b=XZJUDOMVVEF5thxVv07LnEEllyJ5Z8lck36ylGOfH9umDd7p9PZQ4F4YeQ057DaxVJ
         IMgpexjY5Hpeta6jiqsrRhcOdFb/D/cUEn7AODTi51KRNv8awbidejrzkMuF5NwhmH9N
         CG6uDizzxZvi0OQvKqLLX7N8vkDXnTmoAJlrWiVlQ4Xp/q355/5ScLTqxR1cEI5aTqTO
         ZylNI+mg3ARotDvnSYMn0hfb4tS6dsGX+Vwc5DO5xo4s2U5jYwLqfYNp+jZIOIQt7Fya
         xIdi8K8m2jNg4jsELMr9lfmhtklIAYfHu9S4BqHaPID9g+9rMp9ZLlllW5d3m8N2bLLi
         lzVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596744; x=1798201544;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=26pe11AzMSlHjkX9l0CK1Rn80SetwH/xZ1v89PADpUU=;
        b=mHua7qvesHN+aU65Y73Hbnhsln8Nvmy+0cKmtgzgDTqgtnCvLfMscakUOmqqy9z9Vt
         5gFIO1B/x5+9oJOrYW6c0dbtvHEceftKkgCT8yOu+sNXeixadHsJg+jjzQxJ2W6QL3uj
         tU3ugfP8DsD1Fhr07eR+BVmBIAysvyNQjd7bxZXWOaVtXiAeG1nOdy8MqbRoC7VG1hDN
         WV1PlDrbRg0hT8tMvtdsKnl+CVXeM76oMrRQHYtBsZiRAL7Ts0HGmDFwCgLhsgfn7SiY
         OM5cAluqwBrZR8khnnOyve6i18Wr34Kyb4MLR1e8MrlJDIwhPql+15aLzCeGUjweL/WQ
         YPQg==
X-Forwarded-Encrypted: i=1; AL+hErEK2/N4ChBnc1e7OF1lv0pecAo3jk9GOenUoacdhk/o4pNHaH6Cs7HAlbNNUEUlcszhX/1ykAo=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8If0JUsrYVMxPZWMCUCrlef3iiq1t2nPQBg7rfG5/4cUgGVlW
	fgP67c8LozBUSK+ghLO5FlIe+Ir/enn9nxo5AER7TjHb3BMXt4AQm0izY5lqrQ513JU=
X-Gm-Gg: AZFdTZdRZmHNZgOElSgZ9o2zeAYgP6b/Cy07xNoFEVGO6te2vHV0hystwsmq6XonyKe
	vIp1lQSAC5r3N2rloVGputa1gYrs9ZHj9QhXgfWIdhApOA1O3Dls7P3XTfJAjnLQngP64wjuUyX
	Yc6XFvWYzvKeEl0YONByRz4N24yl4vZndxNOjkllJNMWPaJfna51+6gi7HKNp86PXl5sObQUr8E
	ZCAKqu6k//S9CJkhKUiPEPtDKtDr4LGBeqZFcQTnxlwkVFSXiC4xoNFeTn87mHCj4fhi9ru/eIM
	DDryM+G5RIFZ8VuydczkTblnn6pSISAvTo79UmCwGbd+EdkrLqCEJpxxb7zsvXbueNxPKXXBqHd
	9fglLFILkgyyMvFjWThlc5FT+6SC56hYJR5W8aXjKTMH9eZEpWFVHDSYruPCMxt0UzUeDdGmOvM
	J++onGZ6xEZV+XqEGT0khvfR3Q1/id6IVcLEw35lYAP+5kcRujlRO6/+kmflsOS0uWF3J1z2xeT
	2x+DzgnN85vgsC1cTbE1BOVpXqJySfHodrWddIuYi4nOPKAOS76iI+n8wK8Ommat/LWDoB6D3fX
	S1cs0PKtmtdXliRVAdXzdYZUzPDxMMyK4Xrgy/zd7HJJ/ekRooc8jWEfgb2W4VdNaI/bWtjwLiM
	Yw2GdXn2S5KfS+a2PoCqpmQJANG/It3cEmM0wOQTiJbbl2aHRN24=
X-Received: by 2002:a05:600c:8b09:b0:4a6:eca1:7d5c with SMTP id 5b1f17b1804b1-4bd9e0dc0cdmr88794915e9.32.1797596743877;
        Fri, 18 Dec 2026 04:25:43 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:43 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 14/51] ceph: don't wait for I_NEW inodes in readdir prepopulation
Date: Fri, 18 Dec 2026 13:24:48 +0100
Message-ID: <20261218122526.3429257-15-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218122526.3429257-1-max.kellermann@ionos.com>
References: <20261218122526.3429257-1-max.kellermann@ionos.com>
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
deadlock; ceph_readdir_prepopulate() drops its dentry, so it is looked
up again.  If no instantiated inode is found, create one with
iget5_locked(), whose compare function matches nothing, so that it
does not wait for any inode, and refuse the insertion if it came
across a matching inode.

Fixes: bca9fc14c70f ("ceph: when filling trace, call ceph_get_inode outside of mutexes")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/inode.c | 62 +++++++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 60 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index b50a99f30c15..f995d17f1c08 100644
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
@@ -2079,7 +2128,10 @@ static int readdir_prepopulate_inodes_only(struct ceph_mds_request *req,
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
@@ -2286,7 +2338,13 @@ int ceph_readdir_prepopulate(struct ceph_mds_request *req,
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

