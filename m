Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798480185;
	b=Uzynx9N3WKYhh1ujgkQsV9jg8deMZ7oDWq0QLu81xK+mXw8YrFo2ILd+KfaLrJ8wQaBb
	 DOdyu4QpPFdBxzyXJqmdVxGBvImQHAAKheme+pLEhh8ip0okiJzlYzZ+5dgmIFhwih3Z2
	 Z6hoL5hOqHZpuwv/9g++qNNJmkY/ELc+5MggmbXU83s5DO6gfRazIq1hFAcCJvyHKZt3G
	 mafWy5LtZmarQ0EYn8yt5XDVl+smIYBWrUyzrB8fAsYZr9gkQ9gg85HvpWvE47N5x8mZ0
	 mcWpm4DnoflWjRcuBZsMwEN2c+2aG9+I78FXQ1cChvTuX7EOu7Q+CoyN3dhLVRF067w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798480185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eHNEjQ7QqN4U63fbd3JX30Hliz1bM+D7x5gCnnL65Nk=;
	b=f5fpf9YTCmXd20tvq/THB7NzuaY+lfyUU68JMCW5UfV8/55AOH1NVBo5tTVlpi53R9in
	 YkMq1XdCMZggBcIT9lirXljU6DW7ajINMgEXNVD11bkoFWbDALnU0I8GC5lHiKPMTWAkS
	 oKnmAW/dM/ZrBiA1tu73UFdX0LYiJZv75/+gFAhnyU/ve5q6wEcRXnc06PUtaRwAuv/BS
	 JnxYe3qnzUrYvJQyTZ0Krv5KMGtF66VwXL6i7GJgbIRRnr5JNXcWbhf9z57DyPGPvfPAh
	 sb5LW0LkJx9i16F0UcLn8SafCojyeQu/0/AURx6cb5LwPzp4w9fYLirN1mrQiniGXZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aOtWzwuR;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E368F606A335
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 17:49:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E368F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aOtWzwuR
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so3163059c88.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 09:49:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798480184; x=1799084984; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eHNEjQ7QqN4U63fbd3JX30Hliz1bM+D7x5gCnnL65Nk=;
        b=aOtWzwuRHg4uTjJzt9+4z58dCMiKaLSx1WU7oD2UisGXag6/m0huIGzpbsqgj1+oEp
         QojGWyjyRTYSvT+k5Hp0Ii9OWtDREuwQEW8T07rNAh1biYh6E9QEWOSJ3/zJjznQ3euT
         j74a0l8G2TLexN686Q4OyRoqikG0KK1elh4Qvj2YcSCmdFBNZC4aSvfboCcMifOg0/aH
         aHkP9ST5gjEo/Ts+4UhsJdeaFnRCNvOQx4uTY54tjkWhICfdzWuLNdo55nc7iMHESXHM
         37Uckwwn2HkT5mefOOb6vDNUU0+fPF/vGOtXqMXRiUKza9w+uBGxg+A1GIn356PfWndz
         AzBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798480184; x=1799084984;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eHNEjQ7QqN4U63fbd3JX30Hliz1bM+D7x5gCnnL65Nk=;
        b=i3R/fAaPGVLM+j7SLs7ZasiTArUkhdNj44jtvvXRz9rFd1UmsYFctKl/MbxbNNbzsH
         hDjCv7IxkkQn0lp1hlMq1iUcJpXc2z2rnYz7aY+0zJdytNQG8JSkZkZD1i4YQKafop4o
         QJpImPD94CdSjA79f6ggVHpMHocie1Hg0QnF6lLkZvX46Nv3s44gaHSUUNpLt9xM1R9e
         eltIZTi4loolGYRtlcKm3TqJIvbaf0f4h5ub8Uf6pYKh0jCCZpK1ePTo7eteeQITlO14
         hkX5CwJwvRCyobyhCexC9HUIPWsJY0FN9drOgmD6f03ilvAyv2kK5jIuy8JnX4U+duO4
         DbXQ==
X-Forwarded-Encrypted: i=1; AL+hErH2QzzkiNcneSOTS1IFtIorGE0WeU6ypzrj1dG+YXW3KUP285yIkKPDnVgVfWk0H83sWpfay7I=@vger.kernel.org
X-Gm-Message-State: AB4q+uESRtoZBppcEPMgE4+IczgYrDxvZGq57cZvSZty+sgSmZ+g/3m7
	NHaIqlOOmThrOyvgfegiCEvh1TR4F2o8irobZf+GOsqMJTfIlg5D5B4ucCJGK32g
