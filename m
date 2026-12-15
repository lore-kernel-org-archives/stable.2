Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797362355;
	b=2JwjcO9ZR1dQ3SrB5C0S7hmUVmUomkeOSiDxy1MUYWlBNZC+Z0V3Gt4lZaahOanJ5K+g
	 3vdgbBsADNIoVKr937xOgeBpsydqVBac8fb+1LfDbETyUDc5yKxJ0dZ9BEhJNqfdtmtQY
	 KjhEpO3iGeUTcnGv4SK7ryU2BSzpju/ynztUo2paGnatdRlQIT6l9wLTmnY3QcbzqJkft
	 bg6nwOD89eDU8jlwu8fCD5TcyAZ4wU1sdaNJA1aBNlmmZwaTpbU6HoqzNwHTryYMcLACW
	 pstX6XiFJRcD80SZCU0UWiHs2uNJ0z6sNrG7+g4ifwjym98R+5/z7J0JckmNXLgUAxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362355;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=B6Di2El76qDaIqAG4smZ5rTsoRhiwBjuPqhtMyLxYNY=;
	b=QvLbvYf2ENBkZb/fAvA1JISt14izVUtV+0xXHaDevBKC1NY9Jc8hNYkDfivZ17A6m0aV
	 pcIb+szxMHwKBSs6Vq8DYDaJxVPjEyvsUicmXiBagFqT7HUvuyIfqH7WxCOmiItQH0SOR
	 +pqL//YxFHWtegSUwTPRkePUqiW2Inwuh0cfxF1zZqxLq1+aTrCm4Bb2B9m7gMZEmduup
	 HnuV6xiYeh3gn0o2Z6N3ar8Z9x+vBiEo9uT4do45z/MtaAxG0D1Ndi7ilAPsMiIBuFQCt
	 Z4E9HrOPNeJ6VhVtsj419LUqzC1pP33DApt0tm45iPmCAoi0zcRUGT6XRDLHDLkcL8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d2nTsZFS;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D75F5606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 19:19:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D75F5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d2nTsZFS
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce13ae177a4so101235a12.3
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 11:19:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797362354; x=1797967154; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=B6Di2El76qDaIqAG4smZ5rTsoRhiwBjuPqhtMyLxYNY=;
        b=d2nTsZFSMPB5ClH3kTbXBjg8pBrxmqzbdatyHIH8DRcFKdIglVV6gQOzOMqU51GMxI
         4inERVgSgfdMLzOFr7wS6iArLnIGG97P9wzKzkU9ubH/C2avf9RjCdIV/Gq95jZEeCrv
         DMjjl98g/sN2B3vT0aOt2SLlbz6blyXpxz1nHEJti0Ckw1lH+jfhoL8S8g1FvLQN/MdD
         oDkHyuHeUN0/3vD5nxXPu/A3bPFRl9+YzD/Z3UmQn3F7TNDjx1m5zAV2VWSohtJqhsx2
         GvkhJl29hKon/9EpI62biWphNklwTNuSouUvfBYj2lfFjGXYS5Rx7V5UL/Imt2PEG+qm
         Cspg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797362354; x=1797967154;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B6Di2El76qDaIqAG4smZ5rTsoRhiwBjuPqhtMyLxYNY=;
        b=b10m55UlIozqFVi6jcR8h0kYaCPHrs096NsKmrrbS8q6/hnAWJnbW+FB/atsDgRUHP
         aTp/H0Wn2HcvEnNTwE7q+PtX2qcXpSo8j5x8GcyWs0+LS9SNU9ZF4cYTt5YQZ6E0UeNu
         EWiO3qiSG2rwPt4Xem/SXBol/eYVKxQvT3H4wkU6JB9xXB0aFvm6fw43HrIV3j19Z8a4
         /xLfNJJA+nrsJ6I4gqNjplvCefEByY8xL3ichOHo26GvmPRHM1gUUJa9tSjpkm2Z3yuQ
         yngmFPB8Oc/tuG3iyLP+DtLr9nk9Muu9Z84nsp2w9/Hj3PyUnn0OkkbGCn4HFWOAoGek
         Tkiw==
