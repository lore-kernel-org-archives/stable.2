Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798870389;
	b=mtra8iVkK1VcnpXyRe1KLftDAYgQZ6y794nH69W2lGVAKcsBfxCard9SPFCWRJaBo4/H
	 vgHAqJPb7rwH5/iaHKMY1V4z4Ur16R/uhsL9YALQk8XUljo+asVkxj0k+OztBL6IfO37w
	 h2TjhaQDmaqBxdxRyvPRtn6MalKrnujFTt9VfwLoH2MdmmNnRuSsuLH/K+mIukDcJr8VU
	 yk709DHpbtBd66jyUl1okJZ+0N3/XzpPJsdSiJtBuC2wl5Dmp8CL5ovBYhDGNMsYJe08b
	 rx86O8MrVYDP2AK7M7GNeYNnYIvWa//QVHl9AkoClbfb+6Z2EzhSY8aJ+iJMla+FoeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798870389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PYAQc0iutv1YmPW/5J2f8MaeedS1BfZ6k0Uy98vnTBY=;
	b=EHWa4Zi1rcpsIYQxH7aa4VxxV+S1bgCaZ/V2kVPCI8eW7v1XNnZwPzktjJr/oRZEt8Lk
	 l9iBfLIz3T9/mt33cp3lgC7p6TREbkpIGTanU9KZyfNinOlFMGXkF3eM7AOFJ5rn7Q5LP
	 YaQ1z88EVuAcvEhSN/kQplT0NZQDoetwxiVzQIL5vhx8ArIlhUhledOABlkDbme43GqIU
	 Et5yO0dSzbfBr5l29KHbpZziARDVx5U5/1i+caJHMSUsPusLhiF01IcIZUgETZazUlRO4
	 OapMP1HxLrNOenlPcBcmgbR3+9a6Moi0YVgX8JuO56sW1YxzTiWFg1/JsW1Yc5AHFXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ece0OmLA;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34713606A31F
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 06:13:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34713606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ece0OmLA
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-89d3a4c9fe6so728403b3a.1
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 22:13:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798870389; x=1799475189; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PYAQc0iutv1YmPW/5J2f8MaeedS1BfZ6k0Uy98vnTBY=;
        b=Ece0OmLAgHgNIs5WzK+uLYfGU57n6P6mg0uGjP5VuZ+03y6xrPpZOlE/XN+WKQ+OcF
         hdaWJzAD8TQLgU6SWVvFhwESpKqA7yQ2+Ou0aySS93k5yPdRuWwMMfzCjTGt+LPYIoTM
         8ZEdEVX9tnSMhyGQgel/3yFMP5BIC3Xs6GQ7Ykb/K8qPpTvn2wvgJVF9qSCwlES/kQ/u
         FtlFQk0tyTmnwVjT6z8SsSgMWAIZ/e1M+B9uGtPZVym3CIOWY1bLWZwdTp+686icM9N7
         VM/s8WCEL1r4uLlSy/p8WQ4XBXJ/tAo9NMVZXeuGNEJXLj5GhwXFyOyHlWFICKOG0zUK
         513g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798870389; x=1799475189;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PYAQc0iutv1YmPW/5J2f8MaeedS1BfZ6k0Uy98vnTBY=;
        b=0OdS9TGz3u2wbAVCA59C7Rl08fnAoxdGJNW6XnvQK5miJSM2GKb7rlgSk/Y1BeA1qf
         bZM3tIGoKHX7mR6mUlIG1PIJ3zMyLiGjqKAjQOrajP8cMGqUr3eEOk2NwSRih1Dyo2rg
         qp1gnhMrqomfNCteRh0r3X2vK65Y+WgmmeS61vWINfUhWmI/uNAzF+2D+E3Fe394+Vq3
         cr6MIoDGgob2D6PTJHioM3Q7igXlUbmLotJZsq38hDtmhtnp2Z0YLzJh9uO2ayGKEn4/
         rzHdqMMpK6G4hz8Wkxd/WGckcfqYwnJe2EvOSPRR+Jv7b3mwSVg0zywinmIesih8TLMj
         a59Q==
X-Forwarded-Encrypted: i=1; AL+hErG7whJNKgh9cimfnp1quTMt+uISkrw3G+ZqjeVlUIi5jwzws45t39kVp05VaXgOKMH9jiUeHWo=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0mbIh7m+TTAbxScwOVdNETiE2rNyKo/kEbPjztS5I0HtXvmeX
	tjhjVn9enq6fxjYokouV2hvJ3w/vHxKq8k6VOKynf9pjUcCuVmXe5Thi
