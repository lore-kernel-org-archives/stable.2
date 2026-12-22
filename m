Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983189;
	b=f/zPMgBltTI44KO6EHr6NOy76SUEujnc7NdjqkFscJL2w+GK/vyTMx0DuYAE9iD9jE5X
	 kLxSAsKZ8GSuWmQP8hmXuTgvPAnECxM0Nz8PIp24QIaOUyKxdTu8xulFq6Eya4rVo687z
	 qunkQNYa/tAedgZWLcsMoe/IdWo5iHAHbB8QitglR3CLLemwCQbfWFsljXJzz244tNLZr
	 tQFqt1PLZp+D+AGqB15ItwB/1BUy4J+m/nJfIMonLcTht32axVfimize6tCpUR4Gf3yrq
	 zWumUen6EVRGuBSq+zNhBFAVaHTMvZfyBOKEbBAVop+FdIZMYPg9kdbk4ZJsD71FH2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983189;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=z2sIcg2sIuAJ41Kbzhb+loDWRF9XsamQBrgD0HJxt5k=;
	b=ZBipSPwUBpry3uvlSTzV8ZAxdzeRiT+hvlHdxOZhmLVfpSjc/cJnOFNu2vBR5AXwdiI+
	 UM3IDbH+mlTnqg+qrWEfe3plmGbgaG1dAa9Jaf/neU7Fm4vK8KjKRB2tsQfuXpYWvrske
	 piOv5yb4MT92JJzHsxkB+AVIUdaj8z7VidA2kuQNIlzSjr8RV9+HQfY4EAFYUfFFZreIf
	 JsVIKraE2mTx343rKbsiZ+oU8GQuqW0OqZ/JBwu0DlSdjS/O5puGGll9mJV7BHDlbrHIw
	 hjm3YqN1fPaiQeaMIEFQGbMuEXH9GsGYUoYCTvdcKPaLCMDxKJrmVkmFW8Uv6APkqLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OZ4p59jb;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F8AD606A337
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 23:46:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F8AD606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OZ4p59jb
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso2385525c88.0
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 15:46:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797983187; x=1798587987; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=z2sIcg2sIuAJ41Kbzhb+loDWRF9XsamQBrgD0HJxt5k=;
        b=OZ4p59jb3oVJFKkZvIAq0T7XtLB7j5039lT+VdGv6sOGKHyf+MFSb2G22J+fmtw2ws
         9iUFMA6uBkWWEJNjZqmN2cwJ4PfjYx8wKwNpRujPz3mEb3IEJuhLVG/q7ZWSYqrn9O3D
         7cFhRMt9rbhTdWGgohj9xQfWrg1pAE9DtfIyeyMbUD/7fxen+CZJkwqkcPBLBXZSE/pD
         XB2xqkSakc7CCu6nntp3+c7+H3bufRyRiTeeFKVzOTCjmQ6GRJUpUCDOcHIos2yjGYQp
         25hBFGmz5Ye81nHrEGo5L609mWY/FeFC8sj/0pSFEjWXsPDODCItJD8h6lAoi83TvGRe
         wpZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797983187; x=1798587987;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z2sIcg2sIuAJ41Kbzhb+loDWRF9XsamQBrgD0HJxt5k=;
        b=2aoo8buxJqQhu7/Tu3/p0HADb42EIkb65qNjT7R+bkLuq/zo+LW1YFnuxLJ1Wn89+/
         rQK2lgBfbbbYQJiHxAFK746mDiPTVfutuN4dN+pHFYKAob4J6TS8AwoLZ+klnYWWXFg4
         uAShHCaXEOdTJirhEBLZyqiGPQUfU8gUHusTm3ZQAWmOIlUjB4SndtwcWX7b2Oe/hMUs
         OW+uOSlUIRXLbukqcFDs8P0tWDEmAUz0MDx0VxuRaD5AV7cOfw2mCX4eArAgXowbk7Nx
         DfiT6Hijxca+Rc2mZADlUsUAJwX7kNcD+8bbQngPSTkB/LnkaeTca+Ws40nA2Gh54twy
         BaRw==
X-Forwarded-Encrypted: i=1; AL+hErF/ReHuAx0gDAZyaeGJFDKxKQsjpEFCJXUzYoiXiRkP0sqXIuCxMr/iRWcIwtdJJtxO6/6bDvA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbXa6XI+flfNvh4vu2gNtoPpZ2olB5oZQ19RkflI0kTL8rEzX0
	9tkNgAR2Y8faaM5EZQl/L7ljn2xV/K38BwmPe98io9YQIBIxL9pBV0sS
