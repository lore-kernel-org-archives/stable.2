Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798870403;
	b=fdlg2ZkrDoRgSt3b6mWCL8HtpTVPJCGegoYnxhwM/ag04Qp9RT+26bdgN01DsR3KAKmO
	 fQE5KSPH/WwCUKxsa8vhGYVWa24jJU+TIoYXck8xo+SGNOqncrjdrJ+GnpnF1SEs90aer
	 lmjsPIvh9Ark9AdF5KXhQl8JqlyEWLyR6/zU5kopxCk2hRFJhtlC3X8hshakXXC83O9CV
	 aQeynn2YecIOG1RrOwJwi24r3+U7pPrDhTS0Oy357tNUpfA3CRbfkmMNQJRreVQ425Z95
	 qHMxSlzD4GkhZOyNczf/27gsm2nErzTFi8mEUzy7lXluOUbLakZAEDAL0RJuuDlC1ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798870403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KT/datcLCcjUUMaDd/KcOw+ZKPT60tFnNYp1tkcnVOg=;
	b=YGBAVWeiuyuXQuWZDYZ1AgBEk2fALgSFulP8Ujhg4Sgv1A6GyEU9Nqp3NY4mHKXXBCso
	 c/ODPJaJ85c/yBxM/qDpYGRaqwpgeXo35l2CK3fZuNpmkIO6vfY3HwVCmmuT3VKp+USJn
	 wE+lFf/tjqv42NXJ37Nm9YDrZ+ouAnuVTKiwTkjWdVViYFXCoHxR+KvmWOrH9hvPZwSOI
	 Jrft/jpXkgAETv9hJUjM5bOB5fMtSHhaEVCm/2DtROqtsHZCUgota0VPGOeHp4wO6F2U4
	 I3Q/Mo9cMywcHmzcB31IswWGDHLSxLN4QVXCn9LbU0BrCwUyAgSi5hgJJS8YMIutl/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M6gqxNue;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7832606A31F
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 06:13:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7832606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M6gqxNue
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8f226242cd5so590124b3a.3
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 22:13:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798870402; x=1799475202; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KT/datcLCcjUUMaDd/KcOw+ZKPT60tFnNYp1tkcnVOg=;
        b=M6gqxNueaQGDsHzbA+4LRmYKwtEMF+vvBTOyFUl+hpb5L+PsT5jpwpR7tb1ayzfxPm
         NUV4IDCtlOXWDUOuv1LDg28ZFIY971wT2WAFSaOUV1+8OP/S/Cukd+hqPzuXUVRk8i+R
         XVYyV677KCtk4jlrIpe6vwPLmwk8nJlxiim1ttPFn2bhi8XBDqtRLmXlpdsJmKBQXzBd
         N8SGDU8XXTgcDXVEIz/9SvisI4fiHMcSmQrNm9iD+7REvVBkgbyENWucS5qwASSXDrmb
         W1EfV9p6bf+2Rv9RJTFEKE5sTzmadLaTtpn97ZB6pFo0Xp4mpsx4gDYD7Rc19OK1CuDm
         /cIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798870402; x=1799475202;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KT/datcLCcjUUMaDd/KcOw+ZKPT60tFnNYp1tkcnVOg=;
        b=lcEXAtlvBUpDy73on0Lx5lXnvhpvzZK7X2CfAE2l31oIsyCiBgBX7HizoBDzkM+Fw0
         FWlg2g+xygB0BDSOCTogUGeF9A11Db3d31xyHbK5qA40PEYRpKDTa5UtvPcbLqre2E+W
         HEsxno/tjz8NfQcXUBltsUELlCnO2o+6GT7/Jf/tW05W4wM86d+lz33v21mNmTZu7PDc
         BUprmkFpvO5GU0h9U6/Ytz3eCem+xGwaHqagFScPR9CyOeqdXvZcfi80ROFl7A3d999g
         +1iXF2IoSkuatXD4a0upd+m12R7n3+kjEtM5BGMtd355d72mHT+Ar8pjb+/dnnoIQ/o3
         ds5w==
