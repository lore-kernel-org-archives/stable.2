Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267776;
	b=dIYWsofp1vCVQ66cn2zkYsdt8w/tR5aFAyEmKJpnIgC8yS6ARYZGFc20j9Y6cSnHbN/q
	 JxLigtjcuEVfFJobXy9HlnfJzdaOsvWkgcBPLG/UqhhhvFTWCXLHXmfunOFZSrXlkqx4v
	 28OvnHaAvApB5NWtQA0uou6pDRxDbh4bbtjVfJmc2Vsb0f0fl8SuSw/AbaCfXIaaBT2zc
	 7mwy0QXeZ/lkRSLxNK6cCPlYsRLNqM5K70ofkjI1VzUaRUspDyR6IegYGjsCASt9+tsWs
	 ru92QCJowTJZzmCp6XQP0E/as6vQE1p6GIll0oEle8guS+dOg3DEw0CGBm5tFlr+ltQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=a29JgVlcn+7bGVOvK9cXgqxamfISLYMg8nCo6dWhotQ=;
	b=eHLQMFfquLFNo96gq+vqX9sawCVzc9Q50+SesI7TG0A7ml0WCe9z4VM+4pG+lVFJhtYM
	 WKN93sF/Z+NzNdU7g/04gcN2UyZUJBmj52FKHRrdUbQpYDC0QQ/z+s5U89nlqZ3j2FHOt
	 +qk3LQ//21OnSd714huIjUivuHO7sNBmIdgSdnnjaW6pamQ1sN/EIQ72qdC+pFSybHqPI
	 SpvrCFfiiCwg8XAKA+tuOXnRBAhGa1+HbNBaCIfe3FV87EZz2hjtSTewqubcQ1RREzW9I
	 d2X8Wp2rBoiWdULs4+9lD09epKKf7++UGKIx48EBtDr5y7M7DH9St1XF6gGzaN3iFuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MRh3ojFF;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F42C606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 17:02:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F42C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MRh3ojFF
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38a2dca7d39so939744eec.0
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 09:02:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797267776; x=1797872576; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a29JgVlcn+7bGVOvK9cXgqxamfISLYMg8nCo6dWhotQ=;
        b=MRh3ojFFNElpntZVMRl5DqI7Cdy3WCU1T7g1RJFkQvS0EjbsKJNG1F6/2kef60NdM3
         urv8p0a6Xh3TAhhtU4O0cAh7/px/G514gL/RSnyxypTk3b1XoQs7RMRFlJ4U8Ap5L6BW
         s8QR8iLXd3bODPxXUo2CuE6c9rHO4d7HCnnMJwuJYzlrVDvKg8/yooj0mBgU7HX5GM38
         ClEkAHzOBEmB+0Flc98czWinvzpXn129BOIPHaWR59jLvDEWu9dk5VDOnWn3RtLjx+mX
         gJlpJCctn8YEVp20o8bRRIlg7vsmzDnIF+0wiB9rcInlISMUEQVmwJjjZGUzHcHO53uC
         tZbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267776; x=1797872576;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=a29JgVlcn+7bGVOvK9cXgqxamfISLYMg8nCo6dWhotQ=;
        b=D2B3pZQriIJhyr39erA50/eVNRVst1IhMvst21kVBfK+5xQ3x3Hm2+H0StsTT+9eL8
         Berxm08E1+PFSVY++gzpB/nnOjlG3nhEsLGcsJ5qhyXcNCUMeUvdSO23qfCvEdmjvmO+
         6gwYbNNmIh9VhDvFTwpvUTLMlIMHRKFFgG/3Z0qGGPJ7WZQlce0tyC5zF7aOtySkgXcL
         SMHDS+Ai3zhPsZLbN3ozH8JRW3S7ITvk3ecs7Z9LnPqS0ztSVRS3Kw53DtApcNSZ+ukR
         aZ+eEdc1lOtYhDk5TgwwGQ+WlX1MHKafL23zJB8rj0PagWCIZH8a4RmH+i3O/72PBAMl
         WX6A==
