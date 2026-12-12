Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099432;
	b=Ap1db/HVyU6Dp1QK2Q1vJWpvXugXUqCFfZdRH3aqBTvybQPOqLLlefYdNdmTy+W+XpcC
	 yhH21rDHQKfQq1FuQdavCuIGSYnI36WIjzh1mNyJ2c+44klJEgzI/P35ztar4VR/u9KXP
	 CzCbaRsAO3SbBG6YhrztSeR3SUteE1bIdhKcwZoHze9oSeyuhdt5nQts55QTyrUzqUKh/
	 lyaNADg6YE42RhMFeN5IzfFpOBgV/NFHBuL/femp/QfLGcILrRixe5Vlj3w/ccILFtf4A
	 6ghzP1Pr30JNgEv2rilKzPmBVn17+ro2aaoBhFIqDh4zPrf1cwxSRB0i6REeNxo3N9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099432;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Hoy8DjPYEKw+7oh8vRCicyvlyLGo+MZJRgEqaRrA/tw=;
	b=bzYQ8kXWoVL0cxYbUeSWZjEKZIzoJRpJv0vRYOwWEFVZcyMXVwrD5tFBRPNXEhY9yF9v
	 EyXZSLxxFZWSo6R5Xp4a9id2W/qWg9DvsZYOFLNCqRw2YBkoBxmJzSRVQsLLdDhX30lil
	 53eE8QGjIM8myCzKf6vbHiQCCaXfBCxPmA8FYfWIsy9PVsOuL1LpaoW2767PVij6NZSQJ
	 CsYrud0yCUnZHUK+owDfFGamWSfViQwlw42xwBKIbsCiE8MJNcOx2ohiJIFmOjyCNxPSY
	 wgx3Mf3JZrIx/N5HxwRvSmV/r8AWXLcHxvIxo+9S39+8GaDKBcyvw/Lsh1jLY8VkuPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nHPlwcTM;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75D6A606A31A
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 18:17:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75D6A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nHPlwcTM
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b877050391so1070939a91.0
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 10:17:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797099432; x=1797704232; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hoy8DjPYEKw+7oh8vRCicyvlyLGo+MZJRgEqaRrA/tw=;
        b=nHPlwcTMNC0muPgZtPyyJ/v5v9tF04Ecuh37K27JT+b3u4Refvct+1e6W6u9CFdxAN
         hTLYbuGAkqB4MgifgWydCPT1UPm2kwxSInc7usbfs1x7deiLoNCR3dnANhUR9XY2MX54
         Zr0jei4duBplIZORWTlYuh3QMaj4jNF5t0VszZVw4vUtuaKQ9nHvMtAgwbYDX/XgXU88
         05hPeY09T8QRWuSA672OholJFK6/V4biuFVVzSPerAvHpFkODP+O1p52DI7oy8lxF4sV
         dByDQZfX7qRjNZdS09LSYRtRo6bdhvHKZcB8nAaSoB9CgMrzO9QQk8j/i/09F2g/rM1e
         375Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797099432; x=1797704232;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Hoy8DjPYEKw+7oh8vRCicyvlyLGo+MZJRgEqaRrA/tw=;
        b=bHaWpiQCledGNIm/K3RTf0z6YMGvHnz9QxFZzQqb6MFp8Qz07JssKFKV2NSjr2/Uji
         TYCs/4Swo8FnRO6r56ApolmouwdTgbWevi4k2Lr00FxzhGCGsIRcKj/kyCPfrIJS9mmy
         3WGgRBFUcjdFuugzH4o7Yb94O9qDGlT/eWl2iVtagMYpu2d+Ueay+2YEFZzvQdXWODv3
         mRbxj4Gb1ku+szIwS15zr05aO70APzSWEHzdqMerW46JdoC41a14AwlU7AvBjsKFI5xp
         ErgB7XRHRNABG3bJToy/B2SqkdcjOoNriIE20b3srZo58UwXqctZc9etWDy901NTxvXS
         8LSg==
X-Gm-Message-State: AB4q+uEzW0pMIZJHHutOYkX7BsYW9hg6CRPIqlTSOvdz7L2+rIrNhYqN
	K7LT+z41anZ/+E/tSOBJm1TdWi0FrGeRmVgva5aS1UdHowcyyXo6rtuhlv2H1c1U
X-Gm-Gg: AZFdTZfD3k2/eFbziglbXKrghxg/nmFIyMyjcaxtO9Vc8fLYMEjsYQwYZRAe9S3Zuz+
	E8KVVaJsZhB+ZicciLa55eeM7JpuFQ2xfha+u3ELHXpTakGeNPkjHw2epeydYoPkXNQsZO8FZNY
	8O9Ghyqhlz1SQVKSlTwbdK3RJ1WvZXsvWpLtN3UFhXCOjLxj1pJDNBXTeGMRkz4U5ekaK8vk61G
	lUKJGNAHOn8wbG24fHDfaxWKPmHWLFj0wxUhsYDyOrpph8nAhM1vqPeh9uPhqLrIrhbyfen7PT+
	C2P9cGhTPg5/fPhDzQ4yKqGw6ZCmIAa7ceP0o1gCS7qzFcitRmeZSrRX3kVfBXugxrkP+09MrVn
	MjaLRR7vApyLHrgrjYHnpFKZWkUcEgLc93NkdRiEi1x1YZlzKk6Mgu9YncTAgspOK5U+XJAAdl4
	24hTfBsWQQp3dqXFD0dMCzP1NhJkEiJu8r8dAiA/0wsygs7erV//wATq3QlXko4V0aTTgu6Wg3G
	1F2jxXbvWptjrIHgyVPTTV3gRhLi5zW0197qPvqn4PeYrWIf5folHJdXtu91jINuODgZr8o+T4y
	gWSC1M8CtucdYXcQILGAGo11VDX4g/ni1WvDKD2WdNiZgzFHv3aTsR4UUlhUVRxRwXE6egzSUhx
	PKZ+BBhQGRDqaIRfeE4uEcmjmt3zyLf3OESJtVEMvJfNC+wusRdq/xrI=
X-Received: by 2002:a17:90b:4c8f:b0:3b3:bcc2:6f8a with SMTP id 98e67ed59e1d1-3b8dd7b10e3mr1425379a91.35.1797099431680;
        Sat, 12 Dec 2026 10:17:11 -0800 (PST)
Received: from localhost.itotolink.net ([42.119.84.11])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf500fccsm9107257a91.12.2026.12.12.10.17.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:17:11 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: stable@vger.kernel.org
Cc: pc@manguebit.org,
	sfrench@samba.org,
	linux-cifs@vger.kernel.org,
	Jeremy.Jean@oss.cyber.gouv.fr,
	Namjae Jeon <linkinjeon@kernel.org>,
	Lee Seong Hyeon <ihopenre@gmail.com>
Subject: [PATCH 6.18.y] smb: client: validate absolute native symlink targets before NT fixups
Date: Sun, 13 Dec 2026 01:17:00 +0700
Message-ID: <20261212181700.58995-1-ihopenre@gmail.com>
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

