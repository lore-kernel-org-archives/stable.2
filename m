Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798583832;
	b=Zx+gGTiv4aFFZ3PUAYMzfFSr4gzWsNUGQqqyNn6VAIrOwJGFzPRkckhsNejWIDWVEQym
	 cGebSsZz8vktdcr5sHdxv5hNWg731w/9MOGvUCTXzspWliToTpB4GsyX7wJ/A5+R/vd/O
	 dOF6RixMTzT/9R2F2lANp2AA+6kS2AE9Azlj9XpPTSgFp5AVHxjz1kX4lG5pFUUZX2oTg
	 fvguBmKXSkcoJK6ZD8Lq2YyM7QkrPtmgBJu1zWS19OoBHaWM6ZoJaOAWCP6RzzyacKfjQ
	 WQd6nIBDer+GwYfULxiilZKqif8Gz+6a4jWAoxkQpEHUl50bNr5TSuWIFJyVNXWprdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798583832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=z+H4yM3VrJGbqXVd3AYwo7xZGR43Pz5Ep8bJLsOiUSI=;
	b=2vKOabchoKuMrDOU0+mREwMSKga0LdLVfF1dw/KdL1jJPRtM5CWXgdX+W6DBD5ACDva+
	 Fu4E01LZjsBkssJZyk8F6eNB+GQnRlfckOwwWjU8Jm28g/VgPHq5cl+c8YjuMXlg2WieQ
	 +LWKxlSxYI4HEg88ZFc0zReX5S6EXHjRx26LPCvltAvUtoUc3BBPM/ByB7OndeZVOuxJh
	 JB3E9Hp/TWlAV+NQgs0uYLpgBHmOJb6xPdr+9nM8bNj5L7O0pfoLK9+msRsKKDLQTRHov
	 I2aYllzbng5USfIimw3rKPzz2/HW4bMQVmtmX9Fd2Lu2etB4YdlSZD7HFsjSyR1K+Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ISps4Ify;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C08A606A684
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 22:37:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C08A606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ISps4Ify
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c598e30a5a8so942325466b.2
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 14:37:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798583830; x=1799188630; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z+H4yM3VrJGbqXVd3AYwo7xZGR43Pz5Ep8bJLsOiUSI=;
        b=ISps4Ify8LCiOzpQO8735+UDJpbUHnZpXnACLEjMZ7oUQDX1DtuyApd2qNbiWzByE8
         teJ756VZMn4qJ5zEydNy2FeZYEODLf0yPbQ4MTUNev6wtCBDFnocEhab8rdLAXy9/JVs
         q8DRShyW3M4qmVe9Nn0wUHaMr0ne4l7iRYd0kUEWcytHbMu7wtn1lW17QRkZsUnWGuwE
         lA+DDA+OmF4qyOmFnHNxgGxpZTIL1GzxbWiKyihGdAqvwE7N5/2ow/bpP9oViTAhk9jp
         1NimjOxMpbpGQnI/GjtyzC7FB0QcdOCIQixCoqpogZaCtK6xiN21nYT6CHpu57XO69NT
         vOvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798583830; x=1799188630;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=z+H4yM3VrJGbqXVd3AYwo7xZGR43Pz5Ep8bJLsOiUSI=;
        b=XLzr/oDBzzE1RY7beQN9G8UMiXWt2GC19nHiwfEVa6M+BwL8VM5sKscw6t1h0FWfDx
         LPVWNcf0ivkOS25LPTrTLgskfCZ/gIt6nPL25zTiZGIyJUxvqeZ/61EXPrttX0XXqUyV
         tebr+3J/g+5EzgYXvqB7z3AxCqHEyQurqfSU+jIECR+indSgIea25j/7+FxJTvMjwB0/
         maayxk1RiLT4tBG0ac2Uvcvypl4d9snV1ypZK5ADfzsrIOYIALWgCtyKb5BDcQ+I7NMd
         jn7+7LPm2M6rHP4iXMSkI4FGghGhPfrNpwmVjQdr1qCyRgzf2atgqhT9yomCE+RwoWyb
         Yh9g==
X-Forwarded-Encrypted: i=1; AL+hErFxqrdbd01EWbN+lfa+0w1Y3TreX0NbgW7SofJwI4faHmdmNaN8uvdhL8PeHfNxZ6zwjxC8RT8=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3aqBVRi8D5TbOeBVGlPfgDSZjfEIxpjpAvrayPZ8QsTNR5o1e
	1+g++uz/EyBDlz3IEFYOg7iybwNkBYnHeu6f6alRwKLRMAe2MvPl1vUrLJi1Q8P4P3g=
