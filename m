Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797125439;
	b=hbmEqwzaCta2KhbBvx0r8YhO7vPAQ+SUbr1N73RhZD6wOpB1Yw8DgD5k69lAAtqpqJtd
	 fG1mHff/+jftXL0V9SY26R829nmn8RuwTzLqV+Isy4UDqvn3kiBGpom07usTJciKkzfu9
	 ks61dMUDD3Ib1WBzMsM6y9rhaTiXRtR5ICqAUlpiBYpXrp/Lsa5TZ5d1H71yWvgDpNNhy
	 FhbKwhf4mjjDdReIY3N1x2058Hs3RLXDOjCYCsHIELpTp7yCyVxT/+W2Ccj/Atw8JwOIX
	 o5PWCGBRt3OmsFQGdLlvZN1bMyjtiz+NChf57Mp9J6fMR53EOyLGL14XDNOMETblzrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797125439;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HmAZTLWSV2ioOCKN3Gcil4wDxCyaKM0svwXmq4F6Ybs=;
	b=b3ZepG22Pf43g/kmhD7Fd1XYeyexGY76JkTo/a/dGU4ulO3X/mhhuRGIjvzOz86eyfmI
	 LHxe1y1nStN+zvS+/SUO6kuAAgsF3JQgFJKo4oV3aFX6bz6oWMdbNnxKpnO2oF2+lWkX1
	 0fm+tQOUZNfGu0OuKykmmKgQRanW6FU2oM2XAlifrAcy5POUS1lVWpeS5fZZ2vM/9xO9l
	 /dBWzEJVFdhXtFhd1MYsjMQT3fIzTMdy42wpx8TTXmRFvKXPP3LlIcwjpM9D54JY/mCjr
	 Vu2QpgLyabHxg7kflRNuk6bptlujDispn5mStTaiSLOD3B2vL3nTc6bVshdgjQKrICw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DTMynC68;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D43E6606A327
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 01:30:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D43E6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DTMynC68
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b3fb193c03so944299a91.2
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 17:30:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797125438; x=1797730238; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HmAZTLWSV2ioOCKN3Gcil4wDxCyaKM0svwXmq4F6Ybs=;
        b=DTMynC68/VOYkmdIH2abXEjxAOIc+N8IEDAfltjbLjJgEmIe2MxQ+VSZB3NAHUb03w
         KAtpyWDoaJcxN85ta1y94mD7N9lY+aBuQTjgPXlVi8NknnyttrnA5/dH8D5kN3xCn2dU
         vPV0+sgbc7TOz0xyFdMieI8SGpWXdq3ynmZdYM2IYUeERBkl/rZda1xhKXCr8VH4mvcK
         nKWqNLjGbkQ8qQj9iELff4toR78XdY71iAW7n33bC9HnaIb0PApMFnVdCw/iSTjWm7cV
         5TlHxtWeij/rgTtEPxwVkDLx5pXEIfyPcXLNZRm2XPFDSx7PbaGCXUlXM6CGSEOCRkjJ
         T5yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797125438; x=1797730238;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HmAZTLWSV2ioOCKN3Gcil4wDxCyaKM0svwXmq4F6Ybs=;
        b=g7tsBj48uvxIbOqwEbEpB0L2N2nD7ycI6qn6KAIZ0CnfuNXVWshW4u9o7ydwFY+che
         uKzlENnA/Mv8Q9KyfmL8MrwjHRXzSQyR3QSdEDGAxRJ9kMjaQCl8sr+YoUE8vMcrpkX9
         21wNeSkMVo+OSyKMm7Ws/oOwi8XbS9UlNCsvaYvZff+HwTSJmIJ6Yv+4ZKIyM+sSiBpB
         RPTGJ5s8gd6wmF2/XjPSPXlHANG6QJRNP9pe8YAo6MzLbyL6JhXup0wWr+XyfEwkHWrM
         9XFPqF99ij5PNDaU7iR61t91kopWZbPFQvPf4DbuIHZp48dGX+5LxWkAEgJImBR0l08/
         wyqA==
