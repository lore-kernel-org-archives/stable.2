Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756297;
	b=pJrZ22suWs6GAZd21TvcD+C6qLIqnigwxTdACuUezC/6tEdPQWSPSM1uzX8E1sFGr4OU
	 oojfdBWBxFuE/yO+4KHT5h/Xy0fUHkigAayICNsT8JXZOtXmjlivtUz6gqKizKEiZoOXs
	 Nhzmr9P7caUN6uOSWSIVCW5amxmkVi9Oi7cYHFqUE6kLdC6m9j+/QvmXEeglndXv5PvSJ
	 Aou2TsKUzyoC0iench98fvcQn6pWaBqcx/ssj11umRH9j4S65+PRgm88dTGY6Za3qfRnU
	 vgx+uYuKPmhwrwDFsr7LisKMO2gZvrplU3f6Rq5SzQSSOMuMKpD+HdXMfB1IWb6kicA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qKbQzASw9ySGSv5Dd/xzRC/Ot1Q7SB8s8kWeGjSieSM=;
	b=AX9qkaoKDcYZPCWJBnItsZUggJhAFsVhcyTAm01cvaeUG1Z37Ro24dGjRP46iCp8ANpt
	 F4VIpbewoPwLF5pWE2i9g3b2BJI7QApyn4Xe/XxHZv2dHFzkkM4tM8JuIdC67O05QVBKv
	 pViyV3ytZNQF4Q3L1BhJv2zrkOzFkjdhdMEgbs+iX6rRQV7z92F2ygbTSiMq1OWHBRCCi
	 sBBb/llXrEWF887RJ1w8jOa9MTw+9DkOqgzEs38aamb0Anpemh/EQyFqnuH37kyJ9rGAT
	 rqm5nfugnHWYZ4yI6cgJFg2LBEJ77gg61NOpCwZ9Lz/MPhP6zgh9gLzWKNV00IDAE6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="cCbUdu/I";
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7CE8606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 18:58:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7CE8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=cCbUdu/I
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-3282db206d3so165017eec.0
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 10:58:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796756296; x=1797361096; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qKbQzASw9ySGSv5Dd/xzRC/Ot1Q7SB8s8kWeGjSieSM=;
        b=cCbUdu/IPwaIagarNDTmczsS9nynZEV490t6URBN3vpUHmWaRpRDauJWdfXA+xUO60
         9nx6tVRt0OeDdvMxK1LRSyjdXgvABmr8YZJiOc9Q99mkokReWGUie6zAvI+515oPMdjo
         IZf55Or8mCilsZMsO68a7iU22TqLCPqdOc0Ko=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756296; x=1797361096;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qKbQzASw9ySGSv5Dd/xzRC/Ot1Q7SB8s8kWeGjSieSM=;
        b=LVmLMZLX1R23NdWo9Nte485Esn9P8NTSSsQPkP4B9hktPMEppa0IClBxA/TDpbCGfL
         Ph6MavkrbeVF7QlzCdJ8flmnntb/JmclnmihS9lp3L995sgurNj7nYOs/NIEIyCf+Ewu
         q4jNk3tHtN8DbYMaK0hHbEvDa4Q2HuR4o1aZzfybJv62zIZmGH+pVd51gJJi9SyjiW5t
         NEtn8Q3H0hDfc5DNlrjv69zITJZxG7KUZOz3I4hnNoYnvaUrpemz8ujZoMGFIA6cr0p0
         2qQaTtr4/Pt1/400ZrfeSLeKTOibOWU8trmCqIdF4JVj6ZSBCGsblS+lMFX6bQIO/qnV
         oGPw==
X-Gm-Message-State: AB4q+uEfloy57rpZ6mpj6HCmbQG7nfi+02gGQcbafwr28jUfgxWJdl7P
	Ov6L27rGsDWtz96ZPa+27uXENcKS/KsYFBB+m461+JU7cHVWmuRz5KpHx2jl826qZUIyuMvFRWK
	9sTL4Cz2K
