Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798459320;
	b=gn2E9h/yrdxr5KmuiY3f98vLEzhP39616flGyv0BDThltqJ46RI1Q6N8MxRpj5VEcBt+
	 Tth3Tm/L2AMOjlsJxX4YWz8YyJGJrH3szuQk0e+LUi/3ZHXnzNhjMk8UGm9yzRTPIR0I4
	 +g75Kkyd9Anaj7qJyuPdIx40BhcmK6BYqYT70j2pXmBU/DVGLsYZIgIsfIOAHwgi8ORdV
	 8HRiBrj+UyXv3fdGr5rGPFN3F7Qgv0Tx/DY+h8eJR3+HXXN6pcKfDaf971w5eMZVO8UmB
	 Exr/BltKHhYFOuCyR6ZgFQE/SpcXb2CCqnAB+coMAFNF3S8jMNEayc+qktYderXv1yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459320;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vLUH6uXXDKReet+kq20CYyQG9nE3ttzq8aFKfQdUI6k=;
	b=P1IF9CNgymCHXrUxPOarisYr7gmDmiBjB4KP8WiMTkJcqdiLqZ4TRTuzxWV2CP02Iadt
	 KFyD7UG+a+A82YEo5FK5MLn3+4PnrcMOVOneAz73k1ojwCrVlmryH1elwcLdLn8Tz/pR9
	 k6TfbeU+XYQ+Al2O0gi4EczWtIrOx+tnAwYfjMv17dikUckr4kZk8De565rUBUjXXVU7n
	 m0OQhRx59JevcHG+PH+soLxiIHxR8q3w7xECtvIgm5Jsnx8ipe1jgkDi8JeiwLr9lhU7B
	 V5QHHEKbYmYYP2JZJXxFsfFVNMIXiLFeemM7rm+c5lN+9fhVkB/Aj00MLW6Z8LCieNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+0ROxYQ;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 170FA606A68A
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 12:02:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 170FA606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+0ROxYQ
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so48970455e9.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 04:01:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459318; x=1799064118; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vLUH6uXXDKReet+kq20CYyQG9nE3ttzq8aFKfQdUI6k=;
        b=C+0ROxYQU0RJxlkVktYbRVa78LAcDgYWdt6AdvRi/Lj1mGnF99sN3YGdqKMU9N3fTX
         wevEBgB4qACwK/4diF+WSOPEe0cm+QqodSoYzD3c6xIElLxaV3ony3irSulN2qng5sSh
         rqS8z9T6OZKpKJmlLYDjalXfZWuRCvUYRyHTW0ehr5M72MZbTTZPY/2gCYZ3+d5qlKI9
         MoCrkgPBOk78NIw7wqlIq4+Ysj2VFSRAHVQIyOUquRVYzuzDzYVkLsH/HJ01f/xU3byL
         U8p30BIm7o5Od2yXicnQ8CVxDWsKSnlWvvPVM1sHnuY9T/MjlvynhF41Gl8PWZdmA7Lp
         BjbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459318; x=1799064118;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vLUH6uXXDKReet+kq20CYyQG9nE3ttzq8aFKfQdUI6k=;
        b=qE87RZxUPeUepDLpB2ogU1hMbmj3YfsAvXD2bdFDz7/3O7AtamOXBxGFwck7jBCZxo
         eit0Jru5PG3/CoFhz8Dc/YdM+uMSwGA61xak77WcLacPKvl03UgJ19V3SZ3i0hFUJuOo
         Zq9X3gK3PY794gIAv6ksj42PnLx7CAb+6Bmvb7uNOvW+BSd8Lv4nz3v5wy7eN2m9MzsC
         f3wbw/mDV1vZa4+AQ7Ms4quQMo02xEE3+i7pH82D7w/sfZi0/htbilgJNR8tO/d3bGWW
         im/NOOh8siqITmZlpGCUYJNuY+CDFq0Pz3kZ4gt7DcDXuLPJEy/A9lA/2GbyfyFlmrjp
         0tFA==
X-Forwarded-Encrypted: i=1; AL+hErG8IrJkHgpSzax0GzpINCLlcNjGXCPFFiyQmBSWc2i7qmldzIvsyDnrCY0nygJLBq4dAovWdAo=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/ugj6dEiF5lUDObxN4NupPlI9AwaqUk48S7XKU7dY+eY9H0cc
	iLCjwsrXtusFTWNpLMT9ImfJKjLg7pxv8jB3mrk2vtmt0pNVZMn2oogC