X-Forwarded-Encrypted: i=1; AL+hErEquoJGi/tNC8NwQZ8bDssgxkexkTZDQAi7Js7wx9vfUO5iAhAvwPS0rx/rc29gq+rSus+1gLI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHALywkd4K9HU8xi4PqANyb+Cr0iSMK28bOAC5wLO9mw5279jyb
	KSGFZNTKF12nbVURw3xDgAhMskSd0Fei2bfA+NhulMf8wh593Ka+8xMR
X-Gm-Gg: AZFdTZfzuKnpNEu+HHhq4ISuekKUPTJPbzbbik0qj128pZhDDqz1Sfa/8/qGhX2G+1M
	gPPMWj8Z3oHWZuOtPkf9WCsefakKdZx180oWH8yRpkKBlZZMl2TGUpGMYKfunesf8YVK+ok70Pn
	eqnMA5/PqKX8ULSFfW11V7XVE5iAPRhIh7uEJMYCuvryAjAYnENVB0zEmuNHEgkGrlhEV+BsvcQ
	JNtddJWEcRYMghQkB4WNFfklg+PS9SsoDwIsqd6EkInVdbl82v/zgjctAZCI7EMFvljW4OcmjaO
	Jfh/5XNQIhO/Uc+rlK7p0YFRIbcQT5pEqlsLwxZfa5Y+iAeKm9sHXAs4f1skQkbK5FRhg4hfRBR
	ciYgGh9TA7P/hXEBTc3hMIR2lb/zL7M4KBpH7xxfle4CBMKkJOlQ2/Dk51cdEHNs0tnSXYoWvRU
	QJDFheHRogHGzOk25rmGSm1viquHBAbG14BV5qm9ch1/1f/YANukoCrTK8pe+B2d4Hmt/vRY+c+
	/Pes39yKefuRfLmSdOlddEXFb6z5ezitPAb8VJA7V2L4vRCnpSkGYOsK2kWHuJYwP3k4atQTB30
	0ukiUtkLTBg0OBHFaDDJZ5k89uDd28A84VuJRiSanmqPeeeuaaxvR2N1qC0fttgfoqTKxouCdto
	6Uz8Hz3YYJgBlqrdteugYpXOIpSwzKcnG7fVS5L6C9CULZ+Qk8tGa2O8=
X-Received: by 2002:a17:90a:c88b:b0:3ac:fe93:a731 with SMTP id 98e67ed59e1d1-3b8e0746527mr2076131a91.56.1797125438142;
        Sat, 12 Dec 2026 17:30:38 -0800 (PST)
Received: from localhost.itotolink.net ([42.119.84.11])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bedf0949sm10127164a91.2.2026.12.12.17.30.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:30:37 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: linux-nvme@lists.infradead.org
Cc: hare@kernel.org,
	hch@lst.de,
	sagi@grimberg.me,
	kch@nvidia.com,
	linux-kernel@vger.kernel.org,
	Lee Seong Hyeon <ihopenre@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v4] nvmet-auth: fail the transaction when the hash was changed
Date: Sun, 13 Dec 2026 08:30:09 +0700
Message-ID: <20261213013009.244493-3-ihopenre@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213013009.244493-1-ihopenre@gmail.com>
References: <20261213013009.244493-1-ihopenre@gmail.com>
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

The hash negotiated for DH-HMAC-CHAP is kept per controller in
ctrl->shash_id, but the challenge values belong to a queue:
sq->dhchap_c1 is allocated with the digest size of the hash in use when
the challenge is sent, and sq->dhchap_c2 with the one in use when the
reply is received.

