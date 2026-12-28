Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798467988;
	b=eNWLo+Y5Xo/Mwf40yxMy5zZMA/ErL2McetADydcKLj51GoTezX+lBq56BF9E9SVG69d+
	 w9pSf6NqTmbTwiLXVDR9r+REBeyFlb0EoQ+VSTMfAh9VSV5nzzkkFW/rcyXGqu+l4t3xW
	 qs9X1VlJBic8kgget2d3LLE7zXRoWNh/mHeVo+E0J3bE4gBahMoqNp+49Yxjx7jopzX+h
	 W9x4H61fS1hpYMoOfPbZjo3LocC4WcdjjWCEizKFPOazfcvCxR89xUzzAuqZS/QHMUOoS
	 MtBdVfE5Z/ihO8Cnzb8EsdljvPqVvRRFdSgqbU/cI9yL3Gw1kWoHCKndcQg1EMA0NGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+25qH9fjJERcanoMApszuyuu6nWPTUWmZERHUIoFYgU=;
	b=qr5iEJe1lVwFsRMZo0bWYt/0zCFHo8pXSO5Dl4P+WuyiyLpvs1lvtwq7ykfbnGZv3Kg2
	 PYOyOjYGqE8+UuULIP9vgflvbAik/GEpQNKBbjVeA1BNWcGhSAM08ElTCSNBIxCPFx0J7
	 onJh5m8tkX1OVXUAgD7L08VVoSP4Z7bEjfmhmMtUgdaOyrjaHQiXLBXsj2wvXJTmCPk3B
	 EzJ6ABW9YTLyMYPQUy8tkb39gnOSgt18aCT4CkDNdiuOtd6mWZ6ctgUQZ+4cCGjBgSseO
	 8yMkCksz8yPOMCrcn2bAvxmjGqshEh3f6icNxJqX/XAVgww8ydNVeLOi50uvOddt3Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0WfgxgL/";
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3851E606A31F
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 14:26:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3851E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0WfgxgL/
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-95270c9b52eso602491285a.0
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 06:26:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798467987; x=1799072787; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+25qH9fjJERcanoMApszuyuu6nWPTUWmZERHUIoFYgU=;
        b=0WfgxgL/9Ij1qhLgkvv6Qr3uRJnQYnwaN0kp9W2kbp4BfhtSqHqJznK28HpQSqKVun
         MMWMxWixMf7MoRqlbMvFaCQ1NCFtDKblPi/kU1P7DwelmcedcRG7GXo+Zk4cr/Mdqu6I
         ZjtamBLx2H3fSczA4beLjIznDQv476i2FtU1W/6POwvQ6lz4mTKc0RC3pZHKRIaLQx6h
         vza1reKpBvIPTW2t77e4LfkmqHN5hIAGQHGaVVi1cytvAamqC5MiOxFEYw26JBa2A1ji
         GzZ1QTNLMsoJ5Hwo++9543gzXKJHFOKspqTBawQ1o7BBfZhknYo4/P8zdCWshTtVN+HR
         3bHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798467987; x=1799072787;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+25qH9fjJERcanoMApszuyuu6nWPTUWmZERHUIoFYgU=;
        b=Fo8pXO1Wzzfc2YqJGW9CIRKr5WBfbfZ7DjUe7xo4v/P8qu9dG+/L5fwnVRZhYofwob
         jvU0rc1yDMsF6rc9Yo7ApAQilEfII188w2836Zb7ZpIIBpIgIW27uKFUkedA4C/4wUzA
         6wHpZk/x8fj5y3EOMIQm63YiF0j6TWq0qQv6M5xk7OTld964BcsjbEiqiVS9iEJ0cOSr
         EXNlmhOw/mDWOiCTiq78RI1atc/vj7dg0nTT7ot69shL06aYeVOcq7Nf7d2yAr37ZK4J
         ctRqMhcoXQFA0izqucZYscXd7XdPNhWgOzSSsqnGohPVkqx0cgz5ltJgHHJn0OdDjMf1
         /N4g==
X-Forwarded-Encrypted: i=1; AL+hErF8avycovEu5IPvFgJU/wn7aaLWXZp9ohL7mveKA7xCltZCqiN8AEIC4YUt4tmMaF4Wx2XGYfc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIvuHUdWNxI7LlxYhG8hw7dtq69foUraeR4gApLgkJHsGohgxS
	teIzDCGBK09UzmoI39PHdVTWsd2/bNUqHl9wjcdtOjGJ/FPIRpEgYihA
