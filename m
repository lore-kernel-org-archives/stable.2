Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798583844;
	b=FS3J+4cvBOiUV2Fcp+gQqyLMpe1rTtPcPBZ/vFVvWIi+V2Lv2tHE9KaJ2m2cqNKeo7zs
	 ShDQzJAtwFeCOQgwN0RfLJ1uEzV+I0YegJbzn7q/5F0XIOdhX7Rhv65PIMVyYwxV4JPtZ
	 ARB0DMWuV37TFdhXzdeePxH1BXk4ucgCnnl+966Kax1JamolwWGVS3MEZcKEwcYuB6Z3/
	 R/9HP7jVjGabh7wi74jMGlNqMrf4GFCdh7F+cQT00M/WyZrxD5+RgPUsYIUotKLCnLvNt
	 AdypLMMu/ISva09cWTiLwTImbiMmagZiU3onkO23M2D4/WCydY1X81AX8pGffr2tDCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798583844;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zaIYCg8ft+DUtLpDczGSKWiVNgZ4oLUSps7TXqilhDM=;
	b=zJXCdjqnnYKG0bDVlSmBLe1OCE1ADeawY0beDJuPIxG284EnaS/c4rbSNTRv2qCfPp67
	 FxOMQ7W9pmDbqoFLQ0zRbBgkgfuo62uVJ9BnCtgYS/Ok4BxV9hN2t/IF8MXbYhfTb/uR+
	 skoSsHEsOvyjRVCxPKXw4j4+mn9+yrq9iZ3wzIWQcTIoDLl568DgcLvL65L8fR74stxs9
	 xwuT+QAsgpm3WIYFDPH7TsRwqvOGOECtbOxQmxBwXB1gkVCm3KPI+/MpdihH188D9Xn5P
	 hsCGGsY0jP3fmGriT28laQHguPLk+sWUJeqZdwQaRb28hnfq6xlc88An11t7m9RNY8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BTpnNs56;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9DFC606A683
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 22:37:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9DFC606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BTpnNs56
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5552e47aa3so883054266b.3
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 14:37:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798583842; x=1799188642; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zaIYCg8ft+DUtLpDczGSKWiVNgZ4oLUSps7TXqilhDM=;
        b=BTpnNs56qcHsYte45wQ1UiKp6JP/MrLZOi2FqAGxaFJY7TUwfla0BWQRRrOS/nHPLp
         RP4eKK/lDAZqrKfRCM50/5WTDKV+vd1iI7k0JT9BSz6owAEYP7ZoraF+HePyMTc1aNek
         CQT71fz7poFSyiC/bZLdW/iwWSloUaPhgtu2vCQonvzsACsVWzXexNyx45nYlTNDh3Ue
         UjXzUPTOoeRG8nhSsoR0OZtt9b0ZTJmxeXIWbYfua1sqn9lTMtrFX0gDM8Z1e2Gz4ZKa
         XPcbJ73G0yrQjT81T7UvKAk4I7EZc5xs+//BlFCmqJzh6GR/cMaw8lkiytAHfYQaHU4O
         WmWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798583842; x=1799188642;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zaIYCg8ft+DUtLpDczGSKWiVNgZ4oLUSps7TXqilhDM=;
        b=K4/wak5Ppx2V1Uhz74JCM6n52avhBtzPhPwlw+Pw9BK+b4jBNjlKUBhGuEVLHIpaN6
         ljrrTsOithB2O5ZLIsuPv49ngbgyWfh9GKtRhRq1mjA+AwUtUp4tpKcPFx74iz8grAfs
         VBfF51zMr/SYQy5tEzQBexdEGpaI9Gfq+/57F1gakvbfaOtUdWSCpf/S8/jedl9D/tfA
         rNop1A65zfmi+ChBKgP6IrbI9/xLDX4xI2hwyIAwUwiGjHx7dEFXlF4/G95wiI89atU0
         wsheX0uWE8akz34qHpzE0F1feeyatIDPz1RzM+MPPZnmfK6NzayBaBm3n5dcjFt9JNHD
         c2Gg==
X-Forwarded-Encrypted: i=1; AL+hErGcNM7ZJFufaySclJ/rkJOfPPw+Cff1B+DXA+1dOnrO7uBK9o7CM34h9iuhkfCynzm+H821Ah0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhs9Yh0KPdTSrSfJiENJE9q4sHwjuSNvfHqlSnI3SFVw5qNsuC
	sZggf7AIXnpps+Gx6zSEG2aTxfKLblUyrd0ThvfHgNtHQns6QivxOSXb
