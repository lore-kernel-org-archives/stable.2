Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796929281;
	b=QGVTLWHQEzdtG766odjKxycBPC9s+vM4lpqwxHNh892BJbU7P2bqijm9lDZcAVLOjmR2
	 1Dd/3A1vv7Pa2gjcODsuM8e9GWBIq5++0/bNFfHs9PTdQxw0pQw9qW7gHZJRKmdOjnv2I
	 uAx3NzguTI85T4r9RvO9rCWODCoKhpngHVeUxCym/EegeXl7asv1IkcuSwiiBKemGLO+Z
	 Ni5aqCQ0dQR96eZbPNa4LEFSNsLUr2YXFi83PzLLj2XOuairIpreYaRJjJu7owfkwuryy
	 X4COk6X1wQPO6hY2pnQNMByZ10RHYGJDilwgVgdTa7vTlgGIZJGoiVVaxAjC5MIk45g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929281;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Aos/q/pzFeL6kQxGijJThTfqTZNVOIwhcEUIfYwe6Hs=;
	b=tkSifSEsYMkRaxLWfrBMxJZTr41yUdLTqiTN0jOU3QmvazydYFP3SZydxozEtBZ0fQcc
	 XFCDc2tO/01p6jII33hN5Cwg4Lpg7FCIZS7MdRhgZ5FOCdx9PNr2bgz6GfupU6u3canbj
	 FBddjbEAHfS0sZNvFj3tup50uQ+LFQfdS0XfDQd6slerBPNTYSX0Z7ulFj+tK11J6kLbJ
	 4a6xephTEpESL2eZ9/XFmUKKIlmw9y5ZGus+ly1EBlfh3NZdSgZx8fmjS/QeBHkmrQHb6
	 BAmZb4hJH8L6Fd/0DBkAEXphYLoTkFzMOIAhOAJH4WnGJo/3tk4FKhFhr0PWBgrJMJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kL6R5e2R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F29A4606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 19:01:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kL6R5e2R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 415CD1F0092B;
	Thu, 10 Dec 2026 19:01:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796929280;
	bh=Aos/q/pzFeL6kQxGijJThTfqTZNVOIwhcEUIfYwe6Hs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kL6R5e2Rjbz73RKCelYtMpGpJ038KP3E4OqeNz3HJqKy/lZd8IpfOngO5le4VrpZD
	 eeCRFrLY3rEzuRJMXF69RHkha5nkj+H7eh7V8xeUsgGF7dTVbCTXylXmwi3vHUWLBU
	 JhjtXTMQ9NTybp6U2IfTJzpHdD9Fvq7MWEiygZMr7taVKwjkkHMvAINCVwRUS8Z2ku
	 VF2raAs4Y749bOofC6q0arWF2Uzhtj04r3AA2kby6tsv2UInTYU4LxvgkQTiDzjkG7
	 VzMBGjFzU+LDLhKVG76U1/z1COEyp6E5MJQPLzJVwwxhNN4cLzU2W33qqYK43Z6XWw
	 koVMSoSaSpn8Q==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: KaFai Wan <kafai.wan@linux.dev>,
	Anton Protopopov <a.s.protopopov@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] bpf: Fix insn_aux_data leak on verifier err_free_env path
Date: Thu, 10 Dec 2026 14:01:18 -0500
Message-ID: <20261210190108.4080120-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121014-crystal-kindred-f023@gregkh>
References: <2026121014-crystal-kindred-f023@gregkh>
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

From: KaFai Wan <kafai.wan@linux.dev>

[ Upstream commit 26490a375cb9be9bac96b5171610fd85ca6c2305 ]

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
[ sashal: Adjusted the cleanup hunk to match code that lacks the bpf_clear_insn_aux_data() call and env->gotox_tmp_buf cleanup. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/verifier.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 77ea753482b36..a8ac9ae53545d 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -25712,12 +25712,12 @@ int bpf_check(struct bpf_prog **prog, union bpf_attr *attr, bpfptr_t uattr, __u3
 err_unlock:
 	if (!is_priv)
 		mutex_unlock(&bpf_verifier_lock);
-	vfree(env->insn_aux_data);
 err_free_env:
 	bpf_stack_liveness_free(env);
 	kvfree(env->cfg.insn_postorder);
 	kvfree(env->scc_info);
 	kvfree(env->succ);
+	vfree(env->insn_aux_data);
 	kvfree(env);
 	return ret;
 }
-- 
2.53.0

