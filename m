Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934004;
	b=A9bJIXDdW5LU/Uv3Nvbde21ypxhq9uHepBGmkT9TRWN3vlFoq5At66K4KuDhAG4Donvx
	 7BTr/iKizztEu2ERV2ULsr/R4zdw6OJOr7QDNykNCzfC5kkuy8KB3NkC5ZxcNiDlhv1Jh
	 mMdsBwH5zi3NfXIRsl9AQZH8eafzo4sVZoGHSJ/f9SKyAyY5CIs0aflmmNz5e8YfAl8lV
	 8cMBrYtX9u067T0C2xbyR2ac5NYFhMLE3rZkysWz0vssbyXJugghLuqRqXBkAq9l49TW8
	 xAmhI/PzqCma5iCY0PPJUGuBq0eaisoGrk3WE/dGRcOORtN6UltkSmMW/vV23gopuDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=9ENFqNOHRpvLCn2HH+zUQrDVR430bMTZkPn3CGD9MMA=;
	b=rgJRNE8o0OLii0qSXliHq3DHw5ylU0FAifk383uicNWhvXBQRqk7FOh3tTx4LEMow1hA
	 KZ/cXrvD16LnGZ8dMg1U44kU/YcZch9WzgZ63df0szWUmUuo5Tc5B92QsUmvMx6U65U/l
	 64tP0xRqqzBoWCgQP+A2PC9Kw9oy6bQm7KLYBoKYRCJjHxc4aKhbRtvSSpUz0PxKazXka
	 bJtZVdWwEerTTQcBLoRlCPA2cGxI8T6Z5nzh2+AZTmqiBiEXEYq8w9QiMR2UoSPIXLH6Y
	 mMVY/RE3vuZ7/aw8rjYXD2xzskdzqZoBut0U34dU9lLwUohx7NWKAJTrz098xFnJemg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wG5WakJW;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F721606A334
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 10:06:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F721606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wG5WakJW
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso2496795e9.3
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 02:06:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797934003; x=1798538803; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9ENFqNOHRpvLCn2HH+zUQrDVR430bMTZkPn3CGD9MMA=;
        b=wG5WakJWFE3Fvc7IXN0wrma9Uoh5kGc1cir+xN9ofT3onMsrmKme6cZk8YLAmgZNPo
         aQzwZPtOWenbmWHinXpGoX/SdS1TOq6a3hzns0mKdf2LOU34hDDVRfPbhPTiirmaSv1w
         5nFfJX4/yc2dGBw593E7+CrUHHEiTMnTHZoBKeXkvKwBoLuWuaTiN5llH/ToJVyujcI+
         TSNjA38RDSge+l78OaApqQH6+I1EPblKiwLXpbk1HZa0Z60cy3Z+jCJu7VJR+x2gAOwu
         0KAovTtaYmwqp+71HVh8poF6kTYcFPdSOF+Vx8Gnd9zA0nEBRDtenJ1vNEkVq0E19z9Y
         UkRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797934003; x=1798538803;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9ENFqNOHRpvLCn2HH+zUQrDVR430bMTZkPn3CGD9MMA=;
        b=mQGXpWFbdY4k1h3Ec7B/V0HDOn6cOfZVp4tdIvEEoUEiERQOQoWZmWmnbkA1FnjmFV
         /RGnhmUiPdYbtG453Vm3Y9/An1VRaMfHBSw3IukCarpkVCh6AgCIdkGO1h8cXCcChyQ2
         M82heJbEDSAtuaNVFlUrkkKd4D/XfN1Hy1wGTEK5aaSPu0opb3XTVIxtkt1o+8/MnLMA
         uwZr6IKtQqtxT6NS+2k/Q48kI3362z/9C2ri4vKkWO84c0xoYBxHTRXX8Kc2vU1DExst
         ptzqnxPSyWsPMH3TF1Ky5broviX2tWb49WP7Mn/V98Arz3qGxHkH36jRtaB5VQNGPchG
         B0fA==
X-Gm-Message-State: AB4q+uH24W+AVR2rHcUE62M80TpaaPYMstXti+/YYLL9hjsEeNhWJAOi
	k+9h6g6iCfYptS4feZuEfwP4CR3DMQoITnVZ8vCVLe0upJ+IH8B0ohlsMkCmZfYT
X-Gm-Gg: AZFdTZfblKLAOSH3YgccT7pwZoA7AFQEKVQJjaRUtiLtnrA59AYTL1wvWCC7h00KlDP
	87zJxjp/N/FnDT+I79H4dSgxOUbJX2N2ORRaBbAr9nKH2Xby0jRbuCge8/x4xAaZnE4lXV2xtbi
	JAJomVXGOZFkogVgaWKzzVIAEOoivH7mDqG1YGz8wdaF90KAefMkhmMXmskzAYSjrndAucQ9K1I
	RnbJpngxNbrQrb0dAnmvb1YWRFH0fELrzzvUJ6FFaZw7wZSJVGc+F3Ia9a++PxqkwcEfPCfHzWA
	VVpuTyzKf/5luwMMK7rlOyM0lsLhoTnJE5Y9HVWGM5B60DifGRv9FfLniqz/7caJZMKGv8jtQW4
	Vu5bgfbWmubHo78Ar6tEI3Cb2EqN3oWL/k4G1oZ6+Y/V0V+AKNGayrCDTyd3cE4dQ296kfFb4zq
	8/qlGMUc4V0oCkZZoHovEGyPCRdVU4UMDH0dRwjjnCbBroXmE9wY4tyD1qdoy1haBxNn2AoiJZM
	iW9F2GEHI+1jIPWg9MZhR/vwCa7Bm0BKEN9/JS/iSP+B9+LDy9oERVJx5v8u0oSeyu7FxDM/SrX
	PweS2WtzVcZh3wDXFFBJ4rwI/3BMPhR0zR0KYleksXggs4DD6OZ4vXjSFNaAAHM8Vh2qid8VFxQ
	7oF0=
X-Received: by 2002:a05:600c:6287:b0:4bb:e7b4:31e8 with SMTP id 5b1f17b1804b1-4bdcf80a2f5mr29464085e9.0.1797934002575;
        Tue, 22 Dec 2026 02:06:42 -0800 (PST)
Received: from DESKTOP-V28CTA4.localdomain ([37.111.138.171])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm288139995e9.5.2026.12.22.02.06.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:06:42 -0800 (PST)
From: Arbab Haider <arbabhaider649@gmail.com>
To: stable@vger.kernel.org
Cc: gregkh@linuxfoundation.org,
	sashal@kernel.org,
	brauner@kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arbab Haider <arbabhaider649@gmail.com>
Subject: [PATCH 6.1] qnx6: fix divide-by-zero and silent magic check in qnx6_mmi_fill_super()
Date: Tue, 22 Dec 2026 15:06:00 +0500
Message-ID: <20261222100558.87636-5-arbabhaider649@gmail.com>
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

