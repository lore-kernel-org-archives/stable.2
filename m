Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797289365;
	b=E83LskBXDbMQFCNVCNwt3wACHGTbWSo39hjwAsJb6BKYPMrbkCO9ePsCuQJ2ae7to83P
	 rX1Pm79spoHmQK+/fU3mGK6kQJLkPtUp2ZeDQjlFOpGgPkD4fuX2BbhbQPaxE/xo5RScA
	 cZrJ8V04TYkBP5EX77oL+8I6kJVrn2H7IJnSLmizayAc2bRhf7XVCuhpp6OGfq5DzoR5U
	 bmedBNe42A/kw4pOimSCqIcued/Ulz40QDrrOfQnMLb0yHyV3jKekT9q/0pedIc4FE9n6
	 CaEmMiK1iBo2w+j9fIDFtVi4IYS3KrUlz0jT4M29r2y3QNpVf8ikuknhVKM5Mr7qY9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797289365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=kNmh/3Sr230uClVuXYaguMA/9SbYqF1V8eMuESylApM=;
	b=pndnqpV/jrjHb0mg7D87uWj/Yu7Q6huIdxvMV2qG6cT8wlkTmcZn6FkpBjacI9dC75AP
	 HA91KkPR7XZ2hIRDOrukdBn9YfqC9IObbGo3yjy4yWcPwHhXeytv7QXcM/vtKSZGTOAGa
	 dgKFeSqaIhvc7EqrqAn6ag6GSYfGhhGOCTuZUU5AmNTEN04ylnKEfQb8On/wlqIcGM6b0
	 nGmgSLgOdf4Rr56RjItNxEFw8jhKnGk95rYppG/uvRzuxVp3YlLZoRZ6OfnE9ZlcjLuZz
	 Q8oRpo8FYXcMji5znYklGXfwJJNHdJfP2fuj5smTXwQKcBATAzsbG0tR4YTfsLfCdgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhengdaniel.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IP3+Pmb2;
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA088606A33A
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 23:02:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA088606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhengdaniel.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IP3+Pmb2
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cc4ac5feaa4so38245a12.1
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 15:02:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797289364; x=1797894164; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kNmh/3Sr230uClVuXYaguMA/9SbYqF1V8eMuESylApM=;
        b=IP3+Pmb2e++JsQKqAKhDyGNOsaJsLPtoRAoWwxMPFuZLU7TSpoCyaPb/Wl/Au37r1l
         UeD05wHLb/+M0XitLsf+CQvsy1LRi/JOA6Mc94faawl97zA72+eq2190Syd+XnRnw5Ia
         4Dy6tG4sU4XnslS3SuXxI7Z7Rqk8obVzyZwN107iVu0IuM9uQFmlgbVyqnLBEemfY6I0
         Gd64TjytC6I1avw3tHW1GEqNESA/6yiKrNMKMnTU9wjdtokR4oKxqVnKg8wKh9qDH1up
         UKbwuD1F5DsEp++dbF5DbqVHdYu/FpFuS3lqUyddtMghGSGE8ZaxI9fZ0glVrCxNEbcM
         cM7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797289364; x=1797894164;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kNmh/3Sr230uClVuXYaguMA/9SbYqF1V8eMuESylApM=;
        b=V/qfsK6GLG8K9iQwCeS2ca/zzczODyBP6+Is6pZ94DF6uNZqkTWuTEMvXRNisQMdP2
         wSwomOdE0cjxBrXy+WHeH7CTXa4RSWB9MMlbIe2fUv/X/8QtF0n6Sng0f5aP4LxWDY5b
         1QJnvs5n51yEVdevgJQ3zOZxxNK+PqOiFLcFaoQRgGTWwVt8nkUWYZBtmh8DocK9LQkc
         WwNmyINEwdMgNVdvqe6OB0OhRXI22NDkYk3/cmIjLnFf6618vfguU5dHr2s5v5b3zavT
         AiBrNQNez0VRpYSKQtB+O2BO+jmbmOv2ChhkQYqPLyndTMU93rE5C3m9qSSN/GcJO0A1
         UEyw==
