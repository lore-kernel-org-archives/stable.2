Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798160341;
	b=1/oB/oUsS+MHqU/Abcus1FpQK79lf3BWjBg2Y8yr5/RQ+YImEaNtsjrdWhuM6G1I/Or7
	 C3ztAZtHt02yCAxhk/1hKx8Ew/l/5E/QlmmQQ9X9CQv1rT0hna2zkAePubdofYm9ia1P7
	 rIc1otcg2M3/SF+DytS7xYDN9Vc7KCQD4JDaSkvGh+OkHBU6B4/w/B6Ed71jllBTB6f+A
	 3wYT4NDd/gazWUEc9ZjSJ2EIkqMuHzw+lWbq2qx8E7YXjWefIKpzfGT1V173W/Aza+zGE
	 u/Dq9nSeyo6PTLNMEBBrpAkg510W92+0PU8FVeG5vvDiir18WKNYiqgO9/vtHQh5IcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798160341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lCVcwTMceMoYMUybILvcOt4/yqb9SsCpj5lZSeF9lwo=;
	b=Dl8H7ZF7FDRpm5QLwtc3IjsWeKX+UGhC9JRCocbIURSxNvhw7Y2HHTcErBOmM+HQTeM8
	 nY/kjR6pTUtWUd2qgfs41ByzWkfZp6yte3FnF4YyjuopHypEeF8341o17hLiAsuhIE5dn
	 vcKj0zxC447cPfyQ2ZQB/bbOb6nvNntaO0BI1M89WYLOgWKneLkVp73sVctjM4RZa9lnR
	 AI34dHyyTt6QyOwqI+9whGaTIP/57Nj03Eq45GppmeRe5s9/NGGSh630KgB2LcORlzdHz
	 sZuaRk+evFXnAZi1mQP0eKq8OJw51VKv3DVV2m+aO1FoisVR+If4DBdVoswD29wzUPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZZhDf1eq;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF5DF606A6AF
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 00:59:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF5DF606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZZhDf1eq
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdc862b885so30813325e9.2
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 16:59:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798160339; x=1798765139; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lCVcwTMceMoYMUybILvcOt4/yqb9SsCpj5lZSeF9lwo=;
        b=ZZhDf1eqGcJVME4bN6lYk+tygsn106GzFotE93edR11h+jr9cwTD9bVovsJIFgxFeq
         5BYvEDsiPRVy1fbXP+xF0dYX0gj7Z2iL06C7Hpnmejuu6nEztO/SoiL8KS6vVnX7Ymyu
         uU5u63uBPR4a73ka5rZNB4qvWZLzQjrQfGrUb1k3VxNrds1qgKRMykf48dhK7GZy7n7v
         F85nz0ylULCekSoNVXZpgsE13X2w/TKC0L9g1gwEknAxQqXCfGvLH7VKZXLybIZukLwt
         qVmZRnM/ekD/DyMcyVyNXIgeBb86BifchI6OpqfsM/egnL3M5tYUmUtfnO9BgS2irFIZ
         V0gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798160339; x=1798765139;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lCVcwTMceMoYMUybILvcOt4/yqb9SsCpj5lZSeF9lwo=;
        b=TpMdxi6NPSO9vXQrvgnX9oEv1zBuj9A3I4s7QNJ3DrJQwmhopaYL+1nzaUncQOkmKM
         6OMl8l9WykqUPmc39i4gmT7UCVKE1qpv9xbGVE9Xa4+tABBKUkmdPdkrn8VTHc+S1XND
         8a9TwrAKVHHgMePPIkfkAYIDBzqlQu09oMUxwOBuDrLtlrXJ8lqqOKZCjspf5jW1Gfrs
         D/fl6l9JLT4G48iGICwKF4WfBPdQxbj6np0gwrAR6VSFHNpCKCNGHsWBXPyUBCBfy1sQ
         Y8kSo7YlLOqkSYlPHWwWjL443QUJwiVZ1ptDu4HGT0gbqGSOu1ZEbDaWBCvABcfbDAmy
         sLLg==
X-Forwarded-Encrypted: i=1; AL+hErHtnuG2RYU8FNQHN8ftXVpjbq9t3dKpr7D3Q6gO3G40IY6z1bOa6BWKiG3kVyC1K/AYfxQNxHQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEaA4uJ1HWXo2MA6y3pJ2MNcuwlZJ/IW6g3XZl9plTWBWbYb0QY
	BJ0lVRgnWKkkc+HCQQqLC05G7GPYmBTjWgYvYiROPGlvRyGR8GCUaLZ0
