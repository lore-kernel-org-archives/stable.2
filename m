Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653411;
	b=GwY4TpBgLoxaC715nlT6B2CBGdMrL51AQHBzUBvzioWYSAqXqpvgqJ+5sn5PKeYLZZze
	 w0uNAj2MPpi3yqDXnrJ5aLsBHDv3k3vpZcgRrZl9IsFYYwshLXG1EjKwoX8myKEOx3rrE
	 7e2qp+SeUrL8he3bYAPf/soFzhxoGdQBxYvFg0st6I9k80iaEivDzVjNpeQtebyyEzONo
	 o7ABdM57qaSFDWhOxYTS0e66iLjTcMk2c4ZhUezCuUUNZHFnoRGHLNQhQV/zgJMFBJGiR
	 WdKhX2efQMwEuFsaMDRR59I3x0gdsIiib4WNzI4ZCjeRlG3V2IpJA5y9TpATeW+eiag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=X2Jw06FClPJgk3iWtH2O2o52w2c6JyLpa7sid6CPnEg=;
	b=zhgQAuQZOYBbH9XHn8SE01XvKD95BXBlV1A+Sde6wST76oIB1IiEe6gOmcb6vYYMPP/G
	 IHSiAO1eTiDpZkJzUgrbeqF0q6zgTWYjHNKgBhVG3i+Z+8HBNobQpGNZht/tcCOx3fpGH
	 Gju4r9LlubQAutLpfRp+dXoNpWhlAPLnT8FB1CFbjykJD2e7PNYlneNDasOdsZsjuYfGc
	 LS/bWX6f00AWYZvoBHcmtKv/kKzxI9FXFK0Sg3DcKc3UiyoSHcgqijaJXY6kmQu2Gz641
	 igbvHEZ7EhuocDWp/8vabtAdKbUG/Qbf9sjOrQR9Fb2dQQdW59M2UiRKrwPJknmSJWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cs.unc.edu;
	spf=pass smtp.mailfrom=cs.unc.edu;
	dkim=pass header.d=cs.unc.edu header.i=@cs.unc.edu header.a=rsa-sha256 header.s=google header.b=fouZpijI;
	arc=none smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4398F606A326
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 14:23:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4398F606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cs.unc.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cs.unc.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cs.unc.edu header.i=@cs.unc.edu header.a=rsa-sha256 header.s=google header.b=fouZpijI
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b4d26094beso26214187b3.1
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 06:23:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cs.unc.edu; s=google; t=1796653410; x=1797258210; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=X2Jw06FClPJgk3iWtH2O2o52w2c6JyLpa7sid6CPnEg=;
        b=fouZpijIlvS0JR1nJUZcPln5SuM7/SGLqunEmS6mwsvthT2HdB9anve4gplzqjqwHG
         UjzBDZvaKK/cnrvGAXhSXDEqDI8kU6ttCd4aLx5yk38a5rp3WqG5ONPluBeyjW5vPYgD
         kGb6xajWHITCOZypfgPxKrFkAtGdwBZrT28+mC9LYJ2iRYOTEjrxsuEGwDeuCB3NkzmB
         a+yQBaq1tE3WPsfxPWtNea1pl1t6DA2Vpa33ENkEpfg1V0avZG7cX/LkLVyHnq5/bmMm
         5KSFDCb5Y4wuyzJ6e91LiuM8EOF5NQdFUubxJe18K/bH6sPjCDDUpsT4ADipB+2DIk5/
         Hsew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653410; x=1797258210;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X2Jw06FClPJgk3iWtH2O2o52w2c6JyLpa7sid6CPnEg=;
        b=PfKHzy/1VUtttXWFjoWf1UrQ+KLT+q+Eqc5ulbB7ELI2ynHmDqX2sqBjf7bxcro1oe
         qdNhnjIJ26q49J6soMDmnkDMWpX5/6H/hodO1FE8KNZrUYuxEbIRVjs5AKGfqBfMNoEB
         yuRq85Cd/3alasTkI+3PFJVdLF5dw9zIsrGdN3V3gvoupv56q6Lvk0xtOVZ/7i9LAu+6
         hfxbS4jC/iFcIqWOfg2T342cz+TGGRarE/zDtLCMMnHkcmqjeSPOe1DprJSTvNGmHL5G
         kQxnB++g3/sK/t7h+lUfW/U6ZntNaPzo+9irx8Fl5+wmqiubS8Ahi7Z73pTK8er7Bj9G
         /XGQ==
X-Forwarded-Encrypted: i=1; AL+hErH832wuZWjCQD66hQ8PPyqZNU9XwckPsRCPoqYO5Ai+heZ3rSR5CUecO6b2AGeNB4OUVkx8rLQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEveTRj1J5tI7z8Tb2wHgU94IoyCqugxj4hYd/7XYevJMUW+Xls
	o3H27zfUina3pPt1MljBwMJNvgiTjniRmna9yw4Yhs7yiTSsbgrAqPujeMmt7xj9Pg==
