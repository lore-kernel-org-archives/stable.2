Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797102279;
	b=rEhHUwhXKsPa3F3UVc96F6vxzjV3JPDFtGVtO4TFyRKQ4GN1Aj7L5mjleSA79OdcQ1J9
	 OVPQcCWUnTYHU4QouHCYD5IX/GTb9WkXKwKBIGNFcilY2fJp8UnDtll9Dz8uP2h6jT/MX
	 Bl/1hBssFTDoPsNLFBfQKzJjPlcsosN9xuAkMlhNYjLCArfppwOn4PoXqCRRyHzQSrj7P
	 YziC1OlSuKTGRKOzIh+tGVW0/p0cygVlBc4JCQosYMAR3Z93yeuULrB7VhNYhZif+ogY+
	 Ez/SyHsGEKcKIaF5DHCYwpghhBJH0YebUPhsRpcyU6N30bjtXfbzikm1lmKW3/xaIEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797102279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A164FtDY0JBH/aIsxIKdKUhku3KItMd7hAWzzA8CasE=;
	b=r1eQPWPsCVsaoViF2hKUqTHeNPTuJv9N/cBfCP4v8B7SMv+DzknsbQn88Ehrnp29XWlc
	 EdYk66Uiz2+XI2zT1e0+uPMi4rKgNC94WbTHawPLNH73cdg9gLRRAKrj9Xewf+s9cr3c0
	 gzz60tqozy/Xmd9Q/uanEVGwVq+ovZPcJfDxdAlzJgw8UC7ERjWxaKvZAFToJiyQGY41v
	 B5va3XBC5vqSB8bhu3KlaVBNual6K+1QSw9U3VhCT3wBggwrGez/AYe52LKAcMNUn7On5
	 3oJNsb+wnMG2o4qbZx6nstgdjDKiYlevVLcwlpWXZDJTvNM+7Y6sstGcJWKjzWbALkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q2+4lZPn;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AC91606A33E
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 19:04:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AC91606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q2+4lZPn
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386ab9ab619so3176847eec.1
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 11:04:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797102277; x=1797707077; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A164FtDY0JBH/aIsxIKdKUhku3KItMd7hAWzzA8CasE=;
        b=q2+4lZPnbNnuKSkTO5Xoc4vT4pgvK4t+oEu9ReA3eUwR0rZlYWHlvd6ABD+uokf7Uh
         TuoSi8Y4/2hxTYbAKyMUf8OjBRJFxy+XBk3/pY8TXA6kSm/IwyPY00SQWxoionpnFfJL
         ceC0xHZwmjaYwAxammzpollwJUHfUL4o6+YStpOalf61TXWRDkw13mP98OtGVpyLQFNr
         McKNk8jIiAhnFq4W4rzcrt4u+PV37utIYRF+ZUEpssEJVClpnH33nliV+Z40/wKxI09v
         xN5qOjlJaxH4l5Bjj+fYUFNk1qjG+o2qLLtMfTDo0UUqF1h5XKfgATQwpLTdXDxRWUj8
         0FZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797102277; x=1797707077;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A164FtDY0JBH/aIsxIKdKUhku3KItMd7hAWzzA8CasE=;
        b=KDeDDxFk+emouzHPTqNQKZmDFtRHSQOUzgASNRzUubCBTfJr32m3nUn2kwEQIguuvE
         MxZwSz1mGtrKQFeM9lWEBkJqF9jT1gHf7aOqKlOlksESnuGsTuJSGUyOs//GOvEPql5R
         sJyYGCfxvakOCl9tX7g/GSwhF9eGli+ObuYNRy9WOK9HIyOdT7f9JFVN6Ap42UJ0wOP9
         k/n/Gt7phbLIULHD5z1bMsYORwUrIC5NVzgLT/sWu8n8PhHzFwHxotEjx0to4DkgIOOT
         +CxLsN+2U41UiBydOwgRZjKYn9dxsi/FpiM1erLtJjngZq9XCQjPek9ghzfx2Q+pFi4B
         LoCQ==
