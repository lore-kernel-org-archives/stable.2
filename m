Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898483;
	b=Mtz0aFp8TJ5jqTrFliuMlf9QQ5W0x2i0bFOOJawSulUMRuQasWQs8eJLgyzhm9UsGndP
	 hOgEt6loyAv3YLNtB4YdLIAqncJ0+hxFaPHYExvDKW7ilQlB5XK9nBzGGGv+QWxZwejyH
	 xPH76oVDrsobL7YfiGwzY2awONQ2FMiEECYSbAdNnf742sEeI3JhARMhns7zboLNkCuP6
	 cNVPCfqeqIhOkUVf/UURrj4IruV3RnDuz+tNB4dcmZiLM0BpGWD+zFWqRJG2ROSBiJdyJ
	 xQiKAk3FuaMyuLeBwNxYrdqmzcQ5r4tHy+BsvN4oCJfXPOXvY/j7IhF5OQvbMh3mHiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898483;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=PEyPhFsp1bcTHFELoqA4CqGWSyO7RWLjQXBJf3Eo22c=;
	b=BnfHWZIMod5xtCNwQgxP1fSU0w5pYQaOvL6g1vXaUix1TI02BOCTtvLVz+Gp6xs7Qh+a
	 iVfu4yy5O7QJkv2UbX/uuSdniaOB8Cm+2qzyjO8McvJ+liUlmpadpA3xz/z41nd16tb54
	 zi3wXv5VOf6+jBGzIStZN9+hHotpLebh833I8QlZoRtGm4+gbrtMZmUmzTH9RnE4reV6F
	 +H2ldOL1Vy22vheibJUwsNwI6I1c1/XyL7lKeUy1Lz0EFIfO2NHty/sW2oYYtPO/uT/ms
	 hfVoBPR/st5irCrVSN4QOyGB5TlhpJr4PYp0Ay3HHWFbryeyY6GEy/nyJd7nIFc16RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LGVNnvYc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5644606A32E
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 10:28:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LGVNnvYc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 424711F00936;
	Thu, 10 Dec 2026 10:28:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796898482;
	bh=PEyPhFsp1bcTHFELoqA4CqGWSyO7RWLjQXBJf3Eo22c=;
	h=Subject:To:Cc:From:Date;
	b=LGVNnvYcWf4pxAR6yFhNftGTjbSTqeu17A96TOaRJRgCbdIkjTheeD7E1LCY5XqEb
	 T9dX49Ul9/h0fyBev4jW3aDM9DY/PaipQ0cCEsvwuh+64rbpnCFweESADcTvaV+5dE
	 Kk/XMizYPZH3gQ/JgQE6TO6mZbuPBp9IVsavSjdg=
Subject: FAILED: patch "[PATCH] bpf: Fix insn_aux_data leak on verifier err_free_env path" failed to apply to 6.18-stable tree
To: kafai.wan@linux.dev,a.s.protopopov@gmail.com,ast@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Thu, 10 Dec 2026 11:25:14 +0100
Message-ID: <2026121014-crystal-kindred-f023@gregkh>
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


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x 26490a375cb9be9bac96b5171610fd85ca6c2305
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121014-crystal-kindred-f023@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 26490a375cb9be9bac96b5171610fd85ca6c2305 Mon Sep 17 00:00:00 2001
From: KaFai Wan <kafai.wan@linux.dev>
Date: Wed, 24 Jun 2026 20:35:35 +0800
Subject: [PATCH] bpf: Fix insn_aux_data leak on verifier err_free_env path

When bpf_check() allocates env->insn_aux_data successfully but later
fails to allocate env->succ, it jumps directly to err_free_env.

The existing vfree(env->insn_aux_data) sits before the err_free_env
label, so that direct jump bypasses it and leaks insn_aux_data.

Move vfree(env->insn_aux_data) into err_free_env so all early and late
exit paths release it consistently.

Fixes: 2f69c5685427 ("bpf: make bpf_insn_successors to return a pointer")
Signed-off-by: KaFai Wan <kafai.wan@linux.dev>
Reviewed-by: Anton Protopopov <a.s.protopopov@gmail.com>
Link: https://lore.kernel.org/r/20260624123536.114757-1-kafai.wan@linux.dev
Signed-off-by: Alexei Starovoitov <ast@kernel.org>

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 3cdc2e90f643..6515d4d3c003 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -20006,13 +20006,13 @@ int bpf_check(struct bpf_prog **prog, union bpf_attr *attr, bpfptr_t uattr,
 	if (!is_priv)
 		mutex_unlock(&bpf_verifier_lock);
 	bpf_clear_insn_aux_data(env, 0, env->prog->len);
-	vfree(env->insn_aux_data);
 err_free_env:
 	bpf_stack_liveness_free(env);
 	kvfree(env->cfg.insn_postorder);
 	kvfree(env->scc_info);
 	kvfree(env->succ);
 	kvfree(env->gotox_tmp_buf);
+	vfree(env->insn_aux_data);
 	kvfree(env);
 	return ret;
 }