X-Gm-Gg: AZFdTZcxTFQvaYjU7JnJrDxrCinKx9CnI5atbkjlex+rBtj3dZwAucVss8NCYrkDAFv
	8u+qX8/pmItF/Npo1gOcEAc0r0LUg7ASLRXKTmdnm7pPwZbTyu+0NbksI1J8WU4ZtKLh6B4OB45
	3lOBmKCMVOrzWBsdtlMV/sYOEa0KDl0J+27AtJaFife0sDJLJbhwJX0BTAiM0if1iv+ZkXUKiQg
	2ShdSMFobM9eR6yy1WW2nZHLG93svzM+totfxgZh8PqyatuW6qJjodSfWqXsU8Wnqq/mfVIms9+
	rLWSbOs2GL5QFljdwdLKJiaXaQhtpVG423ufePhP+bSiwR56dDcjjukmmyDC7U9n+9GPTUMqLyP
	1KzoW88LQPg8nWyjfGu01mSexj5qJohkRQ+qtThU4WVkGEINHl19h9egjNTd/ZD7ZVO/aBrOfLb
	qEKbVbZoB4Iy1E7CIJDwKeA3upQ9/W3dTpaECDwboIcbtE3wLUJiDauhaepDk4Xyun84jSPJd7y
	xe++wofXoNp/N3sRg0+IfjPa6NsBQyGVggQhQ0z11vVvogCT5MkovRaYIGn5gJppTy6MY2ICC3O
	Sx0ssWyhIhtlNn27G1K8onwtwoSjYrPKR8X2PskhXd6cyINU+0D/rbkvyoMUXenuwjVf5SGnwd+
	Ep2x4KTJLCroOeFVTN50lzWuiKPmgCcjj5YMD/OObNyxySKkE4EOs5FDfj8PNkbgb0gputZ59Ad
	+dCiWVc0N+ltRu01hBAflEU6USeXsEoRSD8m7doq9KaEPvWArxxzTv34cxQf1oUYTROMAEwcszg
	h4=
X-Received: by 2002:a05:600c:5704:b0:4bd:8348:62b1 with SMTP id 5b1f17b1804b1-4bdcf8aa300mr130769975e9.13.1798160339202;
        Thu, 24 Dec 2026 16:58:59 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-28cc-b446-46e9-8104.ipv6.o2.cz. [2a00:1028:8388:a84e:28cc:b446:46e9:8104])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm511480135e9.3.2026.12.24.16.58.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 16:58:58 -0800 (PST)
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
Subject: [PATCH v2 3/4] powerpc/barrier: Include asm/synch.h for LWSYNC
Date: Fri, 25 Dec 2026 01:58:53 +0100
Message-ID: <20261225005854.61216-4-pepe.schlehofer@gmail.com>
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

asm/synch.h tests __powerpc64__, which is not defined when the 32-bit
vDSO of a 64-bit kernel is built. With the include alone, that vDSO would
get sync instead of lwsync. Test CONFIG_PPC64 there, like commit
1f1676bb2dd5 ("powerpc/barrier: Use CONFIG_PPC64 for barrier selection")
did in asm/barrier.h. The code of 64-bit kernels stays the same.

With GCC, e500v1 and e500v2 still get a sync in these places, now with an
entry in the table of lwsync fixups like the other barriers. Other 32-bit
kernels now use the same instruction here as in their other barriers.

Fixes: ae3a197e3d0b ("Disintegrate asm/system.h for PowerPC")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/powerpc/include/asm/barrier.h | 1 +
 arch/powerpc/include/asm/synch.h   | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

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
diff --git a/arch/powerpc/include/asm/synch.h b/arch/powerpc/include/asm/synch.h
index d0e9765de..ef5b941de 100644
--- a/arch/powerpc/include/asm/synch.h
+++ b/arch/powerpc/include/asm/synch.h
@@ -46,7 +46,7 @@ static inline void ppc_after_tlbiel_barrier(void)
 }
 #endif /* __ASSEMBLER__ */
 
-#if defined(__powerpc64__)
+#if defined(CONFIG_PPC64)
 #    define LWSYNC	lwsync
 #elif defined(CONFIG_PPC_E500)
 #    define LWSYNC					\
-- 
2.54.0 (Apple Git-157)

