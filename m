Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455528;
	b=tbTQrN9yjpvADnvNiya4BiDRq/Hmi6iYMt466sE+Yo4+p54NvsJNU8y4nsglO9X7YPCR
	 ecvGOrwmh1kYXckUQgJGI/QVxxlFPA10ZnN58ym4V8Hn614Ot4wT5LDrL9PqTOXQsOFyt
	 dnPo29sOsK/OA+8a9+2+u4BlaMv7usGVqcrrsFCbQSRbiMRvQQ6bWpiBcbOZiBCQrB6nq
	 j0zauLVejDzO3W9GJDm3lSpXVuBApEr1fjpTFPO8024oYgu2jgru8JDPujfz7pkVxPKdm
	 kEiVAia/49eArntVlgbaYovRzE9/fLEwoNfXY0rGPWIxdC71nrQDlieNZ8Lqa+PGwVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TKVkwMXgdMYTxBNLsqngL/s6+yu6oJrIgs3mYcRvddE=;
	b=M+5qlMRXn5W7yqep41ORvXj6vCXKEmdV/UjR3zCXGc8aLMrmDda8oFvXqyj5JJLpFi5g
	 4s4oxR6kasnv+iYE8sif6vgVpSxRc7oKdhfBmdiRchmPfR9mvG6R+dRrAS8eHNTRdBM3h
	 XO8bv+bLBe8jJ0B146rjnrE/unoSX4k9JLX/mRBl1zADb6oR0s1nV2gsFL68RsvoVBTuX
	 G1F5EWiSSoXcbM2JB/ijzKB7uZ96khuhOkfl0hnPZpuQLzNf22uqLfNwzsrt6eUJ1S0+F
	 69kM03fnIbXNwS5vRHgXRvNPdBJ60isARywat+KkeDPyH5FeTxL5d+tbcRb47VIiQjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=78researchlab.com;
	spf=none smtp.mailfrom=78researchlab.com;
	dkim=pass header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WM+fmQL2;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D78B0606A682
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 10:58:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D78B0606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WM+fmQL2
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38ab58f2d41so12405355eec.0
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 02:58:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=78researchlab-com.20260707.gappssmtp.com; s=20260707; t=1798455527; x=1799060327; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TKVkwMXgdMYTxBNLsqngL/s6+yu6oJrIgs3mYcRvddE=;
        b=WM+fmQL2hxnjgbnmWvsuX+oLjDrSx5rtDnJdti6X3V4O2hnH8fmB1EzBqVBEL+QeWE
         WKsEJVa+4QZHMhxyATqxtDvam4L88Qtz0Znp752vRP8qxEDFCHEXZATSdNun79mRyPu6
         wix84oLbw3SH9NO1MA1kCOZGksyUSSWUrH/znRjILiPWpNGAG2JeGwcj1ciCojdnVX52
         0j3x1iXaXFqYi7JEaKM7/S5jDgQb4VOLmeHGJ/h7uL+gaF1EmOnmLrf/cwNduDigcH2N
         fMx2Hv/Lawxio/gchkiQKUirxjAXBkiZHwqSrgafM0e1mhSZ5AUX4otdwK4T0Pm6EH45
         jvdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455527; x=1799060327;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TKVkwMXgdMYTxBNLsqngL/s6+yu6oJrIgs3mYcRvddE=;
        b=TjjaCMZxHiZl+UoFeDqHuVYIa7AojwvP5DLvKonWP0+Assxevi629WLe/SfMD34o2f
         X03k0l3dHyVSXorPEl6lrL4Z1R6HnepVn8UkklOFJyPhYQBCMA8w11Cj874OPCW0UnTh
         Dk7KgXFHKk9r266l9iJMtbl1ZubCqs7x7hvtdDntwJIhz89BK/T4ESivbsD9J4e9A8Ko
         8LKRcUXj33AU0NOLMVu1BhD6oh3IaE0Jw8G8R7f6EDsId+r1h/WoqcYVSdJooWe127V7
         5JAreSTu0WqZ435Yy8JxCgYyFKs6pN/QJefRjgxhxb3JEJAX4zScMzhYAXlceLGnYAVc
         EDaw==
