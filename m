Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798870393;
	b=190cjB5JfR4LN5/F2Yaah+8XZvbRgunPe8K7b+khS7b4LqRRVu7H3EguOs2ZaJTQPQHu
	 LLg1rXDoBl4elTQhEjOSrxjDm66UYUFwqxZ8C4fuR8wBLgT4VQXp3IZfmHYkeet+r/ieJ
	 QHQqsyvqQGn1Mjmbn4nZMygb6QlH6kP2i2BLO2GODwl61LV/efNHn5itNL5uWJECvCpPI
	 4bMcXvww6hvizsw7dqaAFbPtPu5RiMRvMj3er1taFkBWB9a5troAjHkVKQLLLDWFnDgiP
	 GBLTVpcKp614w0HrsXiqRGW7FgyaP/QjkaPW8HgScQzFqBriWbvtXiX2WxClPBEPawQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798870393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TX8gp8Rv8SbF788l0QkSA5h6epM2sczCcyuO0zwPKdc=;
	b=XdjqSEb5qTYoLUbLyr8uMw1yi/Pmd9vaGy922MxLMkFb+/jjowDn7ogk+yp5HIRaauA5
	 KeKab3FZigJnKb7cKrazPIXgySnJJP5q8tS4OPm3ksqQgpaCGy5J+uz8OaJaE7xzadNCU
	 d6Fl53ims5bLbIzc27XunDjRp2JjSLGkviwisn0Em8Hj0rDkPTQ5f4sPra44MgyFekxbg
	 u6WKqwsrL2D/bqZhuMOm31pS04P70RWnJSI2nn9XIt79Jt3uESSf2GQbGJf3brZXLPI5S
	 frG+5iphRHPJUO+1SvyR/zFR6dkrGgVpRjy8ipFWdstktn6z7uWwlpHUGbHCOXaFMwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i5REPx3z;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AD06606A31F
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 06:13:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AD06606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i5REPx3z
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e10f298b25so387354b3a.2
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 22:13:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798870392; x=1799475192; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TX8gp8Rv8SbF788l0QkSA5h6epM2sczCcyuO0zwPKdc=;
        b=i5REPx3zkpyrU0zgR+jmpSfYTq19fzcxYG8bpxqm2IYraURxw44yn2FIF2GA+US4g/
         3ftvURFkpCVZ263XoYI5slL/vz2Z0BZQT73tDIz8bedASpp7NCqarQhPp9DYIxS6oFww
         CjTMxe88zMAJeELMQZAp6u+S4OJzxP4ZW1hgCPYEhn7Y1cMRzXX2yUZNyXQBL10wY4SY
         oBtB7m58vvvMOwI+OginrPLCkcALj1ykZd3bp59gcrUOiLBz3uF9AAgMjlo5ZJogBZwu
         vBXB/jYmeKeHd1XBhIpGV33GuB/84qRJQSJGi+JCqxsd6BP2V8qFW3y4a/d55xI+szfu
         MLyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798870392; x=1799475192;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TX8gp8Rv8SbF788l0QkSA5h6epM2sczCcyuO0zwPKdc=;
        b=HUGhImyYBEuTWD14tduaLZJ9Jz7lCfTY78VY3Rijvq9zbTXyFskv17qpvdYf56xfgH
         XSLxLE2IeF3zq7H7ketBPpoPlLhScRN1hswZqHj424Zzbtemqgyjq+/PZIMPwQ5DMXHI
         YTe+obAcLu1skAD/LSKE8rvwvsoXp3aMmPgQtxNcjgPqgRA8qcY1pcMO4PLL9e1/8o/L
         m5htYCj0/oOIRMAyY53mjKeYypH16N8zYAbKIykZRkZFpZDxQipvSU3spjqVxBYSlq2U
         XtV1PZ+GBl+Bt5oWbYZ+Xsw6HReNjfqLud1GAPyUr3fRK4o+hAtLbxbd6NdMDshZU7eK
         POqw==
X-Forwarded-Encrypted: i=1; AL+hErGeeHLrZuhU05moxBU0FhrqJ9ov+9hxtn1QEAlY5b2G0/swH+PeAv4d5fee45VsPkLwHsaVmy8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUUDNGy1TP8r0uBpb2budKSgXQROwh1k9CG+Kf45bi7A6jiCKl
	AebE8Dk4fMqFowHDBvFoIfeUH8NRu9PSKcDL76dOS98XCjxpcaOnoKKe
