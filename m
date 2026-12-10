Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930215;
	b=OY+nqG6pe+lQlg1dcVDW3yjvCz8NDK0rmWkdZmmNn+2XhFFDAK/84qfN/BKN0drv3mli
	 l5c3ImolLGRvfWO7JE7a39pzafNRfHyT/WpY/NLPNhW/2U+WCZA4tjceNojgf5qlg7xOs
	 z7Fa92r3f6uE3FDVbQPXaBG22wrV3hUo9jnxWwnUkFSyl1WnC+FwWWgFNpcatt52OZ42Q
	 U1U5dDElfeh9NYK+vcdcEPSe5tkLXA+/5AGEQHYv7MnKbB9JMj4LKEBOATA9RmtmAbzRE
	 kVe0ROI6LPXOWjwtAP9uwIOEs1hzyBz9qFpjUx2kzrkoHX72OTpDubbUTLEsAaxRYXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930215;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+bdNcu5a8qU9G4ua725+v2W+hTv8s1ZZ9CFgGWmADFQ=;
	b=PwosnE4yY0VKocneyzMBi2QjxZKdKnqdAOU/3GxaOBhqm75CYHD5tCMJ9+W0PVnCRAnG
	 svVlHxiOiK/9WM2eXdnN3d9WWhm2/nzPZaKFNi8eMBWWlWD8OL4cEhO//YDFgx8eC/sv0
	 SKhdm6a5WsYRTfgfeM/KRvLirXRWW8EY1S30W8m9/DkIupyqd/e90MC4KGLUt3wg5TEV9
	 biK2XIq7kINTIwOxYZ49/MIdd17XihjkrGPSi7BHcGz4LPz/Ct8TALYCQe6QlDSrTHfe7
	 Opu5xSbBT7vl+juCE7WCbUFMpqMpEJwFVOwmbVRbApmy7Xhl6QMwgh7tIIvepAjzgvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TAyE1Y9x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F3CA606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 19:16:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TAyE1Y9x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BC321F00A10;
	Thu, 10 Dec 2026 19:16:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796930214;
	bh=+bdNcu5a8qU9G4ua725+v2W+hTv8s1ZZ9CFgGWmADFQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TAyE1Y9xLDhggjluAF4KWhuYuEYWqlxPNPedGD+e4FY7o+dYSfpvFpnPIoveFmoPT
	 p+DPcmMyPJZ59ZXj43tX8QU48xRarvVtLI2WjOaHHxctEbdGvCDW6FiwM3KRBVyFsw
	 UKV5E7HBnPrBdlT/Ar3DQQ/PrVD0ceUPEThGjaT59CikadwyP3ozSaLT7q3KqVTOWS
	 Bl+yWKSQGrikdg2wJviFsSJ5RTeDAQXq5U7aeExJ03iCVsywrg0NzDJNdcCMWep6qr
	 G08At6oO7W44aXkjpEkavpYzb8FLp6nqcghwF8iFeV7+mKUkVhOdUioGQddnXyALPI
	 7Cx1O/A8pEdlA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Anton Protopopov <a.s.protopopov@gmail.com>,
	syzbot+5a0f1995634f7c1dadbf@syzkaller.appspotmail.com,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] bpf: Fix a potential use-after-free of BTF object
Date: Thu, 10 Dec 2026 14:16:53 -0500
Message-ID: <20261210191632.4193249-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121058-move-dainty-228b@gregkh>
References: <2026121058-move-dainty-228b@gregkh>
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

From: Anton Protopopov <a.s.protopopov@gmail.com>

[ Upstream commit ccd2d799ed4467c07f5ee18c2f5c59bcc990822c ]

Refcounting in the check_pseudo_btf_id() function is incorrect:
the __check_pseudo_btf_id() function might get called with a zero
refcounted btf. Fix this, and patch related code accordingly.

v3: rephrase a comment (AI)
v2: fix a refcount leak introduced in v1 (AI)