X-Gm-Gg: AZFdTZcl3YLT1v17ukUesYJW1V+S14Y06xcU0lkHzyYi/Ys3v/C4ROAp5pVjqLdZ/+A
	RFsjjSqRtjklnJteqM5B3zWb7l9U13AaYbcMDof9kddh/3jIh4mgsl3vKGyKIdzsUXqXeXS0aP2
	QXDiEyh7udcS0qiqGMozQj5xVW/dYVERehJWpdsCRII7y26gZ/w8TRtftzxgC7AKSNACjId4Bua
	FLvW5OIB39p+VL6XaqlbfTFMZUSdqZUiODaqoN1WRjXzKW5oWi6wkY6dR15alRwUr6OYcIfeMOH
	lsoxCvJYGoB9cC5nFgT6Y52nnXqEOMhi495FIdeNsyRjflonUg+DYIzb+v+u7w+QqUUffTxU99P
	5NhZI2YiPE9RDC+fin58bn/QzEJnE4Q/7AOwyNa0P72ZzBFpO8JTq0MKOgEDuw8Kt6Cjf4ZHcH9
	PwiiFYNF9MsJoIVZKOEZrWgkuScSQ+rP62/FLs9221SdG/jMuTvQRHHd9CXUeRrBITnx3q9+6HZ
	Zw3BDPfe6QC6g5DPGpiheBRnGdZ3uwwb24pQ9gDvI3WQuUW+X7iJQlAg7GsSxkuz9wKYp3Q98PN
	3bIPBHDgkQyC7naXXgISBBBncm+BbhxccQJB1Ilqqj+AbqCL/Cw4ta9AUGot3WO9jJ1TkYpnQAi
	Vu9DGyRhCxNIbcGbsavA6tw8rPzBo4H4EHhkX02Wlg+vtF2vTRiulEPTpz3wzBnGmO/lpiE7SJT
	qap2DgBdoR8zzQgKBl31nUxZcFw517zO5ZI+gvy9wYew==
X-Received: by 2002:a05:620a:461e:b0:949:7acd:3c37 with SMTP id af79cd13be357-9562ba34309mr3630098185a.66.1798467987140;
        Mon, 28 Dec 2026 06:26:27 -0800 (PST)
Received: from t3-latman-hub.tail9874dc.ts.net (41.114.70.136.bc.googleusercontent.com. [136.70.114.41])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9525d587ff0sm2079881085a.21.2026.12.28.06.26.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:26:26 -0800 (PST)
From: Michael Latman <mlatman@gmail.com>
To: ocfs2-devel@lists.linux.dev,
	Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	Heming Zhao <heming.zhao@suse.com>,
	Su Yue <glass.su@suse.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	stable@vger.kernel.org
Subject: [PATCH v3] ocfs2: skip reclaim for discontiguous suballocator groups
Date: Mon, 28 Dec 2026 14:26:26 +0000
Message-ID: <20261228142626.193626-1-mlatman@gmail.com>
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

_ocfs2_reclaim_suballoc_to_main() returns a single range of clusters
to the global bitmap starting at the group descriptor.  For a
discontiguous group, c_total includes blocks from all its extents.
Reclaim can therefore free live clusters between extents and leave
later extents allocated.  If the range crosses a bitmap group
boundary, the bounds check fails after the group has been detached
and OCFS2 can go read-only.

Skip discontiguous groups in _ocfs2_free_suballoc_bits() so the
suballocator can reuse them without queuing reclaim work.

Check the descriptor again in ocfs2_do_suballoc_reclaim().  A stale
work item identifies the group by block number, which may have been
reused for a discontiguous group in the same allocator.

OpenAI Codex assisted with log analysis, code, testing and the
changelog.

Fixes: 4a54331616b3 ("ocfs2: give ocfs2 the ability to reclaim suballocator free bg")
Cc: stable@vger.kernel.org
Signed-off-by: Michael Latman <mlatman@gmail.com>
---
Changes in v3:
- Restore the reclaim comment and list discontiguous groups among
  the exceptions, as Heming Zhao suggested.  No code changes.
- Trying git send-email this time.  Hopefully the Fixes: trailer
  stays on one line.

Changes in v2:
- Skip discontiguous groups before queuing reclaim, as Heming Zhao
  suggested.  Keep the worker check for stale work items.
- Shorten the diff hunk headers to avoid the line wrap seen in v1.

Tested v2 in x86-64 QEMU guests on mainline a79543c10b20 and with a
backport to Ubuntu 7.0.0-1021-gcp, which reclaims synchronously.

On each kernel, fsck.ocfs2 reported 1024 CLUSTER_ALLOC_BIT errors in
each of three unpatched runs and none in three patched runs.  A
separate boundary test on each unpatched kernel left the file system
read-only with 1024 errors.  Both patched kernels stayed writable
with no bitmap errors.

 fs/ocfs2/suballoc.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/ocfs2/suballoc.c b/fs/ocfs2/suballoc.c
index 8c7e7b5..3eed05d 100644
--- a/fs/ocfs2/suballoc.c
+++ b/fs/ocfs2/suballoc.c
@@ -2955,6 +2955,10 @@ ocfs2_do_suballoc_reclaim()
 	if (status < 0)
 		goto out_alloc_unlock;
 
+	/* A stale work item may refer to a reused descriptor block. */
+	if (ocfs2_gd_is_discontig((struct ocfs2_group_desc *)group_bh->b_data))
+		goto out_group;
+
 	main_bm_inode = ocfs2_get_system_file_inode(osb,
 						    GLOBAL_BITMAP_SYSTEM_INODE,
 						    OCFS2_INVALID_SLOT);
@@ -3121,9 +3125,10 @@ _ocfs2_free_suballoc_bits()
 
 	/*
 	 * Reclaim suballocator free space.
-	 * Bypass: global_bitmap, non empty rec, first rec in cl_recs[]
+	 * Bypass: global_bitmap, discontig bg, non-empty rec, sole chain rec
 	 */
 	if (ocfs2_is_cluster_bitmap(alloc_inode) ||
+	    ocfs2_gd_is_discontig(group) ||
 	    (le32_to_cpu(rec->c_free) != (le32_to_cpu(rec->c_total) - 1)) ||
 	    (le16_to_cpu(cl->cl_next_free_rec) == 1)) {
 		goto bail;

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.43.0
