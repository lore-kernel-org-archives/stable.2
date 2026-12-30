Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636989;
	b=3bTjQ2celTUqHp88e+i3eHdQCvCKT+Iee4ltj6CQTiP1HE0ssVk7rBM9tphAJuSGzCKj
	 cjDUN6mlFWeULWk3x/ATWpnbc0hCoMzIok+jCGceKLLt/IYV8FAW3odNJNfYsKwWoxeYf
	 ibdmXgZ2u+ks4LyfwesLE1vpVInO+Pkpgo+pRhPBIxdnDmDHxH19zFNHiCqbbuJ7DCkzY
	 pnak7ciWHhu0D9OLatZ44FcE2NkyebPXKZy36+luw2nCPcBe60LUwwZVxv7DvccE35xCG
	 cbSzbiD3nX29KzfJxLG9oz2yCeqjVpUZfKv+nEMxho0mhBPtMqe2+Mq9H3hxicDLp+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=v+t4c0MOm/0aHrDU1IlEsbIxo83tKi8vhKGr3DYo9n0=;
	b=SEUJZ0AcvNkSwI7EG9P4AjJuqU5pp1rUioCKNQSu/31k0Z6joNeGCxtEyXFXaFLBP/MD
	 0bgbn09tQVJ4md5EP6AHsk2LOyxPa+XQk1h9mj/19n0A6rRvezso7cMcD6stAxv/VERGJ
	 Mj1Bqz3zDHx91/qDZZHIr/fOG7aTzVilHfHhYisOQh6cFAmd84JlYh7t2HzhMe8xCMxMD
	 c6Cx5JAXuhAYOU73XJPvVUMcQFMdH31WZzxMh/Fb13ynLB8ihYji4lyGAqDqw/tVHMRS9
	 O+cGcGbNQloLRKfJmiMJY/154TOb/pGoVbFoAgOKAtowez5ymu3PT964eOfqmnXNN3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QGZ4y8SH;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E051C606A335
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 13:23:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E051C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QGZ4y8SH
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3bc45398fbdso2645860a91.3
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 05:23:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798636988; x=1799241788; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=v+t4c0MOm/0aHrDU1IlEsbIxo83tKi8vhKGr3DYo9n0=;
        b=QGZ4y8SHadvRDLYiDRgSrTjomTtW+MZl8bAqyGzlJHifnuhXypLy76rmLAG3kgHOnl
         wnOrJaDRChGR1u3BWxi04sabj60D8goMh5ap55igQhPVNA77Gsx3J5te0Y5yjCrdF7jH
         JE7FqjjkcUgTa1YU7bEc2ghppy2/n2+MyAGIsXzulCt9FdJ1WMxdN+9FD2FoR056x4P6
         y420lNWq7z/hQ2bwXGIzq6dFwIiDbRz86GZzbgyfvzCZjaKynf1cchSk3umGhLvzuIt6
         ZPm72QfY+qVwNBDlytSn3mc7ScTxoimaLyUVY8KNWSz3U3RaBPcu8TLekc1PuhojmSdn
         1aKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798636988; x=1799241788;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v+t4c0MOm/0aHrDU1IlEsbIxo83tKi8vhKGr3DYo9n0=;
        b=i5fFLoEHhXe+F8XvzT0bIscGtJ99JQPNldulXU88LUKcQPAp/GQHgOLUWqQ6v9Elvx
         AFXQhMnZs7ME8BFjriMGQxNxr4WF2XSWOdTpl42y4xd+6ZiqIHrpvHtIz223lbKkue1H
         M81O3rrhYXH/Gjj0N0p4DjE3sUIL6Xvh2Hzedf/rJcOODytfqLvxDJrKAw2eWWgL3/R/
         +5odkVPAEy/uR1rFx1pu30fgh5NJ/JdSUkpU6d7mn0Nilp5tD5cgg34t11xEFyGxfVAO
         S462A70t6P6CSatqPJffbhcPiS354UMkWAxde6K83rOs/e9wQ4Mh/DFXa+Ts/gR5kuDE
         CZdg==
X-Forwarded-Encrypted: i=1; AL+hErFtxjAG5AQDasNQ9R5q13cr45KlsWWmBepxjuO8clqz37SvoL4wPZqJcU6PCyIOqdktsL4YmAg=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/UbSsRORdOq0XJBiDdiD5LwXaDQmxTUzBI36pvASv9dn0gb6r
	+8hzT01o8OFy00qSnWgc9T7WSiODq1Rj/ygwkChJXe8YMfAZQIvchoBU
