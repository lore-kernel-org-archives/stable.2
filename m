Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785288;
	b=M+kRU8dI6n9lcriFG2A7r9ROvnKAg6KcwPtp+QvnZdZDvKqBhQtaF7cG5SaYVJrfzTJi
	 pxcKCD2Xt4UZjODY/TI+VCAAI54CuimhuBAdz7bfBvwSDbh6LFrH82ZcbbrM8QPesBHJm
	 IBOMUKDtLK6Ddp9cKys/86rJO3fKTmIp0NGnTWq9yXJ0tOaD+UC7lPGACVbJcCnO7FHnA
	 vrvGrfOsBO+juKa0Di4bvTfY9iJYMTbYa2pYlwCePgkfS++wKG1YBLi6EpM9xDc2sU/Zl
	 HPpW4MLQTBS3PiKLAZi0ySlSO8+CbDLdIm6+eDC9y2yMcO8eAglwKpvIRVeguIHRTFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=aMIRUVjYorgU9OZGDfP2yVo5Goyv/hCf3d/B8+pmQNc=;
	b=4RLowZ4pWZRDmbiWiMKxUlYwhAZQVDHloX9zJuEsb+eCmDYj8FELQHJ2mBID0FJHDQio
	 FwaU1GS3Ge1t7fNeqJK8/GCVe33uQB9rS1Jx6hWJnJdl9fKy06/4Y1YoGqmkGccyNdoXu
	 p1KbNZiB3OLeVEuU4ftchG+B/1AxJgLYZEIghe9PKFoUZPF7ZnIhul/vfd1HmDIa+UENs
	 SyOkOR9rAejNTcabbaKvfgZRT6fgoaCC04MChZsPzX4KwuYfFJ501XK/toOfNEpncjHwm
	 AUNfg9h3xsxV5NO+RQ5tt3fREs+ES9ik1att0wTiO2zDIozwWVLIDULWJRp1IWesjCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solveintelligence.com;
	spf=pass smtp.mailfrom=solveintelligence.com;
	dkim=pass header.d=solveintelligence.com header.i=@solveintelligence.com header.a=rsa-sha256 header.s=google header.b=crCIre96;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EF7C606A32D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 03:01:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EF7C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solveintelligence.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solveintelligence.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=solveintelligence.com header.i=@solveintelligence.com header.a=rsa-sha256 header.s=google header.b=crCIre96
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so2740185e9.3
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 19:01:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=solveintelligence.com; s=google; t=1796785287; x=1797390087; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aMIRUVjYorgU9OZGDfP2yVo5Goyv/hCf3d/B8+pmQNc=;
        b=crCIre96cIrVAgcYvqqdZJOIb1nl4d45o7mN7R/6dxvmGwSYlbfTaUSqoLPRhG5Dul
         GWpewj6gj33Lte1CQn35h5/w4jvYFIYs39eq04b7YEb8T/Ys7TAuK2l6mGDyuT/5bgP6
         L1c2GFa0A5m6Dgl9VxgRvtSElIW/jk4yu2aq2uGdbm7OgnatrZb/X83wNndJDCO7Hz1x
         D9llgXSgc1RPudw2CrjNA7rl6jtThHjGngmLUQBFA76YOxRqjiI2++St6JpAkb6cQybA
         +rbQuZrQ7QE4MuYyahFESBJ1ukJylxoRyelOtm7h0FhlxHBNR7Jd25OrlbpGVOzHLBx0
         kYEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785287; x=1797390087;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aMIRUVjYorgU9OZGDfP2yVo5Goyv/hCf3d/B8+pmQNc=;
        b=qfKU3j2q2/x4mR2WsbRxtSIJfLQwY/4RgKdq88vth1jAgWjUn3CU6OYXaYUgLP1SSg
         iCc21Mo7lPHHmCSUyFFTjE+Krs4I8EogHo5EClMCR47mC5OETba5bzX0oBfA/g+6hewx
         +htKYSSAiLX19x9GMyx9d9XazweHqmofsC5lJb6pY29XdYMfGWQZ+DQkBNDaQoSxp5jJ
         yxVeBXfPMcoDXvCQDDaaElxFIKBEBvuU1GzTv/xSSJxD1oJ+NPWFKXUTm4dvvkxOTUmw
         RIAJPCLPUERHbcx8JxXIXOz18JYRGol44JHBReD6+dqQoDCiMHfXcn9fj76H0EDkxKxU
         neVw==
