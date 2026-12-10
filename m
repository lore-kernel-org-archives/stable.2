Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899619;
	b=jvq1pEFMeHhA9pqUk5eTCPw+5jlkwQMkht/wiJ/nu0V1o9LMM8wWrUA8XRMnimFXnMiz
	 5GKV9Ii2qx6Ybr35ZiPDnc1y6zGAkOZosum9IcuQmG7EOQyTPGJtGY7I3j49pNUwp/5Dk
	 uM276eQJrFMgufWrpU3KHxDOkYoahXvlHLvrrfRhieeFLC42WnHEpM/8D1h5BYdFlkDse
	 iqIIQpIw20VeN8320/HDKDK9f6V7/5jRMSZ0rv0IgjjHXUPs81fHNSDFZJszildRjcS0s
	 WoK5jC48o7PI7Q1vWDBEbeFLmc3UdmBCZN3/WGf7PVU1ERrX1IHLLgS5+Ayy5Sir6CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899619;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=skrfuQTA/J7vhyREvg9zBE2vM1zl6YgStN89ayCcalo=;
	b=LFYeuwYJ7gUIGt5gr1WKuarh7vCCCFUPijk1fvMTXZMXLos2miVPk3V61iz5Kd3kgS1N
	 lQt5L/x/aL1SFs5qIFpxwRmNmOVqlTCFkb3clYBAGlH9XZHE6PY+etBY56dUkmmVWs7SK
	 Z/QaK36XLHrC6x7rwAoQscDb3XPLnG7gAJX0rR5ZfsZKPPfljQcYBrj1sLZChS+PGlET9
	 WdGFYnRentUakjotSJcYOYtNs52HUFR5p12kGo9GoxfK8UTwCt/J2aHn2LkhrB0Cf4kpz
	 c2i9AK6WIaBL88C3pJUJtEMTkUP6MX5XlV/5NSRBZ5gPJi2/NdPyYkH3r+7b8dYkQTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FG0BPP0H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 282AE606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 10:46:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FG0BPP0H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65A971F0092B;
	Thu, 10 Dec 2026 10:46:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796899618;
	bh=skrfuQTA/J7vhyREvg9zBE2vM1zl6YgStN89ayCcalo=;
	h=Subject:To:Cc:From:Date;
	b=FG0BPP0Ht4UnYYwGFZ991EKJvoxnpZV7XbZo+0j2HewPgqgZpOC7N710xe43O0khd
	 uqr3IU1i73l/MIXFSwEVGd06ZgHbnQj8FO0PxPsubQ3qXby0DnrX/Ld1BQgYbLgUaZ
	 Nl5N7d4yMExrtGUb6abfG7y1kgtq6CP5cmYpYVhU=
Subject: FAILED: patch "[PATCH] selinux: reject a 65535-byte xfrm context that ctx_len cannot" failed to apply to 6.1-stable tree
To: arina.kharlamova@mbzuai.ac.ae,paul@paul-moore.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Thu, 10 Dec 2026 11:46:56 +0100
Message-ID: <2026121056-litter-islamic-e03a@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x ccdf17db1bca87a0a8cce47d51a3cb21290b8536
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121056-litter-islamic-e03a@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From ccdf17db1bca87a0a8cce47d51a3cb21290b8536 Mon Sep 17 00:00:00 2001
From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Date: Tue, 24 Nov 2026 03:37:45 +0400
Subject: [PATCH] selinux: reject a 65535-byte xfrm context that ctx_len cannot
 hold

Commit 86c8db86af43 ("selinux: fix selinux_xfrm_alloc_user() to set
correct ctx_len") made ctx_len count the terminating NUL. ctx_len is a
__u16 and selinux_xfrm_alloc_user() only rejects str_len >= PAGE_SIZE.
With 64K pages, str_len = 65535 passes, and ctx_len = str_len + 1 wraps
to 0 (kmalloc_flex() stores the same truncated value first).

ctx_str[] is __counted_by(ctx_len), so the following memcpy() of
str_len bytes is checked against a buffer of size 0. With
CONFIG_FORTIFY_SOURCE this ends in __fortify_panic():

  memcpy: detected buffer overflow: 65535 byte write of buffer size 0
  kernel BUG at lib/string_helpers.c:1044!
  ...
   selinux_xfrm_state_alloc+0x18/0x24
   security_xfrm_state_alloc+0x3c/0x6c

The memory written stays inside the allocation (65536 bytes for the
string); without FORTIFY_SOURCE the context is stored with ctx_len 0.

A user context of 65535 bytes can reach this hook through PF_KEY
(af_key.c only limits sadb_x_ctx_len to PAGE_SIZE); the xfrm netlink
path cannot, because there uctx->len (a __u16) includes the header.

Reject a str_len that does not leave room for the NUL in ctx_len.

Found while surveying callers of kmalloc_flex() whose __counted_by()
counter is narrower than the count, with the help of an AI coding
assistant (Claude); I reviewed the analysis and the fix. Tested on
v7.4-rc2, arm64 with ARM64_64K_PAGES, FORTIFY_SOURCE and SELinux, under
QEMU (GCC 15.2.0), with a KUnit case that passes a 65535-byte context to
security_xfrm_state_alloc(): the unpatched kernel hits the BUG above,
the patched one returns -ENOMEM. The PF_KEY path itself was not
exercised.

Cc: stable@vger.kernel.org
Fixes: 86c8db86af43 ("selinux: fix selinux_xfrm_alloc_user() to set correct ctx_len")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Signed-off-by: Paul Moore <paul@paul-moore.com>

diff --git a/security/selinux/xfrm.c b/security/selinux/xfrm.c
index 8e00b3306574..181748bb5eb3 100644
--- a/security/selinux/xfrm.c
+++ b/security/selinux/xfrm.c
@@ -85,7 +85,8 @@ static int selinux_xfrm_alloc_user(struct xfrm_sec_ctx **ctxp,
 		return -EINVAL;
 
 	str_len = uctx->ctx_len;
-	if (str_len >= PAGE_SIZE)
+	/* ctx->ctx_len below includes the NUL and has to fit its type. */
+	if (str_len >= PAGE_SIZE || str_len >= type_max(ctx->ctx_len))
 		return -ENOMEM;
 
 	ctx = kmalloc_flex(*ctx, ctx_str, str_len + 1, gfp);

