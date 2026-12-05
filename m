Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796442148;
	b=cstER17pb5pe214m2nYpTEZYybESrf++8UyycpTIX/axn/P9XeZtfAxV9cmEFKi2c12W
	 le55eeA5IPqA8rLKIsIuLwhwHA8YbjUMuSCOtP/fODCdESgxdcUALhVKKxomQvf/i/W8k
	 DmFOjrrH6z3lj3U6ZA7KBO56KeI6Icg49r+ENBSRdWCBxJIf6L6KAdNr1A2gp6yVBYE8y
	 +jqkpQG6IhvdtCoM9K+lj4Eb9zpi3hYSWJ3My++PoFtGOIOkw4HuJY6//0z93ZSEM7RFB
	 EPj0caPgkOWNjPQ+5p0W/IvXVRAXeCz6iTeMv86zvAe2jXNzDIGD68nwcYSzm01rk6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796442148;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=/lmzOmWjWAZ0PvRTEBIU4gy/0JnSrxROhU4BdiZmTCo=;
	b=oyt3VXhgLVAiM4pHbfXQqkAsbIUCwvsyiiIfC5LMjImtMIotaUoZe9bncjgxFHoblXgx
	 0thiYNT+shSpn6o/TNRX5+tV0hZKAt1OabCsAwRhSuK2vIMRgCJymdc3lSp3APX1iJ+B4
	 /fyLPsLY+7xkhVhOil9yPE8KK58PZ+sa8EKVny/CfT5muYUM+cMEUYGlqE0YffnAliB9Z
	 FMSbzIk8AM8IJFla95jFLFcF0zbPH3k4t4r7lCV6KhdWhF9fRuwsCml1cIvTO+Hd/UD9L
	 9H7+IJJLz7hiWImK6b6yEmCs/NaJWsBBIfro0odWaWIjplLhhHSpsv02SkrDWJUcDMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YmqB6Mru;
	arc=none smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DD23606A322
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 03:42:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DD23606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YmqB6Mru
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b4fb5d96b3so23992527b3.1
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 19:42:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796442147; x=1797046947; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/lmzOmWjWAZ0PvRTEBIU4gy/0JnSrxROhU4BdiZmTCo=;
        b=YmqB6MruqsxE0ST+P1cTl/TK4gMDPJFBzFxdUMXM/WjF59QDNzVoA7fgew75bUoqkA
         exsNGXO+dqXo5yLuSwYUHdBA6619p9Xi91P+0DMhH07/3dfm8Zp2jQqEnPcG2/8ByE4z
         sVY5AZD8v0f7a3VImZNljLOxoWo8pvXfZ4NlwyT4FeUp4yrqSu/CEf/wiGLaC6xlOx1+
         j5vY2j7Dbwr6xwe//9it4uf8rgv6WoVDn4yj6h+uBZf3gtcXH3HyadH4vwMj0MhsmC4V
         /VhDlJ9Yy+krQOJBozNkbzNYa5iKsnL/myq2RJwhTuNpJbOTmkxql+nbviUsmV62nrbt
         YGBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796442147; x=1797046947;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/lmzOmWjWAZ0PvRTEBIU4gy/0JnSrxROhU4BdiZmTCo=;
        b=0PCNLW1wc+/uR93EAo3x7QHDsmg+sMZzi5PExycCJGJpL8tHA7HLrFCqZAIXjew/lY
         Xu8qjKTF+f/BH85R7qCAYKGwnkdYtNyF/4hnd8ggcUHPMHQ6qZ1LLDFVeFOT7qLvoD6i
         MSqFebwA2Q4DvuFZZXI6+s/Ru9DJqHiSLnKpyZOzI1u/LmP5Iwopn/TKW1wJ6RrFY+to
         Yb60gvayE+y5bRrOjpU04ucLu+TBMxhfuT+chB6pOp4ZabGhdeB0BgRs6wcKh1FjZyVA
         vi3lk84iORh8Oz37ZelCCjiVb/WdizghALCPO03kZsSVNcYGWgqgLgE7yPqiWfLTC2TH
         2jiQ==
X-Forwarded-Encrypted: i=1; AL+hErEwyHfByUSOtR+3MltF3emQ+grkBP6A4TrlOjxTZN6rW5L1+1hjjtWK8PLSHnMB1kTK/CroIf4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkQrgTL7UBpdfdkbMKsw1RMshpPXgzsgAOQOoUKRNRhwZik2Rk
	OEpDMKsw2S2Uuqj+m7yY92aaKodT/FZXoOtQCH8SSDLH6v1yUuYOWWV2
