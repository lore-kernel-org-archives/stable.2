Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798145758;
	b=3fmHyHlUD7pl2a6w3IXdUB12G5wOGKhbbe3xILJjX/P5VpRoswMi99B1+drQhramjEUX
	 wEqNl3eRAToyiwNNNtkMMNPJAlbNw1BOmDnhxlzcud0ealNJfoR9/rO7LEPL85iZ+/hkO
	 oUcxLD7bTRsgTN5+1+KnumwVinmtjbdwr5wk9Lvn1OcRM6O+uYWhpPh4pQOtVKMoPVq0v
	 Py1zM/iH2h0I7MGDT3Fd53+Ymcqe0cbwiaB/uywVfijtfVrtjd7DbMtBkYe3CGncNKPBL
	 ohLIrZxNXevJXMr3KBArncdMhginkqLvSkHLWwvfl1Jn+6V1xLMxiNWqNkUwblF4+gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798145758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ef8kUIlmHIKwQ9ElpQtF9rF2nkkEI2DZ5DqY3mHnChY=;
	b=Q3cu21o0aDYuzwrCIAW9i2MHnqWqX72jgpsxiT7W7DNm5HWi83j3D/4x/y6apGy1f64g
	 K6KIg/A0+uRxl9MHsINiieVVVdxJFUFBsBIcpUNWF8s1wNAaMEQNZPV5CcIc0HT7REz6Q
	 K8/GMW84HdNz6Ru4JeCrJRt4zlwyZe3HzT3Rc8p7+/HM8nZKMEyYjTp2XrAgUfU5/oFDk
	 nqELI0hPLXZJBnpoVSBLh9V+52qnFrX+iq2I364ZuUpnlAybST3z5AYFBVRU/jDkU7vgf
	 QCym0+2P/lSMwL1BpCl/fSXaIptM5/pBCCxUzmb2FcLM2/u4hauNcTzIsMJl09MAXvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GdtFRjXn;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAEA6606A334
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 20:55:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAEA6606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GdtFRjXn
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4f156d4b91cso107639f8f.3
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 12:55:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798145756; x=1798750556; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ef8kUIlmHIKwQ9ElpQtF9rF2nkkEI2DZ5DqY3mHnChY=;
        b=GdtFRjXnVBz2TKXXzyol6TtNMfhiE9kyjxtzhRzpqmWys4gOL28oGPr/VuS4LxzKWN
         MgIYU6Rvlk95zamVyfZ/vVSfptmpWEtkrIEuGMtSVUqu1H80WJ7AzfsKfCsFc5m6uYzK
         KHxkxnljPpeVfsKVENeTqBkFZP2rcZg7ghFWRfUwpbmexxd+Tb9h4AsoLv68tuzioGPm
         G8ySnLpTXRsXK29CniphSOna8yPHNUb5ln4Lw9u0Y5AzmnMk9CjYCXBm+NwUayZE/B1K
         083BBM6TZJ2v8HJeVN7oDexAfmWL2y/DgpWVsZTq5kvZOX1F8OtqjxNaIGiISHffVfRy
         W7bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798145756; x=1798750556;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ef8kUIlmHIKwQ9ElpQtF9rF2nkkEI2DZ5DqY3mHnChY=;
        b=KnbEro+FWHZ+IEuacXoi9fESxGxsWgs5Vk4O7/TGYWuUwW8fpypc1l7DyOw9gD7MvJ
         wa7QF1hLCch8A77mDsQr04+FYjKCC8ne5ZQh7wndbQ7+LFj4eoC3oI+HqmAyJP1t8c2d
         fVK/Kekb/TeibGEBUE/bq4HfW6Nq3uy0lx3sxu7HrMgAma/vup1SRYJtZneQwzaC+8Ay
         nQttKYlXIGUagga993Rw4ZZ+F4xSXZZLwXa2w07LqCXJCMnLYHUb/1VP5qrcwST49Eln
         VafK+3O4bBQwTOofol2uiBi0Ix3D+Wtn7iOe2HiZfCVNDXHTznJuLg/ehHYQxvShIzjV
         F7cQ==
X-Forwarded-Encrypted: i=1; AL+hErGZxXYZyHNr1EEkQbcw9uuupoZgTH7/GZ7MoVnVcDtHb22glwlYsJKh4J3UoxoMgvZX+wba/p8=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3d3ZoPkf1YsY+dYOzaLFQbCWTENFfADYR7sE9IfmNi0qWDsKR
	OM4MotG5jSqtG9Lbc+7dkKvqM9ES/4NtT9gFl1GZhgaBjblh8lmBafr8
