Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203115;
	b=bBg0bFg3TM6o+NaQJFelHCjnj3EVu+0v+XC5qVp940MwfucKJNRz8Aoq55/Az4ns22TT
	 kAg1l632RnqyOsRmHDTLed348JyXpNjKp83APxaAsQSr3fc0oCQ8rX/BTIcPU6sCBdpLJ
	 nu9XjdlsFoOHTHjsyjKpIFvRBuAqgLKPPghCg2fdoQOn3kdlL6i1HD7Mr7j/SwE0QEBKz
	 c0d+AWASke2f8yyahoP88ew8CRTsyfSyyY7fHnMA7EGo+6W0obtinUu5uJoFNr8uQHYiY
	 E5j0eLU7ATcUn3ZU4p9Z9LkcyQOzRqYgHWvhCzNc3f/65fLcJmBuQH1U3ygFM0/fSuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zq/xoEMP9pTKqviGUpBrR53cqFRyLLjLB0KgGQJnpz0=;
	b=H3taDzUVkJHtwvakt3yjCkvwgpUllSqYjubbDI3fWrPMrfTEMjOSLR9VTyrSmQCHYiWo
	 5tQLtnE2JmQs2MR3SzxMWZRUd4uim1xGLcVRi6DaCyxm18bueA9OtZm0Xkddj62ePAngq
	 X4v7Cg8C10FBmm64IZSX1+1hWvakOod5Gb0zi4+cjAqtq3CCYW/lWkpHig6PdeewhO4uT
	 gWD+NqHc9m2I+9IvdAfb8CVQdS7ka6wGjUR83tTfEzDicfXILq4ESIyuiPNdWyvTJlW1a
	 mfzT1fPSmuXGC4ZRhAB3W20b52SX0FeyTggWNqIU+9IG3M1f+s7VHdOdMD3TJgvB6fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iWoizHvm;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A723606A32D
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 23:05:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A723606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iWoizHvm
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso7169994eec.0
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 15:05:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797203113; x=1797807913; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zq/xoEMP9pTKqviGUpBrR53cqFRyLLjLB0KgGQJnpz0=;
        b=iWoizHvmoekjzSVPr+2cfuA6o9eTdZz5LNs0nfsxnaND0zkdxCaWr+qjOIm13TSRkf
         KAypQwhmCZs8R8MR/jTtR2bLLhq1S8LfM0HN6XeZ+SgldOVCxFYH32JKcniZBIUNDaWF
         V6ID3THG006/Kn8fCXpXvP1Xqir2ZFZMkyWVENdPkVOSGLnFIxw9QjdZ59T54VqZtzyA
         /znYRjtqMr5Efd/DZ+KLA0+I4bil8VMLaRZJMEW6nkjaQzsBv+pIqx49j8HJWmMLYCUx
         ZTKbLWaHo7arW9r437dPeFgu1iBPqJItWnyximrmR/5NQzs46EXRH8CVXt+Lz3PrOfI/
         JcHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797203113; x=1797807913;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zq/xoEMP9pTKqviGUpBrR53cqFRyLLjLB0KgGQJnpz0=;
        b=z5dKLjzMgpbTNN1YcZ5g8kNIe5O2j9imUyDBw0TBLuGIfDAoA01dM9oBwc+lohMqAj
         Ja8cnj5L8pIG3JbHV4Wd4ebhDTrnMW8W4N/I536flzrb9B+hFh3qHnLkBkf3nKKWc+aQ
         Akt0Gqkm+B0oRPYRKyevBk9G5VKftimSAekjRxVx58VNk06WoiFgjmTp5GHPCpsG1+oX
         PPq4gN27re8eLt3ULP4uXUu+XGN1YfDHpjzaqlN5Y76yaq4P42LY8pUmA58X5kCOwEfJ
         0iMP5uSH0T7ZGFc2DIRwXNNtODbqz0ueBOK2h1x09hsRKmGmvhH3C/kvsQZJmLHrANCJ
         RiJg==
X-Forwarded-Encrypted: i=1; AL+hErHdhPY9EuhVGCcLFWYUftfoWDvPRCILFI+zqw4oVurhlZeogEcv0uPAlrOOue3v38aT8Bob2z4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQSUfYp6p1E4Lv34GzqZbZ5TS6pyvdaVaR0kkH55sHhev/AMwP
	V3NkJi2m2MUNyfvxbhP8APeYLpAhaGKaris3M5BxLFPCSmsTFW65k/S+RWw4Fw==
