Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617559;
	b=tgBHTlFZg2Oc8fbJIcUUUB/bJf0QAO3VTVQI/K9gfXyL2PVwL4HoKJPbfST0QFzOoG+W
	 ku0nKlKpo2296sGUeCHea7/hAD167ounemDyxe5yDlgWo/hdCjDXhG+yNE0RyTCRCpkRB
	 JYDssvSyuqBnEx8+7ywvtlcoi672vAOE4LC0sYkqy/dPmZ+ad6iLmNztz19tuWfltyfRJ
	 Hz3TekMpdhwIcmej03t6b+aSRlI1a8Upgvzg0zfzdslTPnycUOcOy+BIVdPOZsKKXlwb+
	 PZKiahsJg5d3Za8ICf2bGJQYnm0T0gTZ4Iss3bJbJ9dQUqHTLk8wOUuSikdGBzC6dbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tcTTEdm30AoUHmO5tDxvaBFFvRldcsyLjYxAsnaGuFE=;
	b=iDcZF6n0PDWZtI02E+UdPWFuQlI2mU3t4WYm9XKAhAZCRQ8vqhfBi1hfKVQEjok+vZmv
	 Mh7wTUyjs9Tlk7X7txB4pmLh5z2gDrw+cVpbAqDGI3tD6+sPML9CDrlCgMEcAJv76b4Xp
	 MQepFLzb5yxYdoMqnumYbRIvZZAKThZ8koplxVfaK7RLDPJLxDp8O6nUiM4/iibTwdRVq
	 nMFjzTjjJAzPz+Va3mp5dKe6uhf2GPgdi4x+AjK7yL/X/zsKIP7OBZJpdbPlPigWudI1E
	 QuG1xZyXLOGYIF2IG/B+c/5FpAUgw1EsMp6qxnB5lo6HLXfOsx1jEJ96egrkqBqKf/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="f+/aUl8S";
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8A36606A686
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 07:59:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8A36606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f+/aUl8S
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ef5f92842eso5004413f8f.3
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 23:59:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798617557; x=1799222357; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tcTTEdm30AoUHmO5tDxvaBFFvRldcsyLjYxAsnaGuFE=;
        b=f+/aUl8SCYcIufXN/BqWLE+wKhu/eWRb//Hbys5rjYaOAYyvsMWKB7uWC/mvhGPOrc
         oNSuNUl0hS+U1brTOEnAB0fgl6X0gN//xvTQ8kfHhTwvdhhnmgY0KAlxaN6247h2+VPz
         QN8KT/Bj8sujsUxw76alqffN/lHsAnN/63CMXiG39F/M7mMO7DXksS2bPEaeCaR0wl+Y
         1icL53SQcxE4R9vaMn7McSG7FpoVP8SmWS709pSCDj7bm1J2JuIuD6kJPoYb2iy3QzqM
         B+5Ttot/6zhJxEz81NOMSN4e0TKmfUHOhhN290u4a5rMnOCxrse0TGcJj5xJC68CxzFa
         65zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798617557; x=1799222357;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tcTTEdm30AoUHmO5tDxvaBFFvRldcsyLjYxAsnaGuFE=;
        b=STjkMSLR96hlIeveKkcdybJyn0SQeAFIp/crlzWMW59G8ZhovXjTUtSuJTuygRet2h
         +5KKncJEer1poM9Y4dey+9C07c3KrNP3O5OXP+JrSNOQtUjOBuwQWGdSxEduUUMAdCir
         iiocb2KBVxBLeixYxGjSIltFh8E48eNCODJkEYNWDy/jxPMH58+0RS8gaxTXx33biLP1
         6kWxHDd4XX/rFftmioCHvaoeBQ+7vRcN8x1Ghq4qJLxoieTByg3oFkPdpHu1t33u9/6e
         c1UoHZC+pwIu7E0JQ7i43jmDG7kaPXDwRI5lMSeWFrhDsscayy7cneuALyqL4FMBTJi5
         zZ+w==
X-Forwarded-Encrypted: i=1; AL+hErHCRPJ/EHwqOFgPmJrOcIf/Y1PtDHXcsWrljmwwUfLkBirRZgrmCT8cNptwzjFFyW7WhQRXvMk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMHTKAJC66qludLIRfmFpufe/CY5Ed6lPCYpRcPL4+IUzLzthN
	t3skcncdk+iymAa57wuaFt947z7vGgyBsFqBWOzESNvwIeJvEk9gNtUK