X-Gm-Gg: AZFdTZfvzhtibHhuF1ZmqoVpzyC18Qnaph5qhFazdozQc336JU/XTTTT4UPzjvYjN2t
	jSEguSsrs4aLBDVillHCHaQDfqhIDmMcsNn07ciZDMuLnm0ieLQnzRS35royIsG+B0Bhf8fnipC
	uoi4VK6AkMvLwoEvpjeVasf/MRJcWdMt6s4PKXy0DbH4Wy2Ck6R8V1bbs1sVILM1J6ASMjLqMWV
	jBniP8qh6r5vRJJNpPbIFBtMQTGocWI97XVcMyi5BAho4dXIF/hBkO2rgI/v7p24es8CX6gf8Jm
	dP+RfDD/Bgm+LX42djrsP7fHB1dIUFg/gPQrzuufd1aGSL4cafpGELVgklTFm3dIVX+LjVIqaC/
	rpI/9OYDXBEDKgd9xzKkeVnfQzJv6bq6FFzcBwSuzeOL/6/jhEdUaixuORLLEUaZLSumVoAoCLz
	+30+yW6QeacoV9sPtbrZ5wjiZzSOVWcEGVct2tt4bgtT37vEhMFWWjWQkBE+PFlOM0lPNZLrClY
	VCVeI9bcBO2KqOAC+XZe78W+zESs6OTOVMLi+YggKZM3IKfJ2OpZR2P+gkxldrs2Mmj3zxm+D4v
	fenmRYK/DJZ/h21liyYHNncaiuM8Da/aYv6RrdV/hFGx8ObtHinUuRKd5tIJK7YJlFPArnHaTCI
	5ihADWEbjUzosYvJPeQYJ3uIod+FX
X-Received: by 2002:a05:6a00:816:b0:8f2:7d65:66fd with SMTP id d2e1a72fcca58-8f27d656b95mr44558592b3a.0.1798870388523;
        Fri, 01 Jan 2027 22:13:08 -0800 (PST)
Received: from lima-ssd.tail011d47.ts.net ([49.216.105.185])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246252457sm29886352b3a.22.2027.01.01.22.13.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 22:13:08 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Richard Weinberger <richard@nod.at>
Cc: Zhihao Cheng <chengzhihao1@huawei.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Artem Bityutskiy <dedekind1@gmail.com>,
	linux-mtd@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH 5/9] ubifs: don't un-map old orphan LEBs
Date: Sat,  2 Jan 2027 14:12:00 +0800
Message-ID: <20270102061205.4041-6-zwwe1f@gmail.com>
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

The orphan area has the same problem as the log. UBIFS un-maps the LEBs
of this area when it mounts a file system that was cleanly un-mounted,
and it un-maps the unused ones after it has consolidated the orphans. If
the power is cut shortly after UBI has started to erase one of them, UBI
may map the LEB again, but with garbage in it.

This is not noticed at once, because the new orphans go to the first LEB
of the area. But after the next unclean reboot kill_orphans() reads the
area until it finds old orphan nodes. If it finds garbage instead, the
mount fails, and so does every later one:

  UBIFS error (ubi0:0 pid 945): ubifs_scan: garbage
  UBIFS error (ubi0:0 pid 945): ubifs_recover_leb: LEB 9 scanning failed

Don't un-map the old orphan LEBs. The old nodes do no harm:
kill_orphans() knows from their commit numbers that they are out of
date. And ubifs_write_node() replaces them atomically when it writes to
the beginning of the LEB.

If the orphans of one commit need two nodes, and the power is cut before
the second one is written, kill_orphans() takes the old nodes behind the
first one as valid. This is harmless as well. It only deletes inodes
which have no links, and inode numbers are never used again.

I use Claude Code. It found this in a test which cuts the power of a
simulated NAND, and wrote this patch.

Fixes: 1e51764a3c2a ("UBIFS: add new flash file system")
Cc: stable@vger.kernel.org
Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/ubifs/orphan.c | 59 ++++++++++++-----------------------------------
 fs/ubifs/super.c  |  4 +---
 fs/ubifs/ubifs.h  |  2 +-
 3 files changed, 17 insertions(+), 48 deletions(-)

diff --git a/fs/ubifs/orphan.c b/fs/ubifs/orphan.c
index 04e6fa266f..ac2f70ee2b 100644
--- a/fs/ubifs/orphan.c
+++ b/fs/ubifs/orphan.c
@@ -255,24 +255,10 @@ static int tot_avail_orphs(struct ubifs_info *c)
  */
 static int do_write_orph_node(struct ubifs_info *c, int len, int atomic)
 {
-	int err = 0;
-
-	if (atomic) {
-		ubifs_assert(c, c->ohead_offs == 0);
-		ubifs_prepare_node(c, c->orph_buf, len, 1);
-		len = ALIGN(len, c->min_io_size);
-		err = ubifs_leb_change(c, c->ohead_lnum, c->orph_buf, len);
-	} else {
-		if (c->ohead_offs == 0) {
-			/* Ensure LEB has been unmapped */
-			err = ubifs_leb_unmap(c, c->ohead_lnum);
-			if (err)
-				return err;
-		}
-		err = ubifs_write_node(c, c->orph_buf, len, c->ohead_lnum,
-				       c->ohead_offs);
-	}
-	return err;
+	/* The first node of a LEB atomically replaces old orphan nodes */
+	ubifs_assert(c, !atomic || c->ohead_offs == 0);
+	return ubifs_write_node(c, c->orph_buf, len, c->ohead_lnum,
+				c->ohead_offs);
 }
 
 /**
@@ -356,16 +342,6 @@ static int write_orph_nodes(struct ubifs_info *c, int atomic)
 		if (err)
 			return err;
 	}
-	if (atomic) {
-		int lnum;
-
-		/* Unmap any unused LEBs after consolidation */
-		for (lnum = c->ohead_lnum + 1; lnum <= c->orph_last; lnum++) {
-			err = ubifs_leb_unmap(c, lnum);
-			if (err)
-				return err;
-		}
-	}
 	return 0;
 }
 
