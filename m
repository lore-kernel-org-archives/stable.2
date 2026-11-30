Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796019237;
	b=Hd/rtzAxcBMSF0iwCz2JJFtkAvO6+TfM8tnwrceFSG6z8dohOHVETbxGjpA5ywfQbiz1
	 dqvPxGNpDZPH+uzyRNny26++YkE+5l4q+Rn/TsNAEoAkYtcOsO/5EyUdmzz203hCvRXfv
	 ZSDMe06RoP2OEgIY2bRJvyOc3mgqrxiwlEauZttxvA2/FVxUaCZpPhBsIjd/9GVOIxx2k
	 GEinBzS43Fb4Uxsga/9UyE+olrYMywY6srdp/SknYcbuN17P37hLZ15WO5jVIIzydGjrn
	 QPlguWewVPMV01qZYOrXnqCxaZFGfQHpcsv/s6pA+mN2Ad4hjyqi8K2ra+/CzuRWAsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7YgqKVbSnb8rXMxMxr00co8JaTmUK+CqHZtRs3GNrRs=;
	b=0aPr1KzCiBdU4+1slpb6/ZBhwmw73gXDuQD258f1V3DSPCfkzXHI2OcTFgrCufI0ZTXI
	 Hxm5QuJW0qDeOTiHvR8OBipyE/gSyqXZYjziIuqEcstFPljyc0tmBcu3h0vtwBUwiaxYf
	 c1lOmseefL43At5ws/fkL6efEfKwwvoxyj1S7Jfcgg9vmnFmxjJy8kF4869r/6+uMGfaB
	 A8rWmNqhbWIVPWbdYsvHYm4Lgg/GcGm3gy6z1AyeHT9NA4ztACmVZzWdWYD38ouyYpWml
	 KJKl+g2B4thj6Ln/MBXtHkV3w927vloCTkpduGA2sv+jtLgLPXahDgfzttwuqoBK3nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jC4R2t39;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E314D606A335
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 06:13:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E314D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jC4R2t39
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b3ada81853so10077242c88.0
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 22:13:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796019236; x=1796624036; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7YgqKVbSnb8rXMxMxr00co8JaTmUK+CqHZtRs3GNrRs=;
        b=jC4R2t39QI0qDgt6D/ZIHzEfOjXFug9NCmR5RHWDNNy/ar0y51EIS656vbNYzkZQA6
         6lxzkqVrTA7PXoNkSD7et6shcocSACxvvMNKMoZHQvjjnzhR19hzxxfntc8yMCcAFGyx
         siffxdy7t/y1kGUr7qv9TBPYfJPLD2rVPWaEYUYf5fd2DB4VZotKR+2nHZKllZ+jZ0qq
         eZz2aNzz7qcLscf0Tc+6yJD8eUBCJZDBJb82Fnevv5wayMreJMkAbIhDWmmM89swvv/0
         O3Lmqljhv5m0ibD5Nd7L44Bk1TWnG9lBGG1qOpg0BEhuJJXd9mV6aD/wF+YxdVFe7Bkp
         QgCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796019236; x=1796624036;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7YgqKVbSnb8rXMxMxr00co8JaTmUK+CqHZtRs3GNrRs=;
        b=Gx8BQKG4NZBN9+Qs1Yswgmx6KWSTm/RAzarYU1N+e0Z8TzscQz436KrjKG7S79DSDE
         LHsTPr5tVYT+Xlnk1xzKevpqyl7NOgLbN7V9tVxX/P7OoGlzlg4iHfLIafo/pbpHS1Uq
         kD6UX2tSS0xt6jOd8COXVP7JBsAH8hvY+ij2VCEbUKD04ihLMDMnrECLtZiunOJY8EcJ
         9snHHkzIkjEPK3IHZapgIjC/ipZoqn/bTN3p8X7Z9CVxmDxhONpjv0CxHOv/D7Lkbrq7
         +z3Hz8DEpvkgc+Q4UfA3n9ErDcbj/Dn4iNOGroG8pG/N1ae6b1FS83Aq8jm765MzVvLs
         M+fQ==
X-Forwarded-Encrypted: i=1; AL+hErFB5VzevRS6Vjs6kEab/8qX+T38XGFtLhO1/JPeLbTZQXiv/HFzXloI/Rxd4RqeQ8bc48a7Bx0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/BtHbLGkLNHSREWXmfRBcgiqUdDgggragGBlaqZw2xpY4s9D8Y
	qH5BcCAwRd2nZhnJOahDPkpVdqK3MBgmmzZuyxjhHUjwnHUB0fYMoSn6krqN3yVb
