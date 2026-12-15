Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351666;
	b=Qfed3IyBFCl7vEIC2T12Y1CyqxqMw+ARDBy7CFgq5TNq9VNMX7WI3Uv5sRndrLoBPxj2
	 BZoSUeHjXMPSrthKODY03nrNCki2MWXqg+GQQwCBzytNTyi+50lVVLJ6Z7MAnlrGPbcaj
	 mxmVJA1mqFpUytKES3s76emC7VqWmnEOcB1nvk7lWZ6gwTE0249f5A0hDdfZf1FYWAeqr
	 TGvWdWrY50/NEdr0MSk4SpO4m+0T48d4xRRN6DINVpTe0ODFu6UtmL9ltnEBxUDHyWfKX
	 WPMcDVCa/bCVRHPxGJJSLqtBNsvL+rhW1a7a+kztIwsgMEbYQhUvxi0GAQnsWjgd1uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351666;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=q4lBxEWISQjsYvuhaqivb8Y7RIJr7bH/+jlPXNhuR58=;
	b=LQCI05YL3xBX9Nd4ct+VMUh+ae1DL7ybMvW6qikwraycV6gHRh10p3Iu1mTp+F9Is5pm
	 Q5mF/stSBK3Vq1xvy18Cyx39gRsV34Kh1KzWiTV2Elsnd97fSIITDomRFFaVNgFIbzdBI
	 m5Xll4dveDZkkXY6Er7/9oAB6dOHbXjQ2FHy08GAw6CxEscjSafCJ55O/5do1iB340sOE
	 VoBPL/LydNGNMHcAxWpugzbuDgC32/+/34JXIeZfrMdDsE+/ZKtoumw0xdXFEmJgldQfr
	 9nt3Zj4VL5lihBqWeUDC10g7c2TFgKzqmySflLblHTETkPrqxEGm/GBAdL9N7Y4TsRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fBu76ruN;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A961F606A31D;
	Tue, 15 Dec 2026 16:21:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A961F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fBu76ruN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=q4
	lBxEWISQjsYvuhaqivb8Y7RIJr7bH/+jlPXNhuR58=; b=fBu76ruNISMz6ZmcmX
	xC7RPnRBrZnu6lmcIhlhAdi8AFux8xd/lwxY0i9v0DSpOQmzUCDzAbMmMgXgkS0V
	jJhs9MUNZvZzVMj7/cfHKYlVOFH4kR82AS6Ozr14SmyAsye51KPjU7l9PD7CQUCL
	BfngxbpGap/JabuBDkBRh2210=
Received: from user-ThinkStation-P920.. (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3l0XYaCFrVR5IQA--.14S2;
	Wed, 16 Dec 2026 00:20:41 +0800 (CST)
From: Forest Huang <foresthhys@163.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Forest Huang <foresthhys@163.com>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Hongling Zeng <zenghongling@kylinos.cn>,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ntfs: require ownership for system xattr changes
Date: Wed, 16 Dec 2026 00:20:40 +0800
Message-ID: <20261215162040.4109321-1-foresthhys@163.com>
X-Mailer: git-send-email 2.45.2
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
X-CM-TRANSID:_____wD3l0XYaCFrVR5IQA--.14S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ArykWF4kZr4UWrWfXw1fZwb_yoW5JFy5pF
	ZayFn5Kw1UGr4xK392kF4jvay8ur1kC3yUGFykX3s2y3WDX34IgrWSkrWY9rs2qryfWan0
	qr4jq3yDW34YqaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UsL05UUUUU=
X-CM-SenderInfo: 5iruv25wkk52i6rwjhhfrp/xtbC8RpzemshaNpsQQAA33

ntfs: require ownership for system xattr changes

The VFS delegates permission checks for system.* xattrs to the
filesystem.  The in-tree NTFS catch-all xattr handler accepts
system.* attributes without checking ownership or capability, and
clearing the NTFS read-only flag also sets POSIX write bits in the
inode mode.  An unrelated user can therefore change a 0444 file to
0666 and modify it.

An earlier submission proposed the same ownership check for
system.dos_attrib and system.ntfs_attrib*.  Those three attributes
update the NTFS file attributes directly, but other system.* names
still pass through the same unauthenticated handler. These names
represent filesystem metadata and cannot be handled as unprivileged
attribute writes.

Apply the authorization check in ntfs_setxattr() before interpreting
any system.* name.  Reject the update with -EPERM unless
inode_owner_or_capable(idmap, inode) succeeds, which permits the
metadata owner or a caller with CAP_FOWNER.  The normal setattr path
already performs this authorization.

Fixes: fc053f05ca282 ("ntfs: add reparse and ea operations")
Link: https://lore.kernel.org/all/20260820073902.136352-1-zenghongling@kylinos.cn/
Cc: stable@vger.kernel.org

Signed-off-by: Forest Huang <foresthhys@163.com>

---
Environment:
- Base commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
- Kernel: Linux 7.4.0-rc7, x86-64.
- Compiler: GCC 14.2.0.

Testing:
- Unpatched: uid 1000 changed a root-owned 0444 file to mode 0666.
- Patched: the xattr write was rejected and the file stayed 0444.

Reproducer and logs:
https://gist.github.com/ForestHYS/1bff3471e024ed20dcebd66dd2c40d55

The patch was prepared with assistance from DeepSeek.

diff --git a/fs/ntfs/ea.c b/fs/ntfs/ea.c
index 68397b2a4..ec4b4ae57 100644
--- a/fs/ntfs/ea.c
+++ b/fs/ntfs/ea.c
@@ -922,6 +922,15 @@ static int ntfs_setxattr(const struct xattr_handler *handler,
 	if (ntfs_is_reserved_lxattr(name) && !capable(CAP_SYS_ADMIN))
 		return -EPERM;
 
+	/*
+	 * VFS leaves authorization of system.* attributes to the filesystem.
+	 * Changing system attributes can alter file flags and POSIX write
+	 * permissions, so require metadata ownership or CAP_FOWNER.
+	 */
+	if (!strncmp(name, XATTR_SYSTEM_PREFIX, XATTR_SYSTEM_PREFIX_LEN) &&
+	    !inode_owner_or_capable(idmap, inode))
+		return -EPERM;
+
 	if (!strcmp(name, SYSTEM_DOS_ATTRIB)) {
 		if (sizeof(u8) != size) {
 			err = -EINVAL;