X-Gm-Gg: AZFdTZcTCzKjJajk9gLvo0wcaZs+O95fBExrtUs/TtEjbZFlBv5ITT+CG+dRXqkRQg0
	GAs1ifUZSM+rzSUPXIChBWFbvu/6+LCErOZ+FV/XmqDkhVs8Ht+65G25sjul/ZCc8iEAQN/MQ1f
	uu5WA+psjo/sA+CKkPmbqtEgEIBMSJmf6Vbe9emm3/Xcy5srQ/uotig0vMItbQvwtj96Zdhdhgr
	lQ9j4htypcEHd6xgqRhpom0PC4oKHnL5Q/1Ehu+cYUuA3B8XggwyiIqseSHcTjAhn2NVls6iMA7
	WBhBN/EZJWz+ijL+8Py7K2BMjJJrnrKz4IA2fQ0TCIcWOnyLMhGJgM7I4j6EQxzu38nfHzW7GD4
	b23/yrNpjYojY+VYDFjNiPDXwbugqTQ60k38RPB5Wdd8wdvr1PLOAK4jYjtVa8feLntigiyEd7E
	u89BE+yFAARukTFh2wBw9JIUHTTmwK5eHA5yFOOgaURsns/sDWBBk3lSdtajcYo3pIPFvOezQ62
	fX5ujTZYCG/+NXaqKxQiCJvgbcUpVXlLysZvbjeTKsRonNtwXGX731tvO1+9c8KtTIMEdjMr/UQ
	NVbbd99N2/DW1taLyTb5FqV/8ncyARwvQhkdh6esZMxGNe1CPB54wQ==
X-Received: by 2002:a05:690c:e3ca:b0:8b4:fc74:a00 with SMTP id 00721157ae682-8b660d480bamr53240227b3.27.1796653409958;
        Mon, 07 Dec 2026 06:23:29 -0800 (PST)
Received: from cobra01.cs.unc.edu (cobra01.cs.unc.edu. [152.2.130.143])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660db4df7sm46026727b3.32.2026.12.07.06.23.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:23:29 -0800 (PST)
From: Hengyu Liang <hengyul@cs.unc.edu>
To: Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Heming Zhao <heming.zhao@suse.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Edward Adam Davis <eadavis@qq.com>,
	ocfs2-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] ocfs2: do not reject an inline punch that ends past the inline area
Date: Mon,  7 Dec 2026 09:23:19 -0500
Message-ID: <20261207142319.1356204-1-hengyul@cs.unc.edu>
X-Mailer: git-send-email 2.53.0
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

Commit bc0a2f3a73fc ("ocfs2: pass u64 to ocfs2_truncate_inline maybe
overflow") made ocfs2_remove_inode_range() return -EINVAL when the range
ends past the inline capacity of the inode. However, the data of an inline
file ends at i_size, and a range past that is normal. It works on extent
files and on the other filesystems.

As of now, fallocate(FALLOC_FL_PUNCH_HOLE) and madvise(MADV_REMOVE) of a
block or more on a small file fail with EINVAL and leave the data as it is.

The issue can be reproduced on a default 4K volume with:

    xfs_io -f -c "pwrite 0 3000" -c "fpunch 1000 4096" /mnt/f

Before that commit, the call returns 0 and zeroes 2000 bytes. After that
commit, it returns EINVAL.

This patch limits the range to i_size and the inline capacity, and returns
early when nothing is left. Both ends then fit in the unsigned int
arguments of ocfs2_truncate_inline(), so the overflow fixed by that commit
does not come back.

Fixes: bc0a2f3a73fc ("ocfs2: pass u64 to ocfs2_truncate_inline maybe overflow")
Cc: stable@vger.kernel.org
Signed-off-by: Hengyu Liang <hengyul@cs.unc.edu>
---
v2:
- Also bound the range by id_count, so the fix does not depend on
  1524af3685b3 in stable trees (Joseph Qi).

v1: https://lore.kernel.org/all/20261207051500.949104-1-hengyul@cs.unc.edu/

 fs/ocfs2/file.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/fs/ocfs2/file.c b/fs/ocfs2/file.c
index 82c88fa8e98f..0448d157cacf 100644
--- a/fs/ocfs2/file.c
+++ b/fs/ocfs2/file.c
@@ -1825,15 +1825,15 @@ int ocfs2_remove_inode_range(struct inode *inode,
 
 	if (OCFS2_I(inode)->ip_dyn_features & OCFS2_INLINE_DATA_FL) {
 		int id_count = ocfs2_max_inline_data_with_xattr(inode->i_sb, di);
+		u64 byte_end = min3(byte_start + byte_len,
+				    (u64)i_size_read(inode), (u64)id_count);
 
-		if (byte_start > id_count || byte_start + byte_len > id_count) {
-			ret = -EINVAL;
-			mlog_errno(ret);
+		/* Both fit in the unsigned int of ocfs2_truncate_inline(). */
+		if (byte_start >= byte_end)
 			goto out;
-		}
 
 		ret = ocfs2_truncate_inline(inode, di_bh, byte_start,
-					    byte_start + byte_len, 0);
+					    byte_end, 0);
 		if (ret) {
 			mlog_errno(ret);
 			goto out;
-- 
2.53.0