X-Forwarded-Encrypted: i=1; AL+hErHfBP/xgibbY/qGlvevpoztSxJDLwj7izqLgubadBwBBMFdxk4NXrUCPLJE4xy4x+P6iPXjS5w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGM3dXeVe0I/JpQmuQ6Rnk09wtHRELUk1Kw+c2Gph5E0J5QKnFB
	9rbT09hj7eYP4DhVAV0ejWel1P9qmQ1fhehdwVKp0RFDk+uD9J+YTVOr
X-Gm-Gg: AZFdTZfMC9bM0unOfHAgXz0Zr74uFVCVuKuYjGd1TOWwW4GpTh2NG1ge9Dr6b3x7siy
	IosaXcYjrarwaUx1rAaSp9kecVSWG+ikdJyRih9YHsWh3XhEpovr1jHKeTqx+4Ew8RUXg0vr+9q
	6Hg5qwvBS6yFZ/yRghb80XBbDbM4AfNsdhm5tmp8a51x794GpOe1KjdgdsBZZWLCo+JAI0zLKup
	/0LX58cvwo73vD9TDLD2yAx91PVCP9atd8jdw1jkR9hGYi6yxdFSkcUIJ+cxu3kobNFLDoM9J38
	h6CkPJ7KY2elXSg1e5UqA1dhRwFkN2p6YsjRvmiCfV1cULVufzWQvbBh3AcPRVzlFEfcBGxEevb
	nRVm9dknBGNaZPPPci+Um4UDMvfjbzWlrNkHFuhQQKzuEvKsGFd/E+mFJk1BFOaviAzH438hEtA
	bpmcJcQiGv6DL79efLz4HBvlPAueaMpUtIF9LgieQL+2e7K1OjFwHe5iefw7wrCLPHFPzQ07Kds
	r5ifkYLywrnk/5nI8t4c/XzODjpgnI2SEBMG7dh3pSlUM+Fgs5Rm0rBoKCVAjUihbWGKbvKJtMj
	Z3t/E8QyuNtNSS9akmwUGkTPSyGGdDXAEeSYMx+5VMpW1j+UmRPyIjySwRsK
X-Received: by 2002:a05:6a00:6b83:20b0:8bc:52de:d208 with SMTP id d2e1a72fcca58-8f0871b5df9mr106041b3a.0.1797362354130;
        Tue, 15 Dec 2026 11:19:14 -0800 (PST)
Received: from lima-ssd.hitronhub.home ([104.28.255.57])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a2b0f34sm2974851b3a.41.2026.12.15.11.19.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:19:13 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Hannes Reinecke <hare@suse.de>,
	Keith Busch <kbusch@kernel.org>,
	linux-nvme@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH] nvmet-tcp: use an aligned buffer for the TLS record type
Date: Wed, 16 Dec 2026 03:18:26 +0800
Message-ID: <20261215191826.110245-1-zwwe1f@gmail.com>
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

The buffers that receive the TLS record type are char arrays.
put_cmsg() and tls_get_record_type() access them as struct cmsghdr,
which needs a stricter alignment than a char array has. The buffer in
struct nvmet_tcp_cmd is misaligned in practice: recv_cbuf sits at
offset 516 of the struct on arm64 and at 508 on x86_64 (defconfig), so
every receive of command data on a TLS queue stores the 8-byte
cmsg_len at an address that is 4 modulo 8.

