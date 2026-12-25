Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798204856;
	b=W1wQkyF5KIsEZrC7DLtixdYOBFXTOV+d8o4FzxN+eZ2nYymjthB92XkyBhn3OU/1lHOk
	 YvDTf64dMjw5gFoPi+CzjaYoM/VbWUxZPJ6MZ00gAKNLwMV9SjEflmQswXTEwiD+CfkEk
	 hQRfjTn+pm84evsFdcqk2IFtWqzVYP+7tTvb8BGQYPWI15pCkCGc66DX9EUsW5TOX8hrZ
	 4mmieDG0RAZ1UcrtbvPjopemV4fH/hNy39iJwWsCMt2i+GZxIx63trMROvGqeeBs68Vaj
	 WBUiEB/q7+F1Vko26eUaoinaZrF/hdgJQJjVzeTx5YTHbhyogi3bfjH/AcjW4tsaPmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798204856;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Xjq2p5DdFn2P09TvOaErW5RbiDkqHHJfh+1I0Gn2tYo=;
	b=mSWzkLrIiqLyXS7Pn7qndF2omSHOoE/6GgZ8rHWaJ/OmnkrEnd2gRN52Cgg9LbnBx3a5
	 mRmYDNDZ4RpeMR4NRvK+F74IKwVoxlMnCy7kIgDzNC9Rod0K0nCo1Rl9jouVRdWeAObFj
	 KHa/Wae+i+tnBpBKyAyYYNqbrt5bqIxnFaYXDhSytAdbN9LHkQ659yB6tzS5b9vlrBh/o
	 52/8Jwh5zVWMrAr4qLsjo0mI3fGD+6T2c2CcIvxfhPcCl6VlugpGPKqoa9nGRERvRhLkc
	 alo5zT/Dl0RrlFUh+Cb4BO1Y3ZVpkkF2Kuomwg1QfbNT+iIv7GsI2h8bi5tKE2ZXcjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZQi8czMc;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88FCD606A31A
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 13:20:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88FCD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZQi8czMc
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5990c7b0cdso497546466b.3
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 05:20:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798204854; x=1798809654; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xjq2p5DdFn2P09TvOaErW5RbiDkqHHJfh+1I0Gn2tYo=;
        b=ZQi8czMcEV5JuShgOh5yfkoc/s0VO3JjFqxC5fe9sJdQ6NW1cEDAIc4zWTKIhZK3mZ
         4F2d2VeG5VUn86/PMXYSKIvdHWVFWjUgRmqqwFWItvYDwyoCGXhx607xao4XSfsVoVoC
         rJCEFonFsAZqagxq3WYnMiZWuWt8JRtCInVnsEVWZGjCOWwQPoZle7YbfpOvy32Wqo56
         4LLDlQQYFM8PTtIZEu49L40MRSYPhkMDii7upFPWx/MUS7oX5zr26YcepONd+ex4dKl4
         AB0tLNQu37f4uRISDjsSDIyeLyDCMXWyu+2vUq+/NkYvoxXA0aVQC8lBPRFZihVMhTKA
         dfnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798204854; x=1798809654;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xjq2p5DdFn2P09TvOaErW5RbiDkqHHJfh+1I0Gn2tYo=;
        b=r5d6vC0jjhtrvyqN1ELV9XqSUykde/My46fXgKY9s1uTgQjanu2o3tl19IFdQo5I9V
         IWNiW5PazyZ8WAFja5KCyFKfP8b8kahlRwdOYm6vlFWvxefcfqJ92byWjqBsNB6N66oh
         3fFVfhtnvZioB1xGhdzV+IgUwGVgyyv3TosxLY3ztq4QWZ/J7rr88DkCn1j3H1Iqi8QX
         WPhAw9dF/qqjqpFnln/gE4ZSPv39VzQpMW4LlARbQG4MPddTmxt8GxGKTPS8gsZarMzg
         rwHtWDnmC80i2/s3tX6O3keMJTfyYptXM9fArhxixyZvx1R24/At5zug9WvSZMOFWjNq
         8y/Q==