X-Forwarded-Encrypted: i=1; AL+hErFR3Rmdqc2YjieiyHjXGhbpCIbpw9yBwoQU6V4YSkYZCK1vBruviddtg1QumK7hA/LWGrbekq8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHv/frrFSLYsOrQs8ZH8rUeKzuO6PdXw8jhXPzdbZJDIpdw9ooO
	+hs2TbciouLKLxGAufwQ5lrFE9JfCHJGCiElK5aAbwcPmL98tNEWloKuPwYj3y2P
X-Gm-Gg: AZFdTZclX5u7uti9i/RDqIUuRNHouyfnqIyFK511zxviENZkWmNY6hjUjfP0Hj6nLsA
	wH1nMA7lWNb9urzZHb9mJfquVvBgZqmq913+B2Bh3NAIKf4i2J7PjDXi0mtDZu7UpXkwIfYbQu1
	Q5Gn4qOjp+HzfXqzv9vc9WUNsq+o+KCdPGiYfJgrS0mU3aL6JXl19PoNHz6RT5tbgRluIjYVm6s
	HD9Ltw03wI/8Tphb6WDQgM/3wRhIsr6nbLIf9kSZ0SgBzjxtf0i0TClRHJrfFk86ySbUgfn0FRa
	Wl3QbMF0tBN5YaYR5+9lp/unjKcsqFxnyFeTf+DWsGSqlzD4JpM94k8f3ouuIYSqlDEvIK0VfzY
	e3ZaFY6QAHGpeFMACLMTDtiowgz0Tvlp8OxfCSQIDiG0ZcKKcu4EiR3Ce8RDAMeebrJTsTSUH2g
	EovCrDAS67LpQx8QcBUHlbs6crdScOhbT/R/C3ingP29kdMI8SHvewGIP0VsQ6m2js+DcmjQkai
	gQVlvyJnrYl9NMLH/LhftnNfYNZJSaIJz6gNUNF2YIlzJY2TJ3xjjTducAmGv0ARKGpujmN9UBg
	GXYLSBRFtAIn9PTOe2FuZLUOxdQCTIBSdF4bfchfcIoQPShcIaRtBFM8hRZIrvqxoISxl7Y/NPZ
	UP9C+OxiQy0hsAFFNItiofVwe6lqPmA2Kx6pLnhnzIEypur4YlUo0S/4=
X-Received: by 2002:a05:7300:fb8a:b0:387:4e5c:397d with SMTP id 5a478bee46e88-389f6315e6bmr2951945eec.11.1797102277271;
        Sat, 12 Dec 2026 11:04:37 -0800 (PST)
Received: from localhost.itotolink.net ([42.119.84.11])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770695csm9701414eec.23.2026.12.12.11.04.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 11:04:36 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: linux-nvme@lists.infradead.org
Cc: hare@kernel.org,
	hch@lst.de,
	sagi@grimberg.me,
	kch@nvidia.com,
	linux-kernel@vger.kernel.org,
	Lee Seong Hyeon <ihopenre@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 2/2] nvmet-auth: fail the transaction when the hash was changed
Date: Sun, 13 Dec 2026 02:04:17 +0700
Message-ID: <20261212190417.45849-3-ihopenre@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212190417.45849-1-ihopenre@gmail.com>
References: <20261212190417.45849-1-ihopenre@gmail.com>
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
another one by the time the reply, the Success1 request or Success2
arrives.  These are all the places where C1, C2 and the session key are
used.  Success2 is the last message from the host, which does not read
a Failure1 after it, so a mismatch there ends the transaction with
Failure2.  The buffer length for Success1 is checked against the hash
of the transaction, so that the host gets the Failure1 rather than an
"invalid field" error.  The check relies on ctrl->auth_lock to keep
ctrl->shash_id stable while a command is processed.

This was found by code review with the help of an AI coding assistant
(Claude), which also drafted this patch. The out-of-bounds read was
reproduced under KASAN over nvmet-tcp on v7.4-rc3 and no longer shows
with this patch applied.