Use a union with struct cmsghdr, sized with CMSG_SPACE(), as the host
does since commit 1193566c35ea ("nvme-tcp: use an aligned buffer for
the TLS record type"), and pass struct cmsghdr to
nvmet_tcp_tls_record_ok().

Fixes: a1c5dd8355b1 ("nvmet-tcp: control messages for recvmsg()")
Fixes: 70525e5d82f6 ("nvmet-tcp: peek icreq before starting TLS")
Cc: stable@vger.kernel.org
Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
Found by following commit 1193566c35ea, which fixed the same kind of
buffer in the host driver.

Tested on arm64 in a virtme-ng guest with CONFIG_UBSAN_ALIGNMENT:
nvme-tcp connects to nvmet-tcp on 127.0.0.1 over TLS 1.3, with header
and data digests, writes 32 MiB and reads it back.

- Before: UBSAN reports misaligned struct cmsghdr accesses, three in
  put_cmsg() and two in tls_get_record_type(). The first comes from
  nvmet_tcp_try_recv_pdu(). UBSAN reports each line only once.
- After: none. The data reads back the same.

On nvme-7.5 the header digest also gives misaligned PDUs. Mainline
has fixed those ("nvmet-tcp: reserve connect header digest and align
PDUs"); this patch doesn't touch them.

pahole: recv_cbuf is at offset 516 of struct nvmet_tcp_cmd on arm64
(gcc, defconfig) and at 508 on x86_64 (clang, defconfig); with this
patch it is at 520 and 512. W=1 builds of drivers/nvme/target/tcp.o
with gcc for arm64 and with clang for x86_64 have no warnings.

Claude Code (Claude Opus 5.5, an AI coding assistant) found the
target's buffers, wrote this patch and this changelog, and ran the
tests above, after I asked it to find bugs to fix in the NVMe drivers.
I reviewed them.

 drivers/nvme/target/tcp.c | 41 ++++++++++++++++++++++-----------------
 1 file changed, 23 insertions(+), 18 deletions(-)

diff --git a/drivers/nvme/target/tcp.c b/drivers/nvme/target/tcp.c
index 4757122617c5..4604e627da2f 100644
--- a/drivers/nvme/target/tcp.c
+++ b/drivers/nvme/target/tcp.c
@@ -130,6 +130,12 @@ enum nvmet_tcp_recv_state {
 	NVMET_TCP_RECV_ERR,
 };
 
+/* control message buffer for the TLS record type */
+union nvmet_tcp_tls_cmsg {
+	struct cmsghdr	cmsg;
+	u8		buf[CMSG_SPACE(sizeof(u8))];
+};
+
 enum {
 	NVMET_TCP_F_INIT_FAILED = (1 << 0),
 	NVMET_TCP_F_R2T_SENT	= (1 << 1),
@@ -150,7 +156,7 @@ struct nvmet_tcp_cmd {
 	u32				pdu_len;
 	u32				pdu_recv;
 	int				sg_idx;
-	char				recv_cbuf[CMSG_LEN(sizeof(char))];
+	union nvmet_tcp_tls_cmsg	recv_cbuf;
 	struct msghdr			recv_msg;
 	struct bio_vec			*iov;
 	u32				flags;
@@ -1204,9 +1210,8 @@ static inline bool nvmet_tcp_pdu_valid(u8 type)
 }
 
 static int nvmet_tcp_tls_record_ok(struct nvmet_tcp_queue *queue,
-		struct msghdr *msg, char *cbuf)
+		struct msghdr *msg, struct cmsghdr *cmsg)
 {
-	struct cmsghdr *cmsg = (struct cmsghdr *)cbuf;
 	u8 ctype, level, description;
 	int ret = 0;
 
@@ -1243,22 +1248,22 @@ static int nvmet_tcp_try_recv_pdu(struct nvmet_tcp_queue *queue)
 	struct nvme_tcp_hdr *hdr = &queue->pdu.cmd.hdr;
 	int len, ret;
 	struct kvec iov;
-	char cbuf[CMSG_LEN(sizeof(char))] = {};
+	union nvmet_tcp_tls_cmsg u = {};
 	struct msghdr msg = { .msg_flags = MSG_DONTWAIT };
 
 recv:
 	iov.iov_base = (void *)&queue->pdu + queue->offset;
 	iov.iov_len = queue->left;
 	if (queue->tls_pskid) {
-		msg.msg_control = cbuf;
-		msg.msg_controllen = sizeof(cbuf);
+		msg.msg_control = &u;
+		msg.msg_controllen = sizeof(u);
 	}
 	len = kernel_recvmsg(queue->sock, &msg, &iov, 1,
 			iov.iov_len, msg.msg_flags);
 	if (unlikely(len < 0))
 		return len;
 	if (queue->tls_pskid) {
-		ret = nvmet_tcp_tls_record_ok(queue, &msg, cbuf);
+		ret = nvmet_tcp_tls_record_ok(queue, &msg, &u.cmsg);
 		if (ret < 0)
 			return ret;
 	}
@@ -1316,7 +1321,7 @@ static int nvmet_tcp_try_recv_data(struct nvmet_tcp_queue *queue)
 	while (msg_data_left(&cmd->recv_msg)) {
 		if (queue->tls_pskid) {
 			/* The last receive has used it up */
-			cmd->recv_msg.msg_control = cmd->recv_cbuf;
+			cmd->recv_msg.msg_control = &cmd->recv_cbuf;
 			cmd->recv_msg.msg_controllen = sizeof(cmd->recv_cbuf);
 		}
 		len = sock_recvmsg(cmd->queue->sock, &cmd->recv_msg,
@@ -1325,7 +1330,7 @@ static int nvmet_tcp_try_recv_data(struct nvmet_tcp_queue *queue)
 			return len;
 		if (queue->tls_pskid) {
 			ret = nvmet_tcp_tls_record_ok(cmd->queue,
-					&cmd->recv_msg, cmd->recv_cbuf);
+					&cmd->recv_msg, &cmd->recv_cbuf.cmsg);
 			if (ret < 0)
 				return ret;
 		}
@@ -1350,7 +1355,7 @@ static int nvmet_tcp_try_recv_ddgst(struct nvmet_tcp_queue *queue)
 {
 	struct nvmet_tcp_cmd *cmd = queue->cmd;
 	int ret, len;
-	char cbuf[CMSG_LEN(sizeof(char))] = {};
+	union nvmet_tcp_tls_cmsg u = {};
 	struct msghdr msg = { .msg_flags = MSG_DONTWAIT };
 	struct kvec iov = {
 		.iov_base = (void *)&cmd->recv_ddgst + queue->offset,
@@ -1358,15 +1363,15 @@ static int nvmet_tcp_try_recv_ddgst(struct nvmet_tcp_queue *queue)
 	};
 
 	if (queue->tls_pskid) {
-		msg.msg_control = cbuf;
-		msg.msg_controllen = sizeof(cbuf);
+		msg.msg_control = &u;
+		msg.msg_controllen = sizeof(u);
 	}
 	len = kernel_recvmsg(queue->sock, &msg, &iov, 1,
 			iov.iov_len, msg.msg_flags);
 	if (unlikely(len < 0))
 		return len;
 	if (queue->tls_pskid) {
-		ret = nvmet_tcp_tls_record_ok(queue, &msg, cbuf);
+		ret = nvmet_tcp_tls_record_ok(queue, &msg, &u.cmsg);
 		if (ret < 0)
 			return ret;
 	}
@@ -1555,7 +1560,7 @@ static int nvmet_tcp_alloc_cmd(struct nvmet_tcp_queue *queue,
 		goto out_free_data;
 
 	if (queue->state == NVMET_TCP_Q_TLS_HANDSHAKE) {
-		c->recv_msg.msg_control = c->recv_cbuf;
+		c->recv_msg.msg_control = &c->recv_cbuf;
 		c->recv_msg.msg_controllen = sizeof(c->recv_cbuf);
 	}
 	c->recv_msg.msg_flags = MSG_DONTWAIT | MSG_NOSIGNAL;
@@ -1820,10 +1825,10 @@ static int nvmet_tcp_try_peek_pdu(struct nvmet_tcp_queue *queue)
 		.iov_base = (u8 *)&queue->pdu + queue->offset,
 		.iov_len = sizeof(struct nvme_tcp_hdr),
 	};
-	char cbuf[CMSG_LEN(sizeof(char))] = {};
+	union nvmet_tcp_tls_cmsg u = {};
 	struct msghdr msg = {
-		.msg_control = cbuf,
-		.msg_controllen = sizeof(cbuf),
+		.msg_control = &u,
+		.msg_controllen = sizeof(u),
 		.msg_flags = MSG_PEEK,
 	};
 
@@ -1838,7 +1843,7 @@ static int nvmet_tcp_try_peek_pdu(struct nvmet_tcp_queue *queue)
 		return len;
 	}
 
-	ret = nvmet_tcp_tls_record_ok(queue, &msg, cbuf);
+	ret = nvmet_tcp_tls_record_ok(queue, &msg, &u.cmsg);
 	if (ret < 0)
 		return ret;
 

base-commit: c39d0347ad6ecd2c4047b5112f322fcf134f17be
-- 
2.53.0

