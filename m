Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563900;
	b=YEOtW7lEATbRJ2Ni0EDqjFMF/PE46iX3xzevusbk7siJCb3O/iVQAdkcoEHfgDqjKR+o
	 shB12QIWMb7Ux3Izlk85+e0TQLbDmvSugrVI6q8CLOhC44swqOjEOgSgXXZ0CsXHpKH95
	 5e0+3dB2PqgJCKHdSMutjbuipgif/qMx00eY1i7TXGJUsLe8ilEzBGYfuxb+mapHf3FDX
	 CFzvzPm7M2c17732fQo9KJGQ79DnAvq1SkDQWr/P1oRpR2muSVKeaepFVp9ZoSCyK/rjS
	 d6/Il0XEbnnAyI27QP4iaKXPbqbCajJqYIn4KdyaJMTChK8DpUqCVKp2V0JGE/0DKkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I/Hdzu9oZuh+Bbfq+qQqTEezw/WSGvw4z38BQQYdnuo=;
	b=mdLEsQ99dYh48kwsz3QTZbQqinqenNe7SlK4LaTZA1ZbB1CkH4k/V7TOxLPdTP/KbBuO
	 49o99afero4TrHCSAXGjPkrhSAg0QVvke48DuW+UOPt5loaXtzseUwbAdwA+F11wW0/ga
	 leR7wxB0lJDU+5Nth+vp/TgBuXxyu+M2kX+CzCfJasG91t/uuudqP5b6gJLZ22uBa+O3H
	 Ar6lneqjtdVrhGQTg/63TuKHEw0un1xT2Nl0Pq2Kg+vdd+EZoyMlxj4SqMgUEn/5mxWNB
	 NSFNlClQn5Z7GzI9ahtg121XvX2vR7nUr2g4LLtVhU2cXFRfPaHCmr0tX+JNH3vKcIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bqIKrA24;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41AF4606A682
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 17:05:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41AF4606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bqIKrA24
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so7801915a12.3
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 09:05:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798563899; x=1799168699; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I/Hdzu9oZuh+Bbfq+qQqTEezw/WSGvw4z38BQQYdnuo=;
        b=bqIKrA24EILoirp1llFwTh7q36NSYQS8L537EED61s8A92fu37oY8MSbyqRmXcxgt2
         7NK2TYVjaIaz3kalen4KdYCpAztUv59+POUfrfRpHbJgnMnI+/ZKYc0S71iyn5CNRYJ3
         dJD8DiKOzeXMOzifAnup0SiYUJdAO6W1FsluMBvj6lyH38oKlrHMxx77iiCdl0q0pnJ/
         P8AyrO1TnTPcYW8d0CoFHlgbfA91nMINjlntG+VbBBz7CSccbQE/N7qIZYswMhNPIKZx
         sY5nqL1iLI9cD6ITClTvX45aDN7+FCYfo1lGGnTKrqmp3zaGAPDXJhoULw8Gg+PVcUoM
         cjZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798563899; x=1799168699;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I/Hdzu9oZuh+Bbfq+qQqTEezw/WSGvw4z38BQQYdnuo=;
        b=wyvb/DmHCZU6kfQbBluiLbPkwdYzAh91iJogp3kdAOD3Hrej9vpO//nuzv4Y0mryDS
         dTrSnJo1xnnyY6AlROn/w2idcScH+wKQmpuxzWVHEVNTRGmEx+1+lEXz4kTBNkunRiC7
         h8YSxGRF25libh7RLWS8hkJm+IvSnmVhZHfAN+WeP+xGH+nl9fEOV5z0587H+2ODoOgJ
         kOqA8DVqzykaswG8vZqs1YqPikBfUw8y4HsLYAhbJWg8P1s3XbvE3teQWojh5xf1+Xuf
         iEBhXgPrghVx+mn0aqg5K6zh/n+2gSRIWOZSbUC4ddR2J2mWRr8U4SDMd1dJvxyEzWYO
         b5Vg==
X-Forwarded-Encrypted: i=1; AL+hErGFJiwOliVTju9zEcS4IjYz4s076aqYcjLPoZW5EjzTbhZmNG+pN3t+7GKbD/u/JKk+HiyeoD4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZ8fxkHD9Ggtvrw1RWcOTQdtNTq06EFWYHTu1TJQWQEYssX50Y
	AwmK/r2veT++acR1S57OWHp/uiDu3I1D8O8mfuSmaJrtr3+9u0mbXyPy
X-Gm-Gg: AZFdTZeuE1L+1oaqB6W8JGppkd9Yo7qF1rcz9tS/ZBBVa5a7mKYYXRcgo/VnemjchOS
	G2zcoUsd6sV3r70JgED8qH/4Aq6ChvbwFMfADfy6MFYYrzgV37QHTIS9BYrvJzBL3/ZVX5O04R6
	76otBy1tO9eb17seCcpnhO1qUUGvfEq96sQjRTRCykbXaXOplRH8knsGo1PBKggTgIJwm+azk1U
	IyWpvzUk4l0/6m9c0G63uuz80WRGiNL3efKUoCtNEeOig6pOofYhTxI1b53z08B5Z+kC7svM5Hm
	aAwiSJ1XtOoSPstjOjXj5D+8LgtQgaYMcou+zD86vBDVCrBMEm5L6L+ynuA4cRlTXzWWkWeGu5n
	2vvcMASgVrLT+XiK5mHB2AKOTQyzKXuuQLT9RGmqAPXNaLahC0Vno62vwqg7FvRzKg7v3ToJdHM
	mk5Tpn5ghtNjvXANj7HLo8d1qfMrM8/FYkzxvOuI8ZEvqtK6jWFF8kueYlApq2M3cr1Uj4TpL/r
	th0eiQkRJTCj5tWmgzESP6NkhOu3nmeiq5BtCCcE4YTI/8CvqddjJokj2J23DKHUj/vBmw1pPaL
	v439VBy6Dg0PCr4NHhiMVhnX29b3R++OBgNmhGO7HXLW4sKSQ3hLRS3GLuEMaUbHgdpjSC168rc
	a7KBJzk5P0TQKdovBoKEOnQY6rGWPpDP2+DtVV0QqNX3QGFpkggN0gGFhcZulmWhPavNtzxpohV
	jjuyahr6vmyThrVpuI6qiopm3orkeIRpB65C2tb+NA