X-Forwarded-Encrypted: i=1; AL+hErEUNAhnXJj8cQl7xc2HyhBgPssvPQlAOuPyr/XCJPGC1IR7zg7xfLa1zw8yjNXy/Ru3sICDT7o=@vger.kernel.org
X-Gm-Message-State: AB4q+uGz2LVLqeI8r6CYiaAFjhUYtDX1zG5WL3nrWkGP+RnyqkJthamI
	lFpUaRE7hmNgYzCjtj/Z5Qhj/SfUjrXZS2oZVBsj0YH/nPM+UA7rwXQMsBwsFXmCsew=
X-Gm-Gg: AZFdTZdh/aoiWHSLDXZB9oFyA0bq3K/qRtVHd+ACgR6/UQJcZzfrQhbpw64TzPsQm1d
	2Ugwh2DNfpybmVeuJRPi4xhb9iBzwrXypPVAnrAVSEq9xyAkiafIrFWb3QvCaAq1F+pvOejvQZk
	2B9fqXqUnA5Wnl337mgfKxmEsEl5GntjUa8c0nUSROLToVsDZ/csRy8NN7W0IA5b+jVbXoQ66VY
	o8XDvVi0WU09FCKAndwQWUSYzm8XGdnSHVnAPlG2izs78Nc8h5FqxnRH2djNWkpy/a4UpYfAOzE
	6qwMWFz9z2pgFJOcVknpTK9JlVj+4wD3sCBfqxMKuqa0hTRFVqwhSGP6hAxSD1Q8EpXc3dCrbxd
	/rxfVkRoreMk9W+KawhNBJfmdea5UvHVa8wKX3izGgUTk5LlSLXsP/T+5cOFoy1NjqUY/S+qM8x
	jLIRXIy/SEQ46b97gCAS0TUm4gNZLBXNBFjSe6vIVTDQ8wsfpwwpCQyqEm6MPtj6ybNVjM5XMF8
	v8yv4Lt2s8RhBfRHKOLkeY4iy9UorenC6pm2tu7HtDOMI6KgwNngxKUQGYMT7cgnhHmCKfNakNc
	vHkPCnAyaAvnLCOzbSKg6NODAw9PiuM0oA4FAq0jsMJC/FIHy79uqB5C7dnDjp5QAjDiHRHXF3B
	7tqf5Q8aYysWgwr8sJJ32Bg==
X-Received: by 2002:a05:7301:2f85:b0:38a:abc3:9e67 with SMTP id 5a478bee46e88-38b27967bf8mr30011238eec.27.1798455526801;
        Mon, 28 Dec 2026 02:58:46 -0800 (PST)
Received: from Dellsktop.tail980dc7.ts.net (mail.purplehound.io. [59.15.227.117])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2b40ce42sm36197231eec.14.2026.12.28.02.58.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:58:46 -0800 (PST)
From: Yonghun Shin <choam2426@78researchlab.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	Ian Bridges <icb@fastmail.org>,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	Yonghun Shin <choam2426@78researchlab.com>
Subject: [PATCH v3] ksmbd: check byte-range locks per open in zero data, trim and copychunk
Date: Mon, 28 Dec 2026 19:56:36 +0900
Message-ID: <20261228105636.447-1-choam2426@78researchlab.com>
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
was opened with an SMB3.1.1 POSIX create context. FSCTL_SET_ZERO_DATA,
FSCTL_FILE_LEVEL_TRIM and FSCTL_SRV_COPYCHUNK(_WRITE) still skip the
check whenever the tree connection has POSIX extensions enabled.

The tree flag only says that the client negotiated the POSIX extensions.
On such a tree an ordinary open from one client can still zero, trim or
copychunk-overwrite a range that another client holds an exclusive
byte-range lock on, and a copychunk can read from a locked source
range. A WRITE of the same range through the same handle is correctly
refused with STATUS_FILE_LOCK_CONFLICT.

