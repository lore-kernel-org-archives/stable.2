Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798145759;
	b=uv1iHbBbRiKagO9bDMpL82L1WRM2vVyenWsaYFd1MVIqgScmlVUNahVE8p+AYJgJ44fB
	 bg+9IIF6Oc7jaO7/CaU/dsqTDyvtLTq9iLOtKXKCz/wA7aZcGtiH/tj621VF/fGdRdvx4
	 AEXono1Cvzbatnn4KGkoonJA52gHGudvM61JBTVu1BbzPPXDRxSU9dbuLa7qHsYEKx72a
	 cigGlQM1PBr/NRyq9DUAXXI8stLCZgsjDwV6oBMoqo2oDVjuhAGk9ZRaYLwoNzCgd+D0Q
	 S7J+5E3dIAff/OPE5f8UF3MPq/gjNqmb6lMC0r65KVTjgDtGU/SLyschnLSEyql7eyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798145759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SzSWW+8cArooKh6rSEmZx/K8tP5XrHVLiTrj8D46XNI=;
	b=mwRxoQqcX6iKQD53z9IJLUJ3nWHMW4xjXWj52yntYTTslAz7vJPfKzav3suanqKwc7ca
	 5juEIwqAJZv/LYh0vG49kA/jfm0BYPF1eJjGsx1YKYr85I65fweGfo2rRZkvAxneeA9G9
	 LLeS5QyLDyEaoI1+FqUjG2aTL3tpZGu1mUiXsYVvZpQxMUcMRdGPB7j+P2h2BziVkBHQT
	 usRvHcyQ1fOs0rxLRKncNI3vFMQaSEsp10QQTlatii6Z+UN4h6Zb9cUtsiyq4aj6k8aam
	 g3ctiWeJKrQIXCvHoDcwedYqelbKKbJXE9TCRumNvL0F2/Pi1B5Hoh0f4ByDoy60tew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Io/19gvn";
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B7B6606A338
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 20:55:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B7B6606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Io/19gvn
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4f13ac1b5e1so1930020f8f.2
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 12:55:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798145758; x=1798750558; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SzSWW+8cArooKh6rSEmZx/K8tP5XrHVLiTrj8D46XNI=;
        b=Io/19gvntNzRnbD8BX9ax+WnZ6xHISkzNgWVLAyq2Tieg7GA9WQgoYekQ+d7Obx5wR
         zI/APEe9tBD/A4xkypnp3vw49msSuc7jHZ3SKKDj0jDSfEdz+BGKusFl1UB8nTEhMdOw
         liWWeoYg+yxAhOc6d0hT7DRyCUKrk8eO1Z2cGx1+qcguCD7ud6OzcddIcZ5+x4PUbeQL
         RXH4ZEcDuGuOourcE284mWoOMYVoHiqqjCnZcB4QsktuaFtS5aAmetFDKTwvJV/psjS/
         Jvuc20DrC1+Yz+JL4UoPAfLk3HpuvXRXYeYAwXec95nTWAJs8fccqFVhEzpfIjEfrbPG
         0XHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798145758; x=1798750558;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SzSWW+8cArooKh6rSEmZx/K8tP5XrHVLiTrj8D46XNI=;
        b=Tq12cpKontms43k0NhHWv159eTLu9UUApr1Vpvmy59/dlYUtsWvIT3yKn28tsZHhhi
         DDBGBgkuoLw8/BNpIKlqSD85lNqhGmfR8HkamRvq4o4D6kGkJRJQGKaHiJLWv8NTWvH+
         Cda8KehpKoxiR7cCGFLGV7/gP9yUas0HKUzv4Dzxbup9owCaIHcGR+7wBkS4dQB9KhKn
         RrQCZFsSnkOVAXmvMkEtHP6YTOh84DHbbtkxcWk8N+7jYMp57l5wmnTankBoU370Dayn
         QC12I2dt3azfr+ARUemvd+RSqdvpGiL+GRWWjy67IZKdkT5Pq9vi3jUcjtExqgVHC/PB
         6lrg==
X-Forwarded-Encrypted: i=1; AL+hErHJvH/yX3vbzz0ooDBZGakjWVvobdKqetHLAOXsSJxRl2/uNVC3pU+Ler3YAcC6pDq68Z4wisA=@vger.kernel.org
X-Gm-Message-State: AB4q+uELGBGQ21cjVG5sBoQ4w31kT72Bj5JY1WnN6H4YctJEvSanDKk8
	HHF+y6ckaMC5XFboWlZRpOtstv7gyGhp2pgNY9aBc4yqRBktpPui0+8+
