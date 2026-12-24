Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798128043;
	b=JNu4A1Vz/UPhM/SOINv+VzZZSQ9nRWfid7I6VOjk0IVygezT33uP/RBE627MPel1FOcq
	 +Mz3GW+51ARC8T8xU9MGhsl55VAXXSpHV85lrX+LE+cclVQXQljxUbZ02xYTsUIm1QYRC
	 x/pu5PpUEuUinBle04uffqRE6nC8c75V1Nz48F2M5zOLbDnR95kf6sV6jJaTdmYjz4uhf
	 8KcKDX9YPWMVRI/4BEeNKEjY/CYa+cDHVcmzbvIh7TtyzarTBu/6HpbC+vYxQXf33UhYg
	 lCf7l4Eo4HGNssOTB0BvLDx+BmwZctnp7y0QcGZJi17f0SFlCt9KmaYXWpv/S+TWhjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798128043;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DHX1eEIXYcjJ8LxgoYRtyJi375pSs9U3H1GDXfKR6FE=;
	b=TOvkeoNEd+cm9X+Icli+6rX82ZdeKjkvC4oaXS/TQZ1TPn02pbctMIBtFlRKnPyUrNP/
	 K+w1fNStCu5GAB6z+ezK0Z9tTf4+En6Itb4OU9VWIYmyK3Pj8zDl7M8FcXqpVqVMF46h4
	 PMG+SS39VouqfkijbG0MbV1qYYAC9QMf7vuMX3mop64+NhCSvzhpU02iy6MIOiYw8jmsc
	 9Im2U1/31r/wI9orB0UCM4PzeM06/m1dfANhx9pNu4Z04z7E65uvyD7NzIq8hSmZw/63t
	 G7MNbdRSolDEmpFUy0TWz5zZqSxpUiHM3hxzca1wl0mxkPgREwL/3XEeROKFgX57bjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=QXkP1erD;
	arc=none smtp.remote-ip=115.124.28.5
Received: from out28-5.mail.aliyun.com (out28-5.mail.aliyun.com [115.124.28.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EB4D606A31F;
	Thu, 24 Dec 2026 16:00:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EB4D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=QXkP1erD
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1798128037; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=DHX1eEIXYcjJ8LxgoYRtyJi375pSs9U3H1GDXfKR6FE=;
	b=QXkP1erDlDyjiBfvFAOWDCinuJhm6aJthQJBvrKsXDlKCur+Zm+Qhp0XkJzDEGcw5TLPGwi16bJmFvXoJTP4mdZ0pmAmrdUAY8+sA5oYVRLcKqy4fC6K2fI/+IomHOo7rRdTct2VyADZG1Kq753OmVEFvXK9vzhl9dwEx49yJWk=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07436273|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_alarm|0.00716351-0.000548962-0.992288;FP=10183837611290412732|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam011083006203;MF=liuwb@xiaopeng.com;NM=1;PH=DS;RN=10;RT=10;SR=0;TI=SMTPD_---.kVMeV7C_1798128036;
Received: from localhost(mailfrom:liuwb@xiaopeng.com fp:SMTPD_---.kVMeV7C_1798128036 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 25 Dec 2026 00:00:37 +0800
From: Liu Weibin <liuwb@xiaopeng.com>
To: Vikas Gupta <vikas.gupta@broadcom.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Bhargava Chenna Marreddy <bhargava.marreddy@broadcom.com>,
	Rajashekar Hudumula <rajashekar.hudumula@broadcom.com>,
	netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] net: bnge: reject an out-of-range HWRM response length
Date: Fri, 25 Dec 2026 00:00:36 +0800
Message-ID: <20261224160036.3257551-1-liuwb@xiaopeng.com>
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

__hwrm_send_ctx() accesses the valid bit at resp + resp_len - 1, where
resp_len comes from firmware and is never checked against the one-page
BNGE_HWRM_RESP_RESERVED buffer.

A zero length points before the buffer, lengths below sizeof(struct
output) point into the response header, and a length larger than the
page points past it.

The completion ring path writes the valid bit without checking it first,
and the polling path reads it before failing. Short lengths make the
valid bit overlap the response header, and long lengths access outside
the buffer.

Reject lengths below sizeof(struct output) or above the response buffer
before forming the pointer.

No hardware testing was possible; verified with a userspace replica of
the affected code path in QEMU.

Fixes: 7037d1d89796 ("bng_en: Add firmware communication mechanism")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Weibin <liuwb@xiaopeng.com>
Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
---

v2:
 - reject response lengths below sizeof(struct output)
 - cast the upper-bound comparison to u32 for 64K-page builds

 .../net/ethernet/broadcom/bnge/bnge_hwrm.c    | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_hwrm.c b/drivers/net/ethernet/broadcom/bnge/bnge_hwrm.c
index 80231286d29a..36a10ebe2141 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_hwrm.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_hwrm.c
@@ -285,6 +285,19 @@ static void bnge_hwrm_req_dbg(struct bnge_dev *bd, struct input *req)
 			dev_err((bd)->dev, fmt, __VA_ARGS__);       \
 	} while (0)
 
+static bool bnge_hwrm_resp_len_ok(struct bnge_dev *bd,
+				  struct bnge_hwrm_ctx *ctx,
+				  u16 len, u32 req_type)
+{
+	if (len < sizeof(struct output) || (u32)len > BNGE_HWRM_RESP_RESERVED) {
+		bnge_hwrm_err(bd, ctx, "Invalid hwrm resp len %u: 0x%x\n",
+			      len, req_type);
+		return false;
+	}
+
+	return true;
+}
+
 static int __hwrm_send_ctx(struct bnge_dev *bd, struct bnge_hwrm_ctx *ctx)
 {
 	u32 doorbell_offset = BNGE_GRCPF_REG_CHIMP_COMM_TRIGGER;
@@ -370,6 +383,10 @@ static int __hwrm_send_ctx(struct bnge_dev *bd, struct bnge_hwrm_ctx *ctx)
 			goto exit;
 		}
 		len = le16_to_cpu(READ_ONCE(ctx->resp->resp_len));
+		if (!bnge_hwrm_resp_len_ok(bd, ctx, len, req_type)) {
+			rc = -EIO;
+			goto exit;
+		}
 		valid = ((u8 *)ctx->resp) + len - 1;
 	} else {
 		__le16 seen_out_of_seq = ctx->req->seq_id; /* will never see */
@@ -414,6 +431,11 @@ static int __hwrm_send_ctx(struct bnge_dev *bd, struct bnge_hwrm_ctx *ctx)
 			goto exit;
 		}
 
+		if (!bnge_hwrm_resp_len_ok(bd, ctx, len, req_type)) {
+			rc = -EIO;
+			goto exit;
+		}
+
 		/* Last byte of resp contains valid bit */
 		valid = ((u8 *)ctx->resp) + len - 1;
 		for (j = 0; j < BNGE_HWRM_FIN_WAIT_USEC; ) {
-- 
2.50.1
