Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930567;
	b=NU7XV/fwMIaCc/SB6Z1tSzm/mimH5yjSnJlxlwVro4AW6Koai0Xyz2vBqohVQz8nJFLR
	 Edx0TPoJGk0JGcYPXl1PFMhyRTyCMsb5eQL4FBzdZCmAa3ZWiZkV2zDgcIrxvJE/T5vbG
	 CUxrjuequC+mN9v0ZwtFnW3I+UKGRs6uyvmvxDEW5HmFUh1npSHrpRaZDRVRkEo6+V5bD
	 a4iO0McSi0kpg7HdcS7wZo8Te5HW+p6DcnXhpk/1zq2+48ZtAAPED55vMupbEl8y8Bs2i
	 8e8iZII2UxEWORN1apHa8ZpKwB/M62u2HXOMlw2RXftEdqyijuHwpaAjR3EmC4+CA6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930567;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=G4sn/B4G0SjLbJiAL5llAK2lju/EZjhuCuO7Bki65AY=;
	b=zV1IsGHR79IUt0uNsPdwG4xjqbuvga/TxnDPgKDD7KMzpdbxDUyukRsVjKiojgLsnSuM
	 XPG+SyvQ6+lx6hdXmFov8Q33vaHLatvlhSp9kwAgUci/VdMgmts4XO3C2p9tPVBXhWEPU
	 S+nuXNZKFFOmjR0bgHusdDFekaZ2c6tXzDSrtNbKNZZq6W1YpSiZ8rTvqfaJ88fc4sC/D
	 OP/wylwAlyXpcIBgRTAq9osrDiOJD2W+ECQOabGmbw2QY9RnsujnCSbeBirQ99OnYL3U7
	 dX5nAOOLo8UnO8dztY3INqnr556v+z6chULzZSHmsvNH8ZvouQ0HWtWlxpHWC3Ua8kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xfv5wNxP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD74F606A325
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 19:22:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xfv5wNxP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39EDE1F00A04;
	Thu, 10 Dec 2026 19:22:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796930567;
	bh=G4sn/B4G0SjLbJiAL5llAK2lju/EZjhuCuO7Bki65AY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Xfv5wNxPFZtZ85zM293Q7thYlSgtK9XB9XZxygLxIifWscajYEJRq85Umt1jRYOfw
	 oyiP6yJuwDv6clwXx5cf8AgtbXAErhRK/BJSIPuXOBUyC99h7hSXL7IJNNS5Ql3onI
	 3F2QuE9zbrBDqStour3vcQc4vT9N8LmI9VVff8lfc33qlg/7YHBZ1GchLd/CGIC13+
	 VuuMalVLNUpj4q2BcUsoNBp2TcwYGFFrPwotn4OtTYVSNtJqc8U3wo7S+Z5S1IDZra
	 Get1c+HkfeknHBUlaRqIWCCA42+Gr3jJrWimXS/SfCmVaPk/451+tap1O3S7FsFQQA
	 MWInKJfdldpIQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>,
	Paul Moore <paul@paul-moore.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 2/2] selinux: reject a 65535-byte xfrm context that ctx_len cannot hold
Date: Thu, 10 Dec 2026 14:22:45 -0500
Message-ID: <20261210191924.4107629-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210191924.4107629-1-sashal@kernel.org>
References: <2026121056-litter-islamic-e03a@gregkh>
 <20261210191924.4107629-1-sashal@kernel.org>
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

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

[ Upstream commit ccdf17db1bca87a0a8cce47d51a3cb21290b8536 ]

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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 security/selinux/xfrm.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/security/selinux/xfrm.c b/security/selinux/xfrm.c
index 0adf4099e57c4..2f1e49df23ecf 100644
--- a/security/selinux/xfrm.c
+++ b/security/selinux/xfrm.c
@@ -86,7 +86,8 @@ static int selinux_xfrm_alloc_user(struct xfrm_sec_ctx **ctxp,
 		return -EINVAL;
 
 	str_len = uctx->ctx_len;
-	if (str_len >= PAGE_SIZE)
+	/* ctx->ctx_len below includes the NUL and has to fit its type. */
+	if (str_len >= PAGE_SIZE || str_len >= type_max(ctx->ctx_len))
 		return -ENOMEM;
 
 	ctx = kmalloc(struct_size(ctx, ctx_str, str_len + 1), gfp);
-- 
2.53.0

