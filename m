Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796559224;
	b=w732i2WQvOYopeA4mmNuaamRgHeS6NggfttDPW2HMrC/nPn77BuWtDuo4JsLrVPmsK3v
	 tr0sVzZNjWCo3K6ZSAuzHFbRn788J7oSmpzyXdWauaGTKAfxxxwqzTlj1W2DZPGcXqGWY
	 kqO38XfHPi10sUQ/u2k5JgDLItNGsWBP5MqtDE+W0GZhzT9umW1d2EIM0zzktFN7Cpb88
	 /yzwxVw7P4s0ojOiCZC1J6tVoiibGlhy1JEI3q6fZzGSkQS/cBIDQJ6/fmr462GCIe41u
	 1TyzfgrGdaXToSmUXRMQ8uviuYXaPWbUYeBLX8SVuuykt+VD1hqmuFQUbgzaLF0IwNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796559224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N/46iJqBsLYEFeImPrHDgyjYAnvKrNRTyRkOJKCAHHE=;
	b=Xjm9FtXMx0NkZvg+vf7OkpNMgvoCBBoA0rRl25E7/KpBQLrsM0QlxwNaGdMS+hRNanUb
	 WX/A47PN3UTysjLG0yUBQvkyOjXmZ6TxWFSJqpPvsQazWhTChgV9qZnkuIe/enIo+XZvM
	 4daoQQtowyGZKvB7sg/iiD5wmlk7vGQ/GzGbSgtYZf5uozow0wfBXoOUQPrWUZHd/P0Jf
	 pfeqYzdLpAclD3DO3QK2aY6DrvOfyGEB6cHxD+e70JFhB8ZRNQSL4gHIL7hW/uVkAfjOB
	 nRZHzbNHJF8x911yLQSmTgekaVgAiW8GRan60MDqiCML+d2iCaJT7NXTD6V1uDF6vCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sdpab5CS;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C577606A321
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 12:13:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C577606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sdpab5CS
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8b612fd74e1so989963b3a.0
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 04:13:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796559223; x=1797164023; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=N/46iJqBsLYEFeImPrHDgyjYAnvKrNRTyRkOJKCAHHE=;
        b=Sdpab5CS83uAFRn27v1OJJyV5i9ncwsFT8ybXF583zIxvOIYg7YI25SCJdfC3jSqGq
         d8zgj8p05pDkJdRf6y45ZZMVPaoJzTlnZdIYdjxkADAnXyfNkcmO2dfJeyOF+3KDVREp
         6R3W+FtDh63f9N1LlnDBNGg2Ntsj/dLmQMghPmXO7xm5kkbxqBXg1HBFbrx/eepF+fJM
         dThkdUg3/O4FmGJuls+Oer23IgNdLoFajn8xlW8pidK3CAhjSy49apUHLeFLEC/Hpu46
         cW1bbLqYfvgX7kduVXmjasfsN6w4TFofHrAnL2oQp0Ik6ebrWZPuW+RgUruHPRxBbptc
         xTRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796559223; x=1797164023;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N/46iJqBsLYEFeImPrHDgyjYAnvKrNRTyRkOJKCAHHE=;
        b=0LpTlclqcr94NZepoe/69bjEO4gf4/5HslKVLEQsbF72MM3i5gUs8pit7pSvcTlnXC
         or6I/oXcfG49AKpeevFG9bYw+l6jGsKAtD6y4lNya3oC4/FIgLgAR3jXBTmCWW1GQYrb
         6Tv8nKTKXHJ/bHY0mdlDHdich77QMMhxY83xMV2r6+oqeLouavujJiR92rkXW/b6WAZf
         u9d1BjGLNDiEOAblffv6A9CFcHX2y3kYoTx3Bq+PYWLY0vLFeZnKx+k2aEIEVrjSMy9Z
         g8FjImP0WKAFQtrLi4NZg3UC1mEhLZgXP6cnA9+Ps71ug1QG7fW7pyiQkfUXYc6XqW4g
         C6VA==
X-Forwarded-Encrypted: i=1; AL+hErGT0goTpOuqyYMuHoQMDzVWAKZBTdxu8bY22QKNhPF4DDRYWjK2Z+gronIpsYjr+dJ9Oprdreo=@vger.kernel.org
X-Gm-Message-State: AB4q+uENdatEQYmXD1gqFx5AqvTVgf5Dy0KQ2W14/g9sKj1Lq8oBIrq0
	gZL9/ZZu+WFzmM83p/njYkx5e6UPt4MO3MIr9aUKmRaZJ2cfJwNYutd9
X-Gm-Gg: AZFdTZeWjZL5XJ3ffW2xhNrODIysq7SJH1hOzajLf11pT+kO2UQtRRv/QHajTZr4cX3
	QJ8RU0BrUKF1HMcZl1Nz/JaNQCT4fR9HHMBlYZHmFRlOSNyPHSKKOPFr7TEymlzPYV26QArStsS
	1IPD7QyjIceKp5ptbfD+XyTER3ulNKcIZQqPCAOBs2sQzdRJogZW7FYfItHFIe27hX7I84dzgaZ
	BtR34XyK3cbmfpFz/kX3M8SP+Vb1lENfXHptn8KLl+4NIcdZPPwPNBXLT92b/p6QYiBRdc68r9R
	KmsIaJkGlE7jrKxUqZxZczEQ19ud5KgdTEBPpgiFetns6sSV+DmtZM5rvWMhBv9I885JV/PbAQc
	GAcrWmSB7CEhCuSK+DTHZUqKwIxtuUNNo6xXGeEATJo9df/AYMSej1L2FH76M/5ezb1rXoHlUeq
	SKutJS3SXKv+2Nt4rkCEdwsTAP1uMRYSKnS6wx/o8lLp6J/Epl/1OWdjBCm2brzZTf3OkU1gvTy
	tr2c34AT+VMAaDj8jfviHuwUBQT3OAXjMJyRwPjx/tBQYZ0L2ly3vOwTjSgCJt+A8NuCKQNqn93
	kTTXPfLjnb2/W/TZdzJghBBUmOD5mqNjx15lgz+bz3A=
