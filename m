Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755654;
	b=GlcGkdFYzK9r3mU+8BtXEFKxpjpw9icwZUusvvc+1LbGTukSHS4UD7A+487LctDi20OE
	 s+v8N4fLZk93h3ZsMupuZcpYztpsRTKGIwveyl4uk6+zJ3hsp7yVHYxf9PNU2jlJG7yrT
	 P56/N8lU1vDgq0sSrH0UX2kd2a2LVCetqRR3ZyiUii9MRmp3KKH2UFJcLUn3fHMr33N3U
	 cVnCviyaDT0/bMiIeBzRREb6Yr6H0GPi871cV/fJSoaB+F5shLXcdtpIxtpuYVkueuGND
	 IJ+HvM/9PHPrxSQkfrjsvpMDdBqPrBa1tYCdapBU+TMsiga7ftORR4gA7oOhBchJyeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6meNRCeQ5Ea0LdE2mu81uB0ziMpWlmkmEqABdANoT1E=;
	b=s6cOV8ljc4xDknLgbazhsefMbDXk8S7ZmG5povGLvg4G84IdutyW2bu0BUWwGil/GU0U
	 BDewErqsaj9Aj1s4EgIpPqTQhJKgKM7dOiyimSOVksYgikVIXhEVkFZAga8+oyag/yS4K
	 7o6qRfU3oB7GKC5RfmiJzoVVrbcOdj9Ih7bkTdOar8sS1zxveKvgKu6X3g8vkMFZZOmo7
	 R2VQBQPeDBSsezALioEWTulabFBjzLtM8XFY9c4mh3l0+F/okiyzVkY/5o90xyJ6PiVV5
	 VFzJqqgqh4EDLl72cvnszulcjTBMSr1jM7UpIQ15hrnngdfbOzXDiOBH9FBXNgua2gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=PoDcUT3p;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBAFF606A32F
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 18:47:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBAFF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=PoDcUT3p
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-389b2887035so54587eec.1
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 10:47:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796755653; x=1797360453; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6meNRCeQ5Ea0LdE2mu81uB0ziMpWlmkmEqABdANoT1E=;
        b=PoDcUT3pti1+S9OjSyglbsIhg450Ucav2jarg0A5vyW2Vi6TGeVxQbAx9JPOdjMFi1
         fzxFQRn3AZ+T62+ASmVbL0jBqRE5I/Ik3CJPkYsnCsLM9TJ2ZecCPCrLs6Q8Solt6TZk
         /RoXjEJMG5gVaw6TKXISujrlhVGCftnJexf60=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796755653; x=1797360453;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6meNRCeQ5Ea0LdE2mu81uB0ziMpWlmkmEqABdANoT1E=;
        b=HUFi9ikxZVjmZ0qeIgFxafCVRssLydozbtqPn2wuAJj/RZcAMm1FBz8Aj/2K8ja383
         5wqq3QL33VVQsyy+6msAblhKnZzxG1A41kaJwY7/E1VtVVzvXj0QDP3r4Fg84eqvhJRT
         juLoOhiApPldFO+zqF2U5EK2YFOc8LSlKz5Ah3TKju5m6Wreb2bqhT4vQvjPylcYKlSc
         wNkeIvCi30kZN8CdG6Bfd6nG4zoYJfyGuiftHCrVHgL623lk0GE5hMx3zsyW/yeQU0uX
         CK/pxmg1Dx4H3GvYlBJcTGlNw+HxxL/ZFE8jbkGugrrS4gZljugBdulho9/fhXEiKCAQ
         fwgA==
X-Gm-Message-State: AB4q+uHzNM/yMJefh2vZjH4xJ9PevVlogmqEJVUeHvfoDHdnnteXBPwd
	9yavA/vxXwEeH40Cn6fooZI9lECAMsaryHkAldd0dGL8Ue4HLi/jBfjT6+g55afdit7wMcUshYT
	Y1+NJuzqH
