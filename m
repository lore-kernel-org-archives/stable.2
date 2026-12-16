Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797395217;
	b=MDPWHzyiXX795DZTL6gzW/Ay8DUA8XZJgD3MovTs3ZLFlCrg7wDSPuG2Wu7qgp1tksJo
	 KXBP7j4+AUFaUiXQvCecK2BIAC3YFXqup5aPWO7xsHc4NSMOlccqPONHUMbCYfEyk3lXO
	 FWBI1SOx0dUBGC9xYRnhvLoURT2mn6XqZIkqvpLKqCYmH+WNpPY7sjzqdymWLpupIsEfD
	 cv3ePEEuYprL7bQPHHGXDa7kSf9dme//NXWBsW6XlAbYnKeUZ8Jl+mV1K+H0pDu8JaQSd
	 DI27jAOkd2KJnfDV74k9DNGLgHYVfFr+7ehTJrCks8ebSQhcZpt00povHLYL0x9Mrnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395217;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=5aPBCJgFN5WP0RaD/3cbT70HUoxlPjoHr3Zbbe7C2zg=;
	b=RmqJlZZr9SP06+mfCW29M/FtKPbEcJH5jD+DEYZPU6k1GyPuAf5nR/VPJOohGvI0+rWB
	 qacz1TtbMUowgWiprLKWDGYczHN2Si5mRFoHQLtcl0dPLvVAsNZ46B9x3v0C5N0RFxw7i
	 a1dgNBebwYZSZl96b4bicuu0W0xwxlQZFJIdZ40fzdVosahj2j3Pf8OtGumC2wtgDIBn+
	 PyYZgUEKga/fyQnaiDXMx/t5EBBN0TXKkQK85nW88K0E1U3f+qxqPxHzBJj8YaCNi55PI
	 zZqmPBjT5XEcRalqaW8FKMnW3JfKcwufeqlt+4pRIcHzxfUajoPaTJYEZnvBaRyTSZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=EdLjRoHG;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F106606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 04:26:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F106606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=EdLjRoHG
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-49d05d51553so10732055e9.2
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 20:26:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797395215; x=1798000015; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5aPBCJgFN5WP0RaD/3cbT70HUoxlPjoHr3Zbbe7C2zg=;
        b=EdLjRoHG8uIGXGKWE9A7lAWku3HaVstHQ/4qHEM+skdteM674XNNedgSSqUX+LY5SA
         mHPrRKGWb7jdSlye+6WVfRL+3X6/5Mz1sLHMSgITbLS+cXYfz3D6ycY0EKavszxYWVXd
         40yhq4KaHBo1Hsj+gnP3bM4+X1sMi82NdgZ9iSeyKxGQI4rTayB7OqZtxmUG8HN0AOdZ
         nARl9mNvDGr8XZxIz0iur4whjsntoTuUU2xAVpieeb+u8gG3HzAQVDq0P3qPpSWgSUCb
         ciCniw1fL3ovHk58KsYJy+hMxTqG6Z91mcy4JAVnKkOoahFl8TuR/mQ1y4kwUBEEE4tr
         TS5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797395215; x=1798000015;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5aPBCJgFN5WP0RaD/3cbT70HUoxlPjoHr3Zbbe7C2zg=;
        b=gu5ytrls/S6sBNzyyTDr51km67bD5kEFXHQeKOn5TUPSaSMKhiyG5wqTdV+vkZsdTe
         u42ZVybOmTnX65l0ijy7Xlxz4HSxMkc7fBtufNcNJCE/5tb+UyvYDteeWJUBhNpLxLvA
         yTs3kZFqbiH0qhKgzu/NB5X/woyQaguNgSOudAEihYlp5gjdGPWUlm65QST6r/UqCqhv
         siuBN856ogQNp/yoP6g8LrNkYQ8fdcbMeBfRsnWYaEQMefMaQjGJ65IenA7GfwY06JdP
         rO6VvFdCHCLVSqsjPwRzd9FUvWSQCEsdeXyFToKxdc2cuSFGbqIoGzz50jUU7j1MMhMB
         rXiw==
