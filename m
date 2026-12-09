Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796777571;
	b=dbvYsF9zoX2cL3hl0pPYev25q264sFrSlvpdlBY5+wFP5oZflEn+mxa5e3tcidX1B2c8
	 vCH3JQz4XhH9EA0fJwcsy8sXklwUCcXuJQncHeGp4MzV1MBtBz/6YVNmV8vAD8LF0NZsE
	 nz4TOP6ixYxkBwt+fQ5EGO3tAvqOMRPBUJJ+t2oarHvbI46vXy+BFtGiTfqVmcDuOZ0bL
	 H/YLa/8k4JSUX/6G2Hd5Za2iDR5xitm9zWAzvMVLB7w9BPN3Au/0H3152POiTCsATUsSe
	 Bxz8DRROJ8Ht5Z2F97zm+fcnf213LGo9IFf17u7sXLkditgHo5NAbzQBWKN7zhqvoiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796777571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=EHdcLKTf4nJo8DzuYfuePHs9CyGrYZLRApEZTYHsprw=;
	b=uI/9fOnsjQVhrT5OC/PaeJN6vY8DOfrj7nP/tyCpvFbsPD6MtCv0+FVbDdAVqnBRVqny
	 795GfvGchULhEhH+UzjK2RVjjuKL5heFcZr41Vy7VZLqmdXJ1OjHW7clrQB32G5R1YByc
	 x8Rrx9VpkNjsLy+XP1aislAXEZgcD8gppopfh/X0iK9QjoBjeaKXn+rAGwTan0R+chQIc
	 GQt5dNjp3g3GBUuCwx5KRRby+9whGToQBdM+KuJH3l2dLyisMEWJuhSLmEUcsdnITbcVa
	 Xr/NbKvlVsh3lriFIeXboCA504rLJn1ZA9uttAPx1wSA1N+JFVYX4roMKwmgfqL8ZHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solveintelligence.com;
	spf=pass smtp.mailfrom=solveintelligence.com;
	dkim=pass header.d=solveintelligence.com header.i=@solveintelligence.com header.a=rsa-sha256 header.s=google header.b=PEJ40R0x;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3F4B606A320
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 00:52:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3F4B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solveintelligence.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solveintelligence.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=solveintelligence.com header.i=@solveintelligence.com header.a=rsa-sha256 header.s=google header.b=PEJ40R0x
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso118848f8f.3
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 16:52:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=solveintelligence.com; s=google; t=1796777569; x=1797382369; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EHdcLKTf4nJo8DzuYfuePHs9CyGrYZLRApEZTYHsprw=;
        b=PEJ40R0x6gXDIrDHkzTZfObER33prThUEhUoKXMpTwhFNX61r5X+5OGVsT4CB6Uqvs
         5bb9UvCDFhqkDFsolMFJSeVuQOyeQS9LAi2SG6orGBtr9lpX9jt+8iecXV3DeR+ocgai
         xK93sLjajmCUsa/2hqo9hbmoLDLeG3liQdKMfM9GNSzaDzr1oD2F8r9i5Ql7ShLlX11c
         ObGQIIRT863VBBvukUIVL2/shnsGYg89wv/W0HcwcMScO5629JbWb1flbYDZkT8wxU9j
         III1q3Ml15KREFO/yRw78NvrKVuE12r9/Wwjh6iFYQrLEBUCOj1BRnrUvqdstdWixyfM
         /rGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796777569; x=1797382369;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EHdcLKTf4nJo8DzuYfuePHs9CyGrYZLRApEZTYHsprw=;
        b=xcVT1LW3hoU+os70+lq6+lNF8HDRLvyBn+iTK06Mffk/B5wYhWAAlHDYolLofpoQMM
         aVphy4fEFDAYGUiAsaRWZb+oB6XD3j9Smf/X+34mEio31v7JiAbH2ThB06SiPkdgWNhA
         hQOGAIh7HWSFXXZm9e76JLlLdTkfZuF7YFypwMuDmPWyT6qgcXcPsxFZQyd7I8mtwEJI
         U9b4TitiaEdQ8cDBN/+g2yPa0CDSgz6xt7X1K0Fbcco669HvkaIqd2B170+LKRXEMLj/
         k9u+JHi9K2YkHf3cHqPUeUK24DJ+pBpzhOUE+ArXm6tsyc8UH7iXGjYI7JSuArH6qkcY
         A9Aw==
