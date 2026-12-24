Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798100368;
	b=b1b9xjPWC8QA9EUnaQNKSTWHY+ni/Qho6Gi282U64klSUi2SPKNP9srx+bQzeynLJT2H
	 FFMo4+mZ89HXldqmWUuLqLOkSK7S2iDBLDFbh+g7HaSTh8PEA+MNirz2a0YGuNopgqcQo
	 SURiIcdmWv6cGc5ynzh5fsqN1Fx6jKiKinDGHCQGLZju+7CkEyZEI7wlfHQq8BUv+NhM+
	 0FDDIyv2IJtG2wAwVQ49xAuPWxggjZg9gJyrBzj2LZuiWeQBqa29wOdkXeAmCCFARDBzL
	 CCgLCmHbEmU4l8ZQP2u5SFZWsW3img7mvkNge084QLlNlRKffSWUwiEoh6Hh5jg6E1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798100368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nGl52TeKyQwP+scTmG8eYAgMPF9+V7ty0RM2hJRsdE4=;
	b=L6KhF3zKxRwN1eykWOziT7oSApnFt59jv6vIUFb7LQCAaIdB8dVb9qD2L4tJNidlwfDZ
	 xhqsmVeXdGA0qk0p6c4ZXUiZyjBYFwhN+sohXxPbZZsPr/w+X88/6ktpNr/E2w/hbH8IW
	 kBCIV+4DDdkN/fbrZ0sLxk9i+LYzGKEcY+NbvEODmatCAIzlyOgBttpxSYrJ7j2kLgmG2
	 7WFQa5QupdsIyCGpVZK0yYbnlPQU0FHawLWh8DiqpVbeUjCIIJ00DEy0CUR99s49n/XkF
	 vpMMkmRR+0cFYg1xxwXd9McXBpShGLPt+oqWlFOf4UbNKvz9IWGNNHd25NYNiIyZf5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sdw2tnUK;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A348606A31F
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 08:19:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A348606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sdw2tnUK
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce4444892a7so1068374a12.2
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 00:19:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798100367; x=1798705167; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nGl52TeKyQwP+scTmG8eYAgMPF9+V7ty0RM2hJRsdE4=;
        b=sdw2tnUK1feX4E+jdJ9WYOLHjUIfd4JKBF14Y2Jp4UK2bB6ByuSQsdgUNZrhhZOFhI
         9Gn/6bpb2u0uKLQo5I7ZzsY4k7ZmhZ0SDrAscFwV9qGXVEB4Yc0TsaV1K+D6J2xCEhRW
         il40ourbzt86UaoLFSRerDLyXw3ZZLG5t380IQQiqPKcZAZCqpSwNaidNMcQqRq7hRbN
         twOhjwZqhytHx2HF8jrcnCRgbq+CPsOD13LSaU3MpTYV9du3P1gYyGAfB7jJTQTQX8NG
         nePeCh8CBvo9oDkZu/GtyMIlLK0n3+hzyYgkyvpQFuroFHjUmRiLs/ehECsR5FT5MyOJ
         3XSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798100367; x=1798705167;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nGl52TeKyQwP+scTmG8eYAgMPF9+V7ty0RM2hJRsdE4=;
        b=UIqQ1Zf8R7ABUzlkCG79zYsh6l3+7zDSHC5w94gf+52Fl3xlgWmXJX10G949xXR5yH
         HId8J9XofgeUQxT4rmUKtq0mli4uQS85LUeCus6aRkcurMM3iF6HcDObF/FtqtNigyDC
         FMp6Sm9IVkGlqXP+me7dvaLZa7CiqUAfeWTFUHf8qGV3xCcQOI5/qlnNKafNPzNxjwUT
         z+LDPhbOO8jYSl8XppWW2vugxK4M/0a0Ti0J4XwtUXT1DNdzjPfH2I9ybBxQD5QFFv2x
         6ONi2e8yj1smS2rLiPTOSokTccYuEyvYXfmyRxqdkEo9wwe5ML8KnS3rMB+XsMtw8d9r
         EyUA==
X-Forwarded-Encrypted: i=1; AL+hErHbZTeO6BZM7wibceg7nxQJWIIk4qVfQnTXa6aewBs6du4HThoDhkZsXUZO1ydq/PmDE5ZqvLs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFyL9zczcOJfcx9e70g8a1/WVFN/EvnyidA+Ngn+Y/OslfMwQ0T
	vYmC7pvY+3FuhvTQ1gcme8YlTUXfFOsAkUzphkKyl/OEcSU43RlrjwOx
