Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797933970;
	b=nxte9EpHkH+J40laPTCILPnUd6/MwsD1W5Zooue6hU7Yb3fAwHXJAk7JUkW9UyAZ8F65
	 8dW4WgSpxVObJbhDaG1ZCS2AG1Jl49J+w9dVRDk67OjoFblcg1vnqmmCG7jCN8WX1gFRM
	 jZs2ySkqr2xZdNO2wRZEdFu8WTxfOlCwi7JDKEDoyqPOlOKu6y5Rtys8jYHWBdA2XQxvY
	 5dPRAAy0VYjvooRHx92MEaoIVRN1rgvHHueY/85MdSAT7Zbtka09d5gEzMcLHVyIPtaKC
	 u4+GD9ym78JiCKja71YhudsQMy8+VM+4UZ/007x0m5cT5khrEdD3L8I6MTYxLg6mvqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797933970;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=9ENFqNOHRpvLCn2HH+zUQrDVR430bMTZkPn3CGD9MMA=;
	b=iSjUuyH7zGKd9+zOmLS9EdIN4TbtPlFoWItJTH8PtnF5+fTMVtwOvAVmnZWheAD5cTdk
	 HHbGsTH51Q7XqVYkqlsNho/Pha2MESWZkVr++s9OYJ/w6JX40U2WwlE+uPpkm2hW6pYz+
	 hYnIyoScthp/4pdFTYUWsph/v0ue8Tdh2r9D5f5cCFaL5jPFZKhnr0G/m1oegb0d7CqPV
	 eNmGUxFbqH6avb0gG167Kh6utVhnTkp4CIWMX+EpvIO62MadDTXDxFFix50/u8awjuwVX
	 HhbmLvyvPzxo8zs7TSpG1Xz9P/bc2k8dqQweN5rFXiR7moy4h/q5V2XieABFgNW6vLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qiFmV7V0;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5249606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 10:06:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5249606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qiFmV7V0
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso6035245e9.3
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 02:06:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797933968; x=1798538768; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9ENFqNOHRpvLCn2HH+zUQrDVR430bMTZkPn3CGD9MMA=;
        b=qiFmV7V0QxKfoUpGsWs3oAXi1z5Qf3Qc5KtnPVXn0RS7w0KlTTk1LpVTMXYzuSkSO/
         A60Paosbpt2om0X+uWwf1r6GkIGOi/AUrQ74+HzzRr3JqRA3CCB7tx3Nws/qTdRlsFJV
         NAh6TLc1pNJ/8w2Std50JumP3yUhnRQTai2hxCAkst7mmuA6hvgIMAKrPYq095TuWrKt
         zivyRWMbxmxmROXchWQDjwKBESoHCmKswIIIu62xIWOwfH5mwH33lA1jViwcHwyhpRum
         PHPVe2WaUc0Avf2Yn+utyT+3AaN8fLsdbM9T/2wNW5tpUcGCiVcbwgYuD0ywRAB1jhoq
         uCQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797933968; x=1798538768;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9ENFqNOHRpvLCn2HH+zUQrDVR430bMTZkPn3CGD9MMA=;
        b=BUe3JvaH+bjsU0u+az5YmrK7gIu1B91fBKCh4tx+qAE/hTLJIvT2Sy40JjAfyYTGFJ
         sllDb4xicfn1XDBz5e7AKtzgyqTnh1HtE7z8gVgVGustqd73o51ec3ocv2M35boqi1iN
         Hlh5ORwpdK6gSIRWDz61GCFu4TAYi/dT3t8bfBY9nADmZoYZKi1caKpbY8toIGcoFzEm
         Kb97bxcQTd4pUddijKS5/PN60Szv8/1Jy9P+BvftYtcSaOXTEx7Pf4ugXca5fHRX0FxP
         bLKFKSzrUUmNeXeHvOCrdDrbpnKpWVMHiMm1BY8TU1UHF5bpo2x/Dui/fG+DDoD/CyEw
         ulpg==
X-Gm-Message-State: AB4q+uE+LwZVTtvV+UIoMzP/hqpuTnyMnq1ZPhHExFONGit1U3P+q90+
	LjQOHmaHyjMAQSWZZfcAgAbGWjU07mTSyWxrst4yTGH3jl7RGp4gb5klahiN4ohX
X-Gm-Gg: AZFdTZfjYf1hu3wfYWmR5UIxny/C0vjZvnqu/WsrTAVnBd1U2Fr9xYZuiXSRCv65CNw
	jZLBrIh4f4MHDQVcTPHzLtqYdB2ZnRFABUtVY9NnHo0MbcS/CswqzesLTanaZoRr1ep1avjQ6Wm
	+e6Wo3Ai41C5aTyMCqC+3cDb9DE/z62masd0HZru0bi2AVzLXxjMvDNjI2dERdIJyO6nUn87Xp/
	cZB4ZOcDwOvDecq2i3/eRw0EtWwNcTDC7KAJdjEZj5rd6sEvKA2xMD4J9IOBvjoUFlbWjrmL6V7
	cHkujv/Jn3wOk5CnNFE6wHcWEmLiZObXKC5Jej3QXkalE3/xGceC+7LiQcAohIWzp5nRpvs6LPV
	IpfDbGq9Q2fioEP2CiZQR4rAGtWjw2VanxysG5W8+61bPorzaps23D1sBRB3jNYSKvzVO9Pl03c
	MFlBLw+4Abl3DrWUsMO/u0cfrB8vpNMaVmQjHMJUwIf/Rfi8lFH6LvFTekF9T2OZteExCAquQTU
	x9Mc3IDJsnjdTAVQA9XOI01/Z7t3IhllOIsoqrJcd5KqBgL/1Jhb32Nrp/fjJPV82TfSsPxC1Dk
	M+UemWNdMi/MrYtAy3IFX+nY3lwzh5j6vTAi/tnBIO/eg6ExVUBgVduPaho6MTkDJAor5aLmJsd
	ESyk=
X-Received: by 2002:a05:600c:37c3:b0:4bd:cc46:8669 with SMTP id 5b1f17b1804b1-4bdcf8d62f3mr29882915e9.22.1797933967894;
        Tue, 22 Dec 2026 02:06:07 -0800 (PST)
Received: from DESKTOP-V28CTA4.localdomain ([37.111.138.171])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm288139995e9.5.2026.12.22.02.06.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:06:07 -0800 (PST)
From: Arbab Haider <arbabhaider649@gmail.com>
To: stable@vger.kernel.org
Cc: gregkh@linuxfoundation.org,
	sashal@kernel.org,
	brauner@kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arbab Haider <arbabhaider649@gmail.com>
Subject: [PATCH 6.12] qnx6: fix divide-by-zero and silent magic check in qnx6_mmi_fill_super()
Date: Tue, 22 Dec 2026 15:05:56 +0500
Message-ID: <20261222100558.87636-1-arbabhaider649@gmail.com>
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