X-Gm-Gg: AZFdTZeXGrdnrIByDW5XXqXjoBRwIaRqtI0W8drrLf+vSTjo35bfboZGJFyHnmRQYdt
	8+tEujSqD9TnqAgXT/j3JyXdAp4QTg3onSnTLkI1lP2ru+10qNIBUgJanetlKUrzImzjI16Ccpt
	aL2MVc8beKEH122Bv6O5B70SkCftUetyKoX3NkRybpiLyW9DOQTnZyFiY/Flmw6RzorxXvi5Rrw
	5NZLByUPHzUZV0IJdgGaPRli89Iikz0xXec67LsZ+s0h9MKGvXqeBoUBVg4wUyKUDM2H6vLr5Ht
	9V7jDD9IxoO6YhIQ5bCuyoMDUdXaloyENwAx6FPqSxubOoQfTCPfcpet+CMT2Z7eGgZ30XBgXlt
	7uI9QnvtXPYebrS1XsV47v8VHEh6XzG1pJuUYD2QsVeWaGGuFzz6BFmtwl+O3LYGaS+nFa28aRn
	L9c/Qr4ommR4Lj55Xip96L84+syeJFlzOk72k8nIXgEef3rPlkXwe+Ok1IDa44xEhSc8x6sJNQE
	TknEKsE4tMpXFT2FTK4U8Y09Xd7LR8+wEWZXy8NeZzSrP1kUEgC9j3QBDq9KJkr7LnFLUvNkFXf
	qLZWzTT4Af49LtSytCT21F0RBU0yFYkJgZKx6LwMK04EKKO7vLFLqAWS40o9ioVtG8lKNs4/AsR
	VpWzBUXxfuU+4Ug==
X-Received: by 2002:a05:7301:2095:b0:386:c990:c5a with SMTP id 5a478bee46e88-389bc3ba41dmr384975eec.40.1796756292398;
        Tue, 08 Dec 2026 10:58:12 -0800 (PST)
Received: from dianders.sjc.corp.google.com ([2a00:79e0:2e7c:8:1aa0:6b6f:5f49:4726])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb842sm52559185eec.15.2026.12.08.10.58.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:58:11 -0800 (PST)
From: Douglas Anderson <dianders@chromium.org>
To: stable@vger.kernel.org
Cc: Douglas Anderson <dianders@chromium.org>,
	Rong Xu <xur@google.com>,
	Snehasish Kumar <snehasishk@google.com>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Han Wang <nesthanwang@google.com>,
	Yabin Cui <yabinc@google.com>,
	Nathan Chancellor <nathan@kernel.org>
Subject: [PATCH 6.18.y] kbuild: AutoFDO: Disable Profi (-fno-sample-profile-use-profi)
Date: Tue,  8 Dec 2026 10:57:55 -0800
Message-ID: <20261208185755.4151162-1-dianders@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <2026120846-skimpily-stapling-6169@gregkh>
References: <2026120846-skimpily-stapling-6169@gregkh>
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

