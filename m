Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798028086;
	b=mZPVr1KZyVKXSZJiHyExEuUhUQ9UQJytUkT4TicW7uNFfMX4oksegfhJht+/CFOOiK3a
	 djeE1xp5gomgYa6nrFbwgjmvEkIDV8DaQoQZcEzHZ2Bu8K/Orv89Jw4C+Gf7PYwWv0T2S
	 od12fzB+bBFn45chgiOQ4lqKMQb+NdlIY4zn52iDbW15iBMMsT0HSZjQTBNodOXsLBFJV
	 /8DmTewqRArRmkHwMSeeuB+IypTT99phuVRjSJ5dPKTt3/siLBJxBAVHMEzbf5k4aHMRf
	 n73Xv5PsLku7dD7BFXc60hpSmS5CWFJNjhdGFpjhhLN32jdX2bZtnHqL4Cwt94zhiJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028086;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0bmt2W7k8XivE4TL9uFl3sho+Q05z54hj7alF+IT7+Q=;
	b=tejd0B//nKYJ4f7HPCeNKglHUAy5EUlIVqa7RU02EeDVATSE+kYek4z8AQZ1RrMVIfqs
	 vgg/MeUNB0zExaD+dyztSX3uegHHzoyuFB51VdJUb46rXwG/P23I6oLd/MSxL4YCjZ9jZ
	 Jp1dNhTUN9H6dyfuVS0sPmukcXnLq5gHOcaHm4ta59z2t2Tgnh3eN3DcrsfGK38/HY6O8
	 Up77X6dmNSr1oEx8b1XLMmzP/G857Paq2aZ27ZyE8GJ6En4ACRoNe12my1orQtZZYjZvM
	 Qccu98Jg5uVsitQIQ45xgPBTh/pj8idvmqjA6hv7A63DN7y8eNxHA8YpCBKaY7nCzBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OxgyQB2m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5304A606A31A;
	Wed, 23 Dec 2026 12:14:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OxgyQB2m
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798028086;
	b=mp3C4fC8fA7zqFAt8gOyQADIJ23ObhftyJXr1bNIPtgCwQU6OxPQ7ycFORg11Bwe5jW/
	 y/nILc7FbisNNvCweRZ2sshQaW5g6YS0C9OnTzszpf5v0U+3N06TE9BB5pgjbUU3GfB9p
	 5M3B7+GFPEz5lzaZ57Q6exajAr804Zr+DeffiemxFxXMibq1Eap3yKMyr2GF8SUbJ2Czn
	 rCmwPJNr4Mw9aTsCitRQBbWWpnHE07yj0ucJbeLgRIOddUxum3QuJyunDdjobSC1KVyiP
	 zVZFNcPUR/nlepYoGzHYgg1/Ac7esl6cfvFrjynigVViLubVYbc8bagZcZxKIdYuArA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798028086;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0bmt2W7k8XivE4TL9uFl3sho+Q05z54hj7alF+IT7+Q=;
	b=UQZNU7MLRECPu0h8oRa4Qd2ppaA8jIASuX0TRfdELn60dsMhXGRWDp3M1hucrudEXt/c
	 aiKxbzx4RlXbhos1ItVD4k3dhsgjBp1zhbnVJSg5D/EHm8FQpI6reMFLmNsKmU2N9i896
	 x0atiG73rO0DJyUaBiM8VYWy5trpcVGyUfwL4TB9ahTu+2puBKJ6CpAomySUDLWaWxfjc
	 0uiCJ9f61LRgsvtWbl4y+nRKtC/J+xfrMJEt6RxEtJYDfqP3g/wq8t//XF2PNLUrNbh/R
	 /xRBMtsYobiXmUz+06L7hmD+RGk2rgORwSvH68kZdkhkvrJLtymvBglqo9d75ACuPIA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 714AC1F000D9;
	Wed, 23 Dec 2026 12:14:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798028085;
	bh=0bmt2W7k8XivE4TL9uFl3sho+Q05z54hj7alF+IT7+Q=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=OxgyQB2m46Z5PMKG/KqROLYNdyHkB7+QulWHQlc33cSSnlgf/TZtR8ApQKjvIKOUj
	 cbLDO3acDpHaYuPYYosulBcBSgWDoVopDdqUulJL8KSCHN5imfNXJkKUdEz0UkTUVe
	 7Z2/BIvzKRF4Xq3Ozm4kXG1AQnAZ0tRu4SJrZ4CBdwbXPBUhF5z9AbKCdEE8BH1nf6
	 1eZ2wl1Ip6a1LvCM9YLaNgo4BIvYhLyELBDMNMtlBzEI4iX7eqwOWXluxFJ9ge1omP
	 AY2avgOUhLzU4iU7TUwaRj5HwSBURCKofyA4kBmBEl54DS8UtDhdUSy5K346IHdTGA
	 LMlHrCzQrAyrQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C250656F93;
	Wed, 23 Dec 2026 12:14:44 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Wed, 23 Dec 2026 12:14:44 +0000
