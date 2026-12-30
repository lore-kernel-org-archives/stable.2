Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798662123;
	b=kWxNJSqkvsVFfnvMPEDyg0maaTBSTOENJ50WfS3NaaQrhYM8NAo276Ua4J9Z7ChzOW1y
	 xtYh0opvEpgq5MhU/fyGZdLXD8T5f9GEvINZeYMOFxff2jZ30cnMAg/he2otMgRsS8MNA
	 4bFTmYMFfxsSATbXCAXQZcX2UdSozKM1Dg4iAQbNR5Jpt9wBTrlEYy3EW++f/MbRLi6MK
	 x1FWFglNJPGeeVohPqfl4lD1JP28k8kAbcUUQFvOZ7bosg/grBzsY8nqoKg9SI3ekQuFV
	 VQLo9fbHzCw3QchP2UORnxVkTsfGQS3ZTmcQEnx0mbTuWkHemjsCSDsGGI8/fGgk//w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798662123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=h6VPsd9ua9anKhLtE47bmEb+P1T5FjikfJ9L8UOsu2I=;
	b=wmvnND1LF7EdVXKUJC6weQbWhoJx5Ybxn/goe9nzXpWGhENxLD4/rZ9YMlZyIXvzkOM8
	 5UyXe1omOAuXckHyQmn9RlXBWcXlbEHd6wLX0dtsHg+CaXHA4xlsBL8p82XRcDmilTnmk
	 aQMgRQrWRA2YBKo7EI8SOAbjGGVgEYa+HMxgs7ChUh5IGpJhEer+EMxhjpYGrcEhAmGZt
	 3dQEztAqwWP9ydDLcScOihMZK3FxdYLrmo28jah1hvzsXgls3B0kW3M0JiGtBJF+mA6Yl
	 tF0xRvapZEqBJ5XNcUsEb7y+O6dM8A6n66832iVQseUSwNX/EJE54C3ZTzbNFI1H7fg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YXVmb6Dg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 870BA606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 20:22:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 870BA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YXVmb6Dg
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c598afac7ebso951589966b.1
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 12:22:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798662121; cv=none;
        d=google.com; s=arc-20260327;
        b=rFWYCvQaPHDQIGMBdadKygMuu0j6JkzuDiNiVK3Si+ssUgQ6ULIuFuF4ZfVhbNAJe1
         Q4OlWkWbos3BS7cChoxlioRGA3euGDvrhL5Mk2ouTwmys0A6/xoNT+B4YB2fRPKIL+jc
         Tv6I7rh93yq1liKQ6QNx0rer9LN7EgWQ7bcCTCI0V4cXEk0Xm5ue8TsKURuVObVvj8vo
         zMuT5Bg9np6BfDFL3UjjAtq5DKuAVD7HbIwHVLl8rjH0Cvn0ym+ec87d1nzR1Bu4o375
         zIN329MbfHCYe1/owbyiNF3q9H8cS2KdLOp0m0jnutFb11CShlkP5ndp9kmb3DN3b5UI
         Y0lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=h6VPsd9ua9anKhLtE47bmEb+P1T5FjikfJ9L8UOsu2I=;
        fh=MDSBEN87+f2qTLOj5wsJatMUHnYQCZcoo2yrZt70zss=;
        b=tDMWezNkIMmbrEzwuiSwuJ0z534r14ARgh/nXJ4yCXKNHXNpSj1i7VzmtOAPQbJNbj
         QrRVM/07zt9Zq/yJSgJFy4A25+2A4Il4Sv0gAXjkhwLsadrKvb2l8PXRF+OoHTfwgzzX
         TI4l+g2iyUQuvCoTtlYJM3j2HmxjwTlnVrcditVuas8X8D/TC4+uXZS/YvzBcUqQ+xlB
         YD1SKx9SRgjuU7nGK+ynFGr22LOenxEVcyLBfIL3rQvbHup33qDLN/8MauzjF1L+jfqG
         Q9jbblY0M5JgbVt8KRdv1tSQw1M0yyDwUymiRWE6uZRmMkb3d9NnHsa0BPNhDmRiiakQ
         vtMw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798662121; x=1799266921; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h6VPsd9ua9anKhLtE47bmEb+P1T5FjikfJ9L8UOsu2I=;
        b=YXVmb6DgwLFpuF70tdq7oJEfFIUpma3rOftszQLBV8aDR/4idOxSXMgG9uSi9YxT8k
         r4mhUddDiIZIGEX3zz+TVWRuydcOK7UBNdN2NexvNnjZSI5pl3QG+guB4qS6RsQsq9mX
         v1UlWeVdJOfhBkbo0ebdtZmqdKgxyVQqPjOSvDZwY7mrHERLVC9HYQTEC7eszKadQ5nF
         UuI5ZVFFz21l7WDdJGExtEg+8f1xIk5vY2anGQzvyQB9vr1U0qPNCFcpMu/nfs9eO61l
         NT5+uj0unsaYGHYRlaGc2KsDZ/SXEKrR8UCGzwlYhvopbSAOHTKRbzbQdSNg3RHqaiRY
         EtVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798662121; x=1799266921;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=h6VPsd9ua9anKhLtE47bmEb+P1T5FjikfJ9L8UOsu2I=;
        b=PJdjZmV8XKhE6NLMDRZFWdv1gkS6CbJFvuws2Epv+X3HvEWvI6RJLpQ1a+qw8JXsLV
         eE2n+KHhR2Hp2Z59WihqBtpBHDJIXDi8dgFgNcE/mpecNJEZxM33m5rDaVu9JNCJkCFb
         eFgYXx56uef0KA+vm04xs3Ay1MRwyUoXyYGZ2ARvwmMR3R5Eg24MWmJgcz80FQw00R6C
         KtHVEOy6zrNBqwmz94WfhiiI5of7yEgC8RaX9J33opsnnJgK6UyyK9rHxTCsu/b/C1V7
         QbWiAyWTLWoQdLg4fFiu6bZbIXNMtrmvY/ghtnZKxd2XBcpnEkjBWx2myinRcPffX5Em
         y9eA==
