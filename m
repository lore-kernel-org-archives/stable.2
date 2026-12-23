Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798012918;
	b=FDNgAwVQclrfGcEnQfM/gRXlCvgBMvOtpH8OiUQ6QTajmjgvrwIzuEce7sJc3Us6T60t
	 xuFYDCnxGThPy04XoYZT2ekLw0p4uccZeCuiv6J18S5XgvT7rBM4gepU7rvz04ne53aEc
	 /2ISE5S+ky/Kgersepy7z8H2eOzKnjDD46QxSkY7cDqJPLp6QOvoi8dfsZOVuVwBozfRC
	 APv8CKYa+h2BxhIL3B7N7v0LPe2k5sF15sxYtqJB89cIT9N/AtnTefUgNV3qLEOiETO0t
	 WeFZOSi4L5sMh/gToj6qweNb2XQA0zcEumqp771zBBGSJt3i2iA70c+zKxGAu9nM8kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012918;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sq9y1Cv+GiD0AggVDaCK2c/8OUoR78pQsQOG6GfH3oA=;
	b=U0XVbQAexvp5N9/+UkTRzhoMTMWd/tO0JZluyBpOvEHJwGwAOTGD4Ez0dUw66r7nL5Cb
	 pG2oIXW6hPNvt1cuvYfE2zPOxr+gl8HdB9p0zBumgy7H2KJhBJXhGZIDrQdENn9TG1qEd
	 yBjbF/a3CcSxs7PrJ66n3SpjJYCRzzGAw8DZ5iHysmdX7J5YMpkzamf1SsrejpuLGl6l9
	 fAiU35CRqTOX3vJ4O1ICMJslHkEIhsFC9QGHWc5VaW82DrB5FfYjadII9Rq6dnkxi9MLF
	 Kf73RdV/VI4ETFWdAOHjbKUREnGVTwloz/XolsDFyxD/4aKk3SGxWC5Yr8MYgbW/1aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=78researchlab.com;
	spf=none smtp.mailfrom=78researchlab.com;
	dkim=pass header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ejyuP9Qo;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B616606A333
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 08:01:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B616606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ejyuP9Qo
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5d60183f9so1535415c88.1
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 00:01:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=78researchlab-com.20260707.gappssmtp.com; s=20260707; t=1798012917; x=1798617717; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sq9y1Cv+GiD0AggVDaCK2c/8OUoR78pQsQOG6GfH3oA=;
        b=ejyuP9QoRt4PRZawD4u0TP2V6gY5/EY2DgpUvYe5ZwqvZzOYtGoVEC8PrN/Sio1R94
         OCcWeRXxvvHFivh2WWUOCmYsTl5fdfcvMlClwjrF/IJRvRuD1KOqyXPmluLS2l1aWAMP
         iejiS11EApvnr+56Fe+U/U56wVKFDbjqTiWOnNGs18BtPV1dHW/oIR+gVWaYPk7y2mze
         YDiRetwbepPx0rftQFxraeL58kWrH1ZErpP67GtFXMinSwO1wTB7reDA2DgTs3bZXE57
         wKiik8QqnTZnq3OEM7fGqaIF7AI/8rnjHUiaS9jFlJNqny+LqyYS32TlV1rLtugrsQZZ
         AnKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798012917; x=1798617717;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sq9y1Cv+GiD0AggVDaCK2c/8OUoR78pQsQOG6GfH3oA=;
        b=gwUXF2z42GWdJMvXMUH1BxGidlZBb9WijhdKVUt4Idr9kwkBuiC7I686tagkuZ5jO5
         bMJACJN89LUwBP5wx0F3Rs6nqb7ZToH6F+QofwVBWF2evGv0oxB4T7cZ+N6CPEmFQMlf
         mC45ipnJXQvBzCO5/4ThGU6iJmFmacGKrGsS3Ht1I/yqOqLEFkfROHB0Npk7v90GTRmO
         DOtFClaKpKTllBb9GWUpj6ffqSwp0hqPaR+Xnq92f4L5Q1rjk3xdC+UHELGpIdwxjeQf
         ahAQD989zDv5Sk63rnoWIPQBi5WIaTgKrz+bs3iQMw2LfPrqfvSToYa99Br+c3OipPv3
         Dcow==