Reported-by: syzbot+5a0f1995634f7c1dadbf@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=5a0f1995634f7c1dadbf
Fixes: 76145f725532 ("bpf: Refactor check_pseudo_btf_id")
Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
Link: https://lore.kernel.org/r/20260209132904.63908-1-a.s.protopopov@gmail.com
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
[ sashal: Omitted the upstream hunk for the absent add_fd_from_fd_array() caller. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/verifier.c | 46 ++++++++++++++++++++++++-------------------
 1 file changed, 26 insertions(+), 20 deletions(-)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index a64f93d6a6d21..199a44ce14df2 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -19402,25 +19402,26 @@ static int find_btf_percpu_datasec(struct btf *btf)
 }
 
 /*
- * Add btf to the used_btfs array and return the index. (If the btf was
- * already added, then just return the index.) Upon successful insertion
- * increase btf refcnt, and, if present, also refcount the corresponding
- * kernel module.
+ * Add btf to the env->used_btfs array. If needed, refcount the
+ * corresponding kernel module. To simplify caller's logic
+ * in case of error or if btf was added before the function
+ * decreases the btf refcount.
  */
 static int __add_used_btf(struct bpf_verifier_env *env, struct btf *btf)
 {
 	struct btf_mod_pair *btf_mod;
+	int ret = 0;
 	int i;
 
 	/* check whether we recorded this BTF (and maybe module) already */
 	for (i = 0; i < env->used_btf_cnt; i++)
 		if (env->used_btfs[i].btf == btf)
-			return i;
-
-	if (env->used_btf_cnt >= MAX_USED_BTFS)
-		return -E2BIG;
+			goto ret_put;
 
-	btf_get(btf);
+	if (env->used_btf_cnt >= MAX_USED_BTFS) {
+		ret = -E2BIG;
+		goto ret_put;
+	}
 
 	btf_mod = &env->used_btfs[env->used_btf_cnt];
 	btf_mod->btf = btf;
@@ -19430,12 +19431,18 @@ static int __add_used_btf(struct bpf_verifier_env *env, struct btf *btf)
 	if (btf_is_module(btf)) {
 		btf_mod->module = btf_try_get_module(btf);
 		if (!btf_mod->module) {
-			btf_put(btf);
-			return -ENXIO;
+			ret = -ENXIO;
+			goto ret_put;
 		}
 	}
 
-	return env->used_btf_cnt++;
+	env->used_btf_cnt++;
+	return 0;
+
+ret_put:
+	/* Either error or this BTF was already added */
+	btf_put(btf);
+	return ret;
 }
 
 /* replace pseudo btf_id with kernel symbol address */
@@ -19538,15 +19545,14 @@ static int check_pseudo_btf_id(struct bpf_verifier_env *env,
 
 	btf_fd = insn[1].imm;
 	if (btf_fd) {
-		CLASS(fd, f)(btf_fd);
-
-		btf = __btf_get_by_fd(f);
+		btf = btf_get_by_fd(btf_fd);
 		if (IS_ERR(btf)) {
 			verbose(env, "invalid module BTF object FD specified.\n");
 			return -EINVAL;
 		}
 		if (!btf_is_kernel(btf)) {
 			verbose(env, "BTF fd for ksym is not a kernel BTF\n");
+			btf_put(btf);
 			return -EINVAL;
 		}
 	} else {
@@ -19554,17 +19560,17 @@ static int check_pseudo_btf_id(struct bpf_verifier_env *env,
 			verbose(env, "kernel is missing BTF, make sure CONFIG_DEBUG_INFO_BTF=y is specified in Kconfig.\n");
 			return -EINVAL;
 		}
+		btf_get(btf_vmlinux);
 		btf = btf_vmlinux;
 	}
 
 	err = __check_pseudo_btf_id(env, insn, aux, btf);
-	if (err)
+	if (err) {
+		btf_put(btf);
 		return err;
+	}
 
-	err = __add_used_btf(env, btf);
-	if (err < 0)
-		return err;
-	return 0;
+	return __add_used_btf(env, btf);
 }
 
 static bool is_tracing_prog_type(enum bpf_prog_type type)
-- 
2.53.0