Subject: [PATCH] csky: abiv1: do not make the alignment sysctls
 world-writable
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261223-csky-alignment-sysctl-perm-v1-1-c17b39526fdc@jamessawyer.co.uk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQ6CMAwA0F8hPduEbckS+RXjYdQOizDJOo2E8
 O9OPL7L20A5Cyt0zQaZ36LyTBXm1ADdQxoY5VYNtrXeWOuQ9LFimGRIM6eCuiqVCRfOMzofoyf
 TOhPOUIMlc5TPkV+uf+urH5nKb4R9/wJv5xBdfgAAAA==
X-Change-ID: 20261223-csky-alignment-sysctl-perm-36ff6c1031a9
To: Guo Ren <guoren@kernel.org>, Arnd Bergmann <arnd@arndb.de>
Cc: linux-csky@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798028084; l=2195;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=PqG0RGQspsdyba0Ci8bAiLeH4g2kkxPPu9aK6b1SaQ8=;
 b=1jRhzIKdMd01uWHy10E+TzC8lHmi35qeApRKTYd2TlvpqQKm9drDlA90n424IN0lXpapDYWkZ
 njDFzY5whW5CNPrZC3FAOtCnGEXLAJDP58JCMkXOHIJPWjgl2obm54o
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk
Content-Transfer-Encoding: 7bit

From: James Sawyer <james@jamessawyer.co.uk>

The four sysctls under /proc/sys/csky/csky_alignment are mode 0666, so
any local user can change system-wide policy:

 - kernel_enable=0 stops the kernel fixing up its own unaligned
   accesses; csky_alignment() then prints an alert and kills the
   current task with make_task_dead(SIGKILL) unless an exception table
   entry covers the access.
 - user_enable=0 makes every process on the system get SIGBUS on an
   unaligned access instead of having it emulated.
 - kernel_count and user_count can be reset or set to any value.

Make them 0644 so only root can change them.

Fixes: 081860b970ad ("csky: Exception handling and mm-fault")
Fixes: c7e6f0e99227 ("csky: Support kernel non-aligned access")
Cc: stable@vger.kernel.org
Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
---
Found while auditing other-writable kernel interfaces with LLM
assistance; verified by reading the source.
---
 arch/csky/abiv1/alignment.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/arch/csky/abiv1/alignment.c b/arch/csky/abiv1/alignment.c
index aee904833dec..d84e10f7b9d1 100644
--- a/arch/csky/abiv1/alignment.c
+++ b/arch/csky/abiv1/alignment.c
@@ -305,28 +305,28 @@ static const struct ctl_table alignment_tbl[] = {
 		.procname = "kernel_enable",
 		.data = &align_kern_enable,
 		.maxlen = sizeof(align_kern_enable),
-		.mode = 0666,
+		.mode = 0644,
 		.proc_handler = &proc_dointvec
 	},
 	{
 		.procname = "user_enable",
 		.data = &align_usr_enable,
 		.maxlen = sizeof(align_usr_enable),
-		.mode = 0666,
+		.mode = 0644,
 		.proc_handler = &proc_dointvec
 	},
 	{
 		.procname = "kernel_count",
 		.data = &align_kern_count,
 		.maxlen = sizeof(align_kern_count),
-		.mode = 0666,
+		.mode = 0644,
 		.proc_handler = &proc_dointvec
 	},
 	{
 		.procname = "user_count",
 		.data = &align_usr_count,
 		.maxlen = sizeof(align_usr_count),
-		.mode = 0666,
+		.mode = 0644,
 		.proc_handler = &proc_dointvec
 	},
 };

---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261223-csky-alignment-sysctl-perm-36ff6c1031a9

Best regards,
--  
James Sawyer <james@jamessawyer.co.uk>