X-Received: by 2002:a05:6402:a6c1:10b0:6dd:26a0:6138 with SMTP id 4fb4d7f45d1cf-6dd26afc41amr2495768a12.33.1798563898238;
        Tue, 29 Dec 2026 09:04:58 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cf94c8ecbesm8298247a12.30.2026.12.29.09.04.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:04:57 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: luke.r.nels@gmail.com,
	xi.wang@gmail.com,
	pulehui@huawei.com
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	bjorn@kernel.org,
	bpf@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	Utku Erol <utkuerol71@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH bpf v2] riscv, bpf: Do not count a NULL-slot tail call in the RV32 JIT
Date: Tue, 29 Dec 2026 20:04:50 +0300
Message-Id: <20261229170450.1029249-1-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229164742.1027948-1-utkuerol71@gmail.com>
References: <20261229164742.1027948-1-utkuerol71@gmail.com>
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

emit_bpf_tail_call() decrements the tail call counter before it checks
whether the target slot is populated, so a tail call to an empty slot
still consumes one of MAX_TAIL_CALL_CNT.  The interpreter checks the
limit first but only counts a tail call once the target program is known
to be non-NULL (see commit 3733f4be2870 ("bpf: Do not increment
tailcall count when prog is NULL")).

As a result, after MAX_TAIL_CALL_CNT tail calls to empty slots the JIT
refuses a subsequent valid tail call that the interpreter still runs.

Check the counter without consuming it before the NULL-slot test, and
decrement it only once the target program is known to be non-NULL, so
the counter matches the interpreter.  The same fix was applied to the
s390 JIT in commit e4094d56c559 ("s390/bpf: Do not increment tailcall
count when prog is NULL") and to the powerpc64 JIT in
commit 521bd39d9d28 ("powerpc64/bpf: do not increment tailcall count
when prog is NULL").

The buggy in-place decrement before the NULL check was introduced when
the counter was changed to use RV_REG_TCC directly; the original RV32
JIT committed the decrement only after the NULL check.

Fixes: ebf7f6f0a6cd ("bpf: Change value of MAX_TAIL_CALL_CNT from 32 to 33")
Cc: stable@vger.kernel.org
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
Changes in v2:
 - Correct the Fixes tag.  The in-place decrement before the NULL check
   was introduced by ebf7f6f0a6cd, not by the original RV32 JIT commit
   5f316b65e99f (which committed the counter only after the NULL check),
   so citing the latter could misdirect stable backports.  Add Cc
   stable.  Spotted by the CI review.

 arch/riscv/net/bpf_jit_comp32.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/arch/riscv/net/bpf_jit_comp32.c b/arch/riscv/net/bpf_jit_comp32.c
index 46a06ade30ea..e347b2aba0bf 100644
--- a/arch/riscv/net/bpf_jit_comp32.c
+++ b/arch/riscv/net/bpf_jit_comp32.c
@@ -811,12 +811,16 @@ static int emit_bpf_tail_call(int insn, struct rv_jit_context *ctx)
 	emit_bcc(BPF_JGE, lo(idx_reg), RV_REG_T1, off, ctx);
 
 	/*
-	 * if (--tcc < 0)
+	 * if (tcc == 0)
 	 *   goto out;
+	 *
+	 * Only check the counter here; it is decremented below once the
+	 * target program is known to be non-NULL, so that a tail call to
+	 * an empty slot does not consume the counter (matching the
+	 * interpreter).
 	 */
-	emit(rv_addi(RV_REG_TCC, RV_REG_TCC, -1), ctx);
 	off = ninsns_rvoff(tc_ninsn - (ctx->ninsns - start_insn));
-	emit_bcc(BPF_JSLT, RV_REG_TCC, RV_REG_ZERO, off, ctx);
+	emit_bcc(BPF_JEQ, RV_REG_TCC, RV_REG_ZERO, off, ctx);
 
 	/*
 	 * prog = array->ptrs[index];
@@ -831,6 +835,9 @@ static int emit_bpf_tail_call(int insn, struct rv_jit_context *ctx)
 	off = ninsns_rvoff(tc_ninsn - (ctx->ninsns - start_insn));
 	emit_bcc(BPF_JEQ, RV_REG_T0, RV_REG_ZERO, off, ctx);
 
+	/* The tail call will be taken, so consume one from the counter. */
+	emit(rv_addi(RV_REG_TCC, RV_REG_TCC, -1), ctx);
+
 	/*
 	 * tcc = temp_tcc;
 	 * goto *(prog->bpf_func + 4);
-- 
2.34.1