Make these checks depend on the open, as READ and WRITE already do:
skip them only when the open itself carries the POSIX create context.
For copychunk, check the source and destination opens separately, and
always validate the chunk ranges before the lock checks. The copy loop
repeated the range check only because the first loop could be skipped;
as that loop now always runs, drop the copy loop's check.

Also skip the copychunk lock check for a source or destination that is
a named stream, as ksmbd_vfs_read() and ksmbd_vfs_write() do.
check_lock_range() looks at the locks of the underlying file, so a
copychunk from or to a stream was refused because of a lock on the
default stream. This already happened on trees without the POSIX
extensions; the change above would have extended it to all trees.

Setting the end of file or the allocation size is left as it is.

Tested on a KASAN build of ksmbd-for-next with a test client that
takes an exclusive lock on one connection and modifies the range from a
second connection that negotiated the POSIX extensions. Before this
patch zero data, trim, and copychunk with a locked destination or
source succeeded in 5/5 runs each. After it they return
STATUS_FILE_LOCK_CONFLICT in 5/5 runs each, and the target file (for
copychunk, the destination) is unchanged. Opens with the POSIX create
context still skip the lock checks, and ordinary files on trees without
POSIX extensions behave as before. A copychunk from or to a named
stream of a file whose default stream another client has locked now
succeeds with and without the POSIX extensions (5/5 runs each); before
this patch it failed on the tree without them.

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
Changes in v3, after the reviews of v2 by Namjae Jeon and Ian Bridges:
https://lore.kernel.org/linux-cifs/CAKYAXd__wc15nDhF2Z9bYrTxe8HvioYkWQa0F1OUXYrB4Gu5KQ@mail.gmail.com/
https://lore.kernel.org/linux-cifs/20261225032055.1820744-1-icb@fastmail.org/
https://lore.kernel.org/linux-cifs/CAKYAXd84n0uWZ2e0n0DTazX_MRvJxkPnXN+6yieOKYqBG-NCyQ@mail.gmail.com/

- Streams (Namjae, confirmed by Ian): skip the copychunk lock check for
  a source or destination that is a stream, as ksmbd_vfs_read() and
  ksmbd_vfs_write() do. I reproduced Ian's case: with bytes 0-99 of the
  default stream of "f" locked by another client, copying bytes 0-99
  of "f:s" to another file, or of another file to "f:s", fails with
  STATUS_FILE_LOCK_CONFLICT on a tree with the POSIX extensions with
  v2, and works with v3 as it did without the patch. On a tree without
  the POSIX extensions the same copies failed without the patch too,
  and work with v3, so this changes the existing behavior there.
  Zero data and trim keep the lock check on a stream handle: they work
  on fp->filp, so on a stream handle they change the data of the
  default stream, and the check covers what they change. That they do
  not act on the stream itself is a separate issue.