X-Forwarded-Encrypted: i=1; AL+hErELvPC8DqYNadxS5DdRJGP2ZLJsP80Nou4Rw0s1P44IuvqQvuwYRkymsCYrCkqdjTyR4uVq2Bs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8dGi1fzIBwlykaGgBv7c0Pg/ffRp8EUy2VlODvaZEXPf7SjpS5
	+nzcKPj8IpGaCqwCItwDvliM6AAM5ciIquTbOLV+zq2CblJfpO+Bv9A5Q4bspdoNWnM=
X-Gm-Gg: AZFdTZcqsZx8GcptUEuuz0iyHTkqt9clH5Nyy2ZISa5LihzLt4Vjzo3g9oyWkTGSgXe
	qDfqKMTg0kLMBu5J8zqximvNulB7qRvraPsJX10z4t5T/r7xdoAOTUI8gmuTcvvC78F0pIMc6eQ
	PkUMkUH1vml51J6taBeys01fwaXibCTh8k7M3lyx6lXC1v/pqR6OD3c1c8lDczxms9asfKnxI++
	fBFK/mMI0i6jSomF5S6Kky+jjI58pu+de/fqpFhcLioXOF+Rw/mwbc/Jnh5JbVKKFtF5R0ZtlM9
	0uPoIa7pedBpHcbnSRZ7SjWd95eFEAyLfhPLtgeMlq9m1fR2nBWVKemh4zhWm78s7LYKQhkvmBb
	zLuTx7IjUgN4Khp80CS0IVeei2sMf7Mj3dQLTjeGCqGZKvjQJOnZAsVRTBwjHr3udtMZ4chvip2
	l7Da7UMGd9d1IX6nGGc8W+xgQu+EhSppSRVU0ax/0oeINeLv6srRvqopaAuXEqMfPrSJyZ4KDKG
	PZjVFiYzN1Zn6Q1KEiPqXis3VY7H1mC/kp/HaD7MWInXgeOKzXuECtdk9b+ssm37dFPWL0owDH0
	HbdQIDX8Yw8jucxuhNqz9Xp+b1fGA9T5uSEN6FQIElYgYzmo1cynOthpcQi1ICLMp2upb15My5K
	VUQGd34cZ4ztIWHRXzYItoEOd6LXhMs+55029x/UD/zfFt0/seWq9ocvk2q8hRiI+R11ppH6YDV
	4UGnqYGqnf4lorh+6BWrmSNrpIvQ==
X-Received: by 2002:a05:600c:3b18:b0:4bb:6687:5394 with SMTP id 5b1f17b1804b1-4bc0ed14a7emr28560885e9.9.1796785286879;
        Tue, 08 Dec 2026 19:01:26 -0800 (PST)
Received: from localhost.localdomain ([213.86.244.133])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e028671642sm2846664f8f.26.2026.12.08.19.01.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 19:01:25 -0800 (PST)
From: =?UTF-8?q?Tom=C3=A1s=20Perestrelo?= <tomas@solveintelligence.com>
To: mkp@kernel.org,
	sagi@grimberg.me,
	jgg@ziepe.ca,
	leon@kernel.org
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	=?UTF-8?q?Tom=C3=A1s=20Perestrelo?= <tomas@solveintelligence.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/3] scsi: target: iscsi: keep the SendTargets key across Text continuations
Date: Wed,  9 Dec 2026 02:55:41 +0000
Message-ID: <20261209025542.89773-3-tomas@solveintelligence.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261209025542.89773-1-tomas@solveintelligence.com>
References: <20261209025542.89773-1-tomas@solveintelligence.com>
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

iscsit_setup_text_cmd() frees cmd->text_in_ptr for every Text Request,
including the empty one that asks for the next part of a SendTargets
response, because iscsit_process_text_cmd() takes a missing text_in_ptr
as the sign of a continuation.  For SendTargets=<name> the TX thread
still needs that text to select the target, and
iscsit_build_sendtargets_response() passes the NULL pointer to
strchr():

  BUG: KASAN: null-ptr-deref in strchr+0x1c/0x7c
  Read of size 1 at addr 0000000000000000 by task iscsi_ttx/135
   strchr+0x1c/0x7c
   iscsit_build_sendtargets_response.constprop.0+0x10c/0x520
   iscsit_build_text_rsp+0x94/0x2c0
   iscsit_response_queue+0x330/0x8e0
   iscsi_target_tx_thread+0x1c8/0x2dc

