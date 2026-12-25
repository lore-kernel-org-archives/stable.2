Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798160341;
	b=uLL35lXTfuOQcTUog/7fN0senIGsOMQ99yJREOZces0qxBzZIidW8JtrCKUSnU4e885/
	 7qNZ5O4HCJR4M1dVmEwriaDUjpR3jH993AMm3hRBzPFAqVt0d1ueaB9IuVqmI7G7twTfp
	 I+T7/Udt/DWNeFtL3kDE1S3gxRHkEX9DZ5wHH7NAyjwi2h5OH8n/0tISpkz4III0kv8Pb
	 NZUu70VJqKpJntkdIkJym84cnFvYMs636CFQ1DEthL/F84+r70ZX4/K2xbhZSOm2pysik
	 vT+M+zMWdjFD1N9R3dGleeH5BEL1pPpfvNsYGUMy7XSyzYp++vHJy6SwXWJWIYe3JVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798160341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1gIIl0NjvFo2x1crf1+pTFhrkEz2iYDVVFp+jhILhGQ=;
	b=erQGlhmow8b/7KEPRpjHjhfog7PpKFDfGHCR+c7HSWQErdcBYpUft5Bdx0GenzUm5gwx
	 0imcyTACsPMVQa9kLyOMu5Y9nHUNWtkmyeaS+XU01fOhSwPDo55CJ6Sqcadd0ZSlOncfb
	 Q1jvRDy0/LAzUHElmQpphZe1zQZXdXqVVD5i9VK2V+KUzcNfSVuoaJE6oNEBEWwVst71Y
	 7AUyI7rSdFfeTFlgDP0Sa8uRxFrypF7ng9Ep27t7EnXzela9PfomSM0eVYI1Cg4VtdjCz
	 2GXRulPeLfCsbudWL3zV83EkPC1NnklRAlD6wCBukvbQTowRIaO8CLEWR3wTcFa0qGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XDvzDB5C;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A1C4606A6BE
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 00:59:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A1C4606A6BE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XDvzDB5C
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so17008035e9.1
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 16:59:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798160340; x=1798765140; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1gIIl0NjvFo2x1crf1+pTFhrkEz2iYDVVFp+jhILhGQ=;
        b=XDvzDB5CgpHTUjWJqIST2yNGBMAUQ9fIztoqHSFJeEWCXEyfkANaWe0Jy5BCBqGAGr
         ycoNvuzSjezr7OYYKCOT1z353uW3NYWiBEZAnx6SvZaKUr3faLGf9XWNa0X8LZZskb15
         hY/tSf8ekL2cw/ZefuwHV2lG69rcpAeonwZoo5mV20gy6L56dyYVn8///csr944qa2LQ
         5XpDwLP+KbXl2xHqjVEwh9BUoa5c8D0wsdXekgIcONDmXp4GRrTFfznUinVa4L2sxJwQ
         wGLyMmJfh7aFPKi+f45vECrZ59hNx3fsL1CsxRicKJuM6+65j4QjpMErQedzGLxkATtC
         FNxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798160340; x=1798765140;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1gIIl0NjvFo2x1crf1+pTFhrkEz2iYDVVFp+jhILhGQ=;
        b=rdzy0J6zUUd678xoPim4dG3f//iqRekAQkum0WfgjYeNnKwVaKxGorVhwoOGdwtlGI
         S30ojpTImygGpuYCPdF5GIT0lUEn9dLOTMsQJOS3DTCbVht84Ooa04FnvCAMneDr8miP
         rta80qvKvzUeFfasm54peP4xlclxaML8MLXuOI2oyRqoAdC+YTHgb2f2VneN0vIixMdM
         /RiwoHv201tS7oQawlboJeHRugZ6cye9CDljVnXOohWVpETXL6N40C4sly4cq/BA6+7r
         injIVmKRuFFE9WyflqE218/Rw1SVnUFAFwq0+vsKx22UsZFlJ8FRVg3O2YFHDdUYApmL
         KwYg==
X-Forwarded-Encrypted: i=1; AL+hErFjDoA2UYRUUMXpDj/rjkWWIOtGkcBRrYWRy1irpvSdTJXSDXv4rDk9UT/J6CWvXaKP7U5MeIo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHI+D47A/+HIK4MDZ8QPPpeEmUsie5AEVGyWELOD6lB3PyQrmOg
	VVjQeKI2M/gl3NS3NnQDQcFsAMKs0L14oOk8KpYXWZ1EUQuZjicP4MfG