X-Gm-Gg: AZFdTZfbS7LEbIC1iACfKgZTImR6a8uuXMwSJ/eCxebd0buIORNsMvmyqCr+QIg63/L
	P3q2I/zkwwDyi0INASedNru+liO7mOn36UcibUqoAmOvpiugB1rdue2hhKPAOIy+9jcWqRQmW7n
	45NM0ifWTn9qc3WfY10ZqXLD/FBBQ1pVbk04p+xcUuJWe38XG8OlOLRkzj2Cp/VgoedicDSJCos
	RzoO8hCRuo8Ole2y0R54DKSA5762EZSyAWlvWqMoO/A6vmc7kmbyXW48B4mOcrfGe2qGrm4arDx
	s5Lq9GUVJDnK1QKBGPqOG+rmAvd5vLr4A2cXLGBBgGpcSI0SC7b0EaQJP44Xw/cOMsaKaUCiJzq
	fpSV2KF7fFgPJNxMmb3bgy+zGi8+ezNm+vZ0EKrUb8nk6MCl8n3MAgEgbyMZXpLy89+/fzyKhMV
	6qpHxxN6mGlM/GrdMx/yTrCHhXzVpyKtNs5QRe2QusbXZPTDXVldZzmcWvKpEGbilXW3FelVU4a
	fEg8anDVmO9XY5xrRDLP3nHLGhp9dpYOFJsS/xyDjwPfrt7rClp9LYJmr8YNgY+rKgow/1cc0W+
	5V1mGRlSTsfFvPjuSAomKX8RO8+FsnSrGZJBb1xcbwXMKr0hbrXdFNpv0XRS2txmCOpMzT6ArEP
	TW4mSdQ2kI1wqb644tRNhTw2ks6OM2LgHF8ePIjeV9HV6ooQGOqr9F3vZqGcw84DoEVLE78YVXC
	X+iM8uCo7FNExYo2O7gPJeVDT0MgZIGEn4d6pFMe2/
X-Received: by 2002:a05:690c:660b:b0:8b4:deb1:4b0b with SMTP id 00721157ae682-8b5f635077dmr35019207b3.30.1796442147246;
        Fri, 04 Dec 2026 19:42:27 -0800 (PST)
Received: from localhost (107-220-129-194.lightspeed.chrlnc.sbcglobal.net. [107.220.129.194])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b6604050d7sm18059607b3.5.2026.12.04.19.42.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:42:25 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Fri, 04 Dec 2026 22:42:15 -0500
Subject: [PATCH 4/5] parisc: Don't enable interrupts in ipi_interrupt()
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-parisc-lockdep-fixes-v1-4-6b0cdd3ead82@gmail.com>
References: <20261204-parisc-lockdep-fixes-v1-0-6b0cdd3ead82@gmail.com>
In-Reply-To: <20261204-parisc-lockdep-fixes-v1-0-6b0cdd3ead82@gmail.com>
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>
Cc: linux-parisc@vger.kernel.org, John David Anglin <dave.anglin@bell.net>, 
 stable@vger.kernel.org, Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1683; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=0cTdmD+CYElRnAlpy0KcH72ObEzsuZdK7ptX2JEcvw8=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLKFO4Rd/5m6dqwMPF/bkLY35Wp7Vv+BqU18sfu3iwRO3
 uSltmRGx0cWBjEuhpliiixx6xVZZrXtWOpzWvoXzBxWJpAh0iINDEDAwsCXm5hXaqRjpGeqbahn
 CGToGMVD5PQYNDKLi0tTi3TTCooc8vJLEksy8/OK9fILUvMK0gv00jLTSjIy8ouKU4FG6OWllpi
 6OroZGRqYWDpamDlZOJqaODs7GTq5OTo6uzoZWZqbGDhbOpq4WpozcHEKwFzj0Mjwz84sOoOX8e
 nmx45bZXPqFkt8mP71SmV28YQVBmemLQkQzmBkOBTTqHap7PfTW29WrOk70LLvm6Uj30TZ3hO96
 9ednO0TxwAA
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

ipi_interrupt() briefly enables interrupts between IPI operations to
"let in any pending interrupts". That dates from commit 7085689ed135
("[PARISC] Allow nested interrupts"), before commit e58aa3d2d0cc
("genirq: Run irq handlers with interrupts disabled") made every
handler run with interrupts disabled.

Enabling interrupts in hardirq context lets other interrupts nest on
the IRQ stack, and lockdep rejects it:

  DEBUG_LOCKS_WARN_ON(lockdep_hardirq_context())
  WARNING: kernel/locking/lockdep.c:4448 at lockdep_hardirqs_on_prepare+0x378/0x490, CPU#0: systemd-sysctl/993
  ...
  Backtrace:
   trace_hardirqs_on+0x108/0x2dc
   ipi_interrupt+0x268/0x448
   __handle_irq_event_percpu+0x10c/0x95c
   handle_irq_event_percpu+0x34/0xc8
   handle_percpu_irq+0x10c/0x154
   generic_handle_irq+0x64/0xb0
   execute_on_irq_stack+0x88/0x100
   do_cpu_irq_mask+0x408/0x5c8
   intr_return+0x0/0xc

Handle all pending IPIs with interrupts disabled.

Fixes: 7085689ed135 ("[PARISC] Allow nested interrupts")
Cc: stable@vger.kernel.org
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 arch/parisc/kernel/smp.c | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/arch/parisc/kernel/smp.c b/arch/parisc/kernel/smp.c
index 36be17e32948..a7c67032389b 100644
--- a/arch/parisc/kernel/smp.c
+++ b/arch/parisc/kernel/smp.c
@@ -181,12 +181,6 @@ ipi_interrupt(int irq, void *dev_id)
 					this_cpu, which);
 				return IRQ_NONE;
 			} /* Switch */
-
-			/* before doing more, let in any pending interrupts */
-			if (ops) {
-				local_irq_enable();
-				local_irq_disable();
-			}
 		} /* while (ops) */
 	}
 	return IRQ_HANDLED;

-- 
2.56.1