X-Gm-Gg: AZFdTZeDGJYGYbHQ2HUX9lfrcrm6L9mdsHgQmIvWbjfxa0YlWdczVnzmuWlZojEIbU0
	8NBVuXEqXP1g8deGFXqnuPAGQmavttf011VdmAjwRPymCfrUgyTWuwA6YCX22+8M9HJvdEb/swa
	zwocY/Npf0iECjhnG/Z/tz2A7th1/NI6QFXl3ZTqBBqu2V1UW1bK8go4vCgQvVyzeeya1ZdDMyO
	Sp7Pl/BthTcQIlwmr1HjEoUNKkI9CLA5ztd6mmAmn0C9sFEIzzgBZO1YNmV3DGPaibS/G4Dz99U
	c+AN6yqk3oxfO3VfBYyOJ4I9QKLad0vkXJyIgVttxIs/ew8c/swcznNZm2Yobp9MyHUJPwesh5x
	B5YrPIUEyq4ZNOzlVtxng4rmCjP9QDaqEgkhfEqzw2PtooFHYuou18wsnTC/t4Xr2YXK44vkA2o
	3Dig+sLtV9JTz5bFdz88mby7qI7crxZ17x4fdO4i3uVXIKtKUIN49oYAVPgZ65DgaAHl6E23SKV
	5l/CO+M6cFj/ypUI7SH9zLmdt3a24WAU4Yok2+fVJpFUpscrgGBO9UfcmvEdxwI5nQjvP8c8Jyx
	jnrayjPdM25N9uYz/3fkbbSE/9v9nogHz7cf5saAq81ljxbgg6p7OxrNmLc4qzw0padXWod+INb
	kbqSs58OTZ5Rs+2rfDeJlE5PBsdRK8ynglDu9RLnSPkEe3bVM5TO7+oP1S+dqrmAqmCSXDJOkN6
	O99OhfWVoedCKAV1nrtpuYtdb1ANu9ofvsSaYHMCR0kR5A1GDZpT8wgM39SlgRIUIpd6y6IMOCZ
	BE=
X-Received: by 2002:a05:600c:8b74:b0:4bc:2d6b:66d2 with SMTP id 5b1f17b1804b1-4bdcf8914demr293223555e9.11.1798459318504;
        Mon, 28 Dec 2026 04:01:58 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-1573-e1f4-a2fa-9031.ipv6.o2.cz. [2a00:1028:8388:a84e:1573:e1f4:a2fa:9031])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a5c3sm28086500f8f.3.2026.12.28.04.01.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 04:01:58 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Johan Almbladh <johan.almbladh@anyfinetworks.com>,
	Paul Burton <paulburton@kernel.org>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	"Maciej W . Rozycki" <macro@orcam.me.uk>,
	Nicholas Dudar <main.kalliope@gmail.com>,
	bpf@vger.kernel.org,
	linux-mips@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH bpf 1/3] bpf, mips: Add a load delay slot to the epilogue of the 32-bit JIT
Date: Mon, 28 Dec 2026 13:01:53 +0100
Message-ID: <20261228120155.58498-2-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261228120155.58498-1-pepe.schlehofer@gmail.com>
References: <20261228120155.58498-1-pepe.schlehofer@gmail.com>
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

The epilogue restores ra from the stack and jumps to it. On little-endian
the jump directly follows the load. MIPS I CPUs like the R3000 need
another instruction in between, otherwise the jump can use the old value
of ra. This affects every program that calls a kernel function.

Call emit_load_delay() after pop_regs(), as the rest of the JIT does. It
adds a nop only on MIPS I.

This was found by reading the code. I do not have such a CPU, so I only
checked the instructions that the JIT generates.

Fixes: eb63cfcd2ee8 ("mips, bpf: Add eBPF JIT for 32-bit MIPS")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/mips/net/bpf_jit_comp32.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/mips/net/bpf_jit_comp32.c b/arch/mips/net/bpf_jit_comp32.c
index 01f1fec7d9b7..6577fabab52f 100644
--- a/arch/mips/net/bpf_jit_comp32.c
+++ b/arch/mips/net/bpf_jit_comp32.c
@@ -1519,6 +1519,8 @@ void build_epilogue(struct jit_context *ctx, int dest_reg)
 	/* Restore callee-saved registers from stack */
 	pop_regs(ctx, ctx->clobbered & JIT_CALLEE_REGS, 0,
 		 ctx->stack_size - ctx->saved_size);
+	emit_load_delay(ctx);
+
 	/*
 	 * A 32-bit return value is always passed in MIPS register v0,
 	 * but on big-endian targets the low part of R0 is mapped to v1.
-- 
2.54.0 (Apple Git-157)