X-Forwarded-Encrypted: i=1; AL+hErFNxRaMFfUgFdymcSZcNXdgV4AcaXlm2v1Sgou5Jv8oK79KAsw1B3AIo19MVnharuLjr0q0xIM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnKf/lwtQbhW/vV5CS9j5J/J/JJLDHzMMS5By21tRh2NLM4X7r
	x86JbQM8vYreDLVveydKjNFaoEOwhiohXstAXMl6eeNfcDqQ6M1ELC2w
X-Gm-Gg: AZFdTZdDCRz+MZjKyq3SGjMiFBoP3hfrhxRiiNsgnWc0bXCc1EvMwz+mx1dA5picWOw
	zgcvWG7huMoKdRgBFK6MahfQQuIefqcsiBaitRYCZWI3vyqnYXPvh7bwCEa90xRMIpBd/yi7YS7
	06YA3XNIYrJy3JVpnJXhvnA08AWA0utD3gAdTq1ilAfRcrbgKkX6kyuOi2jdCYCsIygjxWYyDzo
	JAXfg2Ey9PHVXuX958Zq1DSRmRhYUGoVgpZ7IPm/j4QqjlkAH0XGtbYumugPsrkRC9XjMDE6EDg
	WvRhB5Z4qdRgc+8CpfkCfXPeP1D+5/OFaZMqZM53rqA3IQYgiEIzZw9GaMwMR2wp1VkZwmvQv3p
	xckOk3k2+Dwy6mo2agxV9nuklc/pKaQ02bJmJbKLTv7QDdvCr1tVb0b/59ejhtuuQdJrys6TLz8
	STXKBu2whkc4rTL+8nJH/0JC4BoN2+TPyO5cGG1zhDTtgpCBy23F11bl5138CxJOWI9y9VpK47l
	OfUeWvefLaYYqKOtTBDESGcWHwADdGqetc26Bzu9Pau9r5MoQHPkijlxh80cay6tUF8Il13TZHv
	PJI6mWaEPESXy+4zNs6RDDk4q8ICZ5Pg9ozNc7/jEfR/fmU8eHZnHoSr4iBDJO1LkA==
X-Received: by 2002:a17:907:3e99:b0:c2e:6a4f:a88b with SMTP id a640c23a62f3a-c59ea4cd657mr721051666b.0.1798204853642;
        Fri, 25 Dec 2026 05:20:53 -0800 (PST)
Received: from archlinux.dubki.hse.ru ([31.77.236.36])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f2c9dsm521189166b.32.2026.12.25.05.20.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 05:20:53 -0800 (PST)
From: Kirill Vanzha <vanzha.kirill@gmail.com>
To: jaegeuk@kernel.org,
	chao@kernel.org
Cc: frank.li@vivo.com,
	linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	lvc-project@linuxtesting.org,
	Kirill Vanzha <vanzha.kirill@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] f2fs: flush s_error_work on early mount failures
Date: Fri, 25 Dec 2026 15:43:07 +0300
Message-ID: <20261225125358.560130-2-vanzha.kirill@gmail.com>
X-Mailer: git-send-email 2.56.1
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

f2fs_fill_super() initializes s_error_work early, but the only
flush_work() on the mount failure paths sits at the stop_ckpt_thread
label.  Failure exits that jump to labels located after it in source
order skip the flush while still freeing raw_super and sbi, a pending
f2fs_record_error_work() can run afterwards and touch freed memory.
The same holds for sbi->devs: exits to free_devices and below destroy
the device list while the worker may still reach FDEV(i).bdev via
f2fs_commit_super() -> f2fs_hw_is_readonly().

A crafted image with a single-segment checkpoint area and zero-length
SIT/NAT/SSA areas passes sanity_check_area_boundary(), which makes
main_blkaddr == cp_blkaddr + 512.  f2fs_get_valid_checkpoint() then
reads checkpoint pack 2 at cp_blkaddr + 512,
f2fs_is_valid_blkaddr(META_GENERIC) rejects the address and calls
f2fs_handle_error(ERROR_INVALID_BLKADDR), which schedules
s_error_work.  Both checkpoint packs are unusable, the mount fails
with -EFSCORRUPTED, and the cleanup frees raw_super/sbi with the work
still queued.