X-Gm-Gg: AZFdTZeGGXKZgckiNP3NoPvRUjUeHNT/wJ1S65t8c+oDOUPB9xpd74PXNriuUgcmXcY
	1YLLRcm7R0PAoCH7RgqSg51C8bJEF0t2DHSUd/I8B4AdQ6Xee3tOKNnFAkRE+6LAg7EQ1eoPoJl
	QSvps/fZV/RH4xXWmhy89nEvxXvtUmavyJuzggF6OedTYlUAmL0hgaSXLUXO4+XkcVB/1cHYMnc
	0tejbmR5rnGrlXh4zO9tchJOsmbx6iUzn7f+zWPLM7Alt2T1cEsUfWaxxUxw2uXubyeMWRORgOH
	ktf1CxukSBryM4fn+jyAWXGnZUsI4IKpGRST0gkck9npc2srsPI7hxYc4xPFu/3WF1XMx8MYRt9
	2iWx2orw/eNk8gAkH0jF8ZzunOul3EZhqOVMmzL7nWNl9OfC2+Wmi/vHkwyj8y9zYHMgcy3ipKq
	C6dgKqGSFKPrGhxBmpuadffrfXg8j/PfdvJ2VzyMCBOPmTkR1LnvI81hpHTGiy7ZwkHiSmGc3tF
	FVEn6E6CF/p7CJfAYeaMNSZMIe9FMfS//tTfgCBqJCpSSRGJc4ECF/tnallWYkWOgPlkOOkdlJD
	KlICL1inIYmaQC0h4ZoIibRj3e+yQk7pj3serCaSn7IhqZeSeMUbztisgw5T+Ss58/G5cd9XTaI
	HMoBTRL2GagxmY7pXZipjPqI=
X-Received: by 2002:a05:701b:2714:b0:1c8:2165:2c97 with SMTP id a92af1059eb24-1c9b7f9cd1bmr23728202c88.13.1798480183980;
        Mon, 28 Dec 2026 09:49:43 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18c351sm82100706c88.3.2026.12.28.09.49.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:49:43 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: Peter Huewe <peterhuewe@gmx.de>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: linux-integrity@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Xiang Mei <xmei5@asu.edu>,
	co+f1852cd9e7afa305@bugs.sh,
	stable@vger.kernel.org,
	Weiming Shi <bestswngs@gmail.com>
Subject: [PATCH v2] tpm: ibmvtpm: Initialize waitqueue before enabling CRQ interrupts
Date: Mon, 28 Dec 2026 09:49:13 -0800
Message-ID: <20261228174911.1571684-3-bestswngs@gmail.com>
X-Mailer: git-send-email 2.56.1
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

tpm_ibmvtpm_probe() registers the CRQ, installs ibmvtpm_interrupt(), and
calls vio_enable_interrupts() before initializing ibmvtpm->wq. A
VTPM_TPM_COMMAND_RES entry arriving in that window (such as a stale
completion after ibmvtpm_reset_crq() re-registers the queue across
kexec) makes ibmvtpm_crq_process() wake the zeroed waitqueue:

  BUG: Kernel NULL pointer dereference on read at 0x00000000
  Oops: Kernel access of bad area, sig: 11 [#1]
  NIP: __wake_up (kernel/sched/wait.c:106 kernel/sched/wait.c:132 kernel/sched/wait.c:153)
  Call Trace:
   ibmvtpm_interrupt (drivers/char/tpm/tpm_ibmvtpm.c:551 drivers/char/tpm/tpm_ibmvtpm.c:579)

Initialize ibmvtpm->wq and crq_q->index alongside crq_q->wq before
registering the CRQ, which also avoids resetting crq_q->index after an
early interrupt advances it.

This change was developed with assistance from an LLM.

Fixes: 132f76294744 ("drivers/char/tpm: Add new device driver to support IBM vTPM")
Fixes: b56665027008 ("drivers/char/tpm: remove tasklet and cleanup")
Cc: stable@vger.kernel.org
Reported-by: <co+f1852cd9e7afa305@bugs.sh>
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
---
Changes in v2:
- Trim the backtrace in the commit message down to ibmvtpm_interrupt()
  as suggested by Jarkko.

v1: https://lore.kernel.org/r/20261217184504.3315792-3-bestswngs@gmail.com

 drivers/char/tpm/tpm_ibmvtpm.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/char/tpm/tpm_ibmvtpm.c b/drivers/char/tpm/tpm_ibmvtpm.c
index 51c7e2add3d2..08efc48a5a5c 100644
--- a/drivers/char/tpm/tpm_ibmvtpm.c
+++ b/drivers/char/tpm/tpm_ibmvtpm.c
@@ -625,7 +625,9 @@ static int tpm_ibmvtpm_probe(struct vio_dev *vio_dev,
 	}
 
 	crq_q->num_entry = CRQ_RES_BUF_SIZE / sizeof(*crq_q->crq_addr);
+	crq_q->index = 0;
 	init_waitqueue_head(&crq_q->wq);
+	init_waitqueue_head(&ibmvtpm->wq);
 	ibmvtpm->crq_dma_handle = dma_map_single(dev, crq_q->crq_addr,
 						 CRQ_RES_BUF_SIZE,
 						 DMA_BIDIRECTIONAL);
@@ -658,10 +660,6 @@ static int tpm_ibmvtpm_probe(struct vio_dev *vio_dev,
 		goto init_irq_cleanup;
 	}
 
-	init_waitqueue_head(&ibmvtpm->wq);
-
-	crq_q->index = 0;
-
 	dev_set_drvdata(&chip->dev, ibmvtpm);
 
 	spin_lock_init(&ibmvtpm->rtce_lock);

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.56.1

