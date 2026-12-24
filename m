Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075154;
	b=5LAiXKK1DNOSo+RgaeGhMxaGXotwwLbaGNn/Bxuy810Wt8Lo+YWnrx2aoIt4BKS1kTvt
	 eVimL/MAklln1W+HiZlry++iBdf6UBmpAVyuQKUkCFxQZCrFiwP4QFSzaUwcnO7Gx89ei
	 F89NIM+mexa2+mjxKzHSzNjXHPTolMyzsaMlksqb0N3xQqM1gddARZGkLRLxyRIaSSKPa
	 mIQyBx/kdfbI6fRE0Lx6l8aBaSyDJ5mzGMC3q+yZOX/VZH/un+Lo6lTVrJJpxaRf3Ekj8
	 KEwIr4SKsaf6aJq8cAdyYfbiZfqxUhnn2xnxqIn0VqbgdNLFuumryQHJEHMtzm7EoCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=h/7QHXnavdITCLCVKb3hIPLAWKCtjHT5KbH8RGYm9rw=;
	b=5MDTSnrF8vhzq4eEDKmlx7kdt5R206crTIlnUyNLR5SWJCoSiEC0Dgr9J0JXVXMuENdY
	 olNEZ+JK99IfrvWh0qei48ar67bYHKAHmTpsytckZz5CXbFcmocWCPg/nEEfVqNSjVZ36
	 Rx1PhYclJvlN0pCrgm5JS/HRMap9y8iK46XSsaWJsuUbqcKpTDn7gfN/dAb2kLJHd7F26
	 hKY7Fdy3vfHDM6NZoh8IRIwjkTsdsQH0asS7A3a5i/fDDaI5NFGWfpmacjSTCj6IExmvg
	 Q86cYgANJfLd8zA+ebb1qhn5fbEH52yHLSdQEX/UZZNqX55+AbdgvtKw+KnoTtUkB2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=78researchlab.com;
	spf=none smtp.mailfrom=78researchlab.com;
	dkim=pass header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=rzsKIKTU;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82C47606A31F
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 01:19:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82C47606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=rzsKIKTU
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1a3c08d6928so2740115c88.0
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 17:19:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=78researchlab-com.20260707.gappssmtp.com; s=20260707; t=1798075153; x=1798679953; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=h/7QHXnavdITCLCVKb3hIPLAWKCtjHT5KbH8RGYm9rw=;
        b=rzsKIKTU188Ka/ZWdApPqiw+nEaWds/GN5mumn8VTHVCTZ/AlKKWjhAjxbAZZZMaSy
         kmc5QSEAqAhAvWrYTf4iwV2NDgKFlD0USmCzl+vXW9dfwb9a7HDliFpJvxELLnvWIfb1
         nHV7ct9gXulJ1cmr0CRNwto37AT14MDp2G4iQzIysXrXj1hXE/en7NS+OttDcrv07Ik6
         lokHIf1I3KpCE0Hu4U4Ob4+R5TaoUFdL7Um6ziCWkcskgznVAVlp+P+GXZX3zI01Jk++
         iTwONhuUAswjn6CeJJ1CAp49xv/rq7bN0Np/TIuw/d5GJDei17a79lzJl9DuT/Y3npLX
         PTnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075153; x=1798679953;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h/7QHXnavdITCLCVKb3hIPLAWKCtjHT5KbH8RGYm9rw=;
        b=o/4bDOSdqayLoC2IHZIxtG9FTatNrXGsrAfkmCBiDvqBHBRG9XZpDw2+12KsdieJm8
         JpnlYyAmdImqtRihw3pqOLQZt7vgq9dCddMzfjss388ku11AZjb+1ZiIEdsT7ZCzbgXa
         OClKYffo9ItuCgVqwhfAVKEsf+L/YAd7X/3BMzlXDcOBgURWhTqpF70ZEMSHgRZAv8WK
         wLcupRIXqFn48IAP5KUiKqBOxHTAI673WuEmYMHf6cwDXQPMoZmGvrpvSRdxMnkGFE7B
         iePt55mM8RWskn8EAWERcxM/Lw9FxgMn08LrC5dvmYHVnCxXsuTrwwLuutLAGlJRrmTl
         3m1Q==
