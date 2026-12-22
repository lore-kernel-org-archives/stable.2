Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797933989;
	b=QbYGIzII0cw83agtbe3vSkC9VeYYvE6kaybVhjFM8MnKYcroVA9ApaGxXrC1pImFsEUw
	 adxU8GiIUEGmSDKFgfwvNlWOWMhuhTqX4/1LKafN19lFNaya+qBGnvwzQeWcz3cIWt1Cy
	 CI8A2Vkua1BvCQVzvO6P4vzhthPH1LjfYIWtYW1o9bELAwd86NMF7drRtECln1Jz4Ynkn
	 5Ms0B3cMQwbmHw7NNiMjbVIa6lh+0mDDp2DR54fz67bzUYy9hSiEgHR2cG+fYq97qZhTR
	 ob2xECLRLSQ3YN33g9ANQgL6o21CXsjg2N1usHBUhh8vqH7pXOOTIih6U4LlS8EyLlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797933989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=9ENFqNOHRpvLCn2HH+zUQrDVR430bMTZkPn3CGD9MMA=;
	b=TgODuUZimsoRLFgWWt6N1GCCKpNk6QjMnKWnANNj5d3Uf8xXSoxtGvndM5IMjbwgEvDL
	 fvKmfOW3OpcdRN4lKp6rIuEkZixcXXypoEk5r1psKMV25RPhE4Ym92Z/mRmbOMgWHbQxi
	 J5SK09zhZnkb4ZLXYmvDUlCR6aLywDopfHNnuSwvG85ZQQcP7u95JWwIFRGhXXh1BOkkO
	 HvMKmsW0SBJ4LbZ1EJKn3S1zL/OY3bbydupKFQqDOdaRxQPwZuFgDuDMI+2eDPDnU/TNr
	 hRiNPknKm2FZgNFAtSlLD4BYA6eXPK2fvy+13fr7z5sd0KjEhWRMUNeqTtaUk2KwRuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ki7l6noS;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A46EC606A336
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 10:06:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A46EC606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ki7l6noS
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ef5f92842eso378162f8f.3
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 02:06:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797933987; x=1798538787; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9ENFqNOHRpvLCn2HH+zUQrDVR430bMTZkPn3CGD9MMA=;
        b=Ki7l6noSMCa+MeU8fRrhLadKGCWt0nO3kHr3/YSMF9QYVuf312VYBsyDaqV3Y25ijq
         WXyN1vyK69Ao/3V3Wj1Oshn7P0gbKd01kQStqRJCewedBWXuwfHBg3t30xPMhxBhfKYG
         QIhROE9cdYc7k2hmuqoNiWjvLqDAINGh2xatLkEzOErWSRN2YjepNwghHtSG1NG5gPx/
         CPsaXFTGzAe4VARc1c9xqfLEZt33/2TjhjTje41laXasLpJ4C+rb3k5nH9M6Nvl57WAZ
         B5OI+d5ha5w4jqSjrNtY+8KNrCnVFCBG/MLknPb3SiVVvVQ1Ji8x4ZP8R4zcY6RpV28H
         Ft6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797933987; x=1798538787;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9ENFqNOHRpvLCn2HH+zUQrDVR430bMTZkPn3CGD9MMA=;
        b=bCNdRctgStps3V1V5K7kPSsqQ+1zRCdBiBYeR2FljPQGV1scKQvU9qsUvPyHiUGPw4
         Wg6x3n0oN/NDcLpezOmQJltDIYKu1xUfM2x7UxY/AEj8cVlTuKq9SBIPc5ibtiNVagJt
         BPc5UAojQaInD/GH1VH/pjMGry7cy+0zMYFPzzC37K5oD/XDLkdHkI7itE9YmafJZ4KV
         wluR0e8TubqWIC6ue3UdH/NFBhKoN6YiIRD4sfXQemtxhsU9HpWaCV0A67poUr4Rrg2O
         gPSmTQa9SXCi8O25cvg8/uLHLxgEMk78oBhrsXFIsfI5NcHQGnROjY86QdK4KZf8O6SM
         BHfg==
X-Gm-Message-State: AB4q+uGpB7eo1IkhO/68sQxwE4ieOeIVd4o0eJ6i7oK4KO2PO+6yChyL
	l5ACf5hT8gpF6/RmhbfKAoQohWKlkHTaBaBXE/E0+6o6Bhcupx/oEEbf/7oYwy9i
X-Gm-Gg: AZFdTZfhvUi1HYQfm6HKzH+sEL28o/yEVGORTywZYnN+/yGE6LP83tcXMwr/cHHLUjc
	X94HczKDipLzfOoa0OVLFx4ON5RATvkSFx/r9JLH+MAULqNCuoI7VG5vYm17G4nLQ947zA/PPnY
	6mSJ5ccKFWKLvY4o5uWHLF1k83AYOg53R9tUd/hliOME4YZpn/1772KiTd6TKnvTXo+3E0hgnqg
	LItpXzkmhpiYxCHw83d0QAyV9I+XDQxIu0J4gDrT3ogAs98fltokUTRaQ1/c392mYgHbZjAEQiU
	tylZO6JuykOq/quMy9E8kbC3VbwJ2RNNvyH+XCmbal1zq8hvtZT0omw9iNVp9DVWRerktmr/Fjq
	hRJYCLPyX8frMXUjmKJhS9c4IZf/2M9UW+xTo8fYpyXmbLixaxy3fiRJAPJu/dO8kOghmQmCP9x
	aqelP3R+QmhwB+Hsc+vuswLfcl7nRbPap/ij/i+sD0/v9/zyuN46uvmLwShAaS4KjpY9NCxUrQJ
	LAKEWFLdUG5nZ2f8P/fSQ/NFzbBejyhlLGWCznmZ5y3j3dx6cwmf05DGxR1Fa/62TkQUz59vrCs
	/asOoAKfvq7qKvgYnMEPvLrSY9vDiVTOeLqVuwI+XXzJReRCVIzDIYl8N/p0QZSt8pT2ixKkyTg
	+rhy8cRHJqcU3MuNYk6xtaKRw
