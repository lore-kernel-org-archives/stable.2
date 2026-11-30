Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796058417;
	b=YSyfonAjHOP8otbt6yfsq1cpR6gLWX2e5udXymz4uVu82T61d4zo7pR8jv52dfq2zmbc
	 wC7fNykVfvvLwSCVumh5b1k3VowcJ85MG3R8h46/nnfTAIeOPRH7ou1PuukMfy+mxNSUp
	 mVd+b0l700WGTX6JYkUoECg1zefv1KCJTo8V9JCu6MPF4Iy2b/9QexvZ+j30e7DG4gyNd
	 SqtFbTvFniox0djxcZy2TCI7qouKx/UU7+6TzP2Bb27Ungg++Q8b6Du6xnMDuK/v4F9Lf
	 /HA9bAcs2OPXMK9lErFe2lCUDjAL/ZBoXpGjKDwYsupZIYrDa0RAUnzouzfVKvCkZDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cfnXvviFz9mf1kvovRS8Hceb1o9AK1VxWbrdmRDSjRE=;
	b=aeuqRQb6AXtWarpdtmHDcxDJCq1ei0WLbf/mxXdnOGF2jfHra1kKtdhfQV7A2ww9KIBW
	 EAS9H2DlGZPu5hLQ4peYMvh5BrEpDatRJQsOtC5PdyphnQkhoLOJcd5tkKwpmtn+BOW5r
	 S1IPWX+TyEOj3B00VwdfzvdpI9AHMMmBH/sjhL592oSe9spg7qBg1C63Zbv6gzt/yQNem
	 6M2KfYcGJA6351N5yI8K7jQwVwVhg23k9Re8X2xX2x980EhiwhNPef1OaGqYe4Z1qn+NU
	 12C+WQuppp+Woo6F7HQpkMHS4QKBuiowvOWKG6kD/JofLEGnO8HcxOBoHtCBolJ0qIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d3aMi1uB;
	arc=none smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B008A606A320
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 17:06:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B008A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d3aMi1uB
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3ae81ae52ffso82572331fa.2
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 09:06:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796058415; x=1796663215; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cfnXvviFz9mf1kvovRS8Hceb1o9AK1VxWbrdmRDSjRE=;
        b=d3aMi1uBZnymA3cCKjJj1H5lwE3lu9z+/7Y1hrElklE26r2ng7ixZgIvCyFR7jFpZC
         ZWBtges4Zo0xxHicDmb03jNNWHAg6vBWLU08KwpLkIoXtb09pKqYsqY3evhUc/G1vr3k
         +PC+Wzqb7rdOb1kF1PE2emg4naCIrMzc8ro6uTgDfCHlI3aSTDHkdAEHdEvL8MrgWEpH
         //10Po/BlvASuf34iWoC2UM73L4OSpc0SY1EL7bb+VZwXagkghFc0AQEUXOMPTecjjn+
         5VZJH64/T02g2tEKx42EfAZRC0RVPnDYcZBwe41coC1Wd7KoVxjHkahWVtDYsYQdaToC
         MgVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796058415; x=1796663215;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cfnXvviFz9mf1kvovRS8Hceb1o9AK1VxWbrdmRDSjRE=;
        b=bpYkGt0LBM3+AegvKKzf7V0DQ0ZEmh19hGTuIXVSWldoFlsR12IDyck6Nf4E6/nd0z
         AQQyzlLtMZmh6Y4KFwQrZ0bZC8Q8I41CzoXSmeQyStDogV5M7wR0KpNnDSsunV9MgTRr
         9/0T625jopn7gpD/fhQZnj6ZYYpXvXDEWGHfMm6C92MKEJom1Q3DP1+t9I0NjFURODc/
         v4032dsp6I/yFX2gR+BMU86UMdmlujAO6AYIMYyXtLNyJ15Dri0LwNVGb7s0Omg+0oKv
         c35wj5fZclHDQaSByAa/FjNHf97olP8ioArjHlVf+GTviO/zVB1I/556DJQgpVKsc8Io
         qELQ==
X-Forwarded-Encrypted: i=1; AL+hErFASwK8Ypi8k1bWaaI+kL5RX/Ht24vkFnplPjbIioJO0KCwHNTyItRU8p5w7hF9KwUM25Z3doE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8v0GYREVQD+UPL8EEnSTMZPNDtn5jgqVxcJefyrNK0uad6RwBl
	EYoEcPfOuKVCJ7V5tTO5vNxzOpcS+EyJCc+EWPd5AnjNcoiRpwn70xqO818u7VDQWo6Mtg==