X-Gm-Gg: AZFdTZfQBFiK9S43zjt0fV8MqE5vqdaEaXI90qsQk6apb9dtSzsVGmgC4/DHkec0Al4
	jlF7WBS4M1RDmcL0lAhT5YGZNA6ljICmacEtutoF7Y+DcUYibMKAIlFKCLnJvrE6OaBswx63KgJ
	jNCIsmsS47r/uoa1e/3i+iZfZpUqGoyYtBmis4Nk44pHx3CODaNLPcnGtZHblAL/nV6aiT/dnjB
	fzX7Zicz5j3MG+ndkrFbehq75ONJQkX6UvBqNBZLSOU0rzShjKdHGJNDBqDOzVVFxMbnGnebYAg
	ywpN2W0TV/SIaiDdrs8ZVs6397Wbn7yvlxTLcfYJTeLuB4L+Zd8N+ZJUp47MPavJvqvc7vbDeqL
	0FT2+Bndxw0hXwi0MCW2u4Gw4/MvZyWvFIBd4l+b4lqEZALZ2CGC/iFpKUvL4waPGtAjgyJ9Fi0
	q/fTRJPPXxYWW1XOegc5Et1T/LMnm51Auui8nAPnxKKnG6wi2KPBdz6mKXA2nfNK0RtELu949ar
	WaThsIiMvzbl8imnEeBcQlvaNYeTiRHU+GC56coZyRUiC1SSuvr9tY+hZJCCHsrTvgXvI/O5lHI
	w/2eXnpiAD9f8rSdiFEeEopZQXTHXhpY8p0RlAGw+y9qwdBJReoJS/oxw7XHcVmmBPEyXL2LFcS
	3NO3HSJr6ZVJE6mU=
X-Received: by 2002:a05:693c:88d1:20b0:383:1bfc:f1c0 with SMTP id 5a478bee46e88-389bc5c9809mr308508eec.32.1796755652792;
        Tue, 08 Dec 2026 10:47:32 -0800 (PST)
Received: from dianders.sjc.corp.google.com ([2a00:79e0:2e7c:8:1aa0:6b6f:5f49:4726])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875221a4a3sm56082575eec.24.2026.12.08.10.47.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:47:32 -0800 (PST)
From: Douglas Anderson <dianders@chromium.org>
To: stable@vger.kernel.org
Cc: Douglas Anderson <dianders@chromium.org>,
	Rong Xu <xur@google.com>,
	Snehasish Kumar <snehasishk@google.com>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Han Wang <nesthanwang@google.com>,
	Yabin Cui <yabinc@google.com>,
	Nathan Chancellor <nathan@kernel.org>
Subject: [PATCH 7.3.y] kbuild: AutoFDO: Disable Profi (-fno-sample-profile-use-profi)
Date: Tue,  8 Dec 2026 10:47:07 -0800
Message-ID: <20261208184707.4096647-1-dianders@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <2026120845-doable-leotard-1e4c@gregkh>
References: <2026120845-doable-leotard-1e4c@gregkh>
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
Signed-off-by: Douglas Anderson <dianders@chromium.org>
---
 scripts/Makefile.autofdo | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/scripts/Makefile.autofdo b/scripts/Makefile.autofdo
index 32c18df237f1..f5312711883f 100644
--- a/scripts/Makefile.autofdo
+++ b/scripts/Makefile.autofdo
@@ -13,13 +13,16 @@ endif
 ifdef CLANG_AUTOFDO_PROFILE
   CFLAGS_AUTOFDO_CLANG += -fprofile-sample-use=$(CLANG_AUTOFDO_PROFILE) -ffunction-sections
   CFLAGS_AUTOFDO_CLANG += -fsplit-machine-functions
+  CFLAGS_AUTOFDO_CLANG += $(if $(call clang-min-version,210000),-fno-sample-profile-use-profi)
   RUSTFLAGS_AUTOFDO_CLANG += $(if $(call rustc-min-version,110000),-Cprofile-sample-use,-Zprofile-sample-use)=$(CLANG_AUTOFDO_PROFILE) -Zfunction-sections=y
   RUSTFLAGS_AUTOFDO_CLANG += -Cllvm-args=-split-machine-functions
+  RUSTFLAGS_AUTOFDO_CLANG += -Cllvm-args=-sample-profile-use-profi=false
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