X-Gm-Gg: AZFdTZc1OXxhcUIpqkm2x77CvJwmxxoEKYNX6Mz/L0VwVbuYZ7n2f0i/1Dwdu5kRLEQ
	9dhWAQDAxqI7p4MI1TZpO7lRirGy14yJBdOA0CPGAKKlg5s9F75IdqLCG4KjI2Q9TZL9RxTUp/2
	RydFBt6EI+e2i/7zOiAqslNaKaa6fkr4RtWmozqn6TONK6hC4YQkdM7Tz1Nv4uIUYMMCO3ebe+P
	F3jq3UEBhTYzMx55uvD7lvHKiV6Ja/MOCyAR/5t/nB1dSIhPCMbeHs9NpFZ+lpzRCw0IhbgVBI+
	rJJmJNSM/1Euqfjgu0e3LNB9RL3+5asyK05FsFl12tObM1+OSHsuGwEAXKs1MlUcKKAxlvc7mwO
	4yCvzk93CTzowL0jGpHWqrhSvrMLRWWkVAXdQSsc8kTDv/3titJTEZc8uhGPCjxU6mpwiXF6HgN
	QkDBPlaGCV1OVqENF1zSPUL/lEfC4UWym29gykVOEPFBi/ubT4ZhzwALDhZgglgnFN369NJiYHr
	quAmij+7marrVeIKfC6uomNEtpeX3H9lL0yL+CAKjMgj2Kl6XshiorvHgeA4gkTacbPoiS0UnMf
	We/CclOU1USQCq6PUTz42fQEVuPz8Qddlw1DEQvpj9fs7qjFsy5UYVl9RylQIZgRZB540BFf67Z
	s9oszONhP2N8gzmLzFQ==
X-Received: by 2002:a05:7023:e46:10b0:1b6:b42:34eb with SMTP id a92af1059eb24-1c9b8c29d6emr3585884c88.20.1797983187244;
        Tue, 22 Dec 2026 15:46:27 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm35118127c88.12.2026.12.22.15.46.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 15:46:26 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v2 2/4] scsi: target: core: Reject WRITE SAME and UNMAP without a data-out buffer
Date: Tue, 22 Dec 2026 20:44:22 -0300
Message-ID: <5737067b-9103-4592-b3a9-06b4cd0589e7@gmail.com>
In-Reply-To: <5813530f-317e-4164-b85d-9e03d36290b3@gmail.com>
References: <3b6ef252-c1c7-4f71-8c40-0acdf84a8c7b@gmail.com> <5813530f-317e-4164-b85d-9e03d36290b3@gmail.com>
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

WRITE SAME without NDOB transfers one logical block from the initiator,
and target_cmd_size_check() only rejects a wrong transfer length when the
fabric driver reports DMA_TO_DEVICE. A WRITE SAME sent with no data-out
buffer (DMA_NONE) or with a data-in one (DMA_FROM_DEVICE) is accepted.
With UNMAP=1, sbc_execute_write_same_unmap() then discards the range
without looking at the data; with UNMAP=0, the backend replicates the
zero-filled buffer that core allocated for the data-in transfer.

Such a command also passes a Write Exclusive reservation as a read: the
non-holder check lets DMA_FROM_DEVICE commands through for registered and
unregistered non-holders. Reproduced on an iSCSI fileio LUN with
emulate_tpws=1, initiator A holding a Write Exclusive reservation over a
range it has written: from initiator B, registered or not, WRITE SAME(16)
and WRITE SAME(10) with UNMAP=1 and a 512-byte data-in buffer, and
WRITE SAME(16) with UNMAP=0 likewise, complete with GOOD and A reads the
range back as zeros.

Reject a WRITE SAME whose data direction is not DMA_TO_DEVICE with
INVALID FIELD IN COMMAND INFORMATION UNIT, the sense that
commit 5024fac61bb1 ("scsi: target: core: Reject emulated data-in commands with a data-out buffer")
uses for the opposite mismatch. A WRITE SAME without UNMAP and without a
data buffer is already refused by the iblock and fileio backends, with
INVALID FIELD IN CDB.

sbc_execute_unmap() likewise parses its parameter list from whatever
buffer the command carries. A data-in buffer normally reaches it zeroed,
because core clears the first scatterlist entry of non-data commands,
and an UNMAP sent that way over tcm_loop unmapped nothing. That
clearing covers only the first entry, though, and pages that a fabric
passes through (vhost-scsi) can be rewritten by their owner after it, so
require DMA_TO_DEVICE there too when the parameter list is not empty.

Fixes: c66ac9db8d4a ("[SCSI] target: Add LIO target core v4.0.0-rc6")
Cc: stable@vger.kernel.org
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_sbc.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/target/target_core_sbc.c b/drivers/target/target_core_sbc.c
index d50be66d32..5f386233e0 100644
--- a/drivers/target/target_core_sbc.c
+++ b/drivers/target/target_core_sbc.c
@@ -319,6 +319,18 @@ sbc_setup_write_same(struct se_cmd *cmd, unsigned char flags,
 		return TCM_INVALID_CDB_FIELD;
 	}
 
+	/*
+	 * Without NDOB the initiator sends one logical block of data-out.
+	 * Reject a WRITE SAME that has no data-out buffer or presents it as
+	 * data-in: the UNMAP path below never looks at the data, so it would
+	 * discard blocks for a command that was not sent as a write, and the
+	 * write path would replicate a buffer that the initiator never filled.
+	 */
+	if (cmd->data_direction != DMA_TO_DEVICE) {
+		pr_warn("WRITE SAME without a data-out buffer\n");
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+	}
+
 	/*
 	 * Special case for WRITE_SAME w/ UNMAP=1 that ends up getting
 	 * translated into block discard requests within backend code.
@@ -1160,6 +1172,10 @@ sbc_execute_unmap(struct se_cmd *cmd)
 		return 0;
 	}
 
+	/* The parameter list must come from the initiator. */
+	if (cmd->data_direction != DMA_TO_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+
 	if (cmd->data_length < 8) {
 		pr_warn("UNMAP parameter list length %u too small\n",
 			cmd->data_length);
-- 
2.55.0