X-Gm-Gg: AZFdTZeD2Woi7DFswPX4Z8cv3EhNC2oAECc1Nq2IAOk1xc2SQsgJ6fSOEPSGAUE5/nY
	hkMW3s+RIPAzf2DTUrxR0+arZh/6i1xKsO08iPjHTJZ25UUMEQRtUWGuMlAprGl7vEr4K1bkmYu
	kB/bzULoVuspqBlAWkYVxsIS1nEDXFYFB1zdNSATIMy2rVKN/4HPiwqFhd6PQwnyzjU4LmnCHmp
	0VQ0NtPCa5oKPKcMRPX/ViKjacMmm3PYFjQ3yc6KN831/tkTk+Lw5PQBDsgUFoPLZMvIWASFtg5
	OeCnloQ2OSl8ie+mFVLfn+cp3xB3PRtYVjrGWfUTnjgOThdhdDG5CauR9Zgvd+pzwtJL1UtQbTY
	egpaT2jJlCd2J63gEb+VizSA3LWdT8X+YgoMafUR1M5vHk8Xzpjb37/HCX9bathyJLe/VWlnIax
	VW/HllH9+EQn0i4RDZTRNVPSUylZvIaU7fuBQnkE5tKox4GsY/E8CvJxZ3Tzw5Ivmi82W7MVg60
	YXz8vdMN/V8J6f4grx3IfJ7wkVdxnN/+EH2IHFtze/WhHteO/ZQT69xAJGS0at+BPndLPfRrUs/
	HjTpSBFvPbdoO2V7AhzXNeRliMImChnBXwh5c6h3H1cG0PQOvqgAhhyxdhtKtdcfx2BTX/ugBPM
	3hlfhjkAFBsUTxBVh4Vt8rwmzjbw59K4tDGNkXkJ8uuOV3NRVwWedP9+Mmb9Cdso1zVnL8Jdav1
	np2Zn70U/Kqi2rXeMR8Bzg4sZjXuiUeOU/LCBDKX9O81WsLeGDpoaAuy0mF8eZesior/0yvwFiu
	6A=
X-Received: by 2002:a05:6000:2381:b0:4ef:855a:4eb2 with SMTP id ffacd0b85a97d-4effb7a5c47mr17610772f8f.2.1798145757724;
        Thu, 24 Dec 2026 12:55:57 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-28cc-b446-46e9-8104.ipv6.o2.cz. [2a00:1028:8388:a84e:28cc:b446:46e9:8104])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm19283151f8f.15.2026.12.24.12.55.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 12:55:57 -0800 (PST)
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
Subject: [PATCH 3/4] powerpc/barrier: Include asm/synch.h for LWSYNC
Date: Thu, 24 Dec 2026 21:55:51 +0100
Message-ID: <20261224205552.40369-4-pepe.schlehofer@gmail.com>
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

asm/barrier.h uses LWSYNC, but it does not include asm/synch.h, which
defines it. Before barrier.h was split off, asm/system.h got that header
through linux/kernel.h. When linux/list.h is included before
asm/synch.h, list_empty_careful() passes the word LWSYNC to the
assembler.

GNU as takes it as the name of an instruction, and for e500 it turns it
into sync, so this works with GCC. The LLVM assembler makes a real lwsync
of it. The e500v1 and e500v2 cores do not have that instruction, and a
kernel built with clang stops early in the boot on a P2020:

  Oops: Exception in kernel mode, sig: 4 [#1]

The instruction is in finish_swait(). QEMU executes lwsync on these
cores, so the crash does not show there.

With GCC, e500v1 and e500v2 still get a sync in these places, now with an
entry in the table of lwsync fixups like the other barriers. Other 32-bit
kernels now use the same instruction here as in their other barriers.

Fixes: ae3a197e3d0b ("Disintegrate asm/system.h for PowerPC")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/powerpc/include/asm/barrier.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/powerpc/include/asm/barrier.h b/arch/powerpc/include/asm/barrier.h
index 9d2f612cf..ec9a3719f 100644
--- a/arch/powerpc/include/asm/barrier.h
+++ b/arch/powerpc/include/asm/barrier.h
@@ -9,6 +9,7 @@
 
 #ifndef __ASSEMBLER__
 #include <asm/ppc-opcode.h>
+#include <asm/synch.h>
 #endif
 
 /*
-- 
2.54.0 (Apple Git-157)