X-Forwarded-Encrypted: i=1; AL+hErF0AyeP/ZiPoN6y0hXt0lfyog3FjEJbyFJ2owoiLkU8wVL9kAXkTVeGsHYvBTqjH7WzcQDFLdY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ktl56J4HeUbkCmynjCA6dwkqeGh0yBuX+CdW/jBeBIs1X84fY
	JwhCXG7021YowpfmcAcyqK+Z9iVLOhJ8nNlS2Bfq3Wg+R/s9e9EVUPNk
X-Gm-Gg: AZFdTZffp8QvYYnVyIqL3GI6C71nqJxanrDxXDYHsLvo8nokZybsM0LxP8dKbrmGiaY
	ftAsO8Ynw1rNYadk7gTtUGbXAQ9ufVyfKwhZSX2Zig+aMGilP9e+AlztJiCb/dinNe9Ww03D8nS
	y9PFIhLIT0W0AmwENdDTSBxneGv3Ud8ErclfuQYyLLHWRaZy2/g/iooAcOQlZaAbvRWgcB4OawX
	LOsNF4deJNJdHP+aB7R22gUPknTJhtcIk4N5uG7qEX/rnl7V9/qh+CDTPD3Vf+qKhPaod/ClfWm
	Sl3ZIiiIU3EUQy7VrUaJsR5Pa3IaaU98VFZRgia4t1f4vSyqjjxmfCpzV3QUbLwAQVlVqXALgsd
	fhpewWJdkNKoXSNc7pbq2A0kNXdpGa696N+nnxPqEiEciN6rnlIz6byeBKbZUJmN7eKcqBUpNvl
	TSmJKxP/c0WxsE3/rh9N4ocUokEVOGs0KoUqxo1WsVNs63O4qnRPXWytEaVfk6JMPmOnmkbVVPJ
	GOMmxaIhHMW+541TrX65hw1VnbVEDF3uA/Q9gitE6BI6B1WsV/jTH0EzWz+xbuR7Bkw1wQCLB/R
	Y8KfZm9sot3lkSxlo/aZ0g0=
X-Received: by 2002:a05:7300:f10a:b0:386:a8a1:9855 with SMTP id 5a478bee46e88-389fc803ae9mr7401655eec.1.1797267775247;
        Mon, 14 Dec 2026 09:02:55 -0800 (PST)
Received: from unix.. ([181.229.23.179])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm29795295eec.26.2026.12.14.09.02.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:02:54 -0800 (PST)
From: =?UTF-8?q?Iv=C3=A1n=20Ezequiel=20Rodriguez?= <ivanrwcm25@gmail.com>
To: linux-riscv@lists.infradead.org
Cc: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Deepak Gupta <debug@rivosinc.com>,
	Zong Li <zong.li@sifive.com>,
	Jisheng Zhang <jszhang@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4 0/2] riscv: release shadow stack on failed fork
Date: Mon, 14 Dec 2026 14:02:48 -0300
Message-ID: <20261214170250.341275-1-ivanrwcm25@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RISC-V half of v3. The arm64 half landed (078e122f3bf0). Catalin said
this part should go through the riscv tree.

copy_thread() maps a CLONE_VM shadow stack. A later failure calls
exit_thread(), which riscv does not implement, so the VMA stays in the
parent's mm. The args->fn path (io_uring, vhost) inherits that base
and vm_munmap()s the parent's shadow stack on worker exit.

Zong Li sent the worker half and dropped it in favor of this series.
The only difference is set_active_shstk(p, 0). shstk_release() unmaps
from the base, so a zero base is enough.

v3: https://lore.kernel.org/linux-riscv/20261028154315.1272705-1-ivanrwcm25@gmail.com/

Iván Ezequiel Rodriguez (2):
  riscv/shstk: release shadow stack on failed fork
  selftests/riscv: shadow stack must not leak on a failed clone3

 arch/riscv/Kconfig                            |   1 +
 arch/riscv/kernel/process.c                   |   9 +
 tools/testing/selftests/riscv/cfi/Makefile    |   5 +-
 .../selftests/riscv/cfi/shstk-clone-pidfd.c   | 173 ++++++++++++++++++
 4 files changed, 187 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/riscv/cfi/shstk-clone-pidfd.c

-- 
2.43.0

