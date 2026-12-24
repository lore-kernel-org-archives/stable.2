Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798147430;
	b=oNcgGtCKHMyi/96XXdzAf01vYPvrFPpx6/2WVuCP0L1+aIMWf4mhU4QgH8vpqAV7Vf2f
	 +vMtmPCK6H4MdW1A9mXI2VAItf7nLWsvVrsVL1hDowDDQ0IgYB8D95xVBTkkaQiuCUela
	 hCeCCiR6hNwFM6GGdRyvVQzZ3W9asR7MlUGNwNdcXXJL0P9GJZIu/De7tMeO+75yBiCPn
	 CVdqNmRVhCNI/iP4Hy7rDls+Y0enFOdze/jvfWO4EIy2Z5G5dmXpeQubgmwXnjnNlmumo
	 aGijNMtinCiziiE0u14jPTnzOA2PAJAeR6BhejWXx5ZHLwehstFdgisXne25azkZ6Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798147430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ct6+KWQgd21wgjzhd2zClbqCGn/UPrq8SzMLR6jloCE=;
	b=3gXnnAwRmYmNl9Pt1wgIZpOiMKQTqesEBHfsCDnr/1zJQtOj8anIutg7aH5gxUP76dHx
	 vbbwIRiAMaWuqvGSq6SjHxOIyVoQ29R+NdQuYunzmsBSv9d96Mqwb3V5TlncYfHRbYgFA
	 R7/tfa7zQs7jA7NMVLIRgByMBg7nmODWWNuiVhc56xkaNpYfYg3wCXzttvk7ev55Q8BEB
	 FoVhWHL2wmldgWx9nDPw4/7oc58Pp4ka050AO4TsMd9fcYWhIUYB/yg3YThjLzCQzHN6R
	 lRCDesuEw65Icz6TjGYTp1MWX/ZMgUJ8gfC7i+dmEgQHShxr9W5KawFacZgOB4kRBhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jl7bnpvD;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA74F606A33A
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 21:23:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA74F606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jl7bnpvD
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4f1506ad89cso410757f8f.1
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 13:23:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798147423; x=1798752223; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ct6+KWQgd21wgjzhd2zClbqCGn/UPrq8SzMLR6jloCE=;
        b=jl7bnpvDa8xp8mWNKxPbJTOUPokz562rYu1SitHXyzQKUvN+DpM04rgbZjBirTPFom
         5stZEF6KuvAYTNB1rKhSiIdoZOlvK9TySFQW8VgMaj2C+FzJYniyWNprUea0qI5wZxeJ
         g9n9kPaVJNFSU8T+8w818DbCHr2CJUvmqWNJc3+syPp2zr1LY3YGFRc1z+28SL8yakoy
         Gsy4ORD+xFuWhvegd0XHvotVqhT8ucJrDdTRlso8iXDxbtalLwgm8kmxsJ/B3FnIl5hw
         7KBLkVORhDrLGDhoP9UJB/ZJ9LUVzcVfs4BF0UYuAKtRIuoiX9LoXCt1+m6N6CWWheg1
         sXlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798147423; x=1798752223;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ct6+KWQgd21wgjzhd2zClbqCGn/UPrq8SzMLR6jloCE=;
        b=RTq6H14tCMml7bUn7y5AygYgLmyijQF1XmA5tFc0xUtIsUbWtE3uGhuJUZ8c1HrvqZ
         18B4Mz7ka6m6BVYNOd/tiw/CKZpqEeF3HYi6ElAtiNAmEpzBnTQZywRicQXrriM12TB9
         Dga9Jnrwo/WnqdkpT6pn23rDZhL5yHmPdUxKJSNIfBxCC6mvXjOhizxEWKyAX3rZsSMl
         bOiwSKR66O9A36RNukF70fFWw/jXIcLTkboxemVfIeO3TLr5i5/WhqO2467/D8cfSLNX
         4jQz9ikk2L+ykrlqOkh9R6ARBiMK86+jqHqFGDWIDWc33tvFleIC6C28g5rSTO8QqaCD
         z6ag==
X-Forwarded-Encrypted: i=1; AL+hErF8MxSAJqW4Ys8g4Mjk0aZX7K90CqW/c1/aY4vjArpfVMFI3llsm0sUvP7VaIwoEEIIwoejVSQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGp95gwfbtNOU/uA2GQbyLalDgYx94jRj8Rvszy46fIn1DmJ4re
	FHoyZykgsiKvHu206zRvKkSEKH/rOlFulKK3b9imTlhiv0mqCjM3iQpK8aA7SpDASf8=