X-Gm-Gg: AZFdTZdzimIOrPo/wbJ2ArSB1zlorkz8CDvhCoan1Y3TC7ngm4iDyZL+lNxwzZoMggw
	UQBoWti1tDRG2d7m2axEkbb+pFXOyfUMoohVE1wSUWTBErhK1GrB/R9p/1Y5oYH/9iRLcSlJ+qb
	o2v1W86UPuvuRmadY5IVSta905IZiO8I/JHmn35rkoxHYBgMoQH3XpH/m0511+cqF8N5z69bxOn
	DCPVfxDw+VRTH7FAoAaNTJBvxvN1J0xXnCaufAwA53Qia+pe7jTzqqWttCPQ5jgRr1RCu5KDlBv
	yyocjp0MAXGf2mT3kCuvjOmO9Y319d0rsbkAnmsOa4e4RqLdwosI6y/dwf2UFC1+1wEzDOMjZvh
	7b6qBxGC4mvBecIjHeJ8fXR71CUE1Olk6VywACQs7k4bYLXeQFCtWmmlhca83CAWw0Wya+IRf72
	Wf4t5TjLtX0Bz+tiW0KKsBRs1U3OY282zNR4LNNsV/mc2OMPXRskjFsvgjlhqZIbAe+0Ueakhx3
	BfH4sLCQ+T88ljf/S++lZP/zZoHcjoSd+oKrkTQ7sDL6LiPEKCKinaT71jNvBsrCJCau+kc6MGn
	omUhnLn9ZWDf71YFabkhzTRfxyCayRnCmM2j28jSE+gMVTYhwutU2r7nSeXjMkAImGYdVt2jCol
	r3n6GUMgBIFA=
X-Received: by 2002:a17:90b:4a4e:b0:3bc:4920:aaa2 with SMTP id 98e67ed59e1d1-3bc4920ac6amr11387275a91.40.1798636987969;
        Wed, 30 Dec 2026 05:23:07 -0800 (PST)
Received: from ustb520lab-MS-7E07.. ([123.124.147.27])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d363218sm23769259a12.29.2026.12.30.05.23.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:23:07 -0800 (PST)
From: Jiaming Zhang <r772577952@gmail.com>
To: x86@kernel.org,
	Alexander Potapenko <glider@google.com>,
	kasan-dev@googlegroups.com
Cc: Marco Elver <elver@google.com>,
	linux-kernel@vger.kernel.org,
	Jiaming Zhang <r772577952@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] x86/kmsan: double kernel stack sizes under KMSAN
Date: Wed, 30 Dec 2026 21:23:02 +0800
Message-ID: <20261230132302.3225836-1-r772577952@gmail.com>
X-Mailer: git-send-email 2.43.0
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

On x86_64, arch/x86/include/asm/page_64_types.h doubles the thread,
exception, and IRQ stack sizes when CONFIG_KASAN is enabled, but leaves
them at their default sizes under CONFIG_KMSAN.

KMSAN instrumentation expands stack frames with shadow/origin metadata
and runtime helper calls, so some paths may overflow the default thread
stack and trigger a "corrupted stack end" panic.

Define KMSAN_STACK_ORDER to 1 when CONFIG_KMSAN is enabled and include
it in THREAD_SIZE_ORDER, EXCEPTION_STACK_ORDER, and IRQ_STACK_ORDER.
This doubles the x86_64 stacks to 32 KiB / 16 KiB / 32 KiB as done for
KASAN. CONFIG_KMSAN and CONFIG_KASAN are mutually exclusive, so the two
orders cannot stack.

Fixes: 4ca8cc8d1bbe ("x86: kmsan: enable KMSAN builds for x86")
Cc: stable@vger.kernel.org
Signed-off-by: Jiaming Zhang <r772577952@gmail.com>
---
This patch fixes "kernel panic: corrupted stack end in
exit_to_user_mode_loop", which was found by our modified
syzkaller. The reproducer, kernel console output, and
kernel config file are available at Google Drive:
https://drive.google.com/drive/folders/1e9C8CJPhAHog2yzrehStEPcyEvfgZpF-?usp=sharing

 arch/x86/include/asm/page_64_types.h | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/arch/x86/include/asm/page_64_types.h b/arch/x86/include/asm/page_64_types.h
index 7400dab373fe..355c1b0a1d73 100644
--- a/arch/x86/include/asm/page_64_types.h
+++ b/arch/x86/include/asm/page_64_types.h
@@ -12,13 +12,19 @@
 #define KASAN_STACK_ORDER 0
 #endif
 
-#define THREAD_SIZE_ORDER	(2 + KASAN_STACK_ORDER)
+#ifdef CONFIG_KMSAN
+#define KMSAN_STACK_ORDER 1
+#else
+#define KMSAN_STACK_ORDER 0
+#endif
+
+#define THREAD_SIZE_ORDER	(2 + KASAN_STACK_ORDER + KMSAN_STACK_ORDER)
 #define THREAD_SIZE  (PAGE_SIZE << THREAD_SIZE_ORDER)
 
-#define EXCEPTION_STACK_ORDER (1 + KASAN_STACK_ORDER)
+#define EXCEPTION_STACK_ORDER (1 + KASAN_STACK_ORDER + KMSAN_STACK_ORDER)
 #define EXCEPTION_STKSZ (PAGE_SIZE << EXCEPTION_STACK_ORDER)
 
-#define IRQ_STACK_ORDER (2 + KASAN_STACK_ORDER)
+#define IRQ_STACK_ORDER (2 + KASAN_STACK_ORDER + KMSAN_STACK_ORDER)
 #define IRQ_STACK_SIZE (PAGE_SIZE << IRQ_STACK_ORDER)
 
 /*

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.43.0

