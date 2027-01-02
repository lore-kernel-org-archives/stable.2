Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798891361;
	b=4Fr+/afK1tfOyX+OkCtTruok8pyIx8//5D0ROsE9EzJ0TWu3G5IAIHH5xEduRdtU6Ibp
	 uX0Ff7T0kzQiEMxkzK0mMYnJu32hM/vRolqR+lSj70L58+tDEAASTCaim6jF7SmqTUr+v
	 I+MKhJvweREQJvGvr67zHtuZuhSLHZfqSu/vCxF9n83dQ+25i/2LXFPRIZx7A7kvg7Wsb
	 20G0+VvqsfeoXE1uasyxEeD+Quu6LgSLZL7tg8DbxxLM1f05OlgBJsl0h7KyrXunQI4OA
	 V5LDcPvXennXyfru8xMelQY1NyZ25hUzq390PcutqWLpfSHXkA2LAbacrAdteGI2qqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798891361;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id;
	bh=bO80U+iq8mfuP03AK1LLbSwGkQc6h8RTk6HeRj6FHDI=;
	b=DA/566tYs+Fea0avgUlB2SXSBxe7giXjW8jWjGxWpzYQ7i+2gl1mxIpjZF6Wq3/ZCGmI
	 3KyCaypuTIgDXs7DIihbzZ0ErMPLvEtybN/PY8hTj2mulbSmm0fzJCnbePe8QzFh9op47
	 T4XdHOVUyBCgNpd3sA9x8vWh9yBc3vh3EVhNuEr5kTAUbzSsPwSEvVr7qGgRynMzF5S+J
	 igmWZcsS2zBV9qEixYkKzk94giOM6jKy1AKoDuulDbXnyW4x/nK64pxBa/yUY2qJ9gCg+
	 kD85f1pj62XpoDyikrexOnqD1vIU5ROkpqU/pylltw0HQk1NE21yAgJiq9E3R5FENgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bigon.be;
	spf=pass smtp.mailfrom=bigon.be;
	dkim=pass header.d=bigon.be header.i=@bigon.be header.a=rsa-sha256 header.s=MBO0001 header.b=l8zDGCVY;
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4214606A31F
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 12:02:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F4214606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bigon.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bigon.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bigon.be header.i=@bigon.be header.a=rsa-sha256 header.s=MBO0001 header.b=l8zDGCVY
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4k1fSQ4NHmz8vlg
	for <stable@vger.kernel.org>; Sat, 02 Jan 2027 13:02:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bigon.be; s=MBO0001;
	t=1798891350;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=bO80U+iq8mfuP03AK1LLbSwGkQc6h8RTk6HeRj6FHDI=;
	b=l8zDGCVYafKzIDgOJ9KqWNXlc1BKJwpnmAdG1sDa3hBXV53iYK6UfcTmVJZhQ6F4F4WZw0
	JScheoh7ebH8lJqU7TReDWvzbpQ751jmzhb/hPBj8afeRTxC/q0RKf7HUEacVhWTDhdM2l
	XNk6jz7zh5cQQ0GAwBmStbdwuRYMIOqC55ZddHbWl9r4XKB2yZJFvFyBdoAfFNMbdP7r/4
	fqUMfPbUDTwYpQrN3rDbRwbXBCFbd59a5f+SfsZBsMEff8unOMnXTd5QSmeTheb1xPXO41
	NenTW8KqguBSvXMMXSpQmO3mGl8YULkIz9XgM4RYUcqHZbpcV1OzPQygS/01nQ==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of bigon@bigon.be designates 2001:67c:2050:b231:465::102 as permitted sender) smtp.mailfrom=bigon@bigon.be
Received: from bigon (uid 1000)
	(envelope-from bigon@bigon.be)
	id 5fe7e
	by eriador.bigon.be (DragonFly Mail Agent v0.14 on eriador);
	Sat, 02 Jan 2027 13:02:29 +0100
From: Laurent Bigonville <bigon@bigon.be>
To: dhowells@redhat.com,
	jarkko@kernel.org
Cc: keyrings@vger.kernel.org,
	Bastian Germann <bage@debian.org>,
	stable@vger.kernel.org
Subject: [PATCH] KEYS: DH: Fix KDF parameter layout for x32 callers
Date: Sat,  2 Jan 2027 13:02:29 +0100
Message-ID: <20270102120229.165444-1-bigon@bigon.be>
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
X-Rspamd-Queue-Id: 4k1fSQ4NHmz8vlg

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

Tested in QEMU with a small program using the SP800-56A SHA-256 vector
from that test, built for amd64, x32 and i386. Before this change the
x32 KDF call returns -EFAULT; afterwards all three return the expected
output. Also compile-tested with CONFIG_COMPAT=n and with
CONFIG_KEY_DH_OPERATIONS=n.

The analysis, the fix, the test program and this changelog were produced
with Claude Code (Claude Opus 5.6).

Reported-by: Bastian Germann <bage@debian.org>
Closes: https://bugs.debian.org/1159840
Fixes: f1c316a3ab9d ("KEYS: add SP800-56A KDF support for DH")
Cc: stable@vger.kernel.org
Signed-off-by: Laurent Bigonville <bigon@bigon.be>
---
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