X-Gm-Gg: AZFdTZfGbA1wknVwKGQ/tNrpBJcruq0HygkqCbjVmYyAIE4L59yA92hIEPzmCCW484/
	utk0zgyHUmk+f+C24uo41NmwMtGA4d6MWGkFhNx44x+ovyp8YJi2jZfAtks5KkwsRyDeOFq1BQh
	jveUPKzTx4YGtqCSWkhrySaRM+NJt9YC5YYcg1NXGsGDi38cDn75ZXKDc4XGheI2QTytEa08S2J
	xvViuUObQVMjxC9CnUKzlDpDEVZmllftKhVFLVJVtYdF3s+brjOi4QhYjJ3lG8G/LwLI1RCcj+e
	uevpciks2eO5YjKV/OAlAedCrbrg47w57pZJQ1l6XgXTh6fALPYEOpYdfZtmvSuPkT7gaal+lm/
	XkEoI16OiiICx8HyisnRVFy/n4cYiJNSvGYI1FkfwH9/rETNNUsyLFM71AlE0293TKiIOm0tqsC
	YPwDdUb5h80yanda8rrxvMhqPU2kdfn/5Pgze7Gbem9d4QgovIpCdYhKgrlBdz4/EcVG81S9Wa9
	zeedsjhI7niQT6UPC1PoCGufFe07E0d/Pe5mcBgt2z7QxGkU4dU0NbwoeTsXo06dBJNGEUs0e8w
	Pcvd3ZILUUUnpOxlcIbf3V0uXv+WWiYZj8DCyUX5+g1fVdZ3MoLspf7gUnP0PIouoUAR+3Ky7l2
	r9GTuzmqgnnvdzfaWZg5++Upcj08N9rUZLj+bYpRL2TohNZ2tt6mdL2Jo4Ptmmz4kY8Duj0seVy
	lhjJdoSmK/c8jPoPBvs1xADwZgWURQV0ZFGDLmbjVMOXigWnXE7r+VehBzrhDJkqiIqh+dFqfdy
	go=
X-Received: by 2002:a05:6000:2886:b0:4f1:515c:6e8b with SMTP id ffacd0b85a97d-4f1515c7304mr4457252f8f.41.1798145755965;
        Thu, 24 Dec 2026 12:55:55 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-28cc-b446-46e9-8104.ipv6.o2.cz. [2a00:1028:8388:a84e:28cc:b446:46e9:8104])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm19283151f8f.15.2026.12.24.12.55.55
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 12:55:55 -0800 (PST)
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
Subject: [PATCH 1/4] powerpc/85xx: Use -mcpu=8548 to build for e500 cores
Date: Thu, 24 Dec 2026 21:55:49 +0100
Message-ID: <20261224205552.40369-2-pepe.schlehofer@gmail.com>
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

Since commit 45f7091aac35 ("powerpc/64: Set default CPU in Kconfig"),
clang stops with an error when it builds a kernel for e500v1 and e500v2
cores, because it does not know the 8540 CPU:

  error: unknown target CPU '8540'

Commit 4b10306e9845 ("powerpc: Disable CPU unknown by CLANG when
CC_IS_CLANG") took care of the other unknown names, but missed this one.

Both compilers know 8548 and clang maps it to its e500 model, so use that
name. The 8540 has an e500v1 core and the 8548 an e500v2 core, which adds
double precision floating point. This does not affect the kernel, which
is built with -msoft-float and does not let the compiler use SPE
instructions. With mpc85xx_smp_defconfig, GCC 8.4 and 16.2 generate the
same code for both names in arch/powerpc, kernel, mm and lib.

Change the prompt too, because the option covers both cores.

Fixes: 45f7091aac35 ("powerpc/64: Set default CPU in Kconfig")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/powerpc/platforms/Kconfig.cputype | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/powerpc/platforms/Kconfig.cputype b/arch/powerpc/platforms/Kconfig.cputype
index f0adbf7ec..0b566f2e9 100644
--- a/arch/powerpc/platforms/Kconfig.cputype
+++ b/arch/powerpc/platforms/Kconfig.cputype
@@ -222,7 +222,7 @@ config G4_CPU
 	select ALTIVEC
 
 config E500_CPU
-	bool "e500 (8540)"
+	bool "e500 (e500v1 and e500v2)"
 	depends on PPC_85xx && !PPC_E500MC
 
 config E500MC_CPU
@@ -259,7 +259,7 @@ config TARGET_CPU
 	default "e300c2" if E300C2_CPU
 	default "e300c3" if E300C3_CPU
 	default "G4" if G4_CPU
-	default "8540" if E500_CPU
+	default "8548" if E500_CPU
 	default "e500mc" if E500MC_CPU
 	default "powerpc" if POWERPC_CPU
 
-- 
2.54.0 (Apple Git-157)