@@ -492,25 +468,21 @@ int ubifs_orphan_end_commit(struct ubifs_info *c)
 }
 
 /**
- * ubifs_clear_orphans - erase all LEBs used for orphans.
+ * ubifs_clear_orphans - forget the orphans which are recorded on the media.
  * @c: UBIFS file-system description object
  *
  * If recovery is not required, then the orphans from the previous session
- * are not needed. This function locates the LEBs used to record
- * orphans, and un-maps them.
+ * are not needed. This function makes sure that new orphan nodes replace them.
+ *
+ * Note, the LEBs are not un-mapped. If the power was cut while UBI erases one
+ * of them, UBI could map it again, but with corrupted data, and then
+ * 'kill_orphans()' would fail. The old orphan nodes, on the other hand, are
+ * harmless: 'kill_orphans()' knows that they are out of date.
  */
-int ubifs_clear_orphans(struct ubifs_info *c)
+void ubifs_clear_orphans(struct ubifs_info *c)
 {
-	int lnum, err;
-
-	for (lnum = c->orph_first; lnum <= c->orph_last; lnum++) {
-		err = ubifs_leb_unmap(c, lnum);
-		if (err)
-			return err;
-	}
 	c->ohead_lnum = c->orph_first;
 	c->ohead_offs = 0;
-	return 0;
 }
 
 /**
@@ -658,9 +630,8 @@ static int kill_orphans(struct ubifs_info *c)
 	}
 	/*
 	 * Orph nodes always start at c->orph_first and are written to each
-	 * successive LEB in turn. Generally unused LEBs will have been unmapped
-	 * but may contain out of date orphan nodes if the unmap didn't go
-	 * through. In addition, the last orphan node written for each commit is
+	 * successive LEB in turn. Unused LEBs may contain out of date orphan
+	 * nodes. In addition, the last orphan node written for each commit is
 	 * marked (top bit of orph->cmt_no is set to 1). It is possible that
 	 * there are orphan nodes from the next commit (i.e. the commit did not
 	 * complete successfully). In that case, no orphans will have been lost
@@ -727,7 +698,7 @@ int ubifs_mount_orphans(struct ubifs_info *c, int unclean, int read_only)
 	if (unclean)
 		err = kill_orphans(c);
 	else if (!read_only)
-		err = ubifs_clear_orphans(c);
+		ubifs_clear_orphans(c);
 
 	return err;
 }
diff --git a/fs/ubifs/super.c b/fs/ubifs/super.c
index 3897278681..252c18d484 100644
--- a/fs/ubifs/super.c
+++ b/fs/ubifs/super.c
@@ -1695,9 +1695,7 @@ static int ubifs_remount_rw(struct ubifs_info *c)
 	} else {
 		/* A readonly mount is not allowed to have orphans */
 		ubifs_assert(c, c->tot_orphans == 0);
-		err = ubifs_clear_orphans(c);
-		if (err)
-			goto out;
+		ubifs_clear_orphans(c);
 	}
 
 	if (!(c->mst_node->flags & cpu_to_le32(UBIFS_MST_DIRTY))) {
diff --git a/fs/ubifs/ubifs.h b/fs/ubifs/ubifs.h
index b32ef20063..fb8262883d 100644
--- a/fs/ubifs/ubifs.h
+++ b/fs/ubifs/ubifs.h
@@ -1953,7 +1953,7 @@ void ubifs_delete_orphan(struct ubifs_info *c, ino_t inum);
 int ubifs_orphan_start_commit(struct ubifs_info *c);
 int ubifs_orphan_end_commit(struct ubifs_info *c);
 int ubifs_mount_orphans(struct ubifs_info *c, int unclean, int read_only);
-int ubifs_clear_orphans(struct ubifs_info *c);
+void ubifs_clear_orphans(struct ubifs_info *c);
 
 /* lpt.c */
 int ubifs_calc_lpt_geom(struct ubifs_info *c);
-- 
2.53.0

