Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797544354;
	b=WjxpwFSuT6y6UwMKLDHL386nKjnUIJN7g7aRbBmbCebt4+3kWuRKpXLq6oERpZd2c+Nq
	 E7Q4n0u1FNmVkz6n6NjxZEsLWg5oBA/KMyNiunsGrR3JqYyVgf4qt3gIlcQ/uEwGHBdHj
	 k/oeoCEg9SHSwa2U1v7cDplawk749kt6t7x4mtbnWUZLqpIeafh+KlsPeHPMo9OuNEeHP
	 8a5C4I0lSHThGbi7C5R3ybBpYVNmotvtBgXXJG3VAWoYOPLCnI1ugojL+Ti8m4sVosIrL
	 8oaN0NN1OgfzQF48OYVqh1Bl86himBtWwzj5aFs2r3dQtOh3drq6PnSoFazoGWxDasg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797544354;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Vltbx1n4xUMLOwTUyFE1KBl6Q1UqUft5W4BdMog7fVc=;
	b=ur92nnjf9REckiWlu3jSFndfL1JGsXZ92hOpry7IpbeQmreA/sXOL16LlblgMZye8Spm
	 WTaH+0mB5RnONRbU8+gBHRPGpb3xSvTJQ0r2E8++GVBbgK9bddvCEPI8heWlu0gAb8sCx
	 wJ6Zwb61Qxqf2lRhxee65lPFXRJwGM0wYrDILbyq2AbrjsJAxazEFF58v+nb7Fhr0/OwB
	 2Cgcv3u0nZAXPQXWOAKgtZClsXFOkQEpjf5ao0I7mRcUIKAwaadVFyqppQT1M6V9PAeM9
	 fsPz4pWWe2r9DN2x8+8CLsnTqSSTPKyVDUznzpI8efR8H1wblUhMo9TnXt7V31YeIsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lBKxDOFh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B1A3606A6A9
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 21:52:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lBKxDOFh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 565CC1F000D9;
	Thu, 17 Dec 2026 21:52:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797544353;
	bh=Vltbx1n4xUMLOwTUyFE1KBl6Q1UqUft5W4BdMog7fVc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lBKxDOFhtfageVlQn3jDXs7qICfw/UTGjid5ZU6oBMcADOa3m5y69LuCipHbUoWRp
	 oLbpDmRMgTxsdUJWSZMIuuxiGTPH8h2lO3r6U70joi7RCSauTWsYg+l41iKyIaRiiL
	 uUB6lLiL8LEsSUX+UWF8DqDdMyQ8Y2oilWjZks9KwEeOh4V//dzEfIWDlGjhLQjgHv
	 oymh7TCm7TMRTHgS8nCC3CZER386HhXRlPtx/cYJse3XGO0LjOypBo+x/ljgVgWl3l
	 8ZmcbGxqCIpQcvxPBlsX9FGmW6jcalGsJkjzoEvw92ZolS+liwUhlI6uhFZfM9v81c
	 +hyuFUGsYbOuA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgzones@googlemail.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Paul Moore <paul@paul-moore.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] selinux: zero-initialize permission name array in masked av dump
Date: Thu, 17 Dec 2026 16:52:31 -0500
Message-ID: <20261217215147.836149-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121632-passenger-corner-d6a2@gregkh>
References: <2026121632-passenger-corner-d6a2@gregkh>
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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 security/selinux/ss/services.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/security/selinux/ss/services.c b/security/selinux/ss/services.c
index ba33ae5314a1d..a0f65559a37cb 100644
--- a/security/selinux/ss/services.c
+++ b/security/selinux/ss/services.c
@@ -471,7 +471,7 @@ static void security_dump_masked_av(struct policydb *policydb,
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