X-Forwarded-Encrypted: i=1; AL+hErGSLsrLaW8rsSiXDQvMwjtVkDi3MFVqhqGTleEIFhoiwEzS5RUn1kUUcKhKkw3Vzpw5SrwbmBY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQHZ4s2vjdkpThpl+m8G1pInM5CSwgGqZj4RVdiaDMAOuzYIra
	sbN86Jpk0WPGRdr+LgL3TndCYl2Alc3HBGUWTZAh3KOy2HzxxiBHGR67
X-Gm-Gg: AZFdTZcGc8ojWnxCqA4OWJbH+CIWxrMK1GYu0kYi3Ma9rOfLzWmiT2EupmZkfv1l+cw
	OQTdSOGaHTjpc92puHqCcUp4n5symeS5tScNvdeM+SswlR6SxYCZXZ28cwjwpPH/9rIYoo7vXly
	dIN+kVLVIKU9Er9e0le0sIgSDzd+tE1ldgd00EfR6ThFphjiBMdnzjsL6fDU6+jD2/PtqlKQd3M
	x/6EBD1CWcy4q/CiS9wxMTGCuUxapg9z+kQyoOSjwLrkPjlVH0gB3wUGptVXI6gzw1zy3qMDIcz
	2NP0qzVsj4hPq6euB1nNoAooc37yUVdIleG2yjGSYcxpN+SOewIJkXYiBdhrTUaZxJvHBgfLKAV
	4K3cmj9Ves/m0RlTpFkH3susxJF85CcHn83xhBonIcxcJWX9ZkXKW1s02YWZg9Rmb4CN0nHClyf
	enEZjfumLEC/1UFtzqWF12Mz9gbbCnSnJzlkQYnqRhMSjLw6D7VhKLgQYHyB1UXzyiKUbq0NQB4
	gvj66AzyaCUpXQL7HuW1aIJDdB/Iq6pxLp6VjDeUYKv3n6kBbeaK/7RJloSQbtJPJqZ1LGc3oxU
	3QDzyq3Lcho+me7SGbgvaBbK7XXbkpir/DBLvfO7H5ufUjdF2fiA/8Q5tSFoXgsGchvBIrQnlit
	lH5tB3n65K+JwfLzooH1KClsMYgoQ
X-Received: by 2002:a05:6a00:1395:b0:8a0:8282:6462 with SMTP id d2e1a72fcca58-8f274dd6d9cmr43226835b3a.3.1798870402158;
        Fri, 01 Jan 2027 22:13:22 -0800 (PST)
Received: from lima-ssd.tail011d47.ts.net ([49.216.105.185])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246252457sm29886352b3a.22.2027.01.01.22.13.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 22:13:21 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Richard Weinberger <richard@nod.at>
Cc: Zhihao Cheng <chengzhihao1@huawei.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Artem Bityutskiy <dedekind1@gmail.com>,
	linux-mtd@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH 9/9] ubifs: replay: accept ECC errors behind a dangling branch
Date: Sat,  2 Jan 2027 14:12:04 +0800
Message-ID: <20270102061205.4041-10-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102061205.4041-1-zwwe1f@gmail.com>
References: <20270102061205.4041-1-zwwe1f@gmail.com>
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

The replay starts with the index of the last commit. This index may have
branches to nodes which were deleted or moved after that commit, and the
garbage collector may have un-mapped their LEB already. The replay knows
about these dangling branches. When it looks for the name of a directory
entry or of an extended attribute, and there is no valid node behind a
branch, it goes on without it.

But if the power is cut shortly after UBI has started to erase such an
LEB, UBI may map it again, with garbage in it. Then try_read_node() gets
-EBADMSG from UBI, and returns this error. So the mount fails, and so
does every later one:

  UBIFS error (ubi0:0 pid 1): ubifs_leb_read: reading 59 bytes from LEB 11:2048 failed, error -74
  UBIFS error (ubi0:0 pid 1): try_read_node: cannot read node type 2 from LEB 11:2048, error -74

The garbage collector does more when the file system is nearly full, so
this is where it happens most. It can also happen when kill_orphans()
looks for an inode which is gone already. @c->replaying is set there,
too.

So ignore -EBADMSG while @c->replaying is set, as ubifs_read_node()
always does. try_read_node() checks the magic number, the type, the
length and the CRC, so it finds out if there is a valid node. Nothing
changes outside of the replay and of kill_orphans(). After the mount
ubifs_tnc_locate() uses this function to read data nodes, and this stays
as it is.

