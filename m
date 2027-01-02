Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798898168;
	b=2MIT+h70S1u30cRybyKrQaEtAErY0z87l7Sk4q6jKT0ugTBnGhyt8toPMhkPUjqrpPPM
	 6hMYU0W2YPD73Ru4pXRUTil7Ii0ZK5Ps2Zhj3QZfTyd3p1GPoe6pscFoBcWQVaEl7OT4H
	 8s+jO3su6cE7AtA1dQLCxbv+OTqlp7n6VeRyULrn9FkuESgn7Jnhgd5qOOyt5JihaJvlB
	 orYuQ+aQHk2ikz1EgNvOBemZJeQjfimFYZgLcy9lcbnHOazgahUnY7hZTqOQWl7hmhZD8
	 GfRdYczrgSEIWilamUXyHbocF33kvLFKv9X/srN2Q/66+BxF7w+ovMK3zP4dHLdSLww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798898168;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id;
	bh=SZNWc+mhyC3FlKNfMTy2jcMT6+GFWaHgOKHbFuzj28U=;
	b=P0UGYcSv2uG7CBZHEImNkqq6CqsHoZBujrDJXOzm75Jj5uBaLE5OBbi4+cjyKyXItnzh
	 H9YnEcGbjoVhnSF4Iy0iGrFC7ckojRlIgYAWxZFI376Yn3ASaqxUDFtfVXYVhswZ1diF/
	 gaxeCHO/zoOJ2G92agpKTR/id2g+47eBI/poB9RnlrH8q1MuH/jvIdMywk6HovRH+/H+Y
	 YuW+dJHSSVCIdr2AiOferpFKmXxPctzgyxs0r8028vy4yd9SUzBWZasnD7e5GLKEeVd7E
	 tWmHhn+mMLZnClEz+80OnF7Ez9cSgoIeiKhe0kd5xa0WiuL614QfOsG78GYMn7VUvrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bigon.be;
	spf=pass smtp.mailfrom=bigon.be;
	dkim=pass header.d=bigon.be header.i=@bigon.be header.a=rsa-sha256 header.s=MBO0001 header.b=HCWTfjU6;
	arc=none smtp.remote-ip=80.241.56.171
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60B25606A31F
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 13:56:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60B25606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bigon.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bigon.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bigon.be header.i=@bigon.be header.a=rsa-sha256 header.s=MBO0001 header.b=HCWTfjU6
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4k1hzR2qP8zMlsF
	for <stable@vger.kernel.org>; Sat, 02 Jan 2027 14:56:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bigon.be; s=MBO0001;
	t=1798898163;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=SZNWc+mhyC3FlKNfMTy2jcMT6+GFWaHgOKHbFuzj28U=;
	b=HCWTfjU6yDZ6cgFSoR6QZANvcRxB/5jZ1XD6PuYSmJ+dmt5r2ojtTrLfyYPBDqIHAKrnMr
	RKqeHYvIo6juFyzVCn1LsbI4/BkyQjMsprw1uppC7e/qhSdlph8OdbMjGgzxBpZZsNPhkw
	pXO8fPdUz8h/S9F3mGUuoM9+PrAyUUuY2ABks7u5h7P2CZNCe/xWjZgQ8jeDFzd34j3Ogu
	T4GxptvOtXGdJbUgiKkGi7fKMRohJja+R94XWonIBkbYarcT0nxGqbr5J6YLcMrvSpCZPb
	e5s2YZBP3T037rLw8JBy7XM4o+miIt5//1EKWlP4+i6SY4MDV2XYhFjwPNzeRA==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of bigon@bigon.be designates 2001:67c:2050:b231:465::202 as permitted sender) smtp.mailfrom=bigon@bigon.be
Received: from bigon (uid 1000)
	(envelope-from bigon@bigon.be)
	id 5fe27
	by eriador.bigon.be (DragonFly Mail Agent v0.14 on eriador);
	Sat, 02 Jan 2027 14:56:02 +0100
From: Laurent Bigonville <bigon@bigon.be>
To: dhowells@redhat.com,
	jarkko@kernel.org
Cc: keyrings@vger.kernel.org,
	Bastian Germann <bage@debian.org>,
	stable@vger.kernel.org
Subject: [PATCH v2] KEYS: DH: Fix KDF parameter layout for x32 callers
Date: Sat,  2 Jan 2027 14:56:02 +0100
Message-ID: <20270102135602.21318-1-bigon@bigon.be>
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
X-Rspamd-Queue-Id: 4k1hzR2qP8zMlsF

keyctl(KEYCTL_DH_COMPUTE) with KDF parameters always fails for x32
processes, typically with -EFAULT.

struct keyctl_kdf_params contains two pointers, so its layout differs
between 32-bit and 64-bit userspace. ia32 tasks enter through
compat_sys_keyctl(), which converts the structure, but keyctl is a
"common" entry in syscall_64.tbl, so x32 tasks enter through the native
sys_keyctl(). keyctl_dh_compute() then copies the 44-byte x32 structure
as if it were the 56-byte native one, and the two 32-bit pointers are
combined into one bogus hashname pointer.

Use the compat handler when in_compat_syscall() is true, which includes
x32. Plain DH computation is unaffected, as struct keyctl_dh_params only
contains 32-bit integers.

This was noticed through the keyutils test suite, whose
keyctl/dh_compute/valid test fails in the Debian x32 builds.

Reported-by: Bastian Germann <bage@debian.org>
Closes: https://bugs.debian.org/1159840
Fixes: f1c316a3ab9d ("KEYS: add SP800-56A KDF support for DH")
Cc: stable@vger.kernel.org
Signed-off-by: Laurent Bigonville <bigon@bigon.be>
---
v2: Drop the testing and tooling paragraphs from the changelog (Jarkko).
    No code changes.

v1: https://lore.kernel.org/keyrings/20270102120229.165444-1-bigon@bigon.be/

The keyutils keyctl/dh_compute/valid test now passes on x32.

 security/keys/dh.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/security/keys/dh.c b/security/keys/dh.c
index da64c3584..7c877b9d8 100644
--- a/security/keys/dh.c
+++ b/security/keys/dh.c
@@ -4,6 +4,7 @@
  * Copyright (c) 2016, Intel Corporation
  */
 
+#include <linux/compat.h>
 #include <linux/slab.h>
 #include <linux/uaccess.h>
 #include <linux/scatterlist.h>
@@ -303,6 +304,13 @@ long keyctl_dh_compute(struct keyctl_dh_params __user *params,
 {
 	struct keyctl_kdf_params kdfcopy;
 
+#ifdef CONFIG_COMPAT
+	/* x32 uses the native keyctl() entry point, but has 32-bit pointers */
+	if (in_compat_syscall())
+		return compat_keyctl_dh_compute(params, buffer, buflen,
+				(struct compat_keyctl_kdf_params __user *)kdf);
+#endif
+
 	if (!kdf)
 		return __keyctl_dh_compute(params, buffer, buflen, NULL);
 

base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
-- 
2.98.0