X-Forwarded-Encrypted: i=1; AL+hErE5IoRAsiyrs6iKQk2xhm1QXvof8k+ro/+9DqnSfhCopGrJLoHPrtbQR5pSE6BzhCTrAnkZf1I=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsnR6I8nt8OUGbyIJ1UR3BCXwRET47nehdoWtVAEVsCWFSBput
	n74WVV9HtPG1gBmuuiJSViamAsP0L/Oz2Wmc8rESc3t3i3eANz1KMEtDaDxIaCuN2GM=
X-Gm-Gg: AZFdTZcG8YfhljpQGuu8LER6pHpxmGPE0v7oadYtt+KW3HqVmSyO8WhGbTvGn30RoWj
	6udBAhTA7ShIDcbj470e4+GJ96W3iLPoFEb9fP6wCTvW5Dz3oDGSuCg+mUsQ8JiSL2Ui/mQcEDL
	6RezB6vKHHym95nYznq5eN0sPk4cmnVygpnenPDkEpx2dMsf4VNxdEmqBgOffoU4yLFKclh2GgW
	93tjx4EgaIF06lYGWiYQ16Xcr2bLZJfqUW5s8nMcoU3HQqrE0DJDtpENsxZvW7w0LOQugBEIINW
	FyEnsqRgr5JrOFe62WDoWVJJyoEKqKv96Q1ZsdTEfjcE+uPuhy+GL78xY3ZHoEmUa0p5+RpOnw5
	kX5VDqCL6kQTSuvgHafCGTeDkWNfMf0yew7A+RPx8nlrhWvHiN5Iihr4c/+/Z7cbZiujBUXAZCn
	FLHk8qgd6s0lgIlBmeZMo+KCTnHiN7ISmg2qzGJQuLRH+U8TZunNis8aNy1i8KBEBPhKF7buho2
	kXuutiKI2Qo3hZF/c6QX4zQogCrfQ/MyC4LXwuEE1bHNhErgD9O2z1Awag8iOpFEWaFTWl9rSj7
	gMWdksQy0saoCTWDMNofO5XITLYed/QCXBRKBLQrn9YXGIbYXypZHEYJHbYFfHAnHfWMaQsllMl
	z6J1k97hOYYgBX2ELfWj08Q==
X-Received: by 2002:a05:701a:8157:10b0:1b5:b04:139 with SMTP id a92af1059eb24-1c9ac57aa6dmr6420632c88.0.1798075152444;
        Wed, 23 Dec 2026 17:19:12 -0800 (PST)
Received: from Dellsktop.tail980dc7.ts.net (mail.purplehound.io. [59.15.227.117])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160189a4csm44232724c88.13.2026.12.23.17.19.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:19:12 -0800 (PST)
From: Yonghun Shin <choam2426@78researchlab.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	Yonghun Shin <choam2426@78researchlab.com>
Subject: [PATCH v2] ksmbd: apply the remaining byte-range lock checks per open
Date: Thu, 24 Dec 2026 10:19:03 +0900
Message-ID: <20261224011903.712-1-choam2426@78researchlab.com>
X-Mailer: git-send-email 2.47.3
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

Commit bfefe7354319 ("ksmbd: apply byte-range lock checks per open")
made SMB2 READ and WRITE check byte-range locks unless the file itself
was opened with an SMB3.1.1 POSIX create context. The other callers of
check_lock_range() were left as they were: truncate (end-of-file and
allocation information), FSCTL_SET_ZERO_DATA, FSCTL_FILE_LEVEL_TRIM and
FSCTL_SRV_COPYCHUNK(_WRITE) still skip the check whenever the tree
connection has POSIX extensions enabled.