X-Gm-Gg: AZFdTZcAu2O1GHwzNsL0Eoqwq8mLu7VRHEeV1HKADlH1206nrZUkBnCAN6POlMK/Mqv
	o5OwkwBEttBrwTY5+HnhEODjR3R7J77PvkcRtNDm9lYxN5HhlOZkYQLRoYp2yDdHcSSl4I6gQ82
	xGge++jg7aWHjWqOrRfBOj438VYLzEyv91pd/JIQfWWjVq/DocA9ZY/+udKgCfql+Y0EZOg2vkj
	ysYS7c76x3gA9pYIHbuBuQUpbL3Vz+SynNeBvm9xU0uJxtiUEgkoROMNuRmcfrjO+OQHnlKPug/
	BU5yERpMZh5ldsPg6AYKgj3GMKk/VmNJSdExj3cut0dcPNLDcQUdREvocPjh05PUGe/YyjbbI+a
	PjYK12KPbaYE1fay1Qy7px3r3FNMHzjheYnOZfW+1G3Yxy4nnF3YgOfKYWn1IMohKhva+L63ACt
	zjqopCTB1lICgSciyWi2CrXS++IC7I1iARC9WhNH95a5wD+dLzbh8hoouy3ja5bzsQEZMrEsPaP
	lsG6ZUDDArVNlruP8caucjB4zS5EUtgWbSN3G1oyCdalHOc9pRkaKCrUV84HMTKsDfUNdU84dLI
	tY6Vve9p84Hcde5uIPOmMNUsCytE7kI7+TuV1xTh3x0wFYatLt3dgzSjK7h4Y1D4sabXUM+v0D+
	hqHJnJjVQ96/zM+NQyxPrsRhYsgRTv0v+c0SYPJOLYKd7c2iv7mJnxF2hSGbaLWS9mkKkWNZfkK
	eZYtp+uhvEd0+de0IBCQTYCtwxUlVnfV35TmyNybg8
X-Received: by 2002:a17:907:608a:b0:c56:b19:435b with SMTP id a640c23a62f3a-c59ea947585mr1565059366b.46.1798583841969;
        Tue, 29 Dec 2026 14:37:21 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ec4fsm919004166b.74.2026.12.29.14.37.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:37:21 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	johan.almbladh@anyfinetworks.com,
	paulburton@kernel.org,
	tsbogend@alpha.franken.de
Cc: martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	bpf@vger.kernel.org,
	linux-mips@vger.kernel.org,
	Utku Erol <utkuerol71@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH bpf 1/2] bpf, mips: Fix 64-bit shifts by the same register on MIPS32
Date: Wed, 30 Dec 2026 01:37:13 +0300
Message-Id: <20261229223714.1655609-2-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229223714.1655609-1-utkuerol71@gmail.com>
References: <20261229223714.1655609-1-utkuerol71@gmail.com>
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

emit_shift_r64() writes the low word of dst before the last use of the
shift count. When dst and src are the same register and the count is less
than 32, the count is overwritten and the high word is shifted by a wrong
amount. For example, r1 >>= r1 with r1 = 0xffffffff80000001 gives
0xffffffffc0000000 instead of 0x7fffffffc0000000.

Copy the count to a temporary register in that case.

Found using my test setup and fixed with AI assistance (Claude).
Tested by comparing the JIT with the interpreter under qemu-system-mipsel
(malta, 24Kf) with BPF_JIT_ALWAYS_ON=n: 55 test cases gave a different
result than the interpreter before, and none after.

Fixes: eb63cfcd2ee8 ("mips, bpf: Add eBPF JIT for 32-bit MIPS")
Cc: stable@vger.kernel.org
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
 arch/mips/net/bpf_jit_comp32.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/mips/net/bpf_jit_comp32.c b/arch/mips/net/bpf_jit_comp32.c
index 01f1fec7d9b7..49b74c28b93a 100644
--- a/arch/mips/net/bpf_jit_comp32.c
+++ b/arch/mips/net/bpf_jit_comp32.c
@@ -433,6 +433,12 @@ static void emit_shift_r64(struct jit_context *ctx,
 	u8 t1 = MIPS_R_T8;
 	u8 t2 = MIPS_R_T9;
 
+	/* lo(dst) is written before the last use of src */
+	if (src == lo(dst)) {
+		emit(ctx, move, MIPS_R_T6, src);
+		src = MIPS_R_T6;
+	}
+
 	emit(ctx, andi, t1, src, 32);              /* t1 = src & 32          */
 	emit(ctx, beqz, t1, 16);                   /* PC += 16 if t1 == 0    */
 	emit(ctx, nor, t2, src, MIPS_R_ZERO);      /* t2 = ~src (delay slot) */
-- 
2.34.1