X-Gm-Gg: AZFdTZdjTC/wqVDo3fDaCk0GEKlib0TIiR1+SeyjuLJB0XMwh+lgnx2NXoOp4OoOYeQ
	iIluxTscq8dbbyJ1r+LXMj2kr0DoSUaJuAvQcgSvDh9mJz7Gv3NlZ0djPnyJHw2zmmpjqhqo6Jj
	iSS0FwV75N8QiJI/mlPY4Kc2p0JXt1vtYDIS4HscBFNtVnYrH0x0DatRveA57THRb3Xt+b9Es4W
	f8nFlAppYHNqF1VlCRaVPurU9+qpEGN8Q1V4zmhIjwd1mBvUHD4erXndsn/F0au6jI0kf0SFYnj
	LpL8TKWsQRMLBWAKGC3sl7nOnTGD6Cz6/6StdbPxUArAApRP8AHz9PYIY0oOiJ1KgzO4CXztd7r
	/3QoeINoftGLsq9YEW1ahqLtUcrsQYjUvuVKHnvfh9x+ZoSXWn0wiSmBGurE+3gsesQ/f3hVkHc
	u4aRLbxm6jUH0AEOTBIevt58uJofduKAnwo9gA83wszhgWhaNVmzGLDYEUq0gDvB7t9GIPBJ2+5
	tSnqUGy1SHOqu4SDeoU2BVaX38L6GN41NWE1gvJrB6+yXHTWkJ584lITD2SKklvjj8Vgj2FzFRq
	wmONHXy0cWhLklVzzo9IPuA5oBLisFJOChy/aZYB2hpfsWfBsGbhvQ==
X-Received: by 2002:a05:7022:e80a:b0:1b5:4b48:b9fb with SMTP id a92af1059eb24-1b5567c0ea6mr32853223c88.5.1796019235835;
        Sun, 29 Nov 2026 22:13:55 -0800 (PST)
Received: from localhost.localdomain ([112.158.7.247])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556840494sm75233438c88.12.2026.11.29.22.13.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 22:13:55 -0800 (PST)
From: Jiwoong Wi <dwdnlzj@gmail.com>
To: Bernard Metzler <bernard.metzler@linux.dev>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org,
	bobtobabz@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH] RDMA/siw: avoid exposing kernel addresses in Read requests
Date: Mon, 30 Nov 2026 15:13:47 +0900
Message-ID: <20261130061347.50309-1-dwdnlzj@gmail.com>
X-Mailer: git-send-email 2.50.1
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

siw_qp_prepare_tx() copies the local sink SGE address into the Tagged
Offset of an outgoing RDMA Read Request. For kernel consumers using
virtual DMA, this is a kernel virtual address. An unauthenticated peer
can trigger this disclosure through an RPC-over-RDMA Read chunk before
the server processes the RPC credentials.

Use a zero-based sink Tagged Offset for Reads on kernel QPs and expect
the same initial offset when receiving the response. The outstanding
Read queue already retains the local SGE, and siw_proc_rresp() uses that
SGE for the local access check and data placement. Keep that address
unchanged and advance the wire offset as response segments arrive.

RFC 5040 Sections 4.4 and 5.2.2 allow a zero initial Tagged Offset and
require the peer to return Read responses in request order. No peer-side
change is needed. Preserve the existing offsets for userspace QPs and
leave RDMA Write and Read Response transmission unchanged.