Flush s_error_work at free_devices, before the device list is
destroyed, and at free_sb_buf, before raw_super and sbi are freed.
Also move INIT_WORK() above read_raw_super_block(), the
sb_set_blocksize() failure path jumps to free_sb_buf before the
current INIT_WORK() site flushing a never-initialized work.  On these
early failure paths no background threads are running and the error
worker does not requeue itself, so a plain flush_work() is sufficient
and preserves pending error recording.

Found by Linux Verification Center (linuxtesting.org) with Syzkaller.

Fixes: ca8b201f2854 ("f2fs: fix to avoid potential deadlock")
Cc: stable@vger.kernel.org
Signed-off-by: Kirill Vanzha <vanzha.kirill@gmail.com>
---
v2: Move flush_work() from stop_ckpt_thread to free_devices, so it
runs before destroy_device_list(), as suggested by Chao Yu

The patch is based on the bugfix/common branch of the f2fs development
tree:
https://git.kernel.org/pub/scm/linux/kernel/git/chao/linux.git/log/?h=bugfix/common

 fs/f2fs/super.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
index c8ed294ed74c..409960deefec 100644
--- a/fs/f2fs/super.c
+++ b/fs/f2fs/super.c
@@ -5326,6 +5326,7 @@ static int f2fs_fill_super(struct super_block *sb, struct fs_context *fc)
 	init_f2fs_rwsem(&sbi->quota_sem);
 	init_waitqueue_head(&sbi->cp_wait);
 	spin_lock_init(&sbi->error_lock);
+	INIT_WORK(&sbi->s_error_work, f2fs_record_error_work);
 
 	for (i = 0; i < NR_INODE_TYPE; i++) {
 		INIT_LIST_HEAD(&sbi->inode_list[i]);
@@ -5356,7 +5357,6 @@ static int f2fs_fill_super(struct super_block *sb, struct fs_context *fc)
 		goto free_sb_buf;
 	}
 
-	INIT_WORK(&sbi->s_error_work, f2fs_record_error_work);
 	memcpy(sbi->errors, raw_super->s_errors, MAX_F2FS_ERRORS);
 	memcpy(sbi->stop_reason, raw_super->s_stop_reason, MAX_STOP_REASON);
 
@@ -5758,10 +5758,14 @@ static int f2fs_fill_super(struct super_block *sb, struct fs_context *fc)
 	f2fs_destroy_segment_manager(sbi);
 stop_ckpt_thread:
 	f2fs_stop_ckpt_thread(sbi);
-	/* flush s_error_work before sbi destroy */
-	flush_work(&sbi->s_error_work);
 	f2fs_destroy_wq(sbi);
 free_devices:
+	/*
+	 * f2fs_record_error_work() may access sbi->devs via
+	 * f2fs_hw_is_readonly(), so flush s_error_work before
+	 * destroying the device list.
+	 */
+	flush_work(&sbi->s_error_work);
 	destroy_device_list(sbi);
 	kvfree(sbi->ckpt);
 free_compress_cache:
@@ -5789,6 +5793,12 @@ static int f2fs_fill_super(struct super_block *sb, struct fs_context *fc)
 	/* no need to free dummy_enc_policy, we just keep it in ctx when failed */
 	swap(F2FS_CTX_INFO(ctx).dummy_enc_policy, F2FS_OPTION(sbi).dummy_enc_policy);
 free_sb_buf:
+	/*
+	 * s_error_work may be scheduled on early error paths that bypass
+	 * the flush at free_devices, flush it before freeing raw_super
+	 * and sbi.
+	 */
+	flush_work(&sbi->s_error_work);
 	kfree(raw_super);
 free_sbi:
 #ifdef CONFIG_DEBUG_LOCK_ALLOC
-- 
2.56.1

