Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798870385;
	b=KMxLeMSK9HN3BoLboOT9sD8BCSOvhM6Itj+ZYJ/n6DtI1lX5LmEHBLrz+mo1XBz13BNl
	 NccBWdCMqnWz9UZanbf39QmNerHX0SBazdl+fqTi8V9zNynliVj2P5goDWYtZTqj1OW1X
	 gTlbauJJFsUkQOk5jmwSjnjWyJsXkUKpm4RldBRq9oW3ncP1SWfVcnLABtCqC+e4Tpg0Y
	 9Kz5rH7uj40wWr24CMyHgTxYo5GpFwcUyUa07h3TOCfOZmcuEMxiKXanL/ySxKY6JkUCY
	 LnIl5xwHhSrNOVqkxEVUMm8GoMy1+hGWw5aIJbxKIhfM/BGJTwtxgyOjXsdc9SNxUEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798870385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7/slYCs9RYv8E57W5e3XtfuyUQqMg14ugJrsIvlFvoA=;
	b=BmP76FlGDHdSoTWp/OlIEcOVk8+T/FYxwL1dwmgD9swFp+eWwF1hCyPvEQVxnweYzeiU
	 mjOL/KVQTTLTU4pkt4x+rkfnUs1k+b7G33HuP2BRMCs+R5bk0V9qM94eDFl0VMPxn2+38
	 I78CkPslaQNKUACuFmYPuo4Yyj7wYon4YBN1PgW9vlYc5ACkScuK6+mfG3t6bLvvWDQUi
	 6VF6tIYH4HtYniQsYH51hyWnmQPscNLs2eL+AzDn0V6aZImeANgPD8EOBXYoiOE5Fx1If
	 i4fllKrz1Up/qLB4higcWivPa1p4RUEN0qRIqWshCGa1u48+9f8IeYekJsGTrCw3C6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0CZsZJhw;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53018606A685
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 06:13:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53018606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0CZsZJhw
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b9b6a8629eso1289292a91.2
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 22:13:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798870385; x=1799475185; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7/slYCs9RYv8E57W5e3XtfuyUQqMg14ugJrsIvlFvoA=;
        b=0CZsZJhwFEm8wvadLPqoZ/0vk2ci+nVX9XSEOYP7vSLRemAHPm5ugwxTsxnEJa6dPu
         nrtE2wGeCSQjiyGb0XJmNiBgxDeEB4mnh68QAY45u3BSoFAFI8YgGhEQCeo+osSR1u3d
         AA73HPgb970yMr0gukyI9mTw4QUEevw64MFjcJN3aoRu+S0TS5PdXy4kMMYUB3br+1D+
         Dq/RDELpFvm57Q2PL9FXwsRK4fEimqiAqMYNzPnwBK7E9aKE33V+5yw2a5QH4CHKRtcy
         rMNCJxs+anOeIOBO9ZzvWM65Mtj6kQmO7VWqQPqokmgXO7qBbeMpFiUTcV7haVwWyMng
         b86g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798870385; x=1799475185;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7/slYCs9RYv8E57W5e3XtfuyUQqMg14ugJrsIvlFvoA=;
        b=OPgUyCsv/2kIT/uO4VLJlZn0GrQwN7AWiw5B9lzUhHAjIB5R9cnoIPSBHG5rQo0PW8
         nOFyoGqSTK9RLtCeHeVLybYuDATafWaXWak9hkeYz1O9Z5aXaD0EhBb7Xtbfk3G1NA6c
         HXK+RZvrxnVM1irw4hsq+RSwFzTnWwGFKwh9hWOZjobVIfn4ZskrRL6sIjublQMhQ/GW
         J7bo9QdqN/ER5wKxUS+QVRIFwKqsd8JTADKPCdA7EJ31hhEFVL2zs6bv+RiUabHAY6Z7
         /ObAmUNoNgyKwFtXZ/7y6rdCFsYSfwwjFPVt9fQgv8I28wM6kPxSjMXtJG2KPNDMZ6Po
         I24Q==
X-Forwarded-Encrypted: i=1; AL+hErEeVr0dFjHu3ecE6p8AGyCVEscv81C4WOaZJxfg/sCOC1OP9l32AcuI35VydU7HCM75fClCOdE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFoijZrhUb1bhyOXUi7vcd9lZoI/OVTo54u8d0pW00gwZQkHQxh
	RpkKl/T6XBgbu0/RSo0hdSHY/bcFs9/ntYt9zaPbyKWOnB+qC6W6pr8N