Starting in Clang 21 (LLVM commit 2fc4a4a9d3a8 ("[Driver][SamplePGO]
Enable -fsample-profile-use-profi (#146795)") [1]), the Clang driver
automatically passes -mllvm -sample-profile-use-profi whenever
-fprofile-sample-use is specified, enabling LLVM's flow-based profile
inference algorithm (Profi) by default.

However, as Rong Xu noted [2], the kernel's AutoFDO implementation uses
flow-sensitive discriminators (FS-AFDO), and Profi has known issues with
FS-AFDO that degrade runtime performance compared to LLVM's original
profile propagation algorithm. In addition, Profi's min-cost max-flow
solver (applyFlowInference) can hit pathological compile times (30+
minutes or hangs) on certain kernel control-flow graphs when profiles
drift slightly or when combined with GCOV [3].

Pass -fno-sample-profile-use-profi to disable Profi and restore the
original profile propagation behavior that kernel AutoFDO was tested
with. Guard the flag with clang-min-version 210000 since it was
introduced in Clang 21 alongside the default change, whereas
CONFIG_AUTOFDO_CLANG supports Clang 17+. Note that cc-option cannot be
used to probe for the flag because cc-option invokes Clang with -Werror
but without -fprofile-sample-use, causing Clang to fail the probe with
-Werror,-Wunused-command-line-argument.

Although SampleProfileUseProfi currently defaults to false in the LLVM
backend and is only enabled by the Clang driver, explicitly pass
-Cllvm-args=-sample-profile-use-profi=false in RUSTFLAGS_AUTOFDO_CLANG
and --mllvm=-sample-profile-use-profi=false in KBUILD_LDFLAGS as well so
that C, Rust, and ThinLTO flags remain consistent even if rustc or LLVM
defaults change in the future. Unlike the Clang driver flag
-fno-sample-profile-use-profi (added in Clang 21), the underlying LLVM
-sample-profile-use-profi option was introduced in LLVM 14, which
predates the LLVM 17+ requirement of CONFIG_AUTOFDO_CLANG, so no version
checks are needed for the Rust or linker flags.

Cc: stable@vger.kernel.org
Fixes: 315ad8780a12 ("kbuild: Add AutoFDO support for Clang build")
Suggested-by: Rong Xu <xur@google.com>
Reviewed-by: Rong Xu <xur@google.com>
Reviewed-by: Snehasish Kumar <snehasishk@google.com>
Link: https://github.com/llvm/llvm-project/commit/2fc4a4a9d3a87a9e11c48ef25522aa17c2a71003 [1]
Link: https://lore.kernel.org/r/CAF1bQ=S52KWHopqxksctbBirFEr5Mz1dKKMAoWh-dqLHii3Nig@mail.gmail.com [2]
Link: https://github.com/ClangBuiltLinux/linux/issues/2188 [3]
Signed-off-by: Douglas Anderson <dianders@chromium.org>
Reviewed-by: Nick Desaulniers <ndesaulniers@google.com>
Reported-by: Han Wang <nesthanwang@google.com>
Reported-by: Yabin Cui <yabinc@google.com>
Link: https://patch.msgid.link/20261106113800.v2.1.I0b27923381ef34cc99cdf8b65fea2e1bafce6370@changeid
Signed-off-by: Nathan Chancellor <nathan@kernel.org>
(cherry picked from commit 3df238d7a9f5ac7d78115958fd7a36139f61ca34)
[dianders: Drop the RUSTFLAGS_AUTOFDO_CLANG change; not in 6.18]
Signed-off-by: Douglas Anderson <dianders@chromium.org>
---
 scripts/Makefile.autofdo | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/scripts/Makefile.autofdo b/scripts/Makefile.autofdo
index 0b14a05726ad..19864df44443 100644
--- a/scripts/Makefile.autofdo
+++ b/scripts/Makefile.autofdo
@@ -11,11 +11,13 @@ endif
 ifdef CLANG_AUTOFDO_PROFILE
   CFLAGS_AUTOFDO_CLANG += -fprofile-sample-use=$(CLANG_AUTOFDO_PROFILE) -ffunction-sections
   CFLAGS_AUTOFDO_CLANG += -fsplit-machine-functions
+  CFLAGS_AUTOFDO_CLANG += $(if $(call clang-min-version,210000),-fno-sample-profile-use-profi)
 endif
 
 ifdef CONFIG_LTO_CLANG_THIN
   ifdef CLANG_AUTOFDO_PROFILE
     KBUILD_LDFLAGS += --lto-sample-profile=$(CLANG_AUTOFDO_PROFILE)
+    KBUILD_LDFLAGS += --mllvm=-sample-profile-use-profi=false
   endif
   KBUILD_LDFLAGS += --mllvm=-enable-fs-discriminator=true --mllvm=-improved-fs-discriminator=true -plugin-opt=thinlto
   KBUILD_LDFLAGS += $(call ld-option,-plugin-opt=-function-splitting=all,-plugin-opt=-split-machine-functions)
-- 
2.56.1.987.g2ec0ab4260-goog