The replay can't tell this from a real ECC error in a node which is
still in use, so it may remove the branch to such a node, too. But it
only removes a branch with the same key as the entry which it adds or
deletes. So this is an older entry of the same name, which goes away
anyway. It can be another name only if both have the same hash. A wrong
CRC has the same result already today. In the same way kill_orphans()
may delete an inode which got a new link, but only if its node can't be
read any more. Up to now the mount failed then.

But now the replay must not read such a node twice. Its cells may be
unstable, so that one read finds the node and the next one does not. (Up
to now the first ECC error was the end of the mount.) ubifs_tnc_add_nm()
does two reads: first it compares the name of the old entry, and after
it has added the new one it looks for a dangling branch to remove. If
only the second read finds the node, the old entry stays. Then the
directory has two entries with the same name, and readdir() goes from
the first to the second one again and again. So remove the old entry
first. ubifs_tnc_remove_nm() reads the node only once, and removes the
entry in both cases.

I use Claude Code. It found this in a test which cuts the power of a
simulated NAND, and wrote this patch.

Fixes: 1e51764a3c2a ("UBIFS: add new flash file system")
Cc: stable@vger.kernel.org
Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/ubifs/tnc.c | 39 ++++++++++++++++++++-------------------
 1 file changed, 20 insertions(+), 19 deletions(-)

diff --git a/fs/ubifs/tnc.c b/fs/ubifs/tnc.c
index 1380db5c66..ab1f489f3f 100644
--- a/fs/ubifs/tnc.c
+++ b/fs/ubifs/tnc.c
@@ -487,8 +487,13 @@ static int try_read_node(const struct ubifs_info *c, void *buf, int type,
 
 	dbg_io("LEB %d:%d, %s, length %d", lnum, offs, dbg_ntype(type), len);
 
-	err = ubifs_leb_read(c, lnum, buf, offs, len, 1);
-	if (err) {
+	/*
+	 * During the replay the branch may be dangling. Then its LEB may have
+	 * been un-mapped, but not completely erased, and -EBADMSG only means
+	 * that the data have to be checked. This is what we do below anyway.
+	 */
+	err = ubifs_leb_read(c, lnum, buf, offs, len, !c->replaying);
+	if (err && !(err == -EBADMSG && c->replaying)) {
 		ubifs_err(c, "cannot read node type %d from LEB %d:%d, error %d",
 			  type, lnum, offs, err);
 		return err;
@@ -2460,6 +2465,19 @@ int ubifs_tnc_add_nm(struct ubifs_info *c, const union ubifs_key *key,
 	int found, n, err = 0;
 	struct ubifs_znode *znode;
 
+	if (c->replaying) {
+		/*
+		 * Remove the old entry first. It may be a dangling branch, and
+		 * if its LEB is not completely erased, one read may find the
+		 * node and the next one may not. 'ubifs_tnc_remove_nm()' reads
+		 * it only once, and removes the entry in both cases. With two
+		 * reads this name could be there twice in the end.
+		 */
+		err = ubifs_tnc_remove_nm(c, key, nm);
+		if (err)
+			return err;
+	}
+
 	mutex_lock(&c->tnc_mutex);
 	dbg_tnck(key, "LEB %d:%d, key ", lnum, offs);
 	found = lookup_level0_dirty(c, key, &znode, &n);
@@ -2512,23 +2530,6 @@ int ubifs_tnc_add_nm(struct ubifs_info *c, const union ubifs_key *key,
 		ubifs_copy_hash(c, hash, zbr.hash);
 		key_copy(c, key, &zbr.key);
 		err = tnc_insert(c, znode, &zbr, n + 1);
-		if (err)
-			goto out_unlock;
-		if (c->replaying) {
-			/*
-			 * We did not find it in the index so there may be a
-			 * dangling branch still in the index. So we remove it
-			 * by passing 'ubifs_tnc_remove_nm()' the same key but
-			 * an unmatchable name.
-			 */
-			struct fscrypt_name noname = { .disk_name = { .name = "", .len = 1 } };
-
-			err = dbg_check_tnc(c, 0);
-			mutex_unlock(&c->tnc_mutex);
-			if (err)
-				return err;
-			return ubifs_tnc_remove_nm(c, key, &noname);
-		}
 	}
 
 out_unlock:
-- 
2.53.0