X-Forwarded-Encrypted: i=1; AL+hErGXTJ8WPhr+omghSdor4H2DPNe6Xfqwps3VqSCgtQEMaj0qXahHC7hs6jqZt1fT6AqLhTVfTCY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEheNhcw4+df/Pzg7z1oMLp8m2vTLCb+YcAtFy6p4Jk1Bfu+09b
	z3+oZHqkx5zhwErsVNmB/Bin7oKRQVuJ7w1MPTM5HoEq1ocwWKohHpukfzFpk+YZML4=
X-Gm-Gg: AZFdTZfgDJw7Bj5RFnMZm/FLhcKhDzjrp7kUUHp6aZys5QzlXtCEU3VmG1LiNwDltUK
	2a8wopGRDcw1FInzSuiHq7RzReuGJou6TTyNskZGZdoveIDv6+3hDD5YHxGIw7gldQWNoZkVKcL
	X8tCZxcI+8QFMglU2gkdW40iGiQyvTS58KyFC0uS3b9nPQcH+izArW/ZRbbVfFpF4MCxChb+nWt
	2tuNsEGl7gWoNecCNhYvwhKqmG+naAArNrPqlOApBspb9ChCc9NgMr09s7QniLFnLXHYHLeSa1v
	NgndPN4IwepNUio9s+z9hj5XfzT2I5W59HEsFazTK/Pkz6G1iL61dIzRVkDpuF6L/a3RsONdcAV
	e590sy3JEMIJJVxS2tlVe11Ug7/wjpJGGjdlo53DsS3uoixdIGCO0KUg+HFWCoOs/3vKcFbTLkl
	RMgROobxquayyX5LW03b4aL8SFoUBP9713RqOY2VmrqZA8ByJAos4l4BLSKb6mlpCJ6qykeR47O
	dYMKqTTomqZh/Y3yj05O9bWSmakXs91ZJ5W+dGCOz6cJX76u//jvG6w2jmGiwuD9Mh2U8yfxxUj
	O3k4h+6KAr9XKGfMQOlcEvDmvPiNRRLgw/oY9e7JSGjHff+TuunWJHAY7lSgleZyT3k6pSXcrQH
	lTEqM/CcXCyOXOzyCLKLfWQ==
X-Received: by 2002:a05:7022:b186:10b0:1a4:4194:fc04 with SMTP id a92af1059eb24-1c9b96c9116mr4234075c88.28.1798012916329;
        Wed, 23 Dec 2026 00:01:56 -0800 (PST)
Received: from Dellsktop.tail980dc7.ts.net (mail.purplehound.io. [59.15.227.117])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm38210115c88.9.2026.12.23.00.01.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:01:55 -0800 (PST)
From: Yonghun Shin <choam2426@78researchlab.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	Hungyu Lin <dennylin0707@gmail.com>,
	Yonghun Shin <choam2426@78researchlab.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] ksmbd: require FILE_WRITE_DATA to fill holes when clearing sparse
Date: Wed, 23 Dec 2026 17:01:36 +0900
Message-ID: <20261223080136.18925-3-choam2426@78researchlab.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223080136.18925-1-choam2426@78researchlab.com>
References: <20261223080136.18925-1-choam2426@78researchlab.com>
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

FSCTL_SET_SPARSE accepts a handle with FILE_WRITE_DATA,
FILE_APPEND_DATA or FILE_WRITE_ATTRIBUTES access. Since commit
25e414db7033 ("ksmbd: report holes in allocated range queries"),
clearing the sparse attribute fills each hole of the file by writing
zeroes with kernel_write(). A handle without FILE_WRITE_DATA access
can therefore write file data, or write it in the wrong place:

 - On a share with "vfs objects = acl_xattr", a user whose DACL grants
   FILE_WRITE_ATTRIBUTES but not FILE_WRITE_DATA gets the holes
   written, although the DACL denies the user's opens for
   FILE_WRITE_DATA.
 - An open for attributes only is not checked against the share
   access of other opens, so the holes are written while another open
   denies FILE_SHARE_WRITE.
 - The holes are looked up before they are written. Data that another
   open writes into a hole in the meantime is overwritten with zeroes,
   although its WRITE succeeded.
 - A POSIX open that asks for FILE_APPEND_DATA but not FILE_WRITE_DATA
   uses O_APPEND, so the zeroes are appended at the end of the file
   instead of filling the hole.