X-Forwarded-Encrypted: i=1; AL+hErG7bn0v1CGZqrHSPWgGZv7PHTFJC+vAerZBHZ0NWbug8EXnmugvec8pnPJu6l7Ep9GHbwfaTTE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZXeKJ+2xXeU9qPq60lRlfJXQsTWOeYywy7y3RaT3sPjunY+Vg
	3phv9q+1qRKWDW9Z3BDV1LORousvxyjb8tbMXX/8h85e2hwst1O/0F2CfdRA3KuymmY=
X-Gm-Gg: AZFdTZe33CPJJLNIKtkWtjpDVenKEPqLEwJyyb42Zua28bdN29+/wBkTX61sBmY9/iG
	DMfX3HP5Q3lSmxtbbGyiP7Y7nBNT1i9GeTvGEBZxB2XUjjfadtUpq3gmD33nC7TG5AY0hc4iJwH
	1sUaS7QEUVf/T7ZUaChwU3tPaS8wPAAJHrRUWKEo/+yGlbe/lySbkyn/ZEuG9eXjKO9USpvgG/P
	CBS1aWXsge5bbpLCrG/34gW4OuScY0EhDaIXkN4RMsNG5hshwkpatnusnJXw7Qm2l9B6E4b/2y2
	pGjA7UhNY0b9sIwRLI+aHeNbBeKRDUkO0BmaumVcrbZbAqO/yoGcdwFdwtN8OW1hdCv8jzh7kih
	jycH8lU4e3PKsLHwUYBHyrD0EpsI+2+sMyGi5HkrmpHIAu0M58awWpeJjU5uZnC5qw+X3w7xEiC
	tVWnqcYJesTO7x2zPH+2estPcDUd7wc32OD59WFNJBnW7u3yIErjZC6elrd/TI6LJIeEHhBTNEP
	aoOdKF0WzOJn8/e3tfswO9X027M8CtmE/khoZpHec/p/Wq3JjcpidF4Yon08mQBwmPv6xrtMp+F
	LE4DVBI4NuK0wtPPjHkEhiEOH/Ot4iNwnjXC0enRdtqltTR/bGOtgZ/9ibnrjUWjdSWEpVPpWy6
	49slVboci0LAbD1EFNlQpCnSpuEuha2beemHlV+T3Wf+DNGq3ybZrpDlu4vnmrmXIcJlUw08bE/
	WlHpajgmz7+6QzCFdOiHJqR4nLaA==
X-Received: by 2002:a05:6000:18a6:b0:492:3982:a80c with SMTP id ffacd0b85a97d-4e0496eb61amr2205505f8f.29.1796777569458;
        Tue, 08 Dec 2026 16:52:49 -0800 (PST)
Received: from localhost.localdomain ([213.86.244.133])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca70e7sm2856613f8f.2.2026.12.08.16.52.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 16:52:49 -0800 (PST)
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
Subject: [PATCH 2/3] scsi: target: iscsi: keep the SendTargets key across Text continuations
Date: Wed,  9 Dec 2026 00:52:35 +0000
Message-ID: <20261209005237.41766-3-tomas@solveintelligence.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261209005237.41766-1-tomas@solveintelligence.com>
References: <20261209005237.41766-1-tomas@solveintelligence.com>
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
change the response arrives in three parts.  isert is compile-tested
only.  The analysis and this change were done with the help of an AI
assistant (Claude).

Fixes: e4f4e8016e68 ("iscsi/iser-target: Support multi-sequence sendtargets text response")
Cc: stable@vger.kernel.org
Signed-off-by: Tomás Perestrelo <tomas@solveintelligence.com>
---
 drivers/infiniband/ulp/isert/ib_isert.c |  6 +++---
 drivers/target/iscsi/iscsi_target.c     | 18 ++++++++++--------
 2 files changed, 13 insertions(+), 11 deletions(-)

diff --git a/drivers/infiniband/ulp/isert/ib_isert.c b/drivers/infiniband/ulp/isert/ib_isert.c
index 7cff1fafe..501fe25a7 100644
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
index 6cb2941db..fb444b5a8 100644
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