X-Gm-Gg: AZFdTZcMvNWN9etiL93IHzqAb+ptsMjZq4q5qNAjqIvFkAgyAMfnoU0pTvEt7yF/HsD
	jYuzSMDemHMscfkwVVESglSLKBd0+TWW7p1g/kpkqn7ps4+MIEtoEDEs6UZKcEjldgD7G3JPO3E
	zsSABUhKQcIN1hOq85kvfGCUEujsLzSlu3R9eq1H+I9jpAVduF2QW00JrlgyZVZr+3JcFOsbOBO
	1zCakarr45CGqa62Iwk5c9npzQU5iZi5k5Xb86tEdpaHGSy4lEWv8RA/8b5Hqgsm7PndYxqZyiD
	zolFYQba0Kc1rgodcv1WsfKiepBK42gz9h46QBlo1mfOfuc13PMZX9f+UGNUkrLIahvj2ruWhEl
	fnd+FlV4KJ81z8QsP54YDD9UwLIjVPIu1M0wgAPpWceaxKQB37RsOJ+zCQeZwIGMcymJIu3l1DW
	6P2iPjtd7K5wKnP4ry/aDaIn/PWMW2G5hI8iZNS/d8H0WyfnSqvWxwvN8tEioRkvGzRdZM5oMh2
	GssvBHA97yM6Eeunb1jZW20fzB3O85NcOCFBlbLjMR+ptZ5I47aBiKCXSzp1Hq0aU8CezuSxREa
	xTsUz5sDr31+GtegPkRcEGNVngGQXsB8vgjQdGCrnUkoci1uRXtrzkhxMkTZCpqD2QAfT7kF6O8
	VahP38lhxNzPPW/JRU/MlK+pNpbYV/0LPQhHTz9R9SDaF98vgWQ==
X-Received: by 2002:a17:903:98d:b0:2f5:9ff9:5c40 with SMTP id d9443c01a7336-2f7720c8cabmr452233275ad.1.1798870384553;
        Fri, 01 Jan 2027 22:13:04 -0800 (PST)
Received: from lima-ssd.tail011d47.ts.net ([49.216.105.185])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246252457sm29886352b3a.22.2027.01.01.22.13.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 22:13:04 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Richard Weinberger <richard@nod.at>
Cc: Zhihao Cheng <chengzhihao1@huawei.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Artem Bityutskiy <dedekind1@gmail.com>,
	linux-mtd@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH 4/9] ubifs: don't un-map old log LEBs
Date: Sat,  2 Jan 2027 14:11:59 +0800
Message-ID: <20270102061205.4041-5-zwwe1f@gmail.com>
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

When a commit is finished, UBIFS un-maps the log LEBs that it does not
need any more, and UBI erases them in the background. If the power is
cut shortly after such an erase has started, only some bits of the PEB
have changed. The UBI headers are short, so the ECC can often still
correct them. The data are many more bits, and there the ECC gives up.
When UBI attaches the device again, it finds good headers and maps the
LEB again, but now the LEB contains garbage.

The replay reads the log LEBs one by one, until one of them is empty or
has old nodes. Garbage is an error, unless it is only in the last write.
So the mount fails, and usually so does every later one:

  ubi0 error: ubi_io_read: error -74 (ECC error) while reading 129024 bytes from PEB 31:2048, read 129024 bytes
  UBIFS error (ubi0:0 pid 339): ubifs_check_node: bad node at LEB 3:2048
  UBIFS error (ubi0:0 pid 339): ubifs_scan: LEB 3 scanning failed

This may happen late. If there are more than two log LEBs, the replay
does not get to the garbage before the log head is in the LEB in front
of it. Until then the file system mounts and works. A few commits later
it does not mount any more, even after a clean un-mount.

Don't un-map the old log LEBs. The old nodes do no harm: the replay
stops there, because they are older than the commit start node. Instead,
write the first node of a log LEB with ubifs_leb_change(), which
replaces the old data atomically. UBI does not erase the old PEB before
the new data are on the flash, so it does not matter any more what an
interrupted erase leaves of it.

Mapping the LEB again after the un-map, as ubifs_add_bud_to_log() does
it for the buds, is not enough. It works for the buds, because nobody
reads them before the log refers to them. But the replay reads the next
log LEB anyway, and the power may be cut before the LEB is mapped.

Now UBI erases the old PEB in the middle of the commit, and not after
it. If the power is cut in this erase, the commit is not finished. Then
the next mount has to recover, and it writes the heads of the index and
of the LPT to new PEBs. Without a power cut the number of writes and
erases stays the same. The replay reads one more LEB, the one with the
old nodes.

Artem Bityutskiy described this case in 2014 [1]. I use Claude Code. It
found this in a test which cuts the power of a simulated NAND, and wrote
this patch.

