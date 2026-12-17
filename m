Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543964;
	b=U/XEUktojO9v9uFwucip9YAbegn9P05jdFsgGCxOcchebQse0Zj0ermIlLf4907lqqum
	 2v+AMhENENiABqNEidcOc4SHZfjRgnOda3oOYLjpgjUDkgSMpYde4fQ/DgVtchHjd1Cgh
	 xXYfCiy/tQqA7aT0kYrVh+M08HBMzaluooKGwvOelZu7vmK+z4DRw7lDbx2MJ0nCwMHhx
	 PfIhWW5nq8m/dEi+v/jRUoA/kwm8TkeKJV8QlsBz3NdIs6CToPOzFI5UVSHycyaUn/jtJ
	 mwzjRvl7j4MNrcGe6vCdHQCWATZvQORAmV/EnsaFOL8J5H/l4feMfQ2cltuzIdyL2aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543964;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=R41sgb761lq8yPovnhdAkv6VqyccbTSsf0NUZD+xI/E=;
	b=hKSj3AFizoDONGiTaR+VE2fOyzQg9oBROBM96G/g1wNb0OVp+FeoRJLCQ3ypBtXZ1P/U
	 xN6xKwMn2GNiuCjSKR5ZSqN9ZGOh1jOX4GUQGadbhF/+mrcLQxuicP/J3F+3cNiAH98Ox
	 YEuMLIUSM+JGswFTrhpc409ajibNeWrFBAvNqIyAU3NTVfxTQy5+PM280OODLWAiiMCvU
	 xDAWz7FdaOfsEg+nCB2LhiXzcAs9RCMeuRmBqM90zFU9KfB2AGr4cAM7Pk+PA78Ypp++/
	 DwdbT6LIiFOcGisNsHI44UTk5dFl8S9gFcrxdOR3TE5YccaIa42iLru0qYLjwLB8+vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y29LELFX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03F83606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 21:46:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y29LELFX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EED161F000D9;
	Thu, 17 Dec 2026 21:46:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797543963;
	bh=R41sgb761lq8yPovnhdAkv6VqyccbTSsf0NUZD+xI/E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Y29LELFXeAEK48/Bg7bBwWxAfrrHKO0h1zA9OcNsdDKHFzw/OfWNfTo4MXGuutHSN
	 z0tMnMB9cfbu7kpbw4nOkNtmHKYzaiFOMGDaDQ6O7Jgd21WNOo5rMDVeHvNyQ2o9jd
	 wE6C/CU4T3AARHRk7PeLErmjiS5640ND8Xz7w2HDl5rgt+u4DQ9Gdzjfgznv3ulMvW
	 dREIJJMtAYaDWVQqg272UVa71+GB9Oq6qtah2E+/eOtV9P8MwlwH7oUsqtxQ4oBWUd
	 rcZ6pGRFwseO8zb/+0KpyYGTCk/LWbMNIvUzU7Hi+KY5KrpMN/CCTIbNYq043Iep48
	 wAwHTne576ZMQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgzones@googlemail.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Paul Moore <paul@paul-moore.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] selinux: zero-initialize permission name array in masked av dump
Date: Thu, 17 Dec 2026 16:46:01 -0500
Message-ID: <20261217214458.772846-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121631-reverend-dumping-0099@gregkh>
References: <2026121631-reverend-dumping-0099@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Christian Göttsche <cgzones@googlemail.com>

[ Upstream commit 6a471ad2f7da23c42dce84b44bf104ff9d1d2ecf ]

security_dump_masked_av() declares an on-stack array

	char *permission_names[SEL_VEC_MAX];

and only fills the entries that correspond to permissions actually
defined for the target class (and its common) via hashtab_map() and
dump_masked_av_helper().  It then walks the set bits of the masked
access vector and logs, for each bit, permission_names[index] or the
"????" fallback when the slot is NULL.

The array is never initialized, so any set bit whose index has no
defined permission for the class reads an uninitialized stack pointer,
which is then passed to audit_log_format("%s").

Zero-initialize the array so undefined slots are NULL and are reported
as "????", exactly as the existing fallback intends.  Rejecting such AV
rules at load time is deliberately not done here: it would break
policies that older toolchains legitimately produced.

Cc: stable@vger.kernel.org
Fixes: 44c2d9bdd702 ("Add audit messages on type boundary violations")
Signed-off-by: Christian Göttsche <cgzones@googlemail.com>
Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
Signed-off-by: Paul Moore <paul@paul-moore.com>
[ sashal: Kept the permission_names array size as 32 instead of SEL_VEC_MAX. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 security/selinux/ss/services.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/security/selinux/ss/services.c b/security/selinux/ss/services.c
index 65d76a5ceb440..971f1cc6070d7 100644
--- a/security/selinux/ss/services.c
+++ b/security/selinux/ss/services.c
@@ -465,7 +465,7 @@ static void security_dump_masked_av(struct policydb *policydb,
 	char *tclass_name;
 	char *scontext_name = NULL;
 	char *tcontext_name = NULL;
-	char *permission_names[32];
+	char *permission_names[32] = {};
 	int index;
 	u32 length;
 	bool need_comma = false;
-- 
2.53.0

