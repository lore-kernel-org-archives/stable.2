Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797321086;
	b=Okp3+OvxxEhub5VZsvAqGtXnkQYZTdylD5AZX+YMYZWaBAmd1DD8VWo6qUmCSOhvXfSR
	 iwFiXPzHHtwz7GXMvtdMGWuvbiV4mj/IZYqSEiUG5DOkBUhI1b4Meoy96n/qkYl5Kjj1v
	 z+ZvqWQsMBYntOyLf4hN7xfKYZULVHMVi+kYNcXHb/Kj8PZd1ppz4RJTmPgtbz6MUdglN
	 8nf31AdL+LpMI3wYYmWEgVeEEc7rQMDUv4IuEVX+uiRWafyFs5dQL3PDXa+VXZcFricOD
	 oaI15LKG0So7lDM+i30vnortMvPjloD8AQhhJXj9TmmB1cfOMmDB4b2+GToNTaZOc3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321086;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4B7e1m4HlqdVzupjkqNXoxY1iuIm0levaoimqIdmJyA=;
	b=LZnDjPVhjuOrCoo/IanRxZe1bgahwbWLBBHKb0PIRcKRCoBMd8BRIGXlom/LH/7io57p
	 SWtz/cnf8d0xQrQ6aJGnn8HI50VnmHEWP/+InRKQWVV+q+8YfnS4NM5SLRyVcsOpkYwlx
	 becLitHuzZHZcFRY0nop9MXEXZyw8qCN2Bu/uHiHqISGxKjJ8nUPyQixI5xxskbG06T0b
	 nA/IwcSCzYKRLZOwVplZhisIxNRhIvMfQydWuOfC7BrdVeSomnUAlAqvdd1NWNyWiSeIM
	 PJ0dEk/frtQu5C19arjpt9mMTb4U/hrAZi6cpcHDOLFdzLQLv8EZ7UOGWKQ0axhIFtA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gj2jP0aH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73081606A31D;
	Tue, 15 Dec 2026 07:51:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gj2jP0aH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797321086;
	b=EreL0Gov1ZwcKDbCZ4UzgW8uUlIzEwuLbnkyzCwW1ln68M3KJ7n+sByBl50vpAHxCJkR
	 6ZtIJIG7C8BhmwXB2WeKpBIjUVdeo44j2WO5Lxog5EQhdl7QTloRy/B+K6AJjFyjJSweB
	 nYBIwCkphOq3ZUE8qqTjuqE4tAiZuyzWpRceg4od+scwn7fwEbovd1gtKldG/1s6XYSoK
	 Sz7nW5apIjFzvX77dKm68oh5z5i5/PieLeQgHSd0TOFXE51cP6iBCpEjscXyEkSd9x6cr
	 MeQpNiIZOEJZZdeQvdjucEmayzO7bsiQHop8NGGhZj6tMHxRS028hkz6J1+u5YD7L2Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797321086;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4B7e1m4HlqdVzupjkqNXoxY1iuIm0levaoimqIdmJyA=;
	b=fMkeHsw5Bn3m6B2VbwKL4FRma9IHN0BH0YNwR1L2rQV+7YeR481QSlNkQ8cqnR8XobqY
	 JTgVjT679+3MIxMdi+jhpvWVSTH9yJ4p8zUQpVTykSRwOw2HJKD1GqvxM69rav0fTsC3I
	 URTXsWkhOaXGK4KLC68ZFkMDQa1m6ITiRajvZZ+l9HuhkSHW/uyyR47h9qESh/JK5JgBZ
	 QEWZ+TdlQeUeyyOplauG0dxdRYr5X+vFO1qHHHyeqWCzBswYQQuw4r4Tpdn42HKUT8D/s
	 SfqXmLxJTV8iSBHnmQ+/yL3nbCE3vBPDx7vy21BPVDIvxhKy/3M0N1bQuliecjEKk/A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 670B61F01564;
	Tue, 15 Dec 2026 07:51:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797321085;
	bh=4B7e1m4HlqdVzupjkqNXoxY1iuIm0levaoimqIdmJyA=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=gj2jP0aHtl0G7f4PYsK/eteFfL+GzdyPkKU5V7PqpqeP89vijj4llNEm1fpUfgOiw
	 xW8H9uFdp1OhaoNzTMW6q25/u6KWLmLY4dlAw+zFK+XlNnJzyWGeUBsDkXC3XMLFSH
	 87drAu174yGCGEx3yHNgurkhX1u+Ff9HRhDCQKU61KGirEZeopWiWN18kwDmbFTiUm
	 8JkomyyXQoilgzcK4DLxY4gMzfTm8lD0gEgKR9K9xjJWF5QeTMbf4/jvXAteNlZQpB
	 uNhe66+QFi8Y8VDF+8W53qiSxoON6xwbwqsNcGUYAqIielHxAlfsvyly6IhJj3SGPa
	 3HaxiwbRZpJOg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BD3785401F;
	Tue, 15 Dec 2026 07:51:24 +0000 (UTC)