MS-FSA lets FILE_WRITE_ATTRIBUTES clear the attribute; there the
object store allocates the holes without changing data. ksmbd fills
the holes with data writes, which FSCTL_SET_ZERO_DATA and
FSCTL_FILE_LEVEL_TRIM already reserve for FILE_WRITE_DATA. Check for
FILE_WRITE_DATA in ksmbd_vfs_zero_holes() as soon as SEEK_HOLE finds
a hole before the end of the file, and fail with STATUS_ACCESS_DENIED
otherwise. The check comes before SEEK_DATA, so that data written into
the hole between the two lookups cannot turn the refusal into -EIO,
and the buffer of zeroes is allocated only after it, when the first
hole is filled. Setting the sparse attribute, and clearing it on a
file without holes, still work with any of the three access rights.
Clearing it on a file with holes through an attribute-only open now
fails, while MS-FSA lets it succeed.

The check looks at the access granted to the handle, so two cases
remain. A POSIX open for MAXIMUM_ALLOWED | FILE_APPEND_DATA is granted
FILE_WRITE_DATA when the user may write the file, but still uses
O_APPEND, so clearing the attribute through it still appends the
zeroes. This patch does not change that. And an open with
FILE_WRITE_DATA can still overwrite data that another open writes
into a hole while the holes are filled. Both are left for a separate
change.

Hungyu Lin's append-only patch already notes in its changelog that a
FILE_WRITE_ATTRIBUTES handle reaches kernel_write() through
FSCTL_SET_SPARSE, and that FSCTL_SET_SPARSE appends zeroes through a
POSIX open that asks for FILE_APPEND_DATA together with other write
rights.

Tested in QEMU with KASAN, ksmbd on ext4 and a raw SMB2 client from
the host. Without the patch, clearing the sparse attribute through an
open with only FILE_WRITE_ATTRIBUTES (or a POSIX open for
FILE_APPEND_DATA only) wrote the file in 5 of 5 runs for each case.
With the patch it fails with STATUS_ACCESS_DENIED and the file is not
changed, while an open with FILE_WRITE_DATA still fills the holes and
an attribute-only open can still clear the attribute of a file without
holes. A POSIX open for MAXIMUM_ALLOWED | FILE_APPEND_DATA appended
the zeroes with and without the patch (5 runs each). Mounting the
share with cifs and reading, writing, punching holes and listing work
as before.

The problem was analysed, and this patch written and tested, with the
help of an AI assistant.

Fixes: 25e414db7033 ("ksmbd: report holes in allocated range queries")
Link: https://lore.kernel.org/linux-cifs/20261207224833.16631-1-dennylin0707@gmail.com/
Cc: stable@vger.kernel.org # 7.3+
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yonghun Shin <choam2426@78researchlab.com>
---
Changes in v2, after Sashiko's review of v1:
https://lore.kernel.org/linux-cifs/sashiko-outbox-285232@kernel.org/

- The refused request left f_pos at the end of the first hole, where
  FilePositionInformation showed it to an open that
  FSCTL_QUERY_ALLOCATED_RANGES refuses. 1/2 restores f_pos.
- The check is now made right after SEEK_HOLE finds a hole, before
  SEEK_DATA and the data <= hole check. While another open kept
  turning the first 4 KiB of the hole into data (WRITE) and back
  (FSCTL_SET_ZERO_DATA) for 60 s, v1 returned -EIO
  (STATUS_INVALID_PARAMETER) for 3802 of 278809 requests from four
  attribute-only opens and STATUS_ACCESS_DENIED for the rest; v2
  returned STATUS_ACCESS_DENIED for all 322938.
- The buffer of zeroes is allocated after the check. With ftrace, v1
  allocated it for a refused open and for a file without holes, v2
  only when it filled a hole. I did not test the allocation failure
  itself.
- Tested on mainline 204d9a62039b instead of db76e4b3b62c.

v1: https://lore.kernel.org/linux-cifs/20261223010436.484-1-choam2426@78researchlab.com/