Link: https://lore.kernel.org/r/1415791229.22887.206.camel@sauron.fi.intel.com [1]
Fixes: 1e51764a3c2a ("UBIFS: add new flash file system")
Cc: stable@vger.kernel.org
Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/ubifs/commit.c |  5 ++---
 fs/ubifs/io.c     |  9 ++++++++-
 fs/ubifs/log.c    | 48 ++++++++++++++---------------------------------
 fs/ubifs/replay.c |  4 ++--
 fs/ubifs/ubifs.h  |  2 +-
 5 files changed, 27 insertions(+), 41 deletions(-)

diff --git a/fs/ubifs/commit.c b/fs/ubifs/commit.c
index 5b3a840098..2bbee4b0b4 100644
--- a/fs/ubifs/commit.c
+++ b/fs/ubifs/commit.c
@@ -107,7 +107,7 @@ static int nothing_to_commit(struct ubifs_info *c)
  */
 static int do_commit(struct ubifs_info *c)
 {
-	int err, new_ltail_lnum, old_ltail_lnum, i;
+	int err, new_ltail_lnum, i;
 	struct ubifs_zbranch zroot;
 	struct ubifs_lp_stats lst;
 
@@ -198,12 +198,11 @@ static int do_commit(struct ubifs_info *c)
 	else
 		c->mst_node->flags &= ~cpu_to_le32(UBIFS_MST_NO_ORPHS);
 
-	old_ltail_lnum = c->ltail_lnum;
 	err = ubifs_log_end_commit(c, new_ltail_lnum);
 	if (err)
 		goto out;
 
-	err = ubifs_log_post_commit(c, old_ltail_lnum);
+	err = ubifs_log_post_commit(c);
 	if (err)
 		goto out;
 	err = ubifs_gc_end_commit(c);
diff --git a/fs/ubifs/io.c b/fs/ubifs/io.c
index 6c6d682427..8a52ca53e4 100644
--- a/fs/ubifs/io.c
+++ b/fs/ubifs/io.c
@@ -948,6 +948,10 @@ int ubifs_wbuf_write_nolock(struct ubifs_wbuf *wbuf, void *buf, int len)
  * to be aligned to the minimal I/O unit size. This function automatically
  * appends padding node and padding bytes if needed. Returns zero in case of
  * success and a negative error code in case of failure.
+ *
+ * If the node goes to the beginning of the LEB, it replaces everything the LEB
+ * contained. This is done atomically: after an unclean reboot the LEB contains
+ * either the old data or the new node.
  */
 int ubifs_write_node_hmac(struct ubifs_info *c, void *buf, int len, int lnum,
 			  int offs, int hmac_offs)
@@ -969,7 +973,10 @@ int ubifs_write_node_hmac(struct ubifs_info *c, void *buf, int len, int lnum,
 	if (err)
 		return err;
 
-	err = ubifs_leb_write(c, lnum, buf, offs, buf_len);
+	if (offs)
+		err = ubifs_leb_write(c, lnum, buf, offs, buf_len);
+	else
+		err = ubifs_leb_change(c, lnum, buf, buf_len);
 	if (err)
 		ubifs_dump_node(c, buf, len);
 
diff --git a/fs/ubifs/log.c b/fs/ubifs/log.c
index 0215392b9c..bcc531e708 100644
--- a/fs/ubifs/log.c
+++ b/fs/ubifs/log.c
@@ -237,13 +237,6 @@ int ubifs_add_bud_to_log(struct ubifs_info *c, int jhead, int lnum, int offs)
 		c->lhead_offs = 0;
 	}
 
-	if (c->lhead_offs == 0) {
-		/* Must ensure next log LEB has been unmapped */
-		err = ubifs_leb_unmap(c, c->lhead_lnum);
-		if (err)
-			goto out_unlock;
-	}
-
 	if (bud->start == 0) {
 		/*
 		 * Before writing the LEB reference which refers an empty LEB
@@ -348,10 +341,9 @@ static void remove_buds(struct ubifs_info *c)
  * The commit operation starts with writing "commit start" node to the log and
  * reference nodes for all journal heads which will define new journal after
  * the commit has been finished. The commit start and reference nodes are
- * written in one go to the nearest empty log LEB (hence, when commit is
- * finished UBIFS may safely unmap all the previous log LEBs). This function
- * returns zero in case of success and a negative error code in case of
- * failure.
+ * written in one go to the next log LEB (hence, when commit is finished, UBIFS
+ * does not need all the previous log LEBs any more). This function returns zero
+ * in case of success and a negative error code in case of failure.
  */
 int ubifs_log_start_commit(struct ubifs_info *c, int *ltail_lnum)
 {
@@ -424,14 +416,10 @@ int ubifs_log_start_commit(struct ubifs_info *c, int *ltail_lnum)
 		c->lhead_offs = 0;
 	}
 
-	/* Must ensure next LEB has been unmapped */
-	err = ubifs_leb_unmap(c, c->lhead_lnum);
-	if (err)
-		goto out;
-
+	/* The next LEB may contain old log data, replace them atomically */
 	len = ALIGN(len, c->min_io_size);
 	dbg_log("writing commit start at LEB %d:0, len %d", c->lhead_lnum, len);
-	err = ubifs_leb_write(c, c->lhead_lnum, cs, 0, len);
+	err = ubifs_leb_change(c, c->lhead_lnum, cs, len);
 	if (err)
 		goto out;
 
@@ -502,22 +490,23 @@ int ubifs_log_end_commit(struct ubifs_info *c, int ltail_lnum)
 /**
  * ubifs_log_post_commit - things to do after commit is completed.
  * @c: UBIFS file-system description object
- * @old_ltail_lnum: old log tail LEB number
  *
  * Release buds only after commit is completed, because they must be unchanged
  * if recovery is needed.
  *
- * Unmap log LEBs only after commit is completed, because they may be needed for
- * recovery.
+ * Note, the log LEBs which are not needed any more are not un-mapped. If the
+ * power was cut while UBI erases such a LEB, UBI could map it again, but with
+ * corrupted data. The replay reads the log until it finds old data, so it would
+ * fail. Instead, the old data stay there until 'ubifs_log_start_commit()' or
+ * 'ubifs_add_bud_to_log()' atomically replace them.
  *
  * This function returns %0 on success and a negative error code on failure.
  */
-int ubifs_log_post_commit(struct ubifs_info *c, int old_ltail_lnum)
+int ubifs_log_post_commit(struct ubifs_info *c)
 {
-	int lnum, err = 0;
-
 	while (!list_empty(&c->old_buds)) {
 		struct ubifs_bud *bud;
+		int err;
 
 		bud = list_entry(c->old_buds.next, struct ubifs_bud, list);
 		err = ubifs_return_leb(c, bud->lnum);
@@ -527,17 +516,8 @@ int ubifs_log_post_commit(struct ubifs_info *c, int old_ltail_lnum)
 		kfree(bud->log_hash);
 		kfree(bud);
 	}
-	mutex_lock(&c->log_mutex);
-	for (lnum = old_ltail_lnum; lnum != c->ltail_lnum;
-	     lnum = ubifs_next_log_lnum(c, lnum)) {
-		dbg_log("unmap log LEB %d", lnum);
-		err = ubifs_leb_unmap(c, lnum);
-		if (err)
-			goto out;
-	}
-out:
-	mutex_unlock(&c->log_mutex);
-	return err;
+
+	return 0;
 }
 
 /**
diff --git a/fs/ubifs/replay.c b/fs/ubifs/replay.c
index 263045e05c..38b8a40487 100644
--- a/fs/ubifs/replay.c
+++ b/fs/ubifs/replay.c
@@ -1046,8 +1046,8 @@ static int replay_log_leb(struct ubifs_info *c, int lnum, int offs, void *sbuf)
 		/*
 		 * This means that we reached end of log and now
 		 * look to the older log data, which was already
-		 * committed but the eraseblock was not erased (UBIFS
-		 * only un-maps it). So this basically means we have to
+		 * committed. UBIFS does not erase it before it needs
+		 * the LEB again. So this basically means we have to
 		 * exit with "end of log" code.
 		 */
 		err = 1;
diff --git a/fs/ubifs/ubifs.h b/fs/ubifs/ubifs.h
index a6e1cabe0c..b32ef20063 100644
--- a/fs/ubifs/ubifs.h
+++ b/fs/ubifs/ubifs.h
@@ -1786,7 +1786,7 @@ struct ubifs_bud *ubifs_search_bud(struct ubifs_info *c, int lnum);
 struct ubifs_wbuf *ubifs_get_wbuf(struct ubifs_info *c, int lnum);
 int ubifs_log_start_commit(struct ubifs_info *c, int *ltail_lnum);
 int ubifs_log_end_commit(struct ubifs_info *c, int new_ltail_lnum);
-int ubifs_log_post_commit(struct ubifs_info *c, int old_ltail_lnum);
+int ubifs_log_post_commit(struct ubifs_info *c);
 int ubifs_consolidate_log(struct ubifs_info *c);
 
 /* journal.c */
-- 
2.53.0