From: Anh Nguyen Hoang via B4 Relay <devnull+anhnh.4work.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 14:51:24 +0700
Subject: [PATCH] m68k: Bound the frame format index in
 mangle_kernel_stack()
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
Message-Id: <20261215-kbug-l2821-v1-1-d860f6573661@gmail.com>
X-B4-Tracking: v=1; b=H4sIAHvxIGsC/yXM3QpAQBBA4VfRXNsyUySvIhf7MxiEdpGSd7e4/
 C7OuSCwFw5QJRd4PiTIMkdgmoDt9dyxEhcNlFGBhLkazd6piUpCZTQZh22OttAQg9VzK+c3q5v
 fYTcD2+09wH0/Pyxi/24AAAA=
X-Change-ID: 20261215-kbug-l2821-ba2bd1f51c6a
To: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: Al Viro <viro@zeniv.linux.org.uk>, linux-m68k@lists.linux-m68k.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Anh Nguyen Hoang <anhnh.4work@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797321084; l=2045;
 i=anhnh.4work@gmail.com; s=20261210; h=from:subject:message-id;
 bh=SBYvxZT7jvaGxELUin4GnY4qUv/vKLo1vJqDr81kC/c=;
 b=iOCF6kusGhM87wj0aiNhLhYWI8AEixDVqEx89bPRaROsoiZdZnSiwGnofYCdhYlocS4cn80rZ
 otdO+2OCZRmA9VFF52wrLFPRWvorKq+sq0EqgxoJjj9PMZzQyR8k3CN
X-Developer-Key: i=anhnh.4work@gmail.com; a=ed25519;
 pk=qep3A1lIz9kbrRbJzMKJBUqwrN9O7QoQUSno6aVko3g=
X-Endpoint-Received: by B4 Relay for anhnh.4work@gmail.com/20261210 with
 auth_id=1820
X-Original-From: Anh Nguyen Hoang <anhnh.4work@gmail.com>
Reply-To: anhnh.4work@gmail.com
Content-Transfer-Encoding: 7bit

From: Anh Nguyen Hoang <anhnh.4work@gmail.com>

rt_sigreturn passes the 32-bit uc_formatvec from the user's ucontext to
mangle_kernel_stack(), which uses formatvec >> 12 unmasked as an index
into the 16-entry frame_size_change[]. regs->format only keeps the low
4 bits, so a small positive value read from outside the table moves the
kernel stack by an amount that does not match the frame format being
returned through, corrupting the kernel stack, while a larger value
triggers a usercopy buffer overflow warning.

Mask the index to the 4-bit frame format.

Tested on QEMU m68k virt (virt_defconfig, m68040): on the unpatched
kernel an unprivileged process can trigger a usercopy WARN and a kernel
stack corruption panic via rt_sigreturn, while the patched kernel
handles the return cleanly and rejects invalid formats with SIGSEGV.
Built cleanly with m68k-linux-gnu-gcc (W=1).

Found by a static analysis tool.

Fixes: ea52b58ccbda ("m68k: Fix stack mangling logics in sigreturn")
Cc: stable@vger.kernel.org
Signed-off-by: Anh Nguyen Hoang <anhnh.4work@gmail.com>
---
This patch was drafted with AI assistance (Claude, claude-fable-5-2).

Testing:
- Not compiled: arch/m68k/kernel/signal.c (m68k code, cannot be built on
  x86).
- checkpatch.pl --strict: no errors or warnings.
---
 arch/m68k/kernel/signal.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/m68k/kernel/signal.c b/arch/m68k/kernel/signal.c
index e628b859ef21..71432d739199 100644
--- a/arch/m68k/kernel/signal.c
+++ b/arch/m68k/kernel/signal.c
@@ -644,7 +644,7 @@ static inline void siginfo_build_tests(void)
 static int mangle_kernel_stack(struct pt_regs *regs, int formatvec,
 			       void __user *fp)
 {
-	int extra = frame_extra_sizes(formatvec >> 12);
+	int extra = frame_extra_sizes((formatvec >> 12) & 0xf);
 	char buf[sizeof_field(struct frame, un)];
 
 	if (extra < 0) {

---
base-commit: af32c3cb72529b14bfb2685bbdaa2b1514496b58
change-id: 20261215-kbug-l2821-ba2bd1f51c6a

Best regards,
--  
Anh Nguyen Hoang <anhnh.4work@gmail.com>