Tests (5 runs per case, 204d9a62039b alone, with v1 and with this
series; the cases of v1, with the results reported for v1):
attribute-only open with another open denying FILE_SHARE_WRITE, with
and without a concurrent WRITE into the hole; the same on an acl_xattr
share for a user whose DACL grants attribute rights only; POSIX
FILE_APPEND_DATA and MAXIMUM_ALLOWED | FILE_APPEND_DATA opens; a
FILE_WRITE_DATA open with and without a concurrent WRITE; an
attribute-only open on a file without holes; no FSCTL. A cifs mount
(write, read back, fallocate -p, truncate, rename, ls, rm) worked on
all three kernels. No KASAN report or warning.

Hungyu's notes are in his v2 (the FILE_WRITE_ATTRIBUTES path) and
since his v3 (the append path); that patch refuses the former for
append-only files only and leaves the latter. It does not mention the
DACL, share-mode and race effects above. His v2:
https://lore.kernel.org/linux-cifs/20261121182313.43201-1-dennylin0707@gmail.com/

From the code, GENERIC_WRITE or GENERIC_ALL together with
FILE_APPEND_DATA is in the same position as
MAXIMUM_ALLOWED | FILE_APPEND_DATA (not tested). If you prefer, the
check could also refuse a POSIX O_APPEND handle (fp->posix_append in
ksmbd-for-next); I have not tested that.

Related: cc57232cae23 added the access check to FSCTL_SET_SPARSE,
3c707d4b3f92 added FILE_APPEND_DATA to it, and 3320ba068198 made
FSCTL_SET_ZERO_DATA require FILE_WRITE_DATA.

Allocating the holes with vfs_fallocate() instead of writing zeroes
would match MS-FSA and also close the race that remains for
FILE_WRITE_DATA opens. 25e414db7033 writes zeroes because SEEK_DATA
reports unwritten extents as holes (see the comment in
ksmbd_vfs_zero_holes()), so this patch does not change that.

The series is against ksmbd-for-next (14be9d75aaad) and applies to
mainline 204d9a62039b, where it was tested, and to v7.3.10 (not built
or tested there).

The reproducer went to Namjae separately with v1, not to the list.

 fs/smb/server/vfs.c | 24 +++++++++++++++++++-----
 1 file changed, 19 insertions(+), 5 deletions(-)

diff --git a/fs/smb/server/vfs.c b/fs/smb/server/vfs.c
index 36363aa3dbb0..5fd626b6c3a9 100644
--- a/fs/smb/server/vfs.c
+++ b/fs/smb/server/vfs.c
@@ -1126,7 +1126,7 @@ int ksmbd_vfs_zero_holes(struct ksmbd_file *fp)
 	struct file *f = fp->filp;
 	const struct cred *saved_cred;
 	loff_t size, pos = 0, saved_pos;
-	char *zero_buf;
+	char *zero_buf = NULL;
 	int err;
 
 	err = file_write_and_wait(f);
@@ -1145,10 +1145,6 @@ int ksmbd_vfs_zero_holes(struct ksmbd_file *fp)
 	 * reports as holes. Write zeroes into each hole so that clearing the
 	 * sparse attribute leaves the file fully allocated.
 	 */
-	zero_buf = kvzalloc(SZ_64K, GFP_KERNEL);
-	if (!zero_buf)
-		return -ENOMEM;
-
 	saved_cred = override_creds(f->f_cred);
 	while (pos < size) {
 		loff_t data, hole;
@@ -1161,6 +1157,16 @@ int ksmbd_vfs_zero_holes(struct ksmbd_file *fp)
 			goto out;
 		}
 
+		/*
+		 * Filling a hole writes file data. FSCTL_SET_SPARSE also takes
+		 * a handle that may only write attributes or append, so check
+		 * for FILE_WRITE_DATA here as for the other data writes.
+		 */
+		if (!(fp->daccess & FILE_WRITE_DATA_LE)) {
+			err = -EACCES;
+			goto out;
+		}
+
 		data = vfs_llseek(f, hole, SEEK_DATA);
 		if (data == -ENXIO) {
 			data = size;
@@ -1174,6 +1180,14 @@ int ksmbd_vfs_zero_holes(struct ksmbd_file *fp)
 			goto out;
 		}
 
+		if (!zero_buf) {
+			zero_buf = kvzalloc(SZ_64K, GFP_KERNEL);
+			if (!zero_buf) {
+				err = -ENOMEM;
+				goto out;
+			}
+		}
+
 		pos = hole;
 		while (pos < data) {
 			ssize_t written;
-- 
2.47.3

