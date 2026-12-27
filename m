Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798384936;
	b=O1pazSapMDK23FPeULlqzrPOHhy3IKsCwcUSdE3ucgAnHJtdqa1A+U5aETleIrncIllr
	 09CgR9sFDLzFggS5rGqJyMGhPk+J3fmmzlry4mmPiWdgtJegjqlltK6nPOWsBdpQKmh8F
	 adVxyfDIKKuVXYQg2auTdWPzUo3rEVIE/tjcZV7NFaMfeFqeF62YARqrDQZ4uRL7qxIj1
	 27vm8DJU0spqkwkMCJv0aR1pz+uhGPYG0xthuMvcKlZAC1HpDudkei0B7WDC4vK0dn02t
	 KAgZtwJi7pSJsEL3lD56zRh6bOiXpmiT8H0qtEmfwijhFD9cEifB8GXKtPdOf6ggVog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798384936;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MMb2WgRl+UG5R5zt1d9tePCiMHnruNTLHY4HYJ+kpVI=;
	b=pW3SY10Dwb5AL/OsbywzHTDnqAx4l6BiDrT4tkw0CVZPYgzGUxPkO10+UVNGRZPjuNki
	 fMTQSt9Xf8QFDuHU+6WQeLPqs4IrGhUQjeOAA5uH3gy55RDp4EvhH6MU7qju8Cmob3aEm
	 qfmUghvas0/SE5WaDJ7Sd4yALNhzu03prHDtB1DP2vskRNBJ/r3g2aKHVvVPZI+zjhH3i
	 IWYVFNUdk9n9UbxK4a60RhTw4fib1Ie3TWJ3g1GQ7SEEMmYpkwde+mZjvElkQi81hsa4A
	 2ELZufpuweaO4pP6s7qX5lneZYsEBA2xAS37bNXZN0LgUhjeDYhZV9J73E/NwsW/9Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O2rH0ckM;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D62D606A32A
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 15:22:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D62D606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O2rH0ckM
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so41826185e9.3
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 07:22:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798384934; x=1798989734; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MMb2WgRl+UG5R5zt1d9tePCiMHnruNTLHY4HYJ+kpVI=;
        b=O2rH0ckM7uezb3W1U2YFHVvjtUzKFEMqaBlrxgwYMDHgG+HfQYHgutDXuqzxCb0hpn
         5xfeJCwEz8oOhGAk5+9a0zLPY9nyLGroRrIqdh9ic5HeIKM4OmKGW7PTn0690e26kw6B
         EPXBN1Bl/H4SGAF0cgaltfCR325aAbyvd2I9qGcTgrgtv1GKIz6bvpl3J18noExCBtDr
         yX87SFf2THRx/Fd6aTRDBM71NZ7CWzc3U7MdN166E+M6kk0qZy25fRl4TIr95PwQOr3t
         f/3Ap4x59l2patjalhLdSU6aUWQ9FhVOBx4eOJJJuJlRUBYRI0K9Y7k2sblYxAvovhuc
         4hpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798384934; x=1798989734;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MMb2WgRl+UG5R5zt1d9tePCiMHnruNTLHY4HYJ+kpVI=;
        b=2xQoGTu+saG8zMuc324iUTDM0JdUpasUWdfKhEuHX1DclIR83+1HOLK/qdZS5S0FKJ
         cvJAIT5mkbgreKQq6OS9a8JI3Bc76386hLmkyDNWF2Ugh+PPY+Gp0W6f6mhvUUXMO8dk
         o1HIJAOpIWGLKX6pIHqhrhT0PYXQLmHu5qqxBBS9R0IUAdBJahKfCVt7ysmupJz/ZswF
         vLaC+JoDT0s0b6niTrVkmJ4vzn5eoLFHwMiWGvr5tTlXyY1t4xITqQauuhZMNjbMwEvv
         ebeAoxvfZ/76qAQAdnB4SQdu8Ge6RGDgHRmTSN+0AAf1yZQ2ORKdiB33V8f9fGnXcZ+z
         R7OQ==
X-Forwarded-Encrypted: i=1; AL+hErF4sUlREnvbR1oiFMr5Oc2qHSZklwuoCw0g4K6T8ON2wxjkdj0cz3pAIRnRiONfOLoZ/+I49U4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEk5ZdWmLMYCP5iJ3YfmgRsPw8BgMEIRfsECqvndhVS3fudybsQ
	h4TimYaTIkQ+Yn+0EgDzPyK4afYKL/D5ba3w2iY3FvEqlrqdhNte1ooq
