Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394450;
	b=VtzO3Ux+EpSQg/AQ/G7t+3XPyTOcsgZR/yhEk6E4QC7NI/HBqigM0hA45ekooykzkk42
	 2RlEE4cjTfHWsDdEj/jNkzIZOlSvug0824rQqARHr9rW0NdcdlwgTwKflK31GNLppcoi6
	 PR9HMWRN09kmSENr5g8zlaSnAHZyWOioafvE8v1q2qKDSS+67FW25Qrpi2EUPDPZ3x5ph
	 PvMYhJ9t56/Lah25aG3jc3dxaz3xClANIaRk6wOK8T4fvjfqJyj95soX47p+owfUUmCqX
	 g8Aq/9ViBIcTx3WCN+BE6brU04uRTlbDFJU+OTI508AdMPOgxsidh5xX1niZYqUGX4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=UoQva/0Tr8QsBQZSg5ot415ylklP8OjyBtdrCsqpGZ8=;
	b=VrpO7/hnQFtQjGwSayZVHY628+Clnpmpz994BrHNUtbC0CFpx7x2RySV1Lqj8SYgqEUR
	 lQ3GM46y87RME6CJEfQRyUOp0lZQPjbzxbf10uprqgvrE63uNTo0ajjS+OTwXsM8jBJaq
	 vWHkZ/NgzHEPwK6xzloZFVU4+LUihnKPPQx4z7d8rVL/DrtEeqxrgA7l9wQXup5bX+DFR
	 ZLSngck0FkP/2cEwhI8bZHIguFTY3NOjr6/Xr1hXUFFBvLN+J0RXCA9D8ji9bGFhpPqCR
	 PY/EuX+OS07H+CpITKVVGTJWglRwDHVjRl2B860ZmCyiK2xTs2O6xdzKdv89FP2ci4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=debian.org;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s+Lo4PFY;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CEAE606A33B
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 14:27:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CEAE606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s+Lo4PFY
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so6009675e9.0
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 06:27:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796394449; x=1796999249; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UoQva/0Tr8QsBQZSg5ot415ylklP8OjyBtdrCsqpGZ8=;
        b=s+Lo4PFYh4USg8P8d0rhOlByjxa8S/SJe8MzfsUObWoYQzAX9KXgOabd3mU0Zemdqh
         RA+KyaBo2SQoSUUgg1ee/GTYR1s7x/+0hIsu8UdUMM16/dWDBHLrd1Jg67qHQsdDKooU
         KsWUaZXnA9Ap5w7MRRUSG4/DRgVEFkjl4PQVoT0ZSyqoKF8XyRns4Hyhv0f5gZ1fzUWJ
         Mz7ZzCHYWR1QpoJAg/WFxveSLP64gNdVke63ehndLORT3F2PbcQYmgRqtdt+8flBCgme
         7/AdVkFkZrvcGonVwCDp1Q22gKnjtK4voB8MCe6T+cttKqEWdxsjxnsJUywECqbcROD4
         +bnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796394449; x=1796999249;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UoQva/0Tr8QsBQZSg5ot415ylklP8OjyBtdrCsqpGZ8=;
        b=Ed3K1k08BYXYs9viVhysRExPTbQgUcyoWvcCexg+TBYGfvM5UX147lE9dQlpjkaP+W
         osmWIImEy64HEUDT+Zu7Q1mS+gwALatH/cDfZj9n1ZWCFpiunF/EBQipJJy8MC8+7m35
         mfPaViUywRC24ki8MUhpIWPTb2alePC3WN3dK5gv50ro/4uJFVwFnDOVae5qE/IGOVds
         AmbWteO4Q4aYC0XaUOu4NhulwEtX0RD6tjxCn6gPWoNkwCmajd2f6hTH5Yo17JolmJnk
         85fhnCx6Im4DYrXvPdIUAIYuSfTKgJOPlLvacoBWfUJ8LkuqMfFKSl6OosVixWK24GuP
         jFsg==
X-Forwarded-Encrypted: i=1; AL+hErHroP/StFSlyBX5YqSsl/9PuyXSwHIJInfV7fqI71Gob6J4/O9z95osjBLz2Lv3wbot0e1l+kQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8SZ/tbq91j0c49zDsd8LpTLp4d9UBOiLrgQYdGmKY34PfJPDaE
	hBpiZgxZ/lPKQXCRkjjFef2QKhJi+oCqgTaEtMPvnP8klnvru/koSzG1
