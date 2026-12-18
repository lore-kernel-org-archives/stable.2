Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592836;
	b=4SkwUcfp04xl4LXSoZTDkC3uObk7ouhN4wupn7w5vdiFTQZDV2JkzxG1Imhi5tanxSpB
	 +WV7TdIVnotqD/Y6VspDXy/tua4i6yhpg7VotxjS1JbjMzRXuwKfitD4INtv+7dkmrs4w
	 9dIcql29cL5zjRMS2vNThTC0xzOwCCPXFLxSUHK5yGuWgunsSQmCz5J1zosxNyy3SfPCp
	 9Sr8p7990p9P6M3ZmFhpOaR71RWuD2/6xLpGHko6Yi01fWGUAtcJ2Nh9o5um62FOXaTE7
	 fiSu/Gz2At+8ahMXdBOrqP1dnwwqpOAXe834rcA0BAhy7ocZH6i3R+g7B2hSqWpLGXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2tD91WQkginQhAUte1Anf3Q6Yh9UHxur7uIOtMnDANM=;
	b=yd1ZPT2N9+bkYuDLRHHucQ7pclD9HAvtjBwKlZlaYIqgMYFnAWiPrkqg+HmD0zMaTV6t
	 x5mQ79bDk68UyMA35L7xIEINMcm/Of0lMOce3GQDU4tZFC2GnGHj4rAYRYN1jD34HkCBi
	 xx/43vr952nFT16pek2MPSJnWTiO8BtfViX5L2vlZdEvmiaRZMQchbwHreN7INEm0dPEj
	 26dvhUmlMGuqR7vfmf+HGAKEoCMlIWQo/Wwn6KQRkn/m0ozSuo/15b1eg0vWelyX8lmiz
	 r2ZeiWal+rbkHZmOkLVvqDDr24tnm/Q05kNKifwPV2daDMqbM5KmpX77OftHDGSHLKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="WDL/3A/b";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF694606A32F
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:20:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF694606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WDL/3A/b
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso1270159f8f.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 03:20:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797592834; x=1798197634; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2tD91WQkginQhAUte1Anf3Q6Yh9UHxur7uIOtMnDANM=;
        b=WDL/3A/bU5CcHDvygLSW7J3nSxs38QCcR++ylz9sI2F8XLk49PBn3JGAosw27bywgu
         dx+qVdf++eY0Rzbg8SmMNiO7lpPpijIUGuw8AD6k1gTnnGSvitclzm6KTZ+JrSSZGtcz
         6B6Tej0kp0HQxsszpQG35xNXmQeli8QZ9uj94fR5ItsD2uJ9yZ6VyIOJ80085+Fg4TaM
         7GLTbgI0vH/BFB+kKW/XuJJYt9eJCnFlNjwqtTL5CqpPwNtXaD3sbUhhYBMYm+uLz77t
         up4N3rU/CKg24CEyTnwmoMIY2acVDXdBPlR2udo1bKrBbCv99Qib7g5C8xdtyA4P1MRe
         wfLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592834; x=1798197634;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2tD91WQkginQhAUte1Anf3Q6Yh9UHxur7uIOtMnDANM=;
        b=V3aoNVqIZNdQ7YDnKZE+PXvS91fUQ58mgHYienw/lhI4EsIR9l9Gk3SZK1iqboNUFC
         bzogTxdr+R9Dj8DyP1F3puNPqBEIcxa7JE3BAc2atyXMXxqVCoCin5jRNSzVv54aBadM
         DPHxpqHGu5Jf9CfnWn3Ena1MQLvkX06odwO4KRjYVBxAA1obJ1VM/ZHSNgyzTEHfOF+U
         VesVTqf5uPomUo8DCLPbuARtx/8brO+Sir/XlUVQIr93vtZxaTxZbB5cCHzlL9JvacWH
         /w8fuOyX44WNkETYtUUv22vA6IzVE80MrqIY+K5hHKvOUYzrycq3ZiOI5db5W8J6PIdm
         BD+w==
X-Forwarded-Encrypted: i=1; AL+hErGYT5471iED5/E7k9AASrn05WpehdgBxq0Z4qPEPELCvm0pbAWLuia7bW2FRlBy5f7edU3j1/I=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqTl8CckCHPiaPZgrqEnqxs0+FWUst7DTT7q8jCdEo2kvK8pAT
	IHSM3ezpYff5kJtaJVWxZuIXN6wPGTLtNMlN74EFKYlNEzgQi/VX9EuX