X-Gm-Gg: AZFdTZcorQGEfVirWJrLU3jTWdtW3EWhe8fjvfTFnDWV1/HX1fKZnXEtZAEzk2FJVq0
	MyIEvaKLL0a9Ma6S6kgGtuZVVNV/t9H0hUFtZiha3sdBE9C7Qe1uLrnkpA9/Zczj5OWx4fyPfDe
	QdYjOSRwWSnNlHjRWbwC83bp+efphrqJCStiMebjkEc6/fo0nD30nBJsqhGxQl20hKI129bU/0D
	/phRJ7HvHeWFyDIVluSE05KUrhPf9IKpHXdSCRJHWESCWIT4iXjcmKvlA3C96IKdf0l8gE245Ma
	/fClzRE3Skm2N9yNmjoFA9yRNUdRG7vbV8i94kg3lPD9y6FokllPR0mfySJCAcRKW6PQN5lD9Hu
	S6jf4tGn5/7m4jsUruledol3CBAYvBFa8hSu8IKEQRQe2qObQ8xIBRXvZz494rfi7Lr0zb7sfsm
	guvxSgqVwbWTp2MpdpZC8x7ctpNHrPfAQwvp5JcT5XdfVYRjti7xlpOD/aBPm6sdHYD6Ytp+Is5
	oPFrbI9K8jPD2e91tsOF7z53leUevsFr9gDW8dcZ3OO1twBggNkfw+hU9EMi2ylHmjqaNX7J8pk
	F46xmL/P3n2mrXgyUgSs/YGkhPlMS8yZ4k1AovERB12wfgqr9J0LmrIm7NCFcayQRZISurC0pCw
	Cmar/Esdswe1k6/yRbFTTy9PA8JMP
X-Received: by 2002:a05:6a00:21ca:b0:8e0:8d65:9615 with SMTP id d2e1a72fcca58-8f274df21efmr44219721b3a.3.1798870392500;
        Fri, 01 Jan 2027 22:13:12 -0800 (PST)
Received: from lima-ssd.tail011d47.ts.net ([49.216.105.185])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246252457sm29886352b3a.22.2027.01.01.22.13.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 22:13:12 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Richard Weinberger <richard@nod.at>
Cc: Zhihao Cheng <chengzhihao1@huawei.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Artem Bityutskiy <dedekind1@gmail.com>,
	linux-mtd@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH 6/9] ubifs: don't un-map the master node LEBs
Date: Sat,  2 Jan 2027 14:12:01 +0800
Message-ID: <20270102061205.4041-7-zwwe1f@gmail.com>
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

When the two master node LEBs are full, ubifs_write_master() un-maps the
first one, writes the master node to its beginning, and then does the
same with the second one. The background thread of UBI may start to
erase the old PEB before the new one has got its VID header. If the
power is cut shortly after the start of this erase, UBI may map the old
PEB again, but with garbage in all its pages. The recovery accepts only
one corrupted page. So the mount fails, although the other LEB has a
good master node, and so does every later mount:

  ubi0 error: ubi_io_read: error -74 (ECC error) while reading 129024 bytes from PEB 29:2048, read 129024 bytes
  UBIFS error (ubi0:0 pid 18292): ubifs_recover_master_node: failed to recover master node

Don't un-map the LEBs. ubifs_write_node_hmac() atomically replaces the
old master nodes when it writes to the beginning of the LEB.

I use Claude Code. It found this in a test which cuts the power of a
simulated NAND, and wrote this patch.

Fixes: 1e51764a3c2a ("UBIFS: add new flash file system")
Cc: stable@vger.kernel.org
Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/ubifs/master.c | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/fs/ubifs/master.c b/fs/ubifs/master.c
index a148760fa4..352a64bfc8 100644
--- a/fs/ubifs/master.c
+++ b/fs/ubifs/master.c
@@ -446,12 +446,13 @@ int ubifs_write_master(struct ubifs_info *c)
 	offs = c->mst_offs + c->mst_node_alsz;
 	len = UBIFS_MST_NODE_SZ;
 
-	if (offs + UBIFS_MST_NODE_SZ > c->leb_size) {
-		err = ubifs_leb_unmap(c, lnum);
-		if (err)
-			return err;
+	/*
+	 * If there is no space left, start from the beginning. The first node
+	 * atomically replaces all the old ones, so at any time there is a
+	 * valid master node in both LEBs.
+	 */
+	if (offs + UBIFS_MST_NODE_SZ > c->leb_size)
 		offs = 0;
-	}
 
 	c->mst_offs = offs;
 	c->mst_node->highest_inum = cpu_to_le64(c->highest_inum);
@@ -464,11 +465,6 @@ int ubifs_write_master(struct ubifs_info *c)
 
 	lnum += 1;
 
-	if (offs == 0) {
-		err = ubifs_leb_unmap(c, lnum);
-		if (err)
-			return err;
-	}
 	err = ubifs_write_node_hmac(c, c->mst_node, len, lnum, offs,
 				    offsetof(struct ubifs_mst_node, hmac));
 
-- 
2.53.0