- Truncate (Ian, Namjae): leave ksmbd_vfs_truncate() unchanged. I
  reproduced Ian's three ftruncate() cases on a cifs mount without the
  posix option: with v2 they fail with -EACCES, with v3 they work as
  without the patch. In the third case (the caller's own shared lock)
  the lock reached the server only while another client had the file
  open; otherwise the client kept the lock locally and the case worked
  without the patch, with v2 and with v3.
- New subject, as truncate is no longer covered.
- Rebased on ksmbd-for-next 5e79ab209b4b and tested there.

v2: https://lore.kernel.org/linux-cifs/20261224011903.712-1-choam2426@78researchlab.com/
v1: https://lore.kernel.org/linux-cifs/20261223015903.18353-1-choam2426@78researchlab.com/

This follows [PATCH 15/22] "ksmbd: apply byte-range lock checks per
open":
https://lore.kernel.org/linux-cifs/20261017010344.11478-15-linkinjeon@kernel.org/

Tests in QEMU with KASAN on ksmbd-for-next 5e79ab209b4b alone, with v2
and with v3, 5 runs per case:
- The lock cases of the changelog plus WRITE and end-of-file as
  controls, each with an ordinary open on a tree with and without the
  POSIX extensions, and with a POSIX open: v3 gave the results in the
  changelog, and end-of-file behaved as without the patch.
- The stream cases above with FSCTL_SRV_COPYCHUNK and
  FSCTL_SRV_COPYCHUNK_WRITE, plus READ and WRITE of the stream, which
  succeeded on all three kernels.
- Ian's three ftruncate() cases.
- The copychunk range cases of v2, and a cifs mount with and without
  the posix option: v3 behaved as v2.

No KASAN report or warning on any kernel.

The patch is against ksmbd-for-next (5e79ab209b4b) and applies to
mainline 204d9a62039b as is. 7.3.y needs bfefe7354319 first; after it
the patch applies to 7.3.10 with offsets (not built or tested there).
6.18.y needs it as well and a manual backport: it has no
ksmbd_vfs_trim_data() and no ksmbd_vfs_copy_range_valid(). 6.12.y has
no is_posix_ctxt.

A reproducer is available on request.

 fs/smb/server/vfs.c | 42 +++++++++++++++++++++---------------------
 1 file changed, 21 insertions(+), 21 deletions(-)

diff --git a/fs/smb/server/vfs.c b/fs/smb/server/vfs.c
index f630c459a1d1..37fa26412afc 100644
--- a/fs/smb/server/vfs.c
+++ b/fs/smb/server/vfs.c
@@ -1067,7 +1067,7 @@ int ksmbd_vfs_zero_data(struct ksmbd_work *work, struct ksmbd_file *fp,
 		return -EINVAL;
 
 	smb_break_all_levII_oplock(work, fp, 1);
-	if (!work->tcon->posix_extensions) {
+	if (!fp->is_posix_ctxt) {
 		loff_t size = i_size_read(file_inode(fp->filp));
 
 		if (off < size) {
@@ -1215,7 +1215,7 @@ int ksmbd_vfs_trim_data(struct ksmbd_work *work, struct ksmbd_file *fp,
 	int err;
 
 	smb_break_all_levII_oplock(work, fp, 1);
-	if (!work->tcon->posix_extensions) {
+	if (!fp->is_posix_ctxt) {
 		loff_t size = i_size_read(file_inode(fp->filp));
 
 		if (off < size) {
@@ -2221,23 +2221,27 @@ int ksmbd_vfs_copy_file_ranges(struct ksmbd_work *work,
 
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
+		/*
+		 * As in ksmbd_vfs_read() and ksmbd_vfs_write(), a stream and
+		 * an open with the POSIX create context skip the lock check.
+		 */
+		if (!ksmbd_stream_fd(src_fp) && !src_fp->is_posix_ctxt &&
+		    check_lock_range(src_fp->filp, src_off,
+				     src_off + len - 1, READ))
+			return -EAGAIN;
+		if (!ksmbd_stream_fd(dst_fp) && !dst_fp->is_posix_ctxt &&
+		    check_lock_range(dst_fp->filp, dst_off,
+				     dst_off + len - 1, WRITE))
+			return -EAGAIN;
 	}
 
 	if (ksmbd_stream_fd(src_fp)) {
@@ -2323,10 +2327,6 @@ int ksmbd_vfs_copy_file_ranges(struct ksmbd_work *work,
 		len = le32_to_cpu(chunks[i].Length);
 		copy_len = len;
 
-		if (!ksmbd_vfs_copy_range_valid(src_off, len) ||
-		    !ksmbd_vfs_copy_range_valid(dst_off, len))
-			return -E2BIG;
-
 		if (src_off > src_file_size || len > src_file_size - src_off) {
 			/*
 			 * macOS can reuse the main file's chunk list when copying

base-commit: 5e79ab209b4bddb2b75a16b4591e24d759a0387d
-- 
2.47.3