X-Gm-Gg: AZFdTZeeg/UIWhepBShYIGSTdEob1MUf6yTeaiq04QQfqlJVXW1RjWD5g6xtTXJcS8K
	OxzFiFnZvstIyKkbXzpHkD7uTi9eCQXM3Lw2fNVO7Mae/8dtfE09r5BNt9OoAoRqwAwxvuO3Mi3
	uPcaPsLvFqFZh4ept9vsV0wRHbw23nwcFBSpm4uJI9n2QPbVT9QTssmP+MMbzooVBNwLi0DlJDP
	OWbDgWnv9IGOBaobCXn3xQvx6WwPBKqkkQ14w8dW/hMDNLO+j1ChFFoRvS69PgMzu+/NU17y4C6
	zVsg4F6VQyvQFvGW3qxSA9YkFVDn9rRrcHPg3aTWlTH/MKT+0ASGxTyjzyxxWL68PCbz5pVZH4S
	1AiCaH6mTRLvWZNb14iN86lbXx6kvWpgxcN+jTPF1b2VX6yHnNMQZFmYVkgNZ7TJFnx3L0/BMxy
	SqZ8/kDUYr1guE5GkQ9VW+M0t1IpFSFmdBkFAeUn/p/c2UH3/v8Hu0axLg9Jrhuj0IKlFRlg/Br
	wTPgqlX4KcZHE6cBozz92vkoBA5hRLHPOvYQ1mlfbxakWbiG8HB9pOv8ruV00+K6Zf06bSf8EKH
	NtDxciDMlFRpbWiGakPIx+Pe787vqW51eOGDij+GTO+1t3w8fJ9+HmKjTzg/Ngw48Jzuj4P8T0F
	tNlEwvUTSQxF4
X-Received: by 2002:a05:6a21:32a0:b0:42f:cdd0:a000 with SMTP id adf61e73a8af0-430dc83fc61mr8476977637.19.1798100367389;
        Thu, 24 Dec 2026 00:19:27 -0800 (PST)
Received: from archlinux ([2402:e280:3d52:6ed:433e:591b:123:597e])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d153851sm13538139a12.19.2026.12.24.00.19.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:19:26 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>
Cc: Guido Torresani <guidotorresani@gmail.com>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	linux-kernel@vger.kernel.org,
	Danish Khateeb <danishkhateeb03@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] smb: client: fix ESTALE for open files that are reparse points
Date: Thu, 24 Dec 2026 13:49:19 +0530
Message-ID: <20261224081919.360041-1-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Many applications can't open files from a Dropbox folder on a Windows
share, because seeking to the end fails:

  $ python3 -c 'import os; print(os.lseek(os.open("file.pdf", 0), 0, 2))'
  OSError: [Errno 116] Stale file handle

lseek() revalidates the open file with cifs_get_file_info(), which
doesn't query the reparse tag and leaves it 0. That stands for an SMB1
symlink, so the file type no longer matches the inode. mmap() fails the
same way with cache=loose or cache=none.

Use IO_REPARSE_TAG_INTERNAL instead, so that a regular file stays one.
Also keep the tag that is stored in the inode, otherwise the next
readdir drops the dentry of the open file.

Fixes: 5f71ebc41294 ("smb: client: parse reparse point flag in create response")
Reported-by: Guido Torresani <guidotorresani@gmail.com>
Closes: https://lore.kernel.org/all/CAMGM_r5qOOpcLemZwNqeeGaHAsSdDeTx+mr7EM69ACifnRaDJQ@mail.gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
---

Notes:
    I don't have a Windows server, so I tested in a VM against ksmbd,
    changed to report some files as reparse points with a cloud tag. The
    calls above fail without the patch and work with it, on SMB 2.1, 3.0
    and 3.1.1 with cache=strict, loose and none. They also work on the
    parent of 5f71ebc41294 and fail on that commit. Files, symlinks and
    special files on a Samba share behave as before.
    
    Guido, could you check that this fixes your Dropbox folder?
    
    An LLM was used to help with this patch.

 fs/smb/client/inode.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/smb/client/inode.c b/fs/smb/client/inode.c
index 2027f951d025..bca968f3de65 100644
--- a/fs/smb/client/inode.c
+++ b/fs/smb/client/inode.c
@@ -1020,6 +1020,9 @@ cifs_get_file_info(struct file *filp)
 		if (data.symlink_target) {
 			data.reparse_point = true;
 			data.reparse.tag = IO_REPARSE_TAG_SYMLINK;
+		} else {
+			/* Unknown tag, 0 would mean SMB1 symlink */
+			data.reparse.tag = IO_REPARSE_TAG_INTERNAL;
 		}
 		path = build_path_from_dentry(dentry, page);
 		if (IS_ERR(path)) {
@@ -1052,6 +1055,7 @@ cifs_get_file_info(struct file *filp)
 	 * revalidation.
 	 */
 	fattr.cf_uniqueid = CIFS_I(inode)->uniqueid;
+	fattr.cf_cifstag = CIFS_I(inode)->reparse_tag;
 	fattr.cf_flags |= CIFS_FATTR_NEED_REVAL;
 	/* if filetype is different, return error */
 	rc = cifs_fattr_to_inode(inode, &fattr, false);

base-commit: 19ccdec18fd37b0d8444f1eccf231f2e344450a2
-- 
2.98.0