X-Gm-Gg: AZFdTZcufXEbrVPqfQ15B02cnAqL4/OQPhCsjHj0DISzsyl3jR7Wn9dPtdVG4iVal51
	y5Uz/czDy3q0ZeVEMevfiTM/UvkLlPP0nvMU3NJioCOjCWm/pM3gsPf8wurC9qvO797TwYCCiJ+
	vpFp4uCRT5oBGjJgApgaINMjQmT1LrHWpeivoEqsMhXhoNA/rhChozC4giJM5U7kUcEuWono6YE
	S95QAVJFbAcSb6a0vE+aWRl7UEHpFjJvez2VblmvLDFTESEIMz4RY0jDfZwk6f8w8Lp9Jgbeb+I
	V/InYp8T28hc+rpNOW8NZURelyXsShPs2oYXbQPgxs+TiGOopfzD3NpzUCk7aZxPL8dtzIfFxN8
	+KwgI7k95E7FCeYUhJkfrpd80WsBs3IwrtnQR3MLyiDW0kvSIDOH9fBPisdha6DTF/E1GHRdrBY
	+onTsQ6P77r+MJUPag0PqUc7dmR3bszVPTO6at652yazXluzArRgg6MB7fljEwosG76VNvZ5w7Y
	WGORBQRflN+IhtxxTmpBuiWlYcxmKK9RRBPt9bFkqIWA3LOpjfkPETWdVKBDrP97tQWzstqzrGb
	cILm9tfIwOOw3yFuJCFK7ljBjpy5pH7bkogKmof0ipjfQfkSRlUNchAn3ZBQo8mevXyGtbJwdPX
	sP8wWW6uTz7ih5bUXSg==
X-Received: by 2002:a05:600c:3510:b0:4bc:d9d:530b with SMTP id 5b1f17b1804b1-4bd9e0ced10mr92754775e9.23.1797592834036;
        Fri, 18 Dec 2026 03:20:34 -0800 (PST)
Received: from localhost (178-84-201-199.dynamic.upc.nl. [178.84.201.199])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8c775a68sm288433705e9.9.2026.12.18.03.20.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:20:33 -0800 (PST)
From: Amir Goldstein <amir73il@gmail.com>
To: Miklos Szeredi <miklos@szeredi.hu>
Cc: Christian Brauner <brauner@kernel.org>,
	linux-unionfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Chris Mason <mason@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH] ovl: check ownership before changing system.* xattrs
Date: Fri, 18 Dec 2026 12:20:32 +0100
Message-ID: <20261218112032.4010454-1-amir73il@gmail.com>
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

From: Chris Mason <mason@kernel.org>

A missing permission check for system.* xattrs can let a task copy up
files that it doesn't own, and change xattrs that the upper fs reserves
for the owner.

overlayfs works on the layers with the mounter's creds, so it has to
check the caller on the overlay inode first. But xattr_permission()
leaves system.* names to the filesystem, and only the POSIX ACLs get a
check, in ovl_set_acl(). ovl_other_xattr_set() passes the rest on:

    vfs_setxattr()
      xattr_permission()                  0 for system.*
      ovl_other_xattr_set()
        ovl_xattr_set()
          ovl_copy_up()                   as the mounter
          ovl_do_setxattr()               as the mounter
            f2fs_xattr_advise_set()
              inode_owner_or_capable()    tests the mounter

The copy up stays even if the upper fs doesn't support the name.

The fix used here is to require the owner or CAP_FOWNER on the overlay
inode first, as ovl_set_acl() does.

Other tasks can no longer set or remove these xattrs on a fuse or NTFS
upper fs. Where their calls failed with EOPNOTSUPP, ENODATA or
EOVERFLOW, they now fail with EPERM.

Fixes: 1175b6b8d963 ("ovl: do operations on underlying file system in mounter's context")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Amir Goldstein <amir73il@gmail.com>
---
 fs/overlayfs/xattrs.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/overlayfs/xattrs.c b/fs/overlayfs/xattrs.c
index acc54f6138ef5..8f3d3f51fbeeb 100644
--- a/fs/overlayfs/xattrs.c
+++ b/fs/overlayfs/xattrs.c
@@ -222,6 +222,14 @@ static int ovl_other_xattr_set(const struct xattr_handler *handler,
 			       const char *name, const void *value,
 			       size_t size, int flags)
 {
+	/*
+	 * The VFS leaves system.* to the filesystem, and the real filesystem
+	 * only gets to check the mounter's creds.
+	 */
+	if (strncmp(name, XATTR_SYSTEM_PREFIX, XATTR_SYSTEM_PREFIX_LEN) == 0 &&
+	    !inode_owner_or_capable(idmap, inode))
+		return -EPERM;
+
 	return ovl_xattr_set(dentry, inode, name, value, size, flags);
 }
 
-- 
2.56.1