X-Received: by 2002:a05:600c:46c8:b0:4bc:155d:bf55 with SMTP id 5b1f17b1804b1-4bdcf8b8a63mr28182985e9.26.1797933986903;
        Tue, 22 Dec 2026 02:06:26 -0800 (PST)
Received: from DESKTOP-V28CTA4.localdomain ([37.111.138.171])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm288139995e9.5.2026.12.22.02.06.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:06:26 -0800 (PST)
From: Arbab Haider <arbabhaider649@gmail.com>
To: stable@vger.kernel.org
Cc: gregkh@linuxfoundation.org,
	sashal@kernel.org,
	brauner@kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arbab Haider <arbabhaider649@gmail.com>
Subject: [PATCH 6.6] qnx6: fix divide-by-zero and silent magic check in qnx6_mmi_fill_super()
Date: Tue, 22 Dec 2026 15:05:58 +0500
Message-ID: <20261222100558.87636-3-arbabhaider649@gmail.com>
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

commit c882cfcb917c5e203207821297cd920a83bd39bd upstream.

syzbot reported a divide error in qnx6_mmi_fill_super() when mounting an
all-zero block device with MS_SILENT and the "mmi_fs" mount option:

  Oops: divide error: 0000 [#1] SMP KASAN PTI
  RIP: 0010:qnx6_mmi_fill_super+0x228/0x870 fs/qnx6/super_mmi.c:68

Two issues combine to trigger this crash:

1. When sb1->sb_magic does not match QNX6_SUPER_MAGIC, "goto out;" is
   nested inside "if (!silent)", so mounting with MS_SILENT falls
   through instead of aborting. An all-zero superblock then passes the
   crc32_be() check because crc32_be(0, zeros, 504) == 0.

2. The second superblock offset divides QNX6_SUPERBLOCK_AREA by
   fs32_to_cpu(sbi, sb1->sb_blocksize) before sb_set_blocksize()
   validates the blocksize, causing a divide-by-zero when
   sb_blocksize is 0.

Fix both by moving "goto out;" outside "if (!silent)" (matching the sb2
magic check) and validating sb1->sb_blocksize against
QNX6_SUPERBLOCK_AREA and sb_set_blocksize() before computing the second
superblock offset using a 64-bit addition and s->s_blocksize_bits,
matching qnx6_fill_super().

Reported-by: syzbot+6a0633f11d3fb88860bf@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=6a0633f11d3fb88860bf
Fixes: 5d026c724220 ("fs: initial qnx6fs addition")
Cc: stable@vger.kernel.org
Signed-off-by: Arbab Haider <arbabhaider649@gmail.com>
Link: https://patch.msgid.link/20261120220355.137600-1-arbabhaider649@gmail.com
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/qnx6/super_mmi.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/fs/qnx6/super_mmi.c b/fs/qnx6/super_mmi.c
index d282c2c734..cab02d61c7 100644
--- a/fs/qnx6/super_mmi.c
+++ b/fs/qnx6/super_mmi.c
@@ -51,10 +51,9 @@ struct qnx6_super_block *qnx6_mmi_fill_super(struct super_block *s, int silent)
 	sb1 = (struct qnx6_mmi_super_block *)bh1->b_data;
 	sbi = QNX6_SB(s);
 	if (fs32_to_cpu(sbi, sb1->sb_magic) != QNX6_SUPER_MAGIC) {
-		if (!silent) {
+		if (!silent)
 			pr_err("wrong signature (magic) in superblock #1.\n");
-			goto out;
-		}
+		goto out;
 	}
 
 	/* checksum check - start at byte 8 and end at byte 512 */
@@ -64,12 +63,9 @@ struct qnx6_super_block *qnx6_mmi_fill_super(struct super_block *s, int silent)
 		goto out;
 	}
 
-	/* calculate second superblock blocknumber */
-	offset = fs32_to_cpu(sbi, sb1->sb_num_blocks) + QNX6_SUPERBLOCK_AREA /
-					fs32_to_cpu(sbi, sb1->sb_blocksize);
-
 	/* set new blocksize */
-	if (!sb_set_blocksize(s, fs32_to_cpu(sbi, sb1->sb_blocksize))) {
+	if (fs32_to_cpu(sbi, sb1->sb_blocksize) > QNX6_SUPERBLOCK_AREA ||
+	    !sb_set_blocksize(s, fs32_to_cpu(sbi, sb1->sb_blocksize))) {
 		pr_err("unable to set blocksize\n");
 		goto out;
 	}
@@ -80,6 +76,10 @@ struct qnx6_super_block *qnx6_mmi_fill_super(struct super_block *s, int silent)
 		goto out;
 	sb1 = (struct qnx6_mmi_super_block *)bh1->b_data;
 
+	/* calculate second superblock blocknumber */
+	offset = (u64)fs32_to_cpu(sbi, sb1->sb_num_blocks) +
+		(QNX6_SUPERBLOCK_AREA >> s->s_blocksize_bits);
+
 	/* read second superblock */
 	bh2 = sb_bread(s, offset);
 	if (!bh2) {
-- 
2.53.0