nvmet_auth_negotiate() falls back to a hash offered by the host and
writes it to ctrl->shash_id, so an AUTH_Negotiate on one queue changes
the hash under a transaction which is in progress on another queue.
If queue 0 got its challenge for SHA-256 and queue 1 then negotiates
SHA-512, a DH-HMAC-CHAP_Reply with hl = 64 on queue 0 passes the length
check and nvmet_auth_host_hash() reads 64 bytes from the 32 byte C1:

  BUG: KASAN: slab-out-of-bounds in nvmet_auth_host_hash+0x3ae/0x820
  Read of size 64 at addr ffff8880034957c0 by task kworker/0:1H/94
  Workqueue: nvmet_tcp_wq nvmet_tcp_io_work
  Call Trace:
   nvmet_auth_host_hash
   nvmet_execute_auth_send
   nvmet_tcp_io_work
  Allocated by task 72:
   __kmalloc_noprof
   nvmet_execute_auth_receive
   nvmet_tcp_try_recv_pdu
   nvmet_tcp_io_work
  allocated 32-byte region [ffff8880034957c0, ffff8880034957e0)

The host does not have to be authenticated for this: a Connect for an
I/O queue is accepted while the admin queue is still unauthenticated,
and both queues take authentication commands.

Remember in the queue which hash its challenge was generated for, and
fail the transaction with "hash unusable" when the controller uses
another one by the time the reply or the Success1 request arrives.
These are the only places where C1, C2 and the session key are read:
nvmet_execute_auth_receive() frees them once Success1 has been sent, so
Success2 needs no check.  The buffer length for Success1 is checked
against the hash of the transaction, so that the host gets the Failure1
rather than an "invalid field" error.  The check relies on
ctrl->auth_lock to keep ctrl->shash_id stable while a command is
processed.

When building Success1 fails, the queue is now moved to the Failure1
step like on the other Failure1 paths.  Before, it stayed in the
Success1 step after the Failure1 had been sent, so the challenge values
were not freed and a later AUTH_Receive could still return Success1.

This was found by code review with the help of an AI coding assistant
(Claude), which also drafted this patch. The out-of-bounds read was
reproduced under KASAN over nvmet-tcp on v7.4-rc3 and no longer shows
with this patch applied.

Fixes: db1312dd9548 ("nvmet: implement basic In-Band Authentication")
Cc: stable@vger.kernel.org
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---
 drivers/nvme/target/fabrics-cmd-auth.c | 28 ++++++++++++++++++++++++--
 drivers/nvme/target/nvmet.h            |  1 +
 2 files changed, 27 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/target/fabrics-cmd-auth.c b/drivers/nvme/target/fabrics-cmd-auth.c
index 7b35757c00dc..31c4b0880e91 100644
--- a/drivers/nvme/target/fabrics-cmd-auth.c
+++ b/drivers/nvme/target/fabrics-cmd-auth.c
@@ -47,6 +47,15 @@ void nvmet_auth_sq_init(struct nvmet_sq *sq)
 	sq->dhchap_step = NVME_AUTH_DHCHAP_MESSAGE_NEGOTIATE;
 }
 
+/*
+ * Tell whether the controller still uses the hash that the challenge of the
+ * transaction on this queue was generated for.
+ */
+static bool nvmet_auth_hash_unchanged(struct nvmet_req *req)
+{
+	return req->sq->dhchap_hash_id == req->sq->ctrl->shash_id;
+}
+
 static u8 nvmet_auth_negotiate(struct nvmet_req *req, void *d, u32 tl)
 {
 	struct nvmet_ctrl *ctrl = req->sq->ctrl;
@@ -381,6 +390,18 @@ void nvmet_execute_auth_send(struct nvmet_req *req)
 			NVME_AUTH_DHCHAP_FAILURE_INCORRECT_PAYLOAD;
 		goto done_kfree;
 	}