X-Forwarded-Encrypted: i=1; AL+hErHhvGEiiYqfOVftFH/KfT2XhEGQWBhlBJdZRqwJAK5MksQJqp6kwyoz6wi3lQpIRBDLGKvuO1o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgz87kATAt7iHrY7A1BuGaGXam17D94O2IUU3IypaKy4PgKf9s
	xhiEsbsrse0DW33rDne+DLbVuoD+Pmi4ez38v6O4xR5Rcir5ELJJCYpBQB8nVM3iApZzcgQRkmf
	TOLJp9oMeXEiwuhyfTolsA02O7qkix5I=
X-Gm-Gg: AZFdTZfmvhFrm1flQ6jN21KZs69Lpn/zhN28dARUGoDuvTER1D2tdKhgoqypLQqsylN
	KgRg7AgaG52GRd1AvMCyyJXzQs0wesA+w1Nb/ZDkc9mBdthRQrmk5vKSqv2SP620deGWkHxoiJ0
	i+UjB0EUzQqXCl+VYC0ZMKqsUen7D0sex48gLChhGoPvCxVLIAjepimDFhDmYgF65itjsYOSS5V
	xIouhD8o1BgIr0xmfisWe5ZZ7hWSglD3SerZ8ptOtkjE6SPtdPNglH/Xh/iJvb7qepbZVd48Jud
	ieJYGZxtRGiRFPazeWke2W7EOfmea8XJQ7NTuNBxulv1ddA+lfAMTAvbuFpE5NITzNNLQEouRZa
	gUPBXEdzUl7evmgodhqbo/nZvkVwlDE1MQle+R5G1FqLk5dO6wlZ0y0hrRw==
X-Received: by 2002:a17:907:7b91:b0:c52:58d6:d69d with SMTP id
 a640c23a62f3a-c59ea937367mr1580471566b.39.1798662120640; Wed, 30 Dec 2026
 12:22:00 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228120155.58498-1-pepe.schlehofer@gmail.com> <20261228120155.58498-3-pepe.schlehofer@gmail.com>
In-Reply-To: <20261228120155.58498-3-pepe.schlehofer@gmail.com>
From: Nicholas Dudar <main.kalliope@gmail.com>
Date: Wed, 30 Dec 2026 15:21:48 -0500
X-Gm-Features: Aa3M54pqomoVTEjQuPaMynsqzi_53YsB8sAbwIxRGrb1_q0t173a14m98o04ARs
Message-ID: <CAJZwKki9zPOJOxJPaf9pa0aoHb-fgrG-WK6hST7dNzm+A_+3_A@mail.gmail.com>
Subject: Re: [PATCH bpf 2/3] bpf, mips: Do not use gp as a temporary register
 in the 32-bit JIT
To: Josef Schlehofer <pepe.schlehofer@gmail.com>
Cc: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Johan Almbladh <johan.almbladh@anyfinetworks.com>, 
	Paul Burton <paulburton@kernel.org>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	"Maciej W . Rozycki" <macro@orcam.me.uk>, bpf@vger.kernel.org, linux-mips@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 28 Dec 2026 13:01:54 +0100, Josef Schlehofer wrote:
> The 32-bit JIT uses the gp register for one half of BPF_REG_AX and
> restores it only in the epilogue. But the kernel keeps the pointer to the
> current thread_info in gp.
[...]
> Use the ra register instead. The JIT already saves and restores ra when a
> program changes it, and nothing needs BPF_REG_AX after a call.

I tested this patch on its own, on the bpf tree at 204d9a62039b, with
./test_progs -t jit_insns under QEMU 10.0.13 (-M malta -cpu 24Kf), on
32-bit little-endian and big-endian kernels with
CONFIG_BPF_JIT_ALWAYS_ON.

Without it (7.4.0-g204d9a62039b), both guests stop in jit_insns/alu_reg.
The last console lines are:

  batch_flush:PASS:alu64_mod_x magnitudes 0 nsec
  load_prog:PASS:alu64_sdiv_x magnitudes: load 512 cases 0 nsec

With the stalling subtests skipped, they stop again at the start of
jit_insns_blinded.

With it (7.4.0-g5dcb88ff3df8), nothing is skipped and both guests run to
the end:

  #204/5   jit_insns/alu_reg:OK
  #204/8   jit_insns/alu_reg_pairs:OK
  #204/9   jit_insns/alu_edges:OK
  #204/14  jit_insns/xadd_chain:OK
  #205/3   jit_insns_blinded/alu_edges:OK
  #205/6   jit_insns_blinded/xadd_chain:OK

The same 11 jit_insns subtests fail with and without the patch (arena,
calls, tail calls, atomics, sign-extending loads), so the test as a
whole still reports FAIL.

Patches 1/3 and 3/3 only affect CPUs older than MIPS32, so the tag is
for this patch only.

Claude Mythos 5.2 assisted with this test.

Tested-by: Nicholas Dudar <main.kalliope@gmail.com> # QEMU Malta, 32-bit
