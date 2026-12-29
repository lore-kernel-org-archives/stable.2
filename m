Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798583835;
	b=V4WCd8DYNPgsiYZNnk32JgpkQuJlbRyrzf7EP28rPSs8GgoPa8gbJOVF8u1qNwZS2swq
	 GrnqBtsuxnCi9g2NkjsSU/5YOncE+0vjY1jW0zixeiFmtki0oNgJBZZUWxDinCx/IfFPh
	 3QEEblO5ND8bCbH4yEk3rZy3WPD9n/cYx5KMF1TqtnR05Bewpc4etN5dOmBC366UYI5kg
	 2m8MDsc4iufJC4yTZfBLp1gNe5RkYWwwPY0eMqj3G1EPy/J+gGRJaGCt/AD4B7z+onUBQ
	 0ZZHlWPIlWB9gen9gE2QrmgfgGj97fEYR0iawuVZ3UhlWMmJtg5dZX0WM6FAbMqGevA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798583835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DfHEh/3YfKxMu0k75OisDqV7GCIU7nBkBsRr7LI+pyU=;
	b=3PuaBNJ4WZqbg3zraGxbB5/j6bUQAQsptkP4fsJq7RC9nDfNQ+YbKVPk4lPdALcsGEh5
	 RsgUtxFdYHX5E0ReJzQQZBDSsQclCJpLuvynrAabQg5TWh1TWy6u2FfnQCwV51YZOJg1a
	 AIYfh4PK9umJHalE/axm1KItK5kC85uQVr65zbDO61UeY/lcnYepHWKAowqcF4qk6ofCq
	 snd8nIoeXbH/QSlpJG8hlBmP91c43E4I4szJ+DkwL1L6zvtzNfKalSP6BjKlKjd6c5zpP
	 VcgOdL/rxp8VzEmujwnXoyRKiDBnCKAfMBohIMSmEGJ//7HFzrtl1X9J224BH0AlXgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Vbc/GcbW";
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63FF0606A335
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 22:37:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63FF0606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vbc/GcbW
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5552e47aa3so883041466b.3
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 14:37:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798583834; x=1799188634; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DfHEh/3YfKxMu0k75OisDqV7GCIU7nBkBsRr7LI+pyU=;
        b=Vbc/GcbWX3jwIXjijZoOtchoIVbk5T2jRLwyLtPfKiF8WNFI6oGo4GBiJ+bUwH4vLA
         OicMAq4c2UiECSp0WgGsLXMxu1htAZjqHXnBCNJkKawCWm58sTfs/Z+P6AenGdDeNOQR
         IvDBPkfPM5PoJHn4YmLPDjOx4Vtu+5uDsSYm3jungj6pVvHOc/CYT36fk/XYzs8KtH2A
         HvGl/KpHQrQf0WXNM6MOxKFSBSCyQdb1Ijrk8lc1AYwQWFp1GjlUyMhk9jHAax4HbIz/
         0qYgRyaQEi82pz9eCx9O+lgWsmkGcwB8FhYsMWOiv3RtaGXj2lPsK3NP5kRbAC31cuV9
         XEnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798583834; x=1799188634;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DfHEh/3YfKxMu0k75OisDqV7GCIU7nBkBsRr7LI+pyU=;
        b=2mRNbjbHhW98am2Cybpjtv2jTWCT24mXaNtBpOCCV9zi2xdMya8DPtMdl5YRJXug5n
         YwufG9mD1eWf0zVtJA7+bsJK+wIwi7OzE/pA92jfZLeFyVZ1dN635nk7OVoPGV6E7lG5
         93k50oWD6SKzQAlymbBxL6dlA5KcOJQpbmf52y+yrQK6Fyrb0ktYbAQHjH/Lw96ngU55
         H0SbwdQiRxNaZ4qzCw13vE7qek+7nZQrwgYCC6OhTeu3CLIH3MYfyJ36OUhl48sqsVq3
         fSZx14Ll/pBu3fYpvuSP7rGESL7t8A+nsqNRmaBmVVENM2//dcDt6XCreqj8DH0floR7
         3Viw==
X-Forwarded-Encrypted: i=1; AL+hErF3sbWLbU0hv11B11MJ0AWROI5vvIw8nkceTUyE1NKmHz+dTgphK0ix4x7EMILKJ7w/PXTWE1k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHU5h9+yv4WH657uGnE4xAeFVTCaq5FCa8NcYBjC+tXUTv8BcJp
	pe6q+/lIJcXJr7I+TDiPv/hpWuUvRrZk1zmpA6RzyUhZZ8ubz0OZdiWo