X-Gm-Gg: AZFdTZdtJYwDchTP3oN95HOnZ1ekoOwdFXh0Ci7wq6zBgm1/pIzQr9HRhRyC7vIPgAJ
	vzhNTioGH+6u9Ft2G2EBoSYx6d9h5lVtrBgldOcOsDsg3yetg7mCP4dWspnliMEWnD6htT5bMkE
	nRP8WC08/5H3UbmpFbo6kCNoLDb+4KfglkUO4VElZVS0vFIgH3lDiaSQS0d0FUfEgODEfcx2RCS
	AL07YEDsb8ewH+hqUk6TDzfF1zALN+dleZOUuWV7iLZWwh7ue+3GyAwfTi2F/qHpU471hPqsxMb
	lC3+xeENaLYWaaoGdXbYKiaL1cejOcr8KW1gBxK+o24viHuLbZRFVobCqgsl6Ebnorc/QVI4Y2O
	/GrgF+dQCbP2sTFCy/SpF++Medu5r8ZblNuE0E32DyMX/che8gsl6vGN97p/zcaf7AuE3PZzSVD
	EbzacRQMgpiDPPeKuVpOlufroNDKluNbEgsgJ9LJGVuJIEZzrQMqjl+P9ky7mojMr5UfDL8wnAG
	V8Q9mr1UIdHC+M6eMHNlegj9aYj6qMCNMyU4tHru5tpYJwOjSwm5wymQfbLZMZt1qhNOMD9K/yC
	ddZkXufcpSgsgvTW4H9b4FRi3cjuIVc=
X-Received: by 2002:a05:651c:418c:b0:3ab:716d:6406 with SMTP id 38308e7fff4ca-3ae7f9f4057mr74302401fa.17.1796058414677;
        Mon, 30 Nov 2026 09:06:54 -0800 (PST)
Received: from archlinux ([92.36.107.34])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3ae805575aasm85403981fa.33.2026.11.30.09.06.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:06:54 -0800 (PST)
From: Kirill Vanzha <vanzha.kirill@gmail.com>
To: jaegeuk@kernel.org,
	chao@kernel.org
Cc: frank.li@vivo.com,
	linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Kirill Vanzha <vanzha.kirill@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] f2fs: flush s_error_work on early mount failures
Date: Mon, 30 Nov 2026 20:06:11 +0300
Message-ID: <20261130170615.150247-2-vanzha.kirill@gmail.com>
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

A crafted image with a single-segment checkpoint area and zero-length
SIT/NAT/SSA areas passes sanity_check_area_boundary(), which makes
main_blkaddr == cp_blkaddr + 512.  f2fs_get_valid_checkpoint() then
reads checkpoint pack 2 at cp_blkaddr + 512,
f2fs_is_valid_blkaddr(META_GENERIC) rejects the address and calls
f2fs_handle_error(ERROR_INVALID_BLKADDR), which schedules
s_error_work.  Both checkpoint packs are unusable, the mount fails
with -EFSCORRUPTED, and the cleanup frees raw_super/sbi with the work
still queued.

Flush s_error_work at free_sb_buf before raw_super and sbi are freed.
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
The patch is based on the bugfix/common branch of the f2fs development
tree:
https://git.kernel.org/pub/scm/linux/kernel/git/chao/linux.git/log/?h=bugfix/common
 fs/f2fs/super.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
index 0cbcc1bc9c42..e300e5445641 100644
--- a/fs/f2fs/super.c
+++ b/fs/f2fs/super.c
@@ -5245,6 +5245,7 @@ static int f2fs_fill_super(struct super_block *sb, struct fs_context *fc)
 	init_f2fs_rwsem(&sbi->quota_sem);
 	init_waitqueue_head(&sbi->cp_wait);
 	spin_lock_init(&sbi->error_lock);
+	INIT_WORK(&sbi->s_error_work, f2fs_record_error_work);
 
 	for (i = 0; i < NR_INODE_TYPE; i++) {
 		INIT_LIST_HEAD(&sbi->inode_list[i]);
@@ -5268,7 +5269,6 @@ static int f2fs_fill_super(struct super_block *sb, struct fs_context *fc)
 		goto free_sb_buf;
 	}
 
-	INIT_WORK(&sbi->s_error_work, f2fs_record_error_work);
 	memcpy(sbi->errors, raw_super->s_errors, MAX_F2FS_ERRORS);
 	memcpy(sbi->stop_reason, raw_super->s_stop_reason, MAX_STOP_REASON);
 
@@ -5702,6 +5702,12 @@ static int f2fs_fill_super(struct super_block *sb, struct fs_context *fc)
 	/* no need to free dummy_enc_policy, we just keep it in ctx when failed */
 	swap(F2FS_CTX_INFO(ctx).dummy_enc_policy, F2FS_OPTION(sbi).dummy_enc_policy);
 free_sb_buf:
+	/*
+	 * s_error_work may be scheduled on early error paths that bypass
+	 * stop_ckpt_thread's flush, make sure it is flushed before
+	 * freeing raw_super
+	 */
+	flush_work(&sbi->s_error_work);
 	kfree(raw_super);
 free_sbi:
 #ifdef CONFIG_DEBUG_LOCK_ALLOC
-- 
2.56.1