An initiator that follows the protocol gets there when the portals of
the target it asks for do not fit into its MaxRecvDataSegmentLength.

Keep text_in_ptr and recognize a continuation by its Target Transfer
Tag.  isert_handle_text_cmd() stored its local pointer, which is NULL
for an empty request, unconditionally; only store it when the request
carries data.

Seen on 7.3.8 and on mainline a881f0a88e12 with a target that has 24
portals and an initiator using MaxRecvDataSegmentLength=512; with this
change the response arrives in three parts.  isert was tested over
soft-RoCE.  The analysis and this change were done with the help of an AI
assistant (Claude).

Fixes: e4f4e8016e68 ("iscsi/iser-target: Support multi-sequence sendtargets text response")
Cc: stable@vger.kernel.org
Signed-off-by: Tomás Perestrelo <tomas@solveintelligence.com>
---
 drivers/infiniband/ulp/isert/ib_isert.c |  6 +++---
 drivers/target/iscsi/iscsi_target.c     | 18 ++++++++++--------
 2 files changed, 13 insertions(+), 11 deletions(-)

diff --git a/drivers/infiniband/ulp/isert/ib_isert.c b/drivers/infiniband/ulp/isert/ib_isert.c
index 222cf0cef..4a38c49f3 100644
--- a/drivers/infiniband/ulp/isert/ib_isert.c
+++ b/drivers/infiniband/ulp/isert/ib_isert.c
@@ -1214,10 +1214,10 @@ isert_handle_text_cmd(struct isert_conn *isert_conn, struct isert_cmd *isert_cmd
 		text_in = kzalloc(payload_length, GFP_KERNEL);
 		if (!text_in)
 			return -ENOMEM;
-	}
-	cmd->text_in_ptr = text_in;
 
-	memcpy(cmd->text_in_ptr, isert_get_data(rx_desc), payload_length);
+		memcpy(text_in, isert_get_data(rx_desc), payload_length);
+		cmd->text_in_ptr = text_in;
+	}
 
 	return iscsit_process_text_cmd(conn, cmd, hdr);
 }
diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/iscsi_target.c
index fa12b209f..06b8e3702 100644
--- a/drivers/target/iscsi/iscsi_target.c
+++ b/drivers/target/iscsi/iscsi_target.c
@@ -2165,8 +2165,6 @@ iscsit_setup_text_cmd(struct iscsit_conn *conn, struct iscsit_cmd *cmd,
 	cmd->cmd_sn		= be32_to_cpu(hdr->cmdsn);
 	cmd->exp_stat_sn	= be32_to_cpu(hdr->exp_statsn);
 	cmd->data_direction	= DMA_NONE;
-	kfree(cmd->text_in_ptr);
-	cmd->text_in_ptr	= NULL;
 
 	return 0;
 }
@@ -2179,15 +2177,19 @@ iscsit_process_text_cmd(struct iscsit_conn *conn, struct iscsit_cmd *cmd,
 	unsigned char *text_in = cmd->text_in_ptr, *text_ptr;
 	int cmdsn_ret;
 
-	if (!text_in) {
+	/*
+	 * An empty request with a valid Target Transfer Tag asks for the next
+	 * part of the response.  The command keeps its text_in_ptr, which
+	 * names the target a SendTargets=<name> request asked for.
+	 */
+	if (hdr->ttt != cpu_to_be32(0xFFFFFFFF)) {
 		cmd->targ_xfer_tag = be32_to_cpu(hdr->ttt);
-		if (cmd->targ_xfer_tag == 0xFFFFFFFF) {
-			pr_err("Unable to locate text_in buffer for sendtargets"
-			       " discovery\n");
-			goto reject;
-		}
 		goto empty_sendtargets;
 	}
+	if (!text_in) {
+		pr_err("Unable to locate text_in buffer for sendtargets discovery\n");
+		goto reject;
+	}
 	if (strncmp("SendTargets=", text_in, 12) != 0) {
 		pr_err("Received Text Data that is not"
 			" SendTargets, cannot continue.\n");
-- 
2.47.3