X-Gm-Message-State: AB4q+uG0Q/PQRpnpgxuTSCaewOaYuFF76I9yJ6COaDCOgIyYRQO5d05A
	UTdgRCeqoHiMRqHxDq5meV9jztW1uBj2Bn0LM2zFJ93ktEd/PBtJx/nO2tk2IHaSs7Ww1Ey9bKC
	2c9aw7vY=
X-Gm-Gg: AZFdTZeuJjYEPR3yR6yTKtOXVFHwJ7Z0eUlEcfoxb9KmxlF3ucL7HbZVio+ipGYQ9nz
	TFeFdR12DkDEqTw4hDB8qExFLwKDRyW38R+n77otm+LKkBNwhiRP1S+9KSkp5uzqlXkuQOrSlFe
	S5sapOZYx0tMdb1eAQKbGeDBRmhdHzRcFc33tuORHjRMSiMpQeMl2rr7DVTPUwBFn8YY4VkLVHK
	tVE2WOmfV8hq+y6nNL7OkoYIN2PfXYx83tQrqS6ogEbb72c/648qJoVPHEmC68RloZUV0/1yPGS
	sx3PkO4v7mBBekY/SM7wWEW+75FWVI2iyF4q0OdMJv4jVJkiSFWchR1jw79WSk+EVZEzbi8+S0T
	MHCgFoKVmQ2+BXz9IHASDIoBrczpmUsnedxnIXELP5BcVCSUrV3/trjNjlQl1wzenVF5cm2tOZg
	yGlizwslXnSt+DPYDNYJopgusPpVZ/BOWFtHkYMxvw3uRlb4OunpxFj3w1+qqlXf3HEQNNXS++g
	P8vS20fHS+ZfmYdPs6lzFyD88AS5/z57xZq4CkOuJDpVrB3CboXN45/FFn/uCKyZxQ03uuvtDqX
	hPSCRv+uG6Vb4tubAwnOQ9EtHk82EHhm2wrB7XTZ86wDIWHh9K94GdncuUEOlqN48ZHPQ4OjTnU
	4RYfUGJtGOT2QT4ZyBM+dpIwoDlUbkRm+5PVRxgqOXwM=
X-Received: by 2002:a05:600c:310e:b0:4bd:8156:d080 with SMTP id 5b1f17b1804b1-4bd936be367mr18107075e9.7.1797395215335;
        Tue, 15 Dec 2026 20:26:55 -0800 (PST)
Received: from localhost (27-240-178-164.adsl.fetnet.net. [27.240.178.164])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a59c3esm32877765ad.35.2026.12.15.20.26.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 20:26:54 -0800 (PST)
From: Shung-Hsi Yu <shung-hsi.yu@suse.com>
To: stable@vger.kernel.org
Cc: Shung-Hsi Yu <shung-hsi.yu@suse.com>,
	Yiyang Chen <chenyy23@mails.tsinghua.edu.cn>,
	Eduard Zingerman <eddyz87@gmail.com>
Subject: [PATCH stable 6.18-6.1] bpf: Simplify sanitize_err() signature
Date: Wed, 16 Dec 2026 12:26:44 +0800
Message-ID: <20261216042646.36816-1-shung-hsi.yu@suse.com>
X-Mailer: git-send-email 2.56.1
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

From: Eduard Zingerman <eddyz87@gmail.com>

Commit a15970d916b39acc7c60a0a99c27a6e378690aa9 upstream.

The sanitize_err() function is called when:
- ptr += scalar
- scalar += ptr
- scalar += scalar
ALU operations are processed.

This commit drops offset and pointer registers parameters from its
signature to simplify the follow-up changes for 'scalar += ptr' case.
regs[src].type is safe to access, as it is not mutated by the callers.