X-Gm-Gg: AZFdTZd3ty967rLU/1hG7JfjSEzm2CktwFAHxs556qhyZgIAl0OmdjyZws8F4pFz6Ni
	6F6TgMMfheY1Vg8EV8y51CNbYkabN2HTgigNQoYH5cDJLRFEi0c2lTwFR9TCTkoaI8NxsKf4xg7
	xjnfHZVeK/zqUODLAi2te/VMe8E1oKp+vZGEKYLY9bmngDCQpSBTas9JDT+0P3UdfPj+ssDEAl3
	oF7LQ/yQytsSdQirEbxCplu1N+hnPPZwRQO6R30I/yuB/i2FTzwM1vEZBvsLACkI0gET3qHBUNZ
	BbKqKf4JIsjC2tW5LAXIutborTHsYX6yuMCYkgUI3JahS2+I8jVYQC3nH2SRhelrg1mxTfBC6M5
	6Yk/t3tPyc4utCOaVS/9tyqsvJAhpqQCSelZdaUpdV7HNjrjyIs7EALiQGlnc9yP4dzH/eL+6Dw
	8I4aOi6yiHuG13gi0dGJjGBWJDmjstPLLVCDW0sC3FjrFJp+Vr75zgleBsfNgD0gGMjaFPDRJdU
	+i7bGhROCOGCrUHlX0MJ4luKco+F/P9sAv0mWfTdEdQkjUqgt3uuohrjbOzMShH9tyyZ/+Ac/y3
	zvEvdPSD2ZTQ5OK2CDQzIGMHl/PXjxWPPzCf/tnqBCX1/zk48eTC+vAt2qz1c3rLU0QP6TSC4MR
	PDCCgacSreQ==
X-Received: by 2002:a05:600c:1d1f:b0:4bb:68b9:f610 with SMTP id 5b1f17b1804b1-4bbeb850fb4mr41051145e9.9.1796394448574;
        Fri, 04 Dec 2026 06:27:28 -0800 (PST)
Received: from eldamar.lan (c-82-192-247-196.customer.ggaweb.ch. [82.192.247.196])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeeef5176sm25426475e9.0.2026.12.04.06.27.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:27:28 -0800 (PST)
Sender: Salvatore Bonaccorso <salvatore.bonaccorso@gmail.com>
Received: by eldamar.lan (Postfix, from userid 1000)
	id 61DC0DC04A2; Fri, 04 Dec 2026 15:27:27 +0100 (CET)
From: Salvatore Bonaccorso <carnil@debian.org>
To: Julien Leclerc <julien.leclerc@saatchi.fr>,
	Jeff Layton <jlayton@kernel.org>
Cc: linux-nfs@vger.kernel.org,
	1153524@bugs.debian.org,
	Chuck Lever <chuck.lever@oracle.com>,
	regressions@lists.linux.dev,
	stable@vger.kernel.org,
	Chuck Lever <cel@kernel.org>,
	Salvatore Bonaccorso <carnil@debian.org>
Subject: [PATCH 4/4] nfsd: fix FL_SLEEP being set unconditionally for all LOCK types
Date: Fri,  4 Dec 2026 15:20:32 +0100
Message-ID: <20261204142703.1100372-5-carnil@debian.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261204142703.1100372-1-carnil@debian.org>
References: <20261204142703.1100372-1-carnil@debian.org>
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

From: Jeff Layton <jlayton@kernel.org>

commit 246a90a5109bb2857db41f491277882ee2743b26 upstream.

The FL_SLEEP guard uses lk_type & (NFS4_READW_LT | NFS4_WRITEW_LT) which
computes lk_type & 7, non-zero for all valid lock types including
non-blocking ones. This was introduced by commit 7e64c5bc497c
("NLM/NFSD: Fix lock notifications for async-capable filesystems") when
refactoring from per-case switch arms.

Replace the bitmask test with explicit equality checks.

Fixes: 7e64c5bc497c ("NLM/NFSD: Fix lock notifications for async-capable filesystems")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-4-8
Signed-off-by: Jeff Layton <jlayton@kernel.org>
Link: https://patch.msgid.link/20260611-nfsd-testing-v2-10-5b90e276f2d9@kernel.org
Signed-off-by: Chuck Lever <cel@kernel.org>
Signed-off-by: Salvatore Bonaccorso <carnil@debian.org>
---
 fs/nfsd/nfs4state.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index 6487d9706de0..b911c08546dc 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -8398,10 +8398,11 @@ nfsd4_lock(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 		goto out;
 	}
 
-	if (lock->lk_type & (NFS4_READW_LT | NFS4_WRITEW_LT) &&
-		nfsd4_has_session(cstate) &&
-		locks_can_async_lock(nf->nf_file->f_op))
-			flags |= FL_SLEEP;
+	if ((lock->lk_type == NFS4_READW_LT ||
+	     lock->lk_type == NFS4_WRITEW_LT) &&
+	    nfsd4_has_session(cstate) &&
+	    locks_can_async_lock(nf->nf_file->f_op))
+		flags |= FL_SLEEP;
 
 	nbl = find_or_allocate_block(lock_sop, &fp->fi_fhandle, nn);
 	if (!nbl) {
-- 
2.55.0

