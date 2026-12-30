Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659184;
	b=cCB0/eBdwBOvOI1dEWxsORZOsL465LP5gNM+wct/sG0938X/sYBSqodoJsgHH0p4sMVH
	 jRhkHqeZdhA5Tjhb+pGPfECtyt7UV/xH/aICiYerSoYliqKnDkrTbqr+fnZ7kYBarqn9s
	 csZHKNXvgBvYuujkgmqiVp1AmWGhBJar0jUh3qJCVaNv3rXyksWdbr6NCXQ9NczSEubTA
	 J0KCCjoF4t0WD8VQYE3a7p7UyYdGPjR/CTS4kKIxT7zR+o1n+pTxPBt5qVwLTNtE5I//l
	 PBVK9D0RqmKz2gKJsipKFWr1tPPMpTdEZJPKOzkLhtzcVvSgZs537soS3DD/5b5IAIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lg+8Ss7JJmy++hr85Ld1ydFKbqNTi6EUd8FUpj7MMfg=;
	b=QXgY14CGK2E7C4Y2hOOHlAiluy/D9yBaM3FtN0pzy3xdpqwbadMEFP5P2fxcXqXyvVIK
	 67S1Ay3ZZl2EUj16BRBfKUt5p8A6vvx3MZmB3tc72Mre/JEPFla9kNmMz6T5slGWqJ1WJ
	 Z3qAXCussPG6sDoBeZpdMSxEbEyW8n8gpBqVKVNX9QUGOCGz9CBhQx3SgFTpiAodQWUaH
	 FLd7nkRE/dZBWIMN5bzZtI3shyJh+4mObtRVuboxHyEDGBYLDqVyq1V8CvSQw8m/D38hO
	 Zpkhl4CIUYjrnCLATaA7XRWUPgLjc9ME/ReDpiSep2vd6xkUn3bTCaK+grlxF5sByzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudlinux.com;
	spf=pass smtp.mailfrom=cloudlinux.com;
	dkim=pass header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=LdAcelLj;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 284DD606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 19:33:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 284DD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=LdAcelLj
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so50696235e9.0
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 11:33:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudlinux.com; s=google; t=1798659182; x=1799263982; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lg+8Ss7JJmy++hr85Ld1ydFKbqNTi6EUd8FUpj7MMfg=;
        b=LdAcelLjJYX4LrVQPxR8L53Pivhav13p8i6ozBaxm0zx7Hkcq8w2zwHwhP3QoWeLnk
         ArMpgfnrQ1TK/miVMV+DdhS1l5nvLsJHNgUzwCeJ2+29zJoI5vfwQp3FTgk5FjtTEXvg
         YvPz3DGBLRnksL/BD2KuhulRuyDURmjTTKrNxepK9IngK6ewC64HjhDNYvFP8GaKQAMS
         0Qs5W0f0b8mLlZWRVRRWgKm+9gzY0T+Vi5z/ZK+EqmMKX0UJM7CUuwvSAPOSjJ/Fs2BY
         eITvtEzIjlCWwiBBL0z0NjqbBHz0Y++RCr6bt7r113pJpwJ2KEvMw63GY3hVGwBcHYpo
         f+Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798659182; x=1799263982;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lg+8Ss7JJmy++hr85Ld1ydFKbqNTi6EUd8FUpj7MMfg=;
        b=2dyb2TFzqiijrWLAXK7b8oIL0D094Qms827owqicuIH7R6cPdzwYAkVY7O92W6Tlsa
         803sxN5gFU6+Ls0Q0RZpzxR/wI4FWZM7rKzzBItpKURG1bP5dRGdcC18e21xGE1lCSiS
         T/hDCSjrVkG8QQ+HE0yxFz0+qeC/0g1cztoCIRVqS4FaHXgwOV5kB4O72z7jtrVXM13C
         HmPktWQrxS7v/IiT7Svq4/iXop0Xn74yyWRl97WNI7pGPHezsMPUmBNz3kZx/sRr8Yxt
         SR+zkWJLNuotfZaI4RKrwJqOg4oPR4X3EL9KxDyYwSWbXExhnGm2WR+2fdn/vaufw2zy
         sY0g==