X-Gm-Gg: AZFdTZeuJUhJFAh4vHrh6veVmUZO0SW87gzv4Bptva0XBa8pMNdnRIxIeclGSx5Teln
	EJj56uRhfBp+eVdV1oewbzBUx72Jyb6OBXsKjJZixqZr49g95DcRojMdRoWxja44MONSD2G/Nmm
	Xic4QILfZY7dIQ/nlHCvKNjfqs/fJRe/rorTubLZVzzBR5iYUxbYvhc3vS1leoHvG0T68sC/i5R
	KJU1rj0z+LPK72e2tOaEc6f8yPw9AWkpLgfJelM3Sv+CHEcoT6hWW2ihEqp8G//JLnlNjBOiU2L
	s6jdnRn6J9Dq/l1H33VH17ux98fWb+5MPn61v5i4of6kh2w+yt62aXRpWkMhz3RmsrAOEB7NQyX
	eWhMe24+xHEWwbTG/ISn2LRztiOnjVuPK+3dCgbKq/ZtWKMg30ycqROAkdxJoJDpHPoJN0WjhQc
	MwQcr+EfgWwTNeTYBkNtd3wvwKehgeNYapYVD3FtAKPSs8ZSNYkTiA0FVOVhaMPCbmGqyJauPfB
	IqllXyDsU0fYeq3T/1kGpa0a4k/D2+QO6Sm5/whKeNgpZa6Nfk+3WerKWgZMHsqNHiGIJNuzPsR
	S8r1hq2prk3CY1oPtPoJg4N4Lb4p6y5DmOSEOGiBtlVMH1dOKOBmMkVenLyXty7ElSx+FmH+W5H
	46nNrRFu64+JUnOfi00tAVwPv1+REV5da6r2NFQFrC58mJzw=
X-Received: by 2002:a5d:5f48:0:b0:4f1:4be1:887d with SMTP id ffacd0b85a97d-4f14be18a46mr7954797f8f.57.1798147423002;
        Thu, 24 Dec 2026 13:23:43 -0800 (PST)
Received: from localhost.localdomain ([2a02:587:9813:6900:7410:d523:29f4:53a5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm12525228f8f.29.2026.12.24.13.23.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 13:23:42 -0800 (PST)
From: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
To: pc@manguebit.org,
	linkinjeon@kernel.org
Cc: ronniesahlberg@gmail.com,
	sprasad@microsoft.com,
	tom@talpey.com,
	bharathsm@microsoft.com,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	stable@vger.kernel.org
Subject: [PATCH] smb: client: do not reuse another user's handle for a read-only open
Date: Thu, 24 Dec 2026 23:23:40 +0200
Message-ID: <20261224212340.66995-1-mike.michalo@gmail.com>
X-Mailer: git-send-email 2.56.0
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

cifs_open() first looks for an open handle of the inode that it can
reuse. For a writable open it passes FIND_FSUID_ONLY, so that on a
multiuser mount only a handle of the same user is taken. For a read-only
open it does not, and any user's handle matches.

On a multiuser mount the server checks access when a file is opened,
with the credentials of the user who opens it. Reusing a handle skips
that check. While one user has a file open, or its close is still
deferred, another user can open it for reading and read it through the
first user's handle, even if the server denies them access.

Pass FIND_FSUID_ONLY for read-only opens too. __find_readable_file()
ignores the flag on mounts that are not multiuser, so nothing changes
there.

Fixes: c3f207ab29f7 ("cifs: Deferred close for files")
Cc: stable@vger.kernel.org
Signed-off-by: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
---
 fs/smb/client/file.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
index 15183235154..0b23395d625 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -1615,6 +1615,7 @@ int cifs_open(struct inode *inode, struct file *file)
 					      file->f_flags, &cfile);
 	} else {
 		cfile = __find_readable_file(CIFS_I(inode),
+					     FIND_FSUID_ONLY |
 					     FIND_NO_PENDING_DELETE |
 					     FIND_OPEN_FLAGS,
 					     file->f_flags);

base-commit: a7d0bbf322f05eff5c875cec15387adad2821fcd
-- 
2.43.0