X-Gm-Gg: AZFdTZf27x1+uBQibEeUALU0EVOBF2RaLAT3OiuOUZAGskaIZGr+bn88O9m/XaxMBoG
	A981PZ11KIHckXDEGKkrbz+TX/nV4a5pMgkOmBOtFTIh6tHE1lgLMLmKIQT48UsVWgGhkn37Bp9
	5x6WSMK2TtKCgjFkwXAaQG+5CPX2b/Ej2j+gg0K9fhRfDZxshq4m1GJ6zOXgG9GunrA8RTDI0pU
	wv3deySSEDt9L1s81sRmlzTcsUFmtQbtuLErQNKt8Ym75NpP+NbBRMrGD5nqMB3/M0xAoGOHtS8
	pndz3ylT4GgumZETDtHA9hnwbBAu/va+vHaOrKV9utthKdbvPiHtmARaW/Lg/TDWoHEo+Q+8xGB
	K0xvPM/QNPyqrOkl5cj/mGRfinLwxdzLUy1OWPdAg5XjBHQS/dKqbtN46nPnJnZl/R8lWgyaDL3
	sg0XsqCWXw4OdW5uun2wx5+6hYI+rEE5SF0g4NQnhVKwgYOXzoAzJsM/JaZoVAuDlwNSzgLpf+d
	/JJDbKCwX0wSK8+o30kIQ2eIwa8ekVyFmd2o7WzLp1/eb2B1Squn90Opw0cd290RWNGy0iqhu8G
	n9cZuWHbxdTDJxSwjAboow6PuojNGhv7tUADSWgYvjJfUuJsqdjT1JBHtzp1xfKjXKKBIU652HT
	T+C2/HH8vi+26HgRJQj4kW5qdPQugfL4Jr2Y+FmY2Eh2mXmShQjgwC7z3Xt9Kb6e+3hLSWCvMfc
	X8nRrlZ0NNpyhsmG7QMJbMUAgAhfpF62gKv+mOCVSlv5Z+feyRh7w5zyZBA2MwfTgmUNEG1uBIo
	4Q=
X-Received: by 2002:a05:600c:c83:b0:4bc:38f2:701d with SMTP id 5b1f17b1804b1-4bdcf8a0cddmr179540655e9.12.1798160339987;
        Thu, 24 Dec 2026 16:58:59 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-28cc-b446-46e9-8104.ipv6.o2.cz. [2a00:1028:8388:a84e:28cc:b446:46e9:8104])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm511480135e9.3.2026.12.24.16.58.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 16:58:59 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Anatolij Gustschin <agust@denx.de>,
	David Howells <dhowells@redhat.com>,
	Scott Wood <oss@buserror.net>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	linuxppc-dev@lists.ozlabs.org,
	kvm@vger.kernel.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 4/4] powerpc/module_32: Set the type and the flags of the .plt sections
Date: Fri, 25 Dec 2026 01:58:54 +0100
Message-ID: <20261225005854.61216-5-pepe.schlehofer@gmail.com>
In-Reply-To: <20261225005854.61216-1-pepe.schlehofer@gmail.com>
References: <20261225005854.61216-1-pepe.schlehofer@gmail.com>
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

The module loader expects two empty sections for its trampolines in a
module, .plt and .init.plt, and sets only their size. ld.lld has its own
.plt section on 32-bit PowerPC, a writable table of addresses, and merges
it into the one of the module:

  ld.bfd: .plt  NOBITS    AX
  ld.lld: .plt  PROGBITS  WAX

With CONFIG_STRICT_MODULE_RWX no module can be loaded then:

  nfnetlink: section .plt (index 7) has invalid WRITE|EXEC flags

Without it, the loader copies data from the file into the table instead
of leaving it empty, and do_plt_call() can write new entries past its
end.

Set the type and the flags too, like arm, arm64, loongarch and riscv do.

Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/powerpc/kernel/module_32.c | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/arch/powerpc/kernel/module_32.c b/arch/powerpc/kernel/module_32.c
index 61152deff..d367460a9 100644
--- a/arch/powerpc/kernel/module_32.c
+++ b/arch/powerpc/kernel/module_32.c
@@ -125,6 +125,7 @@ int module_frob_arch_sections(Elf32_Ehdr *hdr,
 			      char *secstrings,
 			      struct module *me)
 {
+	Elf32_Shdr *plt;
 	unsigned int i;
 
 	/* Find .plt and .init.plt sections */
@@ -139,11 +140,20 @@ int module_frob_arch_sections(Elf32_Ehdr *hdr,
 		return -ENOEXEC;
 	}
 
-	/* Override their sizes */
-	sechdrs[me->arch.core_plt_section].sh_size
-		= get_plt_size(hdr, sechdrs, secstrings, 0);
-	sechdrs[me->arch.init_plt_section].sh_size
-		= get_plt_size(hdr, sechdrs, secstrings, 1);
+	/*
+	 * Override their sizes. ld.lld merges its own writable .plt into the
+	 * one of the module, so set the type and the flags too.
+	 */
+	plt = &sechdrs[me->arch.core_plt_section];
+	plt->sh_type = SHT_NOBITS;
+	plt->sh_flags = SHF_EXECINSTR | SHF_ALLOC;
+	plt->sh_size = get_plt_size(hdr, sechdrs, secstrings, 0);
+
+	plt = &sechdrs[me->arch.init_plt_section];
+	plt->sh_type = SHT_NOBITS;
+	plt->sh_flags = SHF_EXECINSTR | SHF_ALLOC;
+	plt->sh_size = get_plt_size(hdr, sechdrs, secstrings, 1);
+
 	return 0;
 }
 
-- 
2.54.0 (Apple Git-157)