X-Gm-Gg: AZFdTZdVE6MhHOAcKENFo2T8/HSvhogleGgr6n3F1Y4rQsU8IvjWHLwHsHREC+PKGD4
	VpdMew0UEKh2p1lf1dmJh8pSmR5aAdyRKfCY/kvz809RKyAKUzSX4j6gZZzAc15DBHYCbA1ol5F
	6MXivTbafbxlQOOBPoF9kFCXaBlZ/WkS6v6vNG/VyP0m8Xd0q3nTnxrUitQie6/FwTaD9FZIKXP
	/LjaSGQvJrzVGoU27rndcBlnwPwG+dDI8K1e6nxXoJSC19AR/MCA8vrI7R/rQVDlb54TKVXwVAJ
	73HhEUIYseUYG3ynIK2eWubn3/j3WDjoKSUXCx9E4cHtWVwhVj8y7jSRbHTqCCwsKFFHgKF0EXq
	rFkoYJ8gs/n2O66kfSK65F8As85iayPH5nA0ITBEQyunPkqx3lTDQfflUYYYPWY/CS4TFEf/xtE
	OyMl987jYhzdxHHLVJZea5e2E1TlWVmcVsYPTlRcmvbwGkYn9h+YBPXQDZsbmV0hlsGjARo/Ktr
	f823mrLKfvs0zHsKp+Z51L+IaJndWo5R/y5Pf9nLD7qes8pPnozqc/qf8SsnYk9nyxJKpl2etiC
	PEZCXoYvhqKjXLgghy4OUpU0kwK//GSYeuEWF01Ti1VQxC9bnnXsapRC3/Py3+ecBeQfkdpvn5W
	XU1vwuP0aMNFZ
X-Received: by 2002:a05:7300:7f9f:b0:386:bc42:b5bd with SMTP id 5a478bee46e88-389fc953100mr5593948eec.25.1797203113241;
        Sun, 13 Dec 2026 15:05:13 -0800 (PST)
Received: from dhcp-10-231-55-133.dhcp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758e914sm25873961eec.4.2026.12.13.15.05.12
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 13 Dec 2026 15:05:12 -0800 (PST)
From: Nigel Kirkland <nkirkland2304@gmail.com>
To: linux-scsi@vger.kernel.org
Cc: jsmart833426@gmail.com,
	paul.ely@broadcom.com,
	nigel.kirkland@broadcom.com,
	nkirkland2304@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH 01/16] lpfc: Prevent premature fabric controller node release in dev-loss
Date: Sun, 13 Dec 2026 15:30:07 -0800
Message-Id: <20261213233022.89178-2-nkirkland2304@gmail.com>
X-Mailer: git-send-email 2.38.0
In-Reply-To: <20261213233022.89178-1-nkirkland2304@gmail.com>
References: <20261213233022.89178-1-nkirkland2304@gmail.com>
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

	The completion status of SCR or RDF ELS commands should not
	cause node reference count leakage. Do not decrement the
	node reference count based on SCR or RDF completion status.

Fixes: 0b8b15a0b74d ("scsi: lpfc: Modify kref handling for Fabric Controller ndlps")

Signed-off-by: Nigel Kirkland <nkirkland2304@gmail.com>
Cc: stable@vger.kernel.org
---
 drivers/scsi/lpfc/lpfc_els.c | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/drivers/scsi/lpfc/lpfc_els.c b/drivers/scsi/lpfc/lpfc_els.c
index 804aa7509b69..cb3c59ef4158 100644
--- a/drivers/scsi/lpfc/lpfc_els.c
+++ b/drivers/scsi/lpfc/lpfc_els.c
@@ -3489,15 +3489,6 @@ lpfc_cmpl_els_disc_cmd(struct lpfc_hba *phba, struct lpfc_iocbq *cmdiocb,
 		lpfc_printf_vlog(vport, KERN_WARNING, LOG_ELS | LOG_CGN_MGMT,
 				 "4203 ELS cmd x%x error: x%x x%X\n", cmd,
 				 ulp_status, ulp_word4);
-
-		/* In the case where the ELS cmd completes with an error and
-		 * the node does not have RPI registered, the node is
-		 * outstanding and should put its initial reference.
-		 */
-		if ((cmd == ELS_CMD_SCR || cmd == ELS_CMD_RDF) &&
-		    !(ndlp->fc4_xpt_flags & SCSI_XPT_REGD) &&
-		    !test_and_set_bit(NLP_DROPPED, &ndlp->nlp_flag))
-			lpfc_nlp_put(ndlp);
 		goto out;
 	}
 
-- 
2.38.0