Fixes: db1312dd9548 ("nvmet: implement basic In-Band Authentication")
Cc: stable@vger.kernel.org
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---
 drivers/nvme/target/fabrics-cmd-auth.c | 35 ++++++++++++++++++++++++--
 drivers/nvme/target/nvmet.h            |  1 +
 2 files changed, 34 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/target/fabrics-cmd-auth.c b/drivers/nvme/target/fabrics-cmd-auth.c
index 7b35757c00dc..88793a584b79 100644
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
@@ -381,6 +390,26 @@ void nvmet_execute_auth_send(struct nvmet_req *req)
 			NVME_AUTH_DHCHAP_FAILURE_INCORRECT_PAYLOAD;
 		goto done_kfree;
 	}
+	/*
+	 * The challenge values of this transaction have the length of the
+	 * hash they were generated for.  Any queue can make the controller
+	 * switch to another hash, so do not go on with a different one.
+	 */
+	if ((data->auth_id == NVME_AUTH_DHCHAP_MESSAGE_REPLY ||
+	     data->auth_id == NVME_AUTH_DHCHAP_MESSAGE_SUCCESS2) &&
+	    !nvmet_auth_hash_unchanged(req)) {
+		req->sq->authenticated = false;
+		req->sq->dhchap_status = NVME_AUTH_DHCHAP_FAILURE_HASH_UNUSABLE;
+		/*
+		 * Success2 is the last message of the host, it does not read
+		 * a Failure1 afterwards, so end the transaction right here.
+		 */
+		if (data->auth_id == NVME_AUTH_DHCHAP_MESSAGE_SUCCESS2)
+			req->sq->dhchap_step = NVME_AUTH_DHCHAP_MESSAGE_FAILURE2;
+		else
+			req->sq->dhchap_step = NVME_AUTH_DHCHAP_MESSAGE_FAILURE1;
+		goto done_kfree;
+	}
 
 	switch (data->auth_id) {
 	case NVME_AUTH_DHCHAP_MESSAGE_REPLY:
@@ -478,6 +507,7 @@ static int nvmet_auth_challenge(struct nvmet_req *req, void *d, u32 al)
 	req->sq->dhchap_c1 = kmalloc(data->hl, GFP_KERNEL);
 	if (!req->sq->dhchap_c1)
 		return -ENOMEM;
+	req->sq->dhchap_hash_id = ctrl->shash_id;
 	get_random_bytes(req->sq->dhchap_c1, data->hl);
 	memcpy(data->cval, req->sq->dhchap_c1, data->hl);
 	if (ctrl->dh_tfm) {
@@ -504,6 +534,8 @@ static int nvmet_auth_success1(struct nvmet_req *req, void *d, u32 al)
 	data->auth_id = NVME_AUTH_DHCHAP_MESSAGE_SUCCESS1;
 	data->t_id = cpu_to_le16(req->sq->dhchap_tid);
 	data->hl = hash_len;
+	if (!nvmet_auth_hash_unchanged(req))
+		return NVME_AUTH_DHCHAP_FAILURE_HASH_UNUSABLE;
 	if (req->sq->dhchap_c2) {
 		if (!ctrl->ctrl_key) {
 			pr_warn("ctrl %d qid %d no ctrl key\n",
@@ -533,7 +565,6 @@ static void nvmet_auth_failure1(struct nvmet_req *req, void *d, int al)
 
 u32 nvmet_auth_receive_data_len(struct nvmet_req *req)
 {
-	struct nvmet_ctrl *ctrl = req->sq->ctrl;
 	u32 al = le32_to_cpu(req->cmd->auth_receive.al);
 	u32 min_len;
 
@@ -547,7 +578,7 @@ u32 nvmet_auth_receive_data_len(struct nvmet_req *req)
 	case NVME_AUTH_DHCHAP_MESSAGE_SUCCESS1:
 		min_len = sizeof(struct nvmf_auth_dhchap_success1_data);
 		if (req->sq->dhchap_c2)
-			min_len += nvme_auth_hmac_hash_len(ctrl->shash_id);
+			min_len += nvme_auth_hmac_hash_len(req->sq->dhchap_hash_id);
 		break;
 	default:
 		min_len = sizeof(struct nvmf_auth_dhchap_failure_data);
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

