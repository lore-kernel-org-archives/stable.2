Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796482376;
	b=cgG2Bm8jBnJL3VFCSTNVF6TclblDlv+iJmAVO1uXjYbEqsLhs9anw29IJea1hjXxjjco
	 ujqiSy38wNwysD8Bta8XIWRRehcJk3l/TkCSYu3d9ZikQAB+gSefEh9ZkvTEjAXnb6gnX
	 DdajVHiq409skNbRaK8k43kNl+hyfzgOcfDGWG5728Oe20D8QOLvFz59OQ3/LTrY1ojJ+
	 De1nw18f98NnpFgMYvbNGscOVeW6C0xFMyqdI+J464M+LjXXHIaEbS/gIbTAFGj8Qs+NN
	 fII618aZpC6LfGL0P9bUpSjI19ioZlF/6icvOb4qAsBy+pJM94KjCMhdm7QfHmAgDWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796482376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rezMs8Rwa2eGFnKC6aHjt0B4ewi9IUYb3y5/DrtYnhE=;
	b=Q4tGHv19Z0UETgcQVgOfcJ1gVIAtvBxI6GBwL+mg3rFz/1rNcM5QTrh0GWKZM9dn0rBD
	 XF5cEG80iJ9JtysPUta/RvGsWjRepiTSkuCsyEMAWD8RGeyVOZswtyqOq/ur81W3BpvZ0
	 tieqQxCqKtxr2vLQ+oelGaOeeufF1pCKB1WiqnlANAAfARomOm74tU7sUTBnrPEFAubUs
	 xnIG2k9kHNZtkh81//4tmW1pMb9rhMTQbJkbdhEiEFofRgYpC9N/7+OY0ZAWjMXCFEZEg
	 Ff3OamCQsV6xhUeTark+1NhppOMYzJ7gUPfMivPmi9Gd2/c5he+hW55J4HlhvUhXYtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cO5tx+6b;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 937EB606A32F
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 14:52:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 937EB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cO5tx+6b
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f0464dd6b6so12884225ad.1
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 06:52:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796482376; x=1797087176; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rezMs8Rwa2eGFnKC6aHjt0B4ewi9IUYb3y5/DrtYnhE=;
        b=cO5tx+6bYJzSXl0JYlssjYXkf1ddVMqAEqImTs1EPkuz1+xAZP4jWtOYG8e3qpBxig
         It0WiuakqVnYiZ9sd5J6i9ALyt+9t0m53ArPJC/Fw7nQzffqSu42F1MffHU9r1XgrtVO
         YplSh/aN84k2ZKVz4vNL0XuDD18hl4VR+emd2B0z8rgWwZ1QjYuo8i6bUphYvxl9nXOR
         B0HtZHrVIgf3T+LBeQU7eFRKaHkiQ9fM5jgs17BOG8mNUv4BUefzzaiFUOwuHGyI6cOX
         5/Lbw2Z8Z1b2g9nkkuu1neqXYvPiU6/Sd4pg1Fa/qqr6D0Sh+uTgw3CO2wtiLU240QVx
         yXXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796482376; x=1797087176;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rezMs8Rwa2eGFnKC6aHjt0B4ewi9IUYb3y5/DrtYnhE=;
        b=ALYecPhADX+b4S+7rwT+7NxCHVr9PU6VfLlvxHov1dM744YUVJ49Dq71EUnJiILPjG
         M/bH0RSLSCAoKj5UPRK+75qoDuevJkYQGYDNaiazVIyWFt9uHyO05qfjHdqVNvdq/kUR
         PFkEDBWna+CulSHvPdps6ObmkcbtgXfTT+cHSPxV9lUQsZMVIoqJpTJ810oo7+eb5JWK
         tOqR7FFrVsa8Mmlqp9+CVzkoM3EWb53O5W2JcjbBYKmX0H7QZ0HsoP+U7qCUr0Cp4C9A
         1C/go9OuO1G4KTZpEVcFv19Coqy9LcY12RUn8q7JBss53a8+c6Y4IUHtVUfdvnLQd5p4
         zxtw==
X-Forwarded-Encrypted: i=1; AL+hErGe0aEpflXwjWLEU5cOFUxkmXWHQih+a0iMNSS+JvRMV7cDUwOa22zvGK70XpQ+lhC7OH0XBcA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH23O+DwlsgdPYB2UP4mcJboVoLcEPzbri3rGGWyvDxUprWPkdR
	3pLyzVx3jtR6iCCNlUPVDY5rg2AoTtlGoJeDcbVv8bS5RVJHAHJwDKi+