X-Gm-Gg: AZFdTZdQmSQmQfW5z4p7S3WFKgXgE8yoIft8VD+x4EmuqHs93+U2TJZlmHpmmVS+P2r
	iOyp1cHMm/SyQMQteqNcBOoBUBFjEaNpR7Vo5GAa11E0tAsI8khFsvaEuNpOL948CcUuclVkQ5a
	4slrtDNYwUuDJxzGd+rIQcV/CLYDLOu47jBgsug9FYynkOrDGMGrJuESE/XZirbOZJMNR1i/0dl
	otzwAF3PnqzaZ+EVbMWjkBb8dPGRFMUfbESCVqiWhVRLDw2U0jKInjEbW25X3mXhQfz2Thlp79m
	yl9eSIWaGBsiomLKqg4V9OM9Mi9BzRLroh6eBNx8+xPuGhrAsUVG94S3VKys0RuAT04/waAq3Fx
	R5RnJY6uDqUnNpuNRx24ZqjuQ04BtGEs5oGFKZnm0TCzE7qkHkB5NJFpdkjeYrRGw9G78d1wgyE
	8QELzM7xhKLuJznQ1+8CgjlJcILo9Y+ExcvyqOUzqp2OmjRn8bCt4JGDBJVHEcofo5WrBpUV8xy
	YPUCiffDMQZDSBaSSz02T3dScmYpp2m+eoPidMx95M/hEg0K1rJYvkftqbsKd+jKj3i7myLkx0L
	8inBizKr2O52gCfO0VaoDAFis8HV5QG2gPhVcHIss9H169V+hS4SR4ukrB/UG0zqeYrCaIUpklp
	AZ02RWzYLefhkjdTGzq4XIRNN/fuQoeIdb94qNcVVVO/OXZfoI0xD5Pa00E2y0I8I3RsyeJniBI
	SqWMDV13jinbJYRumqPJImaVYNB9C/FHeuedvgkyOhTZl8xjl9ZEtgsRYoNUIPiXUSFBDEPa23n
	Q==
X-Received: by 2002:a05:600c:3ba7:b0:4bd:c227:dea0 with SMTP id 5b1f17b1804b1-4bdcf8b92e8mr288155815e9.10.1798384934531;
        Sun, 27 Dec 2026 07:22:14 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-a031-d5f9-01fd-ca52.ipv6.o2.cz. [2a00:1028:8388:a84e:a031:d5f9:1fd:ca52])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm621942025e9.9.2026.12.27.07.22.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 07:22:14 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/2] powerpc/64e: Enable KUAP again
Date: Sun, 27 Dec 2026 16:22:12 +0100
Message-ID: <20261227152212.24084-3-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261227152212.24084-1-pepe.schlehofer@gmail.com>
References: <20261227152212.24084-1-pepe.schlehofer@gmail.com>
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

Commit 26e041208291 ("powerpc/kuap: Use MMU_FTR_KUAP on all and refactor
disabling kuap") made KUAP depend on MMU_FTR_KUAP. setup_cpu_spec() sets
that feature on 32-bit and setup_kuap() sets it on 64-bit Book3S, but
nothing sets it on 64-bit Book3E. Its setup_kuap() only clears it for
nosmap.

The kernel still prints that it activates KUAP there, but LKDTM shows
that it does not work:

  lkdtm: FAIL: survived bad read

Set the feature in setup_cpu_spec() for 64-bit Book3E, too. On the e6500
this needs the check for KUAP faults from the previous patch.

Fixes: 26e041208291 ("powerpc/kuap: Use MMU_FTR_KUAP on all and refactor disabling kuap")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/powerpc/kernel/cputable.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/arch/powerpc/kernel/cputable.c b/arch/powerpc/kernel/cputable.c
index 4731e27bb..8046467c2 100644
--- a/arch/powerpc/kernel/cputable.c
+++ b/arch/powerpc/kernel/cputable.c
@@ -67,8 +67,11 @@ static struct cpu_spec * __init setup_cpu_spec(unsigned long offset,
 		t->cpu_features |= old.cpu_features & CPU_FTR_PMAO_BUG;
 	}
 
-	/* Set kuap ON at startup, will be disabled later if cmdline has 'nosmap' */
-	if (IS_ENABLED(CONFIG_PPC_KUAP) && IS_ENABLED(CONFIG_PPC32))
+	/*
+	 * Set kuap ON at startup, will be disabled later if cmdline has 'nosmap'.
+	 * Book3S/64 sets it in setup_kuap().
+	 */
+	if (IS_ENABLED(CONFIG_PPC_KUAP) && !IS_ENABLED(CONFIG_PPC_BOOK3S_64))
 		t->mmu_features |= MMU_FTR_KUAP;
 
 	*PTRRELOC(&cur_cpu_spec) = &the_cpu_spec;
-- 
2.54.0 (Apple Git-157)