X-Gm-Gg: AZFdTZcVe5PILh3KVAUbqOVxxN9Rr+5IOgucxwebDnf0k4rq06w+UNk+hUMFqtFt/yA
	ru53w+ejxCXNvuLufYA2lYLUpjnmMgQumAONfxdMkf9BTTPshFiysKRzBy/lObQOvbgwCub49L8
	E7H1FteDda5oHYVWdR/dV1CUQuRNnZkzhIm/yYUCxKfQeD9ClUssSROgAX2wsLrPVpx10OJ0spp
	1d0UNMwqVrbe4KoEUpfZJRK0NpTm1qb6KQ6ajFiV/zgh6sUpW6DoqVC5DX4TpzKFLmtB5kzyYLa
	sIbgnCnTJFkg5ITYOGlBw9w5mSy4CDEWWX5P/G4BAhIDr0iFP0VdgtQDRrbmSdmtkIsRAm3cpwx
	+rr5a2EaWYYUu9AdEzBQu8BI3MJMJVME4Gm75SuUIBvUSOv8MRyaNmxBxnyI6ymU+DqBazPH1k7
	lDr2z4PA8Yu96jpqiITuWtz+QKoOheXqY2erVp/z9MLsx72KjPCVgNp4jFCT7EBERy7HIRbeoxz
	qGhqvwakA2Ou49UBJhK9/PmLSS1DVFtG0j+CZMIv9qDnuO/L7ZAcjR0GItq5YecwmBL57T9sq0r
	+lbBGqARui3ldJ8vhBygGuzEXM/jKO4jVTKOVzFEZycvpNxoqPhQTFY4wnYR6qpvRee/o88YvhC
	RwihB2uTdGUIHWJPeLWcjhS7LbfERGJ8Hf1IqHt3j7OZ4ZAbamxwxYzIjkqa52HBS1x1H3BoR26
	+Vys1khBqqvA8ci9TkxwzFY7WKkAUglb0OcRYHFAz4
X-Received: by 2002:a17:907:608c:b0:c55:8bbc:fb with SMTP id a640c23a62f3a-c59ea7f07bcmr1386913266b.9.1798583830480;
        Tue, 29 Dec 2026 14:37:10 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5a3f4116b2sm351434566b.69.2026.12.29.14.37.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:37:09 -0800 (PST)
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
Subject: [PATCH bpf 1/2] bpf, sparc64: Sign extend the immediate of a 64-bit store
Date: Wed, 30 Dec 2026 01:36:55 +0300
Message-Id: <20261229223656.1655556-2-utkuerol71@gmail.com>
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

BPF_ST | BPF_MEM | BPF_DW stores its immediate sign extended to 64 bits.
The JIT loads it with emit_loadimm(), which zero extends any constant that
does not fit into 13 bits. Storing 0x80000001 writes 0x0000000080000001
instead of 0xffffffff80000001.

Use emit_loadimm_sext(). The narrower stores ignore the high word.

Found using my test setup and fixed with AI assistance (Claude).
Tested by comparing the JIT with the interpreter under qemu-system-sparc64
(sun4u) with BPF_JIT_ALWAYS_ON=n: 90 test cases gave a different result
than the interpreter before, and none after.

Fixes: 7a12b5031c6b ("sparc64: Add eBPF JIT.")
Cc: stable@vger.kernel.org
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
 arch/sparc/net/bpf_jit_comp_64.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/sparc/net/bpf_jit_comp_64.c b/arch/sparc/net/bpf_jit_comp_64.c
index a2172100dba1..c8760ab98fcc 100644
--- a/arch/sparc/net/bpf_jit_comp_64.c
+++ b/arch/sparc/net/bpf_jit_comp_64.c
@@ -1308,7 +1308,7 @@ static int build_insn(const struct bpf_insn *insn, struct jit_ctx *ctx)
 			ctx->saw_frame_pointer = true;
 
 		ctx->tmp_2_used = true;
-		emit_loadimm(imm, tmp2, ctx);
+		emit_loadimm_sext(imm, tmp2, ctx);
 
 		switch (BPF_SIZE(code)) {
 		case BPF_W:
-- 
2.34.1

