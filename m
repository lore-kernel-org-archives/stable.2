Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425570;
	b=I3GD4AlkwEin3+IExwpelhgyT0FEUNrqs3LuRQ4cYeB9x0fiyH6XMU6xzxwyPK8t+S8I
	 Z0kKs/Az+Ydjwkf2Tl5Ny/GQ0pLUR8KPuuVIauQNuXX+dWq493T2uf2z43ZRu/ZbmeRc/
	 HfBtraVjhGo28z+GaGXN9PQ6SWhy5bVQ/3Bm5lxNLNL6uhOtUGqo7TCTKt3upz0XhAZgs
	 BYHf81TUoXmLHI7BhGwpWLldo5UVsSwltynY7qelbKP5OnDzwRUrFfvuhPLMT16HyONF6
	 3BL6ViRxuvIjDL0zbNiJocpau/i50HDIdxLgJoTx9i5/f9dTnrOItNe2tUsnTmmZhng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425570;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=DhQi46pyKVEOHWUkN7bjU0KSt8/tnVciQNkvfJgravQ=;
	b=3Gi7GiAQuErZcmfioZyzIbd1TKzro0Ud47TO3QKLAaEgb7KNJC2/NTBe9tbMK+JOawqL
	 ND10SuKBB9SkbuUJSCESMr1YEZ4NNctOdF4igu79nvJ2N223erS7/XcM6oPsn/pwsxLQJ
	 00XsHtLlzp+q03LWi/SYSY7496P5Voh0SJl5pz7ZybmOCGGjYQRCJ0ukrgqWH4BPS6+to
	 nHe6anNH3ub2SshVDkneTkqH0v2FVw64urXH3Vj5++GVS1OtiSSNlhe/AiYIrYnZsKbxX
	 TSjIdC+MFJQ1ksdr8X1X3/anAM/iPjgJf4XpdVjfOWysWK50TKdJUCRLaCnV6YMPIAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1GgEV4hC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3FF9606A329
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 12:52:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1GgEV4hC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03B4F1F01565;
	Wed, 16 Dec 2026 12:52:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797425570;
	bh=DhQi46pyKVEOHWUkN7bjU0KSt8/tnVciQNkvfJgravQ=;
	h=Subject:To:Cc:From:Date;
	b=1GgEV4hCo+mRt96o+awRqiSMTBslJ+q8RgYfbHPZtKSTerzOL1xWnZMJUGdwarVKF
	 S+8X+76iWeaUqAOK13wafgoy5u7gR4/oO54VvcagLYmBr4sYJYzx55ca+yazTVqHc3
	 FI624yjHv9JVG1/zsSWVz64pFNdQ5nwd/ensBae8=
Subject: FAILED: patch "[PATCH] selinux: zero-initialize permission name array in masked av" failed to apply to 6.1-stable tree
To: cgzones@googlemail.com,paul@paul-moore.com,stephen.smalley.work@gmail.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 11:05:32 +0100
Message-ID: <2026121632-passenger-corner-d6a2@gregkh>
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


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x 6a471ad2f7da23c42dce84b44bf104ff9d1d2ecf
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121632-passenger-corner-d6a2@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 6a471ad2f7da23c42dce84b44bf104ff9d1d2ecf Mon Sep 17 00:00:00 2001
From: =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgzones@googlemail.com>
Date: Mon, 9 Nov 2026 16:38:02 +0100
Subject: [PATCH] selinux: zero-initialize permission name array in masked av
 dump
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

diff --git a/security/selinux/ss/services.c b/security/selinux/ss/services.c
index 0a08e57288e2..3301cde5abd8 100644
--- a/security/selinux/ss/services.c
+++ b/security/selinux/ss/services.c
@@ -464,7 +464,7 @@ static void security_dump_masked_av(struct policydb *policydb,
 	const char *tclass_name;
 	char *scontext_name = NULL;
 	char *tcontext_name = NULL;
-	char *permission_names[SEL_VEC_MAX];
+	char *permission_names[SEL_VEC_MAX] = {};
 	int index;
 	u32 length;
 	bool need_comma = false;