+	/*
+	 * The challenge values of this transaction have the length of the
+	 * hash they were generated for.  Any queue can make the controller
+	 * switch to another hash, so do not go on with a different one.
+	 */
+	if (data->auth_id == NVME_AUTH_DHCHAP_MESSAGE_REPLY &&
+	    !nvmet_auth_hash_unchanged(req)) {
+		req->sq->authenticated = false;
+		req->sq->dhchap_status = NVME_AUTH_DHCHAP_FAILURE_HASH_UNUSABLE;
+		req->sq->dhchap_step = NVME_AUTH_DHCHAP_MESSAGE_FAILURE1;
+		goto done_kfree;
+	}
 
 	switch (data->auth_id) {
 	case NVME_AUTH_DHCHAP_MESSAGE_REPLY:
@@ -478,6 +499,7 @@ static int nvmet_auth_challenge(struct nvmet_req *req, void *d, u32 al)
 	req->sq->dhchap_c1 = kmalloc(data->hl, GFP_KERNEL);
 	if (!req->sq->dhchap_c1)
 		return -ENOMEM;
+	req->sq->dhchap_hash_id = ctrl->shash_id;
 	get_random_bytes(req->sq->dhchap_c1, data->hl);
 	memcpy(data->cval, req->sq->dhchap_c1, data->hl);
 	if (ctrl->dh_tfm) {
@@ -504,6 +526,8 @@ static int nvmet_auth_success1(struct nvmet_req *req, void *d, u32 al)
 	data->auth_id = NVME_AUTH_DHCHAP_MESSAGE_SUCCESS1;
 	data->t_id = cpu_to_le16(req->sq->dhchap_tid);
 	data->hl = hash_len;
+	if (!nvmet_auth_hash_unchanged(req))
+		return NVME_AUTH_DHCHAP_FAILURE_HASH_UNUSABLE;
 	if (req->sq->dhchap_c2) {
 		if (!ctrl->ctrl_key) {
 			pr_warn("ctrl %d qid %d no ctrl key\n",
@@ -533,7 +557,6 @@ static void nvmet_auth_failure1(struct nvmet_req *req, void *d, int al)
 
 u32 nvmet_auth_receive_data_len(struct nvmet_req *req)
 {
-	struct nvmet_ctrl *ctrl = req->sq->ctrl;
 	u32 al = le32_to_cpu(req->cmd->auth_receive.al);
 	u32 min_len;
 
@@ -547,7 +570,7 @@ u32 nvmet_auth_receive_data_len(struct nvmet_req *req)
 	case NVME_AUTH_DHCHAP_MESSAGE_SUCCESS1:
 		min_len = sizeof(struct nvmf_auth_dhchap_success1_data);
 		if (req->sq->dhchap_c2)
-			min_len += nvme_auth_hmac_hash_len(ctrl->shash_id);
+			min_len += nvme_auth_hmac_hash_len(req->sq->dhchap_hash_id);
 		break;
 	default:
 		min_len = sizeof(struct nvmf_auth_dhchap_failure_data);
@@ -623,6 +646,7 @@ void nvmet_execute_auth_receive(struct nvmet_req *req)
 		status = nvmet_auth_success1(req, d, al);
 		if (status) {
 			req->sq->dhchap_status = status;
+			req->sq->dhchap_step = NVME_AUTH_DHCHAP_MESSAGE_FAILURE1;
 			req->sq->authenticated = false;
 			nvmet_auth_failure1(req, d, al);
 			pr_warn("ctrl %d qid %d: success1 status (%x)\n",
diff --git a/drivers/nvme/target/nvmet.h b/drivers/nvme/target/nvmet.h
index b87a96a8de7f..d45092a09155 100644
--- a/drivers/nvme/target/nvmet.h
+++ b/drivers/nvme/target/nvmet.h
@@ -169,6 +169,7 @@ struct nvmet_sq {
 	u8			sc_c;
 	u8			dhchap_status;
 	u8			dhchap_step;
+	u8			dhchap_hash_id;
 	u8			*dhchap_c1;
 	u8			*dhchap_c2;
 	u32			dhchap_s1;
-- 
2.53.0