The tree flag only says that the client negotiated the POSIX extensions.
On such a tree an ordinary open from one client can still truncate,
zero, trim or copychunk-overwrite a range that another client holds an
exclusive byte-range lock on, and a copychunk can read from a locked
source range. A WRITE of the same range through the same handle is
correctly refused with STATUS_FILE_LOCK_CONFLICT.

Make these checks depend on the open, as READ and WRITE already do:
skip them only when the open itself carries the POSIX create context.
For copychunk, check the source and destination opens separately, and
always validate the chunk ranges before the lock checks. The copy loop
repeated the range check only because the first loop could be skipped;
as that loop now always runs, drop the copy loop's check.

Tested on a KASAN build with a test client that takes an exclusive lock
on one connection and modifies the range from a second connection that
negotiated the POSIX extensions. Before this patch truncate, zero data,
trim, and copychunk with a locked destination or source succeeded in
10/10 runs each. After it they return STATUS_FILE_LOCK_CONFLICT in 10/10
runs each, and the target file (for copychunk, the destination) is
unchanged. Opens with the POSIX create context still skip the lock
checks, and trees without POSIX extensions behave as before.

The problem was found, and this patch written and tested, with the
help of an AI assistant.

Fixes: c36fca8630dd ("cifsd: add the check to work file lock and rename behaviors like Windows unless POSIX extensions are negotiated")
Fixes: 8b57448a147d ("ksmbd: honor byte-range locks for zero data")
Fixes: a72692c5bcab ("ksmbd: support file level trim")
Cc: stable@vger.kernel.org # 6.18.x: bfefe7354319: ksmbd: apply byte-range lock checks per open
Cc: stable@vger.kernel.org # 6.18.x
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yonghun Shin <choam2426@78researchlab.com>
---
Changes in v2, after Sashiko's review of v1:
https://lore.kernel.org/linux-cifs/sashiko-outbox-285252@kernel.org/

- Drop the range check from the copy loop of
  ksmbd_vfs_copy_file_ranges(). With v1 the first loop validates every
  chunk before anything is copied, and nothing changes the chunks in
  between, so that check could no longer fail.
- Tested on mainline 204d9a62039b instead of db76e4b3b62c.

v1: https://lore.kernel.org/linux-cifs/20261223015903.18353-1-choam2426@78researchlab.com/

This covers the callers that [PATCH 15/22] "ksmbd: apply byte-range
lock checks per open" left on the tree flag:
https://lore.kernel.org/linux-cifs/20261017010344.11478-15-linkinjeon@kernel.org/

Tests in QEMU with KASAN on mainline 204d9a62039b alone, with v1 and
with v2, each case with an ordinary open on a tree with and without the
POSIX extensions, and with a POSIX open:
- The lock cases of the changelog plus WRITE as a control, 10 runs
  each: v1 and v2 gave the results in the changelog.
- A copychunk of three 1 KiB chunks with the first, middle or last one
  out of range, 5 runs each: v1 and v2 returned
  STATUS_INVALID_VIEW_SIZE with nothing copied. Without the patch, on
  the tree with the POSIX extensions, the chunks before the bad one
  were copied first.
- Three valid chunks (all copied), and a middle chunk starting past
  the end of the source (first chunk copied, then
  STATUS_INVALID_VIEW_SIZE), 5 runs each: the same on all three
  kernels.
- A cifs mount with and without the posix option worked on all three.

No KASAN report or warning on any kernel.

The patch is against ksmbd-for-next (14be9d75aaad) and applies to
mainline 204d9a62039b as is. 7.3.y needs bfefe7354319 first; after it
the patch applies to 7.3.10 with offsets (not built or tested there).
6.18.y needs it as well and a manual backport: it has no
ksmbd_vfs_trim_data() and no ksmbd_vfs_copy_range_valid(). 6.12.y has
no is_posix_ctxt.

A reproducer is available on request.

 fs/smb/server/vfs.c | 40 ++++++++++++++++++----------------------
 1 file changed, 18 insertions(+), 22 deletions(-)

