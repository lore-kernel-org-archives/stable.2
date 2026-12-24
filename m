Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798145760;
	b=wwHqLfUmOD/zIvoXjvrydoVXEFWJRI1POjnI1FcEW304AADxIUMXe/UL6AzSUBVgoiAM
	 sCusrErmZdQUaCI2B24Uziev4FHRhUKZ51n6PvHuXshgKumlptfsDMcfraNki1h8jXbLn
	 E95YmrKSBU9bDk9I0yXQoFTWJqWeIJolAL/+sRjKuHoSZCAPHt/PP2ktwQ6nPRbKta6ma
	 TmEVhZfGcMCV4yh3XLUAZrIs/wzYlzVTvpfsLv5DtSafEwsWHDsMS2GS5R1ZBqulcbCNl
	 S+75OeYuFLF5iFbgHoUhUUEWjESzvJ7ScneZJGLmNEFCVsAei8qJLge6y0F48Vk1i4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798145760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1gIIl0NjvFo2x1crf1+pTFhrkEz2iYDVVFp+jhILhGQ=;
	b=an0oqebhxLV2vdIt7M8GTXyrDoZcRaLsMmRJB1m3HlaZv0cR38Wy66HV6bS29ADPazn2
	 8+0FkgJgVNcSbYFX3EsJsSbYndiHEyeqIxV4Zy3LQEy2ew/4KdW9g7ajsFdWhS3g+8AqG
	 xxzQcOZuxQMWkG9uXZMpjwOpro9a09ziHnaSDAYsYc4oUEQWl+hVaX1r5ha3d8PPeBnHP
	 J/FRaTahqs5NSY36xQ1X+bil+krAEBZmqjX9hlXQMqvGh2iJnPL9L1Y8F+mtvs26KDvbm
	 Kgw2v4Neo5duNy8JccYA9xOLZuvqDu98M9ytE2ztJYLoMEWsBWsQo21Xywdrg9zaPrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BmyNKgKG;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 368D7606A6A8
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 20:56:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 368D7606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BmyNKgKG
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so18710785e9.3
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 12:56:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798145759; x=1798750559; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1gIIl0NjvFo2x1crf1+pTFhrkEz2iYDVVFp+jhILhGQ=;
        b=BmyNKgKGBbs9SzXkhGvFIU6kPgwMVlOXOcd7gAFPAEits7JE5JFcDBxZJ0xt6vsIhz
         RnLxXiKG4FsJs8sxVWc5HfxpK2E/chgans8WBJPA+nDQ0mayzl4rpPWAtNuc5sqR9MYs
         7JAr/uDiazMY/5V8bg8ATnU4H3XUbPlBaxV63UTFWrzqkLVx3Ha8MeCXaUb5z+W13PDr
         68PaYUC6sL5Ikbxk5eq7sO8J8H5QoHgHo292O8AVI0twaqGYWtel/Tt059aJJxHBiYv3
         d5VDFyu80D04uzQliANd1hyLc+Steii4LgqRqtt8FerPqwgR4h5HDkT8gIA/iaFAJG/2
         70hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798145759; x=1798750559;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1gIIl0NjvFo2x1crf1+pTFhrkEz2iYDVVFp+jhILhGQ=;
        b=dVEN9Gabp2j12ZfFLauiM5MJA5p0dz93em3ni7l0lSEa9ZMN+/YuJ6lcTEL3AzlPXt
         pbUovXtmS3SOT+jgCBGhl20klN9stOgm7YYy1gaBZwPJd8ostsZVJ8sBKYhVn/nMWovF
         2lahKSxeKs1Gh/C62yREOqinfZ55xw3LIuYp5KiMb1q+QeST3GfW1iL1XT+j4F6xHg5Y
         ClbGISEHCgt5O8MT4CDfKwhD3VCBqfuSYXaBjkWXVXviG5bVpWUDNT74F1Vn/KSJTtTm
         PDVZBC4w9Adtei9iWyIy1IBv090tNlyZQQUf2m5DfrKOxXItDVNxe8FEOTtGRqV3OaRN
         RBGw==
X-Forwarded-Encrypted: i=1; AL+hErHqRlmsW3vMY8+Bh7iNUgnB++qGG1lNVT3bYimm14RAi7cbtqohrIzQ/3wRBM6axkUnGJev4Uo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpbzVjbFur0zK6+0FeKfn83tPsR8+KHg/ofwaQ45O2EK5cspY5
	hGsUq57Kf6YV9ecAOyWOuULEz4TXjZ9y33pz3zB8LyvGfBdYdxvGylb4
X-Gm-Gg: AZFdTZelp0pq9B/3wCnL3w4XbKFlKjMKEyJcC6OeXu9EI5eJmW2920I4ORJe4GWVVWv
	KHSORb/iSNHPnvtXSR+FRaNPKnSMMQccls23cp0RzYZC7JN8Fn7nCSW0Rhryea/n8erxRVLJpDt
	gcUyvDk2VOhbmkAViJqSkqBztFUAxG0dZ1861mblTNwAs6h76B2i13AUS8xDdlnFLyvGtaOq7P9
	H4lnDGZbxvlWzd+GlaAlYAbtNMaxvXwFxPqcV9jzDsuIez2RFUkEjCg1ruU+cv//AthzLUB7KZ8
	tsdlj/GvcObm9Zk8Ikob7RLVr+QD5xbUISRkS7H/um/qzxnfCKLQb4II3VcpywO7Ic2uKq2hPh+
	PwEGzHtwt35hq25HV1xThVNLP2+z6j2CsxBYaotyYa+ni8fnC3gRpg4Z1UjVH/nfGCe+rIDzQ9w
	Gez/PoK/+ZrYH8BDoqT2dVqav8BVnjW8wxcF1KwI6Vl7G3zO80Nmcz8WfTKXLckX7sYHij9AFvC
	2VGd4/sDOQtOAwnxqKkDgLIUzawNMbJyjtQ1qRDo7HlPzrYFSJCkgvpsou9oZ33S0qYFz1YCIiR
	Ven/XHpf4AWxdlvAODc/UNM9rXbyzWsIYqfxI+nhFHUZa2n3bNSaViil9UfuM9HWdL6vASJ4Uc7
	ZDCZdqfHO/UyPt0WQ8wC5SpDV4urQT5m/vh3FQGKDnQ0oVfCCW9nNYw8Hh8YiAU+chzEnNfn5eY
	sFtMAid35m+wDWE53Z2APNczRGdOE2b3J3YLKArQVN1GrWIwhExTcdmFXAoRCB70SPMzH5ETTm1
	UC75VZSQ3MexeLE7lUKOoBk
X-Received: by 2002:a05:600c:620c:b0:4bc:39f8:eae4 with SMTP id 5b1f17b1804b1-4bdcf8e49ffmr189708795e9.30.1798145758581;
        Thu, 24 Dec 2026 12:55:58 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-28cc-b446-46e9-8104.ipv6.o2.cz. [2a00:1028:8388:a84e:28cc:b446:46e9:8104])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm19283151f8f.15.2026.12.24.12.55.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 12:55:58 -0800 (PST)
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
Subject: [PATCH 4/4] powerpc/module_32: Set the type and the flags of the .plt sections
Date: Thu, 24 Dec 2026 21:55:52 +0100
Message-ID: <20261224205552.40369-5-pepe.schlehofer@gmail.com>
In-Reply-To: <20261224205552.40369-1-pepe.schlehofer@gmail.com>
References: <20261224205552.40369-1-pepe.schlehofer@gmail.com>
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