X-Gm-Gg: AZFdTZfmVQkhpGY/Ey5mK7hMylc2hRdZrtwpbMl53qZHjCpXYdb1tzAyvGEixsuwZdk
	qNrCq77MgvHHkQcLIOqHHWfS9RjSRdK5QyrqcrE5wk9a0YuaXTl/3jwRV15BI5cnJgrk6wmwQB2
	b9DWR8UzkDpY6/sJhu2SHHb+772SpcMyjfVl3VQ92wWLfTS+oKaz66NH3Zqg9FSCvXw8fJ8A5Yw
	4YEZOnrEaBUPvvQTdf4cRiNDVe3iP9xFitOgF/3/0D7G0hnXXB65CUyoMfYYVv1gWFIdpgGvfS8
	TVHhEKwauoHrEKDeHaIkYxPeUGoHXhNd8yI1zRKRTKIAMLh944iUz2t2mir4Vq26P6eLEUF3DS3
	JM8XwWMHENTMJ7CYT9VgNGeJG8ZN/Le6SGMN2DQq5XI+h+Dud1XaTo4xUlGrCCre6pWtXhJ29m1
	KFSp4HSlO9JImfqT1LStTDXDV0LoF0a+GJnoegR/qFi92vPuNY/zuITOBBZws7GjF0pGiQoBjkH
	MuX8TrZReiPo2bU/DJMjXNjkmVo3Iroh7GW1Peiso9iPYoEuHvrtUBWNPywOQ8IhRr8eDANpEHc
	ZulIN8WFK3T//igN5vK1rQ4xtYtYuAZ0bkH+eqtw4blUqI4de4hALV2sQ/I7FDXksaSsJSQL7Dn
	ZcI6vXIokl5Yr4gtyQpNc63coCa0KbDlWccNvBx9wPyGOSSY6HD7WQTM6fq8fTbv7nlK7XcMaZh
	z1qnUAfhwEFOVLBJmSbikrs6LqTTcRY4sxKxFI/q9kmqlhld4CPUhMVVkBfImYMxkEnMwHp5q32
	DU=
X-Received: by 2002:a5d:5f50:0:b0:4f1:5aa4:2c51 with SMTP id ffacd0b85a97d-4f15aa42f23mr22663889f8f.42.1798617557238;
        Tue, 29 Dec 2026 23:59:17 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-e431-c441-f47f-61a6.ipv6.o2.cz. [2a00:1028:8388:a84e:e431:c441:f47f:61a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef8425c812sm62188600f8f.24.2026.12.29.23.59.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 23:59:17 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>
Cc: Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Will Deacon <will@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Boqun Feng <boqun@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Gary Guo <gary@garyguo.net>,
	WANG Rui <wangrui@loongson.cn>,
	Jiaxun Yang <jiaxun.yang@flygoat.com>,
	loongarch@lists.linux.dev,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/2] LoongArch: Sign extend the compare value in 32-bit cmpxchg()
Date: Wed, 30 Dec 2026 08:59:13 +0100
Message-ID: <20261230075914.58767-2-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261230075914.58767-1-pepe.schlehofer@gmail.com>
References: <20261230075914.58767-1-pepe.schlehofer@gmail.com>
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

ll.w sign extends the loaded value and bne compares the whole registers.
But the compiler does not have to sign extend a 32-bit argument of an
inline asm. Neither GCC 16 nor Clang 23 does it when the value is
truncated from a 64-bit register. When the upper half of the register
contains something else, cmpxchg() does not store the new value although
both values are the same. It still returns the old value, so the caller
thinks that it worked.

This happens in the BPF interpreter of a kernel built with Clang. A 32-bit
BPF_CMPXCHG never stores the new value there when the old one has the
highest bit set and the upper half of the register is zero.

Sign extend the value explicitly, as RISC-V does since commit 1898300abf35
("riscv/atomic: Do proper sign extension also for unsigned in
arch_cmpxchg").

Fixes: 5b0b14e550a0 ("LoongArch: Add atomic/locking headers")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/loongarch/include/asm/cmpxchg.h | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/arch/loongarch/include/asm/cmpxchg.h b/arch/loongarch/include/asm/cmpxchg.h
index 909f9274fe71..ca082c64c8df 100644
--- a/arch/loongarch/include/asm/cmpxchg.h
+++ b/arch/loongarch/include/asm/cmpxchg.h
@@ -195,8 +195,12 @@ __cmpxchg(volatile void *ptr, unsigned long old, unsigned long new, unsigned int
 		return __cmpxchg_small(ptr, old, new, size);
 
 	case 4:
+		/*
+		 * ll.w sign extends the value and bne compares the whole
+		 * registers, so old needs to be sign extended too.
+		 */
 		return __cmpxchg_asm("ll.w", "sc.w", (volatile u32 *)ptr,
-				     (u32)old, new);
+				     (long)(s32)old, new);
 
 	case 8:
 		return __cmpxchg_asm("ll.d", "sc.d", (volatile u64 *)ptr,
-- 
2.54.0 (Apple Git-157)