X-Forwarded-Encrypted: i=1; AL+hErHifODUFUI+CpCZNH94n18gA1TIQE4BSyYpqE9qh50xTdGY7GKS9ChSoAIE51umeFK69zgn+0w=@vger.kernel.org
X-Gm-Message-State: APuU4Z+cwTVPgUFr2taljL89OKhoxN8nuhZr28NUUbH1rOAcKLXeB5do
	t9fFut3iTNzzxgI4Z2nnMkvwbuthedc1BsfqZnEb0kcKitF3MttnscCEKoGy2pWsEKTOlvTAr/y
	HzMZQrwpiYun9Cz7lzHRaarai4A==
X-Received: from pggo29-n1.prod.google.com ([2002:a05:6a02:829d:10b0:ce1:50cd:1de2])
 (user=zhengdaniel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:c47:20b0:423:5c29:1ab1 with SMTP id adf61e73a8af0-42708b2b21amr79559637.91.1797289363925;
 Mon, 14 Dec 2026 15:02:43 -0800 (PST)
Date: Mon, 14 Dec 2026 23:02:38 +0000
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214230238.4139665-1-zhengdaniel@google.com>
Subject: [PATCH] f2fs: fix multi-device resize div-by-zero
From: Daniel Zheng <zhengdaniel@google.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
Cc: linux-f2fs-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org, 
	Daeho Jeong <daehojeong@google.com>, Daniel Zheng <zhengdaniel@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

update_fs_metadata() updates nr_blkz of the last device with
div_u64(blks, sbi->blocks_per_blkz) whenever CONFIG_BLK_DEV_ZONED is
enabled. blocks_per_blkz is only set when a zoned device is present, so
F2FS_IOC_RESIZE_FS on a multi-device filesystem of regular block devices
divides by zero. On x86 this oopses after the shrunk superblock has
been committed:

  Oops: divide error: 0000 [#1] PREEMPT SMP NOPTI
  RIP: 0010:update_fs_metadata+0x110/0x130
  Call Trace:
   f2fs_resize_fs+0x45f/0x5b0
   f2fs_ioc_resize_fs+0x84/0xb0
   __f2fs_ioctl+0x74d/0x840

blks is also negative when shrinking, which div_u64() does not handle.

Only update nr_blkz when the last device is zoned, and divide signed.

Tested by shrinking the last (non-zoned) device of a multi-device f2fs
on an x86_64 6.12-based kernel with CONFIG_BLK_DEV_ZONED=y, which oopsed
without this fix. Build-tested on this tree for arm64 with W=1.

The fix and changelog were drafted with an AI coding assistant (Gemini)
and reviewed and tested by the submitter.

Fixes: 2e2c6e9b72ce ("f2fs: remove power-of-two limitation of zoned device")
Cc: stable@vger.kernel.org
Signed-off-by: Daniel Zheng <zhengdaniel@google.com>
---
 fs/f2fs/gc.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/fs/f2fs/gc.c b/fs/f2fs/gc.c
index eaecad5e6..d2d62a188 100644
--- a/fs/f2fs/gc.c
+++ b/fs/f2fs/gc.c
@@ -2458,8 +2458,9 @@ static void update_fs_metadata(struct f2fs_sb_info *sbi, int secs)
 		FDEV(last_dev).end_blk =
 				(long long)FDEV(last_dev).end_blk + blks;
 #ifdef CONFIG_BLK_DEV_ZONED
-		FDEV(last_dev).nr_blkz = FDEV(last_dev).nr_blkz +
-					div_u64(blks, sbi->blocks_per_blkz);
+		if (bdev_is_zoned(FDEV(last_dev).bdev))
+			FDEV(last_dev).nr_blkz = FDEV(last_dev).nr_blkz +
+					div_s64(blks, sbi->blocks_per_blkz);
 #endif
 	}
 }
-- 
2.56.1.987.g2ec0ab4260-goog