diff --git a/fs/smb/server/vfs.c b/fs/smb/server/vfs.c
index 47681d3f3be2..f695420de996 100644
--- a/fs/smb/server/vfs.c
+++ b/fs/smb/server/vfs.c
@@ -889,7 +889,7 @@ int ksmbd_vfs_truncate(struct ksmbd_work *work,
 	/* Do we need to break any of a levelII oplock? */
 	smb_break_all_levII_oplock(work, fp, 1);
 
-	if (!work->tcon->posix_extensions) {
+	if (!fp->is_posix_ctxt) {
 		struct inode *inode = file_inode(filp);
 
 		if (size < inode->i_size) {
@@ -1067,7 +1067,7 @@ int ksmbd_vfs_zero_data(struct ksmbd_work *work, struct ksmbd_file *fp,
 		return -EINVAL;
 
 	smb_break_all_levII_oplock(work, fp, 1);
-	if (!work->tcon->posix_extensions) {
+	if (!fp->is_posix_ctxt) {
 		loff_t size = i_size_read(file_inode(fp->filp));
 
 		if (off < size) {
@@ -1201,7 +1201,7 @@ int ksmbd_vfs_trim_data(struct ksmbd_work *work, struct ksmbd_file *fp,
 	int err;
 
 	smb_break_all_levII_oplock(work, fp, 1);
-	if (!work->tcon->posix_extensions) {
+	if (!fp->is_posix_ctxt) {
 		loff_t size = i_size_read(file_inode(fp->filp));
 
 		if (off < size) {
@@ -2207,23 +2207,23 @@ int ksmbd_vfs_copy_file_ranges(struct ksmbd_work *work,
 
 	smb_break_all_levII_oplock(work, dst_fp, 1);
 
-	if (!work->tcon->posix_extensions) {
-		for (i = 0; i < chunk_count; i++) {
-			src_off = le64_to_cpu(chunks[i].SourceOffset);
-			dst_off = le64_to_cpu(chunks[i].TargetOffset);
-			len = le32_to_cpu(chunks[i].Length);
+	for (i = 0; i < chunk_count; i++) {
+		src_off = le64_to_cpu(chunks[i].SourceOffset);
+		dst_off = le64_to_cpu(chunks[i].TargetOffset);
+		len = le32_to_cpu(chunks[i].Length);
 
-			if (!ksmbd_vfs_copy_range_valid(src_off, len) ||
-			    !ksmbd_vfs_copy_range_valid(dst_off, len))
-				return -E2BIG;
+		if (!ksmbd_vfs_copy_range_valid(src_off, len) ||
+		    !ksmbd_vfs_copy_range_valid(dst_off, len))
+			return -E2BIG;
 
-			if (check_lock_range(src_fp->filp, src_off,
-					     src_off + len - 1, READ))
-				return -EAGAIN;
-			if (check_lock_range(dst_fp->filp, dst_off,
-					     dst_off + len - 1, WRITE))
-				return -EAGAIN;
-		}
+		if (!src_fp->is_posix_ctxt &&
+		    check_lock_range(src_fp->filp, src_off,
+				     src_off + len - 1, READ))
+			return -EAGAIN;
+		if (!dst_fp->is_posix_ctxt &&
+		    check_lock_range(dst_fp->filp, dst_off,
+				     dst_off + len - 1, WRITE))
+			return -EAGAIN;
 	}
 
 	if (ksmbd_stream_fd(src_fp)) {
@@ -2309,10 +2309,6 @@ int ksmbd_vfs_copy_file_ranges(struct ksmbd_work *work,
 		len = le32_to_cpu(chunks[i].Length);
 		copy_len = len;
 
-		if (!ksmbd_vfs_copy_range_valid(src_off, len) ||
-		    !ksmbd_vfs_copy_range_valid(dst_off, len))
-			return -E2BIG;
-
 		if (src_off > src_file_size || len > src_file_size - src_off) {
 			/*
 			 * macOS can reuse the main file's chunk list when copying

base-commit: 14be9d75aaada119c6bf73595816040417a742dc
-- 
2.47.3