X-Forwarded-Encrypted: i=1; AL+hErHuN65sZs4yU6rFSlGbUd2fu7OMqDtw6xtFSQam+VFXLXP0hh3aDtf+mknJCyir6Gf368oWQqg=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3CkOWafl/dT6GDb02/t9EuW8M1r75dpcIbnsMi+17H1C58zEh
	FZnfdvqUkXOjCX7xilepBtV0Nm3wtk3GqL0dJwVGpS4LeOu7zph2dhMzpgV+cPNhUL+Teedirmh
	JFh0seOE=
X-Gm-Gg: AZFdTZeX4OvB0jjpd0K6jBdFwhI6QkAU52BF1Vnpgcj2EaVOXBfBrUQc3OBmiKklbz8
	jckYFJo96gkul61AkYXlwgkZJIevfp3lzKxIo2C/djDLekbD3bO9VM4uR7IoJrCXa1FoFyZARST
	DN7csa+Rc/6QHx6Iyzt4KLIPcgt3ok3pm5iBefK2z2yM0yGs8EGXAY8AAHHrGUPL/1SwnnnzZfq
	Zl5rdyVnRRWswPYL2o4Vj6E0e7WztvQRrr74QDhoA7fiCpJ+OO9e7s5KyZF/O8dlPMWNfQPCdUU
	NLxJOL/Xm9adjwNEKlKdI237AXZAHH26v2V1UZPqMe1Lg1ElYTlCP9nlPhwbleg4MOS5C3xXkbF
	L8U14wXR8tDtrPV4HfrNPD2sSFc1242UtOwvepcAxfOXo8lz9cMNTgs+8QwoYvnajOzU+LWfNPg
	ITdgWIJ0WIjiiGwVvGW3KSrXECnWBSywOBCPNsj0EtoQXfTVWh3e0U4AQlhCUpnBW5SAMq1ht++
	qcHQpSwCLBE9e4AGKHhVKnUd/gaOYtvDrycFzLeWNOjHTXJsAbkEqEkZD/vy87tKn3Dril8ogC5
	j2Fw+xDZNp+qAlUIVBBrekk5/mSsrFd8nHtgT9qQNERjfonW59AVL3vrKqY44AJTLQJsB0uxZli
	0WO2z
X-Received: by 2002:a05:600c:3507:b0:4bd:93a4:5101 with SMTP id 5b1f17b1804b1-4bdcf8b9125mr437170075e9.28.1798659182566;
        Wed, 30 Dec 2026 11:33:02 -0800 (PST)
Received: from winnie.home.arpa ([62.4.45.73])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb4d445bdsm897144375e9.4.2026.12.30.11.33.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:33:01 -0800 (PST)
From: Sergei Nizovtsev <snizovtsev@cloudlinux.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>
Cc: Sergei Nizovtsev <snizovtsev@cloudlinux.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ceph: fix out-of-bounds writes on a malformed xattr blob
Date: Wed, 30 Dec 2026 20:32:45 +0100
Message-ID: <20261230-ceph-xattr-8cf8fb02625a@cloudlinux.com>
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


__build_xattrs() decodes the xattr blob that the MDS sent into the
xattr tree of the inode:

		err = -EIO;
		while (numattr) {
			ceph_decode_32_safe(&p, end, len, bad);
			...
			err = __set_xattr(...);
			...
		}
		...
	bad:
		...
		ci->i_xattrs.names_size = 0;
		return err;

After the first attribute err is 0, so a decode failure at any later
attribute returns success. The attributes decoded so far stay in the
tree, but names_size no longer counts their names. With two 200-byte
names in front of the broken attribute, listxattr(2) with a 256-byte
buffer writes past it:

	ceph_listxattr():
		err = __build_xattrs(inode);		/* 0 */
		namelen = names_size + count;		/* 0 + 2 */
		if (namelen > size)			/* 2 > 256: no */
			-ERANGE
		__copy_xattr_names(ci, names):
			memcpy(dest, xattr->name, xattr->name_len);
							/* 2 * 201 bytes */