X-Gm-Gg: AZFdTZcxczs1T3sg+K3Y0JOfrqAdWAdzFZaGUz1fqkZ/Mvo/GBzGymu6MfHAYZpAuoL
	I25YtJlXwN70tan5JNLsLLjgVVfPeK+XI9jV0I3+EVX/+LmZdN78QidNIHuz0tfkvXAjG/+8KMQ
	1GlLICNWT4+Xd5Yp6rJiX4bxiLGS7zzj4IFORybAtNEJPQcscOYuOVhl/CGCWOXNb90mUQmPmGD
	XBSPVi7tfGjSnkW34Frl9+CihWSFKe3eqRqepYmt/0ICjNhQ4mEp8AtAoW272Tg59UuERFATYlm
	SxVAHLQjKYaAaX+E51MqOfMXxT/rTCTOVCfY+YR5Fk3gdu9j2X/LHJXz6uxlu0zGqaOkVop05mU
	UvqAJcBx0AqSEQJQ23SOMtliMAHaBikxgSYYIQCdoJfC4PCVkOowYr1J61++kYhy/9bSTGJwkTF
	c/Ler307UYEYHZDX3RkYgPkqVRi3ozPViBPnGzwtVNBFGOKYLjKPYqWI/izmIkXX3NfXIBLg6HD
	2J2Ys4vU/+I12DiLzEbWvUPURY5myVDdy6lwxsuuVcrcgGAB5vP8tU3bp6mIqk8+G6VhcJd8rwV
	0bTTMnQ6GTRaD/k/jjt231ovvCXnjTYDv1Wc2mIQuEo0WF6zGDE9jQCVJ361L00fWLCwQjyNE2B
	hhtt7xubW4mt/yOV/zhXZPP10QcwWh1k+wEbfNtgH+wcC5G+jWaEaehhtpiJPIUDDTOxkXTmbLi
	FxBDxM9/VJOK0wYohdbGsgt/bNh2FXYUce42wjul20vQ==
X-Received: by 2002:a17:907:dac:b0:c55:7046:e095 with SMTP id a640c23a62f3a-c59ea5fd90bmr1391379366b.2.1798583833624;
        Tue, 29 Dec 2026 14:37:13 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5a3f4116b2sm351434566b.69.2026.12.29.14.37.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:37:12 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	davem@davemloft.net,
	andreas@gaisler.com
Cc: martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	bpf@vger.kernel.org,
	sparclinux@vger.kernel.org,
	Utku Erol <utkuerol71@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH bpf 2/2] bpf, sparc64: Use only the low 32 bits of the tail call index
Date: Wed, 30 Dec 2026 01:36:56 +0300
Message-Id: <20261229223656.1655556-3-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229223656.1655556-1-utkuerol71@gmail.com>
References: <20261229223656.1655556-1-utkuerol71@gmail.com>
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

The index of a tail call is a u32: the interpreter and most other JITs
ignore the high word of R3. The sparc64 JIT compares the whole register
with max_entries, so a tail call with a valid index and a non-zero high
word falls through instead of reaching the target. An out-of-bounds access
is not possible.

Zero extend the index first. R3 is clobbered by the call anyway.

Found using my test setup and fixed with AI assistance (Claude).
Tested by comparing the JIT with the interpreter under qemu-system-sparc64
(sun4u) with BPF_JIT_ALWAYS_ON=n: with index 1 and a high word of 1 or
0xffffffff, the JIT did not reach the target before, and does after.

Fixes: 7a12b5031c6b ("sparc64: Add eBPF JIT.")
Cc: stable@vger.kernel.org
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
 arch/sparc/net/bpf_jit_comp_64.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/sparc/net/bpf_jit_comp_64.c b/arch/sparc/net/bpf_jit_comp_64.c
index c8760ab98fcc..359578f83cd3 100644
--- a/arch/sparc/net/bpf_jit_comp_64.c
+++ b/arch/sparc/net/bpf_jit_comp_64.c
@@ -856,6 +856,9 @@ static void emit_tail_call(struct jit_ctx *ctx)
 
 	ctx->saw_tail_call = true;
 
+	/* The index is a u32 */
+	emit_alu3_K(SRL, bpf_index, 0, bpf_index, ctx);
+
 	off = offsetof(struct bpf_array, map.max_entries);
 	emit(LD32 | IMMED | RS1(bpf_array) | S13(off) | RD(tmp), ctx);
 	emit_cmp(bpf_index, tmp, ctx);
-- 
2.34.1