X-Gm-Gg: AZFdTZfauY4b6u1szfTnVt0j9kolfpRsYyk/6SxCQ2OApWZnwpgnDf/pPm4dn4BG7FN
	I8HlrlxJOSJm+Wb5u0Wt7jczU89NDe/IOwxBSADvx5I1i0AB03PFMCg2NNJwA5lh8QsXdXUglyA
	AZAReA75YJZfqW6EeRcKW4XOZbrwGR87n0FGKH6HQ2tA7xjyo+5QlSXM+mw8DVIG/KlZ5Bd2sn9
	HsV2oFqK5RKIJMdAvbYQZckFDPq25V7QOoRJnMEHRav8pcVc5H36Y8tHiiAtQ/kS4ZxT9xycMqw
	x9f3KbvUx4rsMdZfNUcm3qcz4kT6IFqBS0KrSNkNJc6+TduUk35e0p2mntBdUz1daJDa8HvnmHi
	nHBqAfhHDY+KiVIAMWrYE0R2FhuoPn1Q7+zFHrU6CPYEnydp/syyvexFksYMoY7MxDTJuXvGbRm
	kx12BducPD+Ez2Rq7+k0cI5KOTCBJszN0vEGo8cYjwtdcf+woU10/n72zLBzsAzn6iwvSi4zrNO
	lzcPKPkUEU0IaRosKBFD7P8c8uB/x8iYm3hv3LWOnP7V9qCDXnBNJ61txukgPc3CjRzntp8Lxtm
	7gXz4vcx7gU2yl/W4lA5wMKZG3yqe5OLaCLLMiMS8G8aRDm+dOSXlA==
X-Received: by 2002:a17:902:f543:b0:2e5:4604:c375 with SMTP id d9443c01a7336-2f1ba1c9df0mr45826115ad.48.1796482375797;
        Sat, 05 Dec 2026 06:52:55 -0800 (PST)
Received: from dell (pdf8686c5.kngwnt01.ap.so-net.ne.jp. [223.134.134.197])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784d7b8sm27154375ad.10.2026.12.05.06.52.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:52:55 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Tatyana Nikolova <tatyana.e.nikolova@intel.com>
Cc: linux-rdma@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] RDMA/irdma: clear push_wqe_mmap_entry on error in irdma_setup_push_mmap_entries()
Date: Sat,  5 Dec 2026 22:52:47 +0800
Message-ID: <20261205145247.1712139-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

In irdma_setup_push_mmap_entries(), iwqp->push_wqe_mmap_entry is stored
upon the first irdma_user_mmap_entry_insert(). If the second
irdma_user_mmap_entry_insert() for iwqp->push_db_mmap_entry fails,
irdma_setup_push_mmap_entries() calls
rdma_user_mmap_entry_remove(iwqp->push_wqe_mmap_entry) -- dropping the
sole kref and freeing the entry -- and returns -ENOMEM without resetting
iwqp->push_wqe_mmap_entry to NULL.

Crucially, both irdma_modify_qp_roce() and irdma_modify_qp() ignore the
error returned by irdma_setup_push_mmap_entries(). Consequently, either
an immediate ib_respond_udata() failure or a later _irdma_destroy_qp()
after an otherwise successful modify_qp calls
irdma_remove_push_mmap_entries(iwqp) and passes the freed entry to
rdma_user_mmap_entry_remove() a second time, triggering a use-after-free:

  BUG: KASAN: slab-use-after-free in rdma_user_mmap_entry_remove
  Call Trace:
   rdma_user_mmap_entry_remove
   _irdma_destroy_qp
   irdma_destroy_qp

Clear iwqp->push_wqe_mmap_entry to NULL after removing it in
irdma_setup_push_mmap_entries() so subsequent cleanup via
irdma_remove_push_mmap_entries() does not touch the freed entry.

Fixes: b48c24c2d710 ("RDMA/irdma: Implement device supported verb APIs")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Compiled drivers/infiniband/hw/irdma/verbs.o with W=1 on x86_64
(0 warnings, 0 errors) and verified on v7.4-rc5 in an x86_64 KASAN QEMU
guest via irdma_modify_qp_roce() failing push_db_mmap_entry insertion
followed by irdma_destroy_qp(): before this fix, KASAN reports a
slab-use-after-free in rdma_user_mmap_entry_remove(); after this fix,
10/10 iterations complete with iwqp->push_wqe_mmap_entry == NULL and 0
KASAN, BUG, or WARNING diagnostics.

 drivers/infiniband/hw/irdma/verbs.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/infiniband/hw/irdma/verbs.c b/drivers/infiniband/hw/irdma/verbs.c
index 9cc1b65ee..a8ced7bd0 100644
--- a/drivers/infiniband/hw/irdma/verbs.c
+++ b/drivers/infiniband/hw/irdma/verbs.c
@@ -554,6 +554,7 @@ static int irdma_setup_push_mmap_entries(struct irdma_ucontext *ucontext,
 					push_db_mmap_key);
 	if (!iwqp->push_db_mmap_entry) {
 		rdma_user_mmap_entry_remove(iwqp->push_wqe_mmap_entry);
+		iwqp->push_wqe_mmap_entry = NULL;
 		return -ENOMEM;
 	}
 
-- 
2.53.0