and setxattr(2) writes past the blob that it allocates for the cap
flush:

	__ceph_setxattr():
		__build_xattrs(inode);
		required_blob_size = 4 + count * 8 + names_size + ...
							/* 41: 400 short */
		blob = ceph_buffer_new(required_blob_size, GFP_NOFS);
	__ceph_build_xattrs_blob():
		memcpy(dest, xattr->name, xattr->name_len);
							/* 441 bytes */

  BUG: KASAN: slab-out-of-bounds in ceph_listxattr+0x2ce/0x3b0
  Write of size 200 at addr ffff88812493b6c9 by task python3/649
   ceph_listxattr+0x2ce/0x3b0
   listxattr+0xd6/0x190
   __x64_sys_listxattr+0x119/0x1b0
  The buggy address is located 201 bytes inside of
   allocated 256-byte region [ffff88812493b600, ffff88812493b700)

  BUG: KASAN: slab-out-of-bounds in __ceph_build_xattrs_blob+0x307/0x700
  Write of size 200 at addr ffff88812b438108 by task sync/659
   __ceph_build_xattrs_blob+0x307/0x700
   __prep_cap+0xf60/0x15c0
   try_flush_caps+0x56f/0x6d0
   ceph_fsync+0x1d2/0x10c0
  The buggy address is located 8 bytes inside of
   allocated 41-byte region [ffff88812b438100, ffff88812b438129)

Without KASAN, with slub_debug=FZ, SLUB finds the names behind both
buffers, and the unmodified MDS accepts the cap flush: an attribute
that was intact on the server is lost there.

  [Right Redzone overwritten] 0xffff888121d14b00-0xffff888121d14b07
      @offset=2816. First byte 0x30 instead of 0xcc
  BUG kmalloc-256 (Not tainted): Object corrupt
  [Right Redzone overwritten] 0xffff88811afdc140-0xffff88811afdc147
      @offset=320. First byte 0x30 instead of 0xcc
  BUG kmalloc-64 (Tainted: G    B   W           ): Object corrupt

The MDS chooses the length and the content of what is written. This
needs two parties:
 - an MDS that sends such a blob: a compromised or malicious MDS, in
   every messenger mode, because it builds the blob before the
   checksum, the signature or the encryption; or someone on the
   network path, where the MDS connection is neither signed nor
   encrypted (msgr2 crc mode with signing off, or auth none);
 - a local user on the client without privileges: anyone who may list
   the attributes of the file, or, for the cap flush, who has it open
   for writing and sets an attribute.

__ceph_setxattr() also ignores a failure of __build_xattrs(). When the
first attribute is malformed, the tree is empty: the new attribute is
added to it, and the cap flush tells the MDS that this one is all the
inode has. setxattr() returns 0 and the other attributes are lost on
the server. Returning the error from __ceph_setxattr() instead of
falling back to the synchronous request would be the other way.

Fixes: 355da1eb7a1f ("ceph: inode operations")
Cc: stable@vger.kernel.org # 6.1+, 6.1 and older need dout() for doutc()
Signed-off-by: Sergei Nizovtsev <snizovtsev@cloudlinux.com>
---
Tested on master, 7.4, 7.3, 6.18, 6.12, 6.6, 6.1, 5.15, 5.10.

 fs/ceph/xattr.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/xattr.c b/fs/ceph/xattr.c
index 60d43d039820..ad9edce91b18 100644
--- a/fs/ceph/xattr.c
+++ b/fs/ceph/xattr.c
@@ -877,13 +877,16 @@ static int __build_xattrs(struct inode *inode)
 	return err;
 bad_lock:
 	spin_lock(&ci->i_ceph_lock);
+	goto out_free;
 bad:
+	err = -EIO;
+	__ceph_destroy_xattrs(ci);
+out_free:
 	if (xattrs) {
 		for (i = 0; i < numattr; i++)
 			kfree(xattrs[i]);
 		kfree(xattrs);
 	}
-	ci->i_xattrs.names_size = 0;
 	return err;
 }
 
@@ -1264,7 +1267,11 @@ int __ceph_setxattr(struct inode *inode, const char *name,
 
 	doutc(cl, "%p %llx.%llx name '%s' issued %s\n", inode,
 	      ceph_vinop(inode), name, ceph_cap_string(issued));
-	__build_xattrs(inode);
+	err = __build_xattrs(inode);
+	if (err < 0) {
+		doutc(cl, "sync (build failed): %d\n", err);
+		goto do_sync;
+	}
 
 	/*
 	 * __build_xattrs() may have released and reacquired i_ceph_lock,

base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.56.0