The patch applies cleanly to nfsd-testing at
commit 36fd4049e3c2bb901118e11be63bf7a7922bea8c ("NFSD: Remove the
dead session slot retirement code"). The affected SIW files match the
RDMA for-rc patch base, e7732ec135b501e87ab060d992b3b5f2ec4396c9.
Both x86-64 kernels used in the runtime tests below built with GCC
12.2, W=1, CONFIG_WERROR=y, CONFIG_RDMA_SIW=y, and RPC-over-RDMA
enabled.

In a two-VM Soft-iWARP test, a raw MPA peer running as uid/gid 65534 with
no capabilities and NoNewPrivs set triggered eight NFSv4 NULL calls with
a four-byte Read chunk. Before this change, all eight Read Requests
exposed the same kernel virtual address as SinkTO. After this change, all
eight carried a zero SinkTO. In both runs, every Read completed and
received its matching RPC reply. No WARN, Oops, or panic occurred.

The patched kernel also completed four outstanding Reads, a segmented
Read Response, and MPA CRC, exercising SIW_OP_READ_LOCAL_INV. A userspace
QP control retained its original nonzero address on the wire. Repeating
the kernel-QP tests with Generic KASAN and lockdep produced no diagnostic.

The vulnerability research and validation were conducted by members of
the Tobabz team as part of the Best of the Best 15th program.

Fixes: b9be6f18cf9e ("rdma/siw: transmit path")
Cc: stable@vger.kernel.org
Signed-off-by: Jiwoong Wi <dwdnlzj@gmail.com>
---
 drivers/infiniband/sw/siw/siw.h       | 5 +++++
 drivers/infiniband/sw/siw/siw_qp_rx.c | 3 ++-
 drivers/infiniband/sw/siw/siw_qp_tx.c | 6 ++++--
 3 files changed, 11 insertions(+), 3 deletions(-)

diff --git a/drivers/infiniband/sw/siw/siw.h b/drivers/infiniband/sw/siw/siw.h
index 4ec9c2ac75e7b..692d0017807d7 100644
--- a/drivers/infiniband/sw/siw/siw.h
+++ b/drivers/infiniband/sw/siw/siw.h
@@ -478,6 +478,11 @@ struct siw_qp {
 #define rx_type(wqe) ((wqe)->rqe.opcode)
 #define tx_flags(wqe) ((wqe)->sqe.flags)
 
+static inline u64 siw_read_wire_offset(const struct siw_qp *qp, u64 laddr)
+{
+	return rdma_is_kernel_res(&qp->base_qp.res) ? 0 : laddr;
+}
+
 struct iwarp_msg_info {
 	int hdr_len;
 	struct iwarp_ctrl ctrl;
diff --git a/drivers/infiniband/sw/siw/siw_qp_rx.c b/drivers/infiniband/sw/siw/siw_qp_rx.c
index e5b641c8d694a..608bb442d42b6 100644
--- a/drivers/infiniband/sw/siw/siw_qp_rx.c
+++ b/drivers/infiniband/sw/siw/siw_qp_rx.c
@@ -174,7 +174,8 @@ static int siw_rresp_check_ntoh(struct siw_rx_stream *srx,
 
 	if (frx->first_ddp_seg) {
 		srx->ddp_stag = wqe->sqe.sge[0].lkey;
-		srx->ddp_to = wqe->sqe.sge[0].laddr;
+		srx->ddp_to = siw_read_wire_offset(rx_qp(srx),
+						   wqe->sqe.sge[0].laddr);
 		frx->pbl_idx = 0;
 	}
 	/* Below checks extend beyond the semantics of DDP, and
diff --git a/drivers/infiniband/sw/siw/siw_qp_tx.c b/drivers/infiniband/sw/siw/siw_qp_tx.c
index 2675bc0b20195..7d1cf94f8382c 100644
--- a/drivers/infiniband/sw/siw/siw_qp_tx.c
+++ b/drivers/infiniband/sw/siw/siw_qp_tx.c
@@ -118,6 +118,7 @@ static int siw_qp_prepare_tx(struct siw_iwarp_tx *c_tx)
 {
 	struct siw_wqe *wqe = &c_tx->wqe_active;
 	char *crc = NULL;
+	u64 sink_to;
 	int data = 0;
 
 	switch (tx_type(wqe)) {
@@ -133,8 +134,9 @@ static int siw_qp_prepare_tx(struct siw_iwarp_tx *c_tx)
 			htonl(++c_tx->ddp_msn[RDMAP_UNTAGGED_QN_RDMA_READ]);
 		c_tx->pkt.rreq.ddp_mo = 0;
 		c_tx->pkt.rreq.sink_stag = htonl(wqe->sqe.sge[0].lkey);
-		c_tx->pkt.rreq.sink_to =
-			cpu_to_be64(wqe->sqe.sge[0].laddr);
+		sink_to = siw_read_wire_offset(tx_qp(c_tx),
+					       wqe->sqe.sge[0].laddr);
+		c_tx->pkt.rreq.sink_to = cpu_to_be64(sink_to);
 		c_tx->pkt.rreq.source_stag = htonl(wqe->sqe.rkey);
 		c_tx->pkt.rreq.source_to = cpu_to_be64(wqe->sqe.raddr);
 		c_tx->pkt.rreq.read_size = htonl(wqe->sqe.sge[0].length);

base-commit: e7732ec135b501e87ab060d992b3b5f2ec4396c9
-- 
2.50.1 (Apple Git-155)