X-Received: by 2002:a17:90b:6c8:b0:3ac:a203:e092 with SMTP id 98e67ed59e1d1-3b5e054f7ffmr6331935a91.1.1796559223398;
        Sun, 06 Dec 2026 04:13:43 -0800 (PST)
Received: from ustb520lab-MS-7E07.. ([123.124.147.27])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc54888sm12173781a91.11.2026.12.06.04.13.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 04:13:42 -0800 (PST)
From: Jiaming Zhang <r772577952@gmail.com>
To: Andreas Gruenbacher <agruenba@redhat.com>,
	gfs2@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	Jiaming Zhang <r772577952@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] gfs2: validate quota inode mode and jdata flag at mount time
Date: Sun,  6 Dec 2026 20:13:33 +0800
Message-ID: <20261206121333.492868-1-r772577952@gmail.com>
X-Mailer: git-send-email 2.43.0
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

GFS2 assigns gfs2_jdata_aops (buffer_head-backed folio->private) to
regular inodes with GFS2_DIF_JDATA set and gfs2_aops (iomap-backed
folio->private, storing struct iomap_folio_state *) otherwise.  The
quota writer gfs2_write_buf_to_page() assumes the hidden "quota" system
inode always uses buffer heads:

	bh = folio_buffers(folio);
	if (!bh)
		bh = create_empty_buffers(folio, bsize, 0);

During mount, init_inodes() looks up sdp->sd_quota_inode without
instantiating it or validating its on-disk mode and flags.  Since
commit 2164f9b91869 ("gfs2: use iomap for buffered I/O in ordered and
writeback mode"), clearing GFS2_DIF_JDATA on the quota dinode makes
gfs2_set_aops() assign gfs2_aops instead of gfs2_jdata_aops.

During quota sync, gfs2_unstuffer_folio() queues the quota inode on
sd_log_ordered and gfs2_write_buf_to_page() attaches a buffer_head to
folio->private.  When do_sync() flushes the log, gfs2_ordered_write()
enters iomap_writepages() and iomap_clear_range_dirty(), casting that
buffer_head to struct iomap_folio_state and locking &ifs->state_lock.

Treating a buffer_head as a spinlock and dirty bitmap corrupts the
buffer_head and triggers BUG: spinlock bad magic (or a lockdep warning)
in iomap_clear_range_dirty().  Triggering this requires mounting a
crafted GFS2 image with quotas enabled (CAP_SYS_ADMIN) and performing
a quota-tracked write before unmount or quota sync.

Lock sdp->sd_quota_inode shared in init_inodes() so its on-disk mode
and flags are instantiated even when the directory entry carries DT_REG,
verify S_ISREG() and gfs2_is_jdata(), and reject corrupt images at
mount time with -EINVAL.

Fixes: 2164f9b91869 ("gfs2: use iomap for buffered I/O in ordered and writeback mode")
Closes: https://lore.kernel.org/lkml/CANypQFa2=8_kKc4KpY=tAdaDq+p8TyL-wtEQPEfp2aewCXbTjQ@mail.gmail.com/
Cc: stable@vger.kernel.org
Assisted-by: Antigravity:Gemini
Signed-off-by: Jiaming Zhang <r772577952@gmail.com>
---
 fs/gfs2/ops_fstype.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/fs/gfs2/ops_fstype.c b/fs/gfs2/ops_fstype.c
index 6ec47376aecf..62375d367cce 100644
--- a/fs/gfs2/ops_fstype.c
+++ b/fs/gfs2/ops_fstype.c
@@ -837,6 +837,7 @@ static int init_inodes(struct gfs2_sbd *sdp, int undo)
 {
 	int error = 0;
 	struct inode *master = d_inode(sdp->sd_master_dir);
+	struct gfs2_holder q_gh;
 
 	if (undo)
 		goto fail_qinode;
@@ -862,6 +863,20 @@ static int init_inodes(struct gfs2_sbd *sdp, int undo)
 		fs_err(sdp, "can't get quota file inode: %d\n", error);
 		goto fail_rindex;
 	}
+	error = gfs2_glock_nq_init(gfs2_inode_glock(sdp->sd_quota_inode),
+				   LM_ST_SHARED, 0, &q_gh);
+	if (error) {
+		fs_err(sdp, "can't lock quota file inode: %d\n", error);
+		goto fail_qinode;
+	}
+	if (!S_ISREG(sdp->sd_quota_inode->i_mode) ||
+	    !gfs2_is_jdata(GFS2_I(sdp->sd_quota_inode))) {
+		fs_err(sdp, "corrupt quota file inode\n");
+		error = -EINVAL;
+	}
+	gfs2_glock_dq_uninit(&q_gh);
+	if (error)
+		goto fail_qinode;
 	/*
 	 * i_rwsem on quota files is special. Since this inode is hidden system
 	 * file, we are safe to define locking ourselves.

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.43.0

