Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797098701;
	b=DTXcImAaFhFbItg/yQDKfcCM+n2p9RdVceMQW6hWW+RTEGnAbS01/z4b8zw4JnaJDzpj
	 RhC3PN+npR6uKGwRf2VOCNqhR+n2h1zddd77qEY9MAbemnbrmX6yhKUigJGkXtoXBJTU4
	 8y+ZN/w7pvXiTBk0/wLj2iHs2gKbuQwpa8kHZHwb0RXlrm1rVBKESTU9JwV1ttYVyiJBl
	 7+Vpy/YS5WEnwE4jtARoSPKUkWYONVa57/JLcjI1y9w9a3Mnje4BbheycLsOZC0oWb2uE
	 J4CmjJ9a5eTQ74RJCMDyHWHKc61NsoXseDhgkfjwlG/bdrCqEQFHGxowLmuS0ZftZFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797098701;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Hoy8DjPYEKw+7oh8vRCicyvlyLGo+MZJRgEqaRrA/tw=;
	b=j8u9Vw5t9XzvT4XwVNvPO1EbJZaYxSeibNhV74yA/MsMewAtu/pGs/I4DNvkSZ3FPndk
	 i4SBmvvyK8BaQXV3CskdNmFQlbPT6F9WDdgkTQ03jBwMfbsb9mznvk8YypwDveyE/D9mr
	 AV4hivZ1QT5EeWHy24YfoB1Q8lXQEDRbPsAczK2GAHrXDJWmJO1f2WgAiOoKYfCPKj/CZ
	 IJH+u1En8QxfLMfcSwY1zW/Ean+LZ15mqUxnlnpM9rpgScavp1GgQbNF6m7vFqhm6yOCF
	 A6uGMCFlhAv73h+i3aRO3cEn9kOjmXfGOj6CPexmALSZScvlj0OkKrf5loaz74I5/eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w5g3WNsu;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43239606A31A
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 18:05:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43239606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w5g3WNsu
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e1e3569cf9so899483b3a.1
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 10:05:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797098701; x=1797703501; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hoy8DjPYEKw+7oh8vRCicyvlyLGo+MZJRgEqaRrA/tw=;
        b=w5g3WNsuVfHHqjDouCvZTLY+bxksfiD30AU2EbZP5fgV6gNOT+0PvREtfP//6/kkxy
         wN1EpQZJ+utKeyEHXeDpX++5fKXxbXEs1hdjWTYVKsh47DXo1Qtqy2an9TrRoS+dbTsw
         LD1BFAX8EqarqBI1WJb4na9kUJrh6HTa3rMjlX3OlBe/Bju3+X5T/hazu/1pYpBnSIOS
         3TwgQ+5fbC85OlZM2ain5p84gDT2E8wMIL6gnPsn5IZBffWThC02sNFHrql76Qal4hwv
         z49x7j+OiBnKx7ng0DCjnejgBrASXMj9f9MyVdTw9H1NkRUyC8aCZpQeGHcLWdJqvsTt
         q2Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797098701; x=1797703501;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Hoy8DjPYEKw+7oh8vRCicyvlyLGo+MZJRgEqaRrA/tw=;
        b=aRSc5TQs0K+dBD4EdXtel1EqsrNl8Bpe17Ona4zxa6Xu6CMYz6O0qaCFrY26d888CL
         VTLMooqRfql6Xcbt4eAdPi4fRr4rV6vsFwfN9gc0FObv5CTO7ihlO0Vd/USemk5kojqI
         zOYuWAtZ+z9NHFqb4MUIioH212JfZElhyAYGyjyEAhmFh+s5YQKitqFWznozVwPMWT/j
         M5yeqmv+eiSENGl5sPsseMeEQeCDse1yHQI/lTOo7eSwJPpXxjxUrI6ADof+ioVkxQ34
         EDv6mdwvdwKMvCs64mEPcpugxbjKEGPkg8dymzmhykSOKDyA2imySq7blvONOhk6U0aL
         k28A==
X-Gm-Message-State: AB4q+uEVcTNCSIFKMLIZGvseTCg4ctYV21HX6+80Q9VdZkOtLnS/z6bA
	A9ozpJBv66VZ6B/y5YBz66XFFmgMMtXdUYfYcTBAEI5IqQTC84PQ1BneosauwzOb
X-Gm-Gg: AZFdTZeh8OotOCuOth0uqOdLumTbKCNfbsXQYEIpZnfVbjiSmqD6v/fp9OBXlQiJtxY
	2D4oDj06+nYAGW3AmodLEu67Jh28ENm80H9jzX8ZSPmrtCAwgV0rKDWvj1Z6DjPLOhP/2pF2/fC
	zSZPfCeIuPed7LpMiVxp4mZiKUPCTsGPIdqOb/HTmcR67qv/uQY2lcUB27sIr8TEdf37MAsJvRD
	MVQB4iPTKUiBULjoG+ZZUwxdEDqMK1+aL4RUSvEcBQaHnQ1qwdHfKrXeVmGOportmOQaAc5RjUr
	A6F3BIxm55skD9djeB9rnTDVxxKySF4Wn8Y+0eXgTZZBvtyDVa2NFHW7joyCDgDqRCWt2b77zcB
	ftSSD5uWDREuQjA1GjA7dJW8ywT7qDdHwBJmmQlY2+LCvAoFAIn3M3W4j75qgkPKjgIBAAfPCcV
	vQzyHCq3YZzpzStG9wGqfKxUX5x+TgZjRpWuawyEhGIskjTVWEKDLpjMyAi2ekZXQI4juIFk9IC
	2pqCkLmVaX8g1Bw6irexRqCrb1tVG65C8x7eDUooujGgjIPqSURjDil6pqLAooTKPwRIh1y0LWn
	hg0ZecKLDVP5JE2dezCj7DNwWoEZmIRJKNnbXxUd5twUuEhbRgmWqW/9d9wYjySr8ZIFzlIgNPm
	H6+OQ4cR3aLAgdKFE9T74QCqnKQVU3ZXtMSCn5fgfQl4gpqCmXynJR/9C