Signed-off-by: Yiyang Chen <chenyy23@mails.tsinghua.edu.cn>
Acked-by: Shung-Hsi Yu <shung-hsi.yu@suse.com>
Link: https://patch.msgid.link/20260729-c3-035-public-bpf-v4-v4-1-8ee297e2346b@mails.tsinghua.edu.cn
Signed-off-by: Eduard Zingerman <eddyz87@gmail.com>
Stable-dep-of: a4c6f804b44c ("bpf: Preserve pointer state for commuted arithmetic")
Signed-off-by: Shung-Hsi Yu <shung-hsi.yu@suse.com>
---
With upstream commit a4c6f804b44c ("bpf: Preserve pointer state for commuted
arithmetic"), the 'scalar += pointer' case now passes a stack copy of dst_reg
as off_reg, so the 'off_reg == dst_reg' comparison in sanitize_err() can no
longer be true, and printing the wrong register name.

This causes BPF selftests' verifier_bounds_deduction and verifier_map_ptr to
fail, e.g.

  2: (1f) r0 -= r1
  R0 has pointer with unsupported alu operation, ...
  EXPECTED MSG: 'R1 has pointer with unsupported alu operation'
---
 kernel/bpf/verifier.c | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index a8ac9ae53545..52a3a0878c6d 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -14845,23 +14845,21 @@ static void sanitize_mark_insn_seen(struct bpf_verifier_env *env)
 		env->insn_aux_data[env->insn_idx].seen = env->pass_cnt;
 }
 
-static int sanitize_err(struct bpf_verifier_env *env,
-			const struct bpf_insn *insn, int reason,
-			const struct bpf_reg_state *off_reg,
-			const struct bpf_reg_state *dst_reg)
+static int sanitize_err(struct bpf_verifier_env *env, const struct bpf_insn *insn, int reason)
 {
 	static const char *err = "pointer arithmetic with it prohibited for !root";
 	const char *op = BPF_OP(insn->code) == BPF_ADD ? "add" : "sub";
 	u32 dst = insn->dst_reg, src = insn->src_reg;
+	struct bpf_reg_state *regs = cur_regs(env);
 
 	switch (reason) {
 	case REASON_BOUNDS:
 		verbose(env, "R%d has unknown scalar with mixed signed bounds, %s\n",
-			off_reg == dst_reg ? dst : src, err);
+			regs[src].type == SCALAR_VALUE ? src : dst, err);
 		break;
 	case REASON_TYPE:
 		verbose(env, "R%d has pointer with unsupported alu operation, %s\n",
-			off_reg == dst_reg ? src : dst, err);
+			regs[src].type == SCALAR_VALUE ? dst : src, err);
 		break;
 	case REASON_PATHS:
 		verbose(env, "R%d tried to %s from different maps, paths or scalars, %s\n",
@@ -15053,7 +15051,7 @@ static int adjust_ptr_min_max_vals(struct bpf_verifier_env *env,
 		ret = sanitize_ptr_alu(env, insn, ptr_reg, off_reg, dst_reg,
 				       &info, false);
 		if (ret < 0)
-			return sanitize_err(env, insn, ret, off_reg, dst_reg);
+			return sanitize_err(env, insn, ret);
 	}
 
 	/*
@@ -15197,7 +15195,7 @@ static int adjust_ptr_min_max_vals(struct bpf_verifier_env *env,
 			return -EFAULT;
 		}
 		if (ret < 0)
-			return sanitize_err(env, insn, ret, off_reg, dst_reg);
+			return sanitize_err(env, insn, ret);
 	}
 
 	return 0;
@@ -15903,7 +15901,7 @@ static int adjust_scalar_min_max_vals(struct bpf_verifier_env *env,
 	if (sanitize_needed(opcode)) {
 		ret = sanitize_val_alu(env, insn);
 		if (ret < 0)
-			return sanitize_err(env, insn, ret, NULL, NULL);
+			return sanitize_err(env, insn, ret);
 	}
 
 	/* Calculate sign/unsigned bounds and tnum for alu32 and alu64 bit ops.

base-commit: a3c82e3f4eda6662daba4bc5b67b4078cc76aa60
-- 
2.56.1