X-Received: by 2002:a17:90b:2d82:b0:3b8:bc19:ba83 with SMTP id 98e67ed59e1d1-3b8ea00fa2bmr991734a91.14.1797098700495;
        Sat, 12 Dec 2026 10:05:00 -0800 (PST)
Received: from localhost.itotolink.net ([42.119.84.11])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8c6ce177esm8202661a91.13.2026.12.12.10.04.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:05:00 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: stable@vger.kernel.org
Cc: pc@manguebit.org,
	sfrench@samba.org,
	linux-cifs@vger.kernel.org,
	Jeremy.Jean@oss.cyber.gouv.fr,
	Namjae Jeon <linkinjeon@kernel.org>,
	Lee Seong Hyeon <ihopenre@gmail.com>
Subject: [PATCH 6.18.y] smb: client: validate absolute native symlink targets before NT fixups
Date: Sun, 13 Dec 2026 00:59:22 +0700
Message-ID: <20261212175922.34092-1-ihopenre@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Jérémy Jean <Jeremy.Jean@oss.cyber.gouv.fr>

commit 23c240d9509e15f72e4112fc95f0160ab32ec430 upstream.

With symlinkroot unset, an absolute target is copied without conversion
to an NT drive path. Later code still assumes an NT prefix is present
when modifying the target and calculating the print name length.

For "/ab", this causes two failures: sym[5] and path[5] are written
past their allocations, and plen -= 2 * poff subtracts an assumed
8-byte prefix from a 6-byte UTF-16 target, wrapping u16 plen to 65534.
That underflow causes another overflow: memcpy() copies 65534 bytes
into a 24-byte buffer. A user with write access to a mounted share
can trigger these bugs with default settings.

Validate the NT drive prefix, including an ASCII drive letter, before
accessing fixed offsets or subtracting the prefix length.

Fixes: 3363da82e02f ("smb: client: fix native SMB symlink traversal")
Assisted-by: Codex:gpt-5
Signed-off-by: Jérémy Jean <Jeremy.Jean@oss.cyber.gouv.fr>
Reviewed-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
[ Backport: sbflags local does not exist in 6.18, use cifs_sb_flags(cifs_sb). ]
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---

Notes:
    Tested on 6.18.67 (x86_64, KASAN, CIFS=y) in QEMU, mounted with default symlink settings
    against a local test SMB2 server advertising FILE_SUPPORTS_REPARSE_POINTS:
    symlink("/ab", "/mnt/x")
     - without this patch: BUG: KASAN: slab-out-of-bounds in create_native_symlink,
       1-byte write past a 4-byte kmalloc-8 region, followed by a page fault in
       __kmalloc_noprof and a panic
     - with this patch: symlink() fails with -EINVAL, no KASAN report
    Runtime-tested only on 6.18.y.

 fs/smb/client/reparse.c | 24 +++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/fs/smb/client/reparse.c b/fs/smb/client/reparse.c
index 47c8413d9ed..05b9e84b472 100644
--- a/fs/smb/client/reparse.c
+++ b/fs/smb/client/reparse.c
@@ -3,6 +3,7 @@
  * Copyright (c) 2024 Paulo Alcantara <pc@manguebit.com>
  */
 
+#include <linux/ctype.h>
 #include <linux/fs.h>
 #include <linux/stat.h>
 #include <linux/slab.h>
@@ -157,15 +158,24 @@ static int create_native_symlink(const unsigned int xid, struct inode *inode,
 		convert_delimiter(sym, sep);
 
 	/*
-	 * For absolute NT symlinks it is required to pass also leading
-	 * backslash and to not mangle NT object prefix "\\??\\" and not to
-	 * mangle colon in drive letter. But cifs_convert_path_to_utf16()
-	 * removes leading backslash and replaces '?' and ':'. So temporary
-	 * mask these characters in NT object prefix by '_' and then change
-	 * them back.
+	 * Absolute NT symlinks must retain the leading backslash, "\\??\\"
+	 * prefix and drive-letter colon. cifs_convert_path_to_utf16() strips
+	 * the leading backslash and maps '?' and ':', so temporarily mask
+	 * these characters with '_' and restore them after conversion.
+	 *
+	 * When symlinkroot is unset, sym comes directly from the caller.
+	 * Validate the complete "\\??\\X:" prefix before using fixed offsets
+	 * or subtracting the NT prefix length below. Require an ASCII drive
+	 * letter so the prefix occupies six characters in UTF-16 too.
 	 */
-	if (!(cifs_sb_flags(cifs_sb) & CIFS_MOUNT_POSIX_PATHS) && symname[0] == '/')
+	if (!(cifs_sb_flags(cifs_sb) & CIFS_MOUNT_POSIX_PATHS) && symname[0] == '/') {
+		if (!strstarts(sym, "\\??\\") || !isascii(sym[4]) ||
+		    !isalpha(sym[4]) || sym[5] != ':') {
+			rc = -EINVAL;
+			goto out;
+		}
 		sym[0] = sym[1] = sym[2] = sym[5] = '_';
+	}
 
 	path = cifs_convert_path_to_utf16(sym, cifs_sb);
 	if (!path) {
-- 
2.53.0

