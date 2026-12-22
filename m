Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928831;
	b=R7LApXl71IOZd5MmVwJP1roTUF28BU82iuUfBz6TP+YYyjeuebTpe38lrEp1cnoWP4nK
	 gLUSxeCJDfolVnduWOaChYs1mDV3w8oqP8v9DKWEm0Qa8d1KcjeRH55VXjTRR1Qw/xFWh
	 I6WkBjjx38EWan4NnV2+W8oTmG+0OHkPmK9RU9RoqTwW3n8Lg5cjmy6dQCqYnK8oTrcQC
	 MHk5DOPas1nOTnjsDjN7mZz4neqaSzfGxaw6ZKFoNw2y3RvhBLrD2j0I08mLjF50Z4MJU
	 3jzE63xGNjxsnirrpu8cPghiZ+0HxYv+d/Gbz1lt8J1klRVflQkNPds4AzBzHz1OPRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928831;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=I3TVwHsXkGYxDG/Fes7g3ojsIPSBSMN53CnYsjPo+IY=;
	b=BsalVeIQuwGY4Lnpa7huAJ4vpJxZb2dofIpTWpVu5/yargeMde/CKdEovIUEFC9Rj8QL
	 PzWBgoldSXJdnGpE4T0RZwz8B94FXgwEwMbL84rDDAl/NdzGdN1Vm5awlFT3HX2pqwLwu
	 SHQ2VbCDQITaHKTxXjrr6esCm6LxmYN47FnJI8PGdeVIzxtrLVWJpOtKubKAhiChNY2k7
	 InrUIbEs2lHzOEkiL2NOhFvxlR3WICxKKs9bPBN5sg58PfbRNuxYkIrGcutg0sFLeNGnP
	 /rlIg9Rbp9ftooX09wHgVwWpENkfdJXzpsoOrFM8pFQa8w4MPys3X2flb5a/eEEKhCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=dhF1epIs;
	arc=none smtp.remote-ip=115.124.28.195
Received: from out28-195.mail.aliyun.com (out28-195.mail.aliyun.com [115.124.28.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23164606A33C;
	Tue, 22 Dec 2026 08:40:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23164606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=dhF1epIs
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797928821; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=I3TVwHsXkGYxDG/Fes7g3ojsIPSBSMN53CnYsjPo+IY=;
	b=dhF1epIsdqefdUg+xPzrY1dewtkRmp2np2cjaQRFO3TdfS6odDWWZx6KhZqvhUrxfdKSS1QOUJwH+AiMmzZe6gSCJcWA0DSzAP3D62LsKY6/QgdgtfH9NK/lxUB5iA1XFwT85a3Ua1QbZmaIf0w3cgVd9kKPHQVNxV2jPZsZhgs=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07436313|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_alarm|0.00711492-0.000556239-0.992329;FP=10184119083582768820|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045023102;MF=liuwb@xiaopeng.com;NM=1;PH=DS;RN=10;RT=10;SR=0;TI=SMTPD_---.kTWnInT_1797928820;
Received: from localhost(mailfrom:liuwb@xiaopeng.com fp:SMTPD_---.kTWnInT_1797928820 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 16:40:20 +0800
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
Subject: [PATCH] net: bnge: reject an out-of-range HWRM response length
Date: Tue, 22 Dec 2026 16:40:19 +0800
Message-ID: <20261222084020.896514-1-liuwb@xiaopeng.com>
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
BNGE_HWRM_RESP_RESERVED buffer. A zero length points before the buffer;
a length larger than the page points past it.

The completion ring path writes the valid bit without checking it first,
and the polling path reads it before failing, causing out-of-bounds
accesses.

Reject zero and oversized lengths before forming the pointer.

No hardware testing was possible; verified with a userspace replica of
the affected code path in QEMU.

Fixes: 7037d1d89796 ("bng_en: Add firmware communication mechanism")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Weibin <liuwb@xiaopeng.com>
Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
---
 .../net/ethernet/broadcom/bnge/bnge_hwrm.c    | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_hwrm.c b/drivers/net/ethernet/broadcom/bnge/bnge_hwrm.c
index 80231286d29a..6af2a2ce7737 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_hwrm.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_hwrm.c
@@ -285,6 +285,19 @@ static void bnge_hwrm_req_dbg(struct bnge_dev *bd, struct input *req)
 			dev_err((bd)->dev, fmt, __VA_ARGS__);       \
 	} while (0)
 
+static bool bnge_hwrm_resp_len_ok(struct bnge_dev *bd,
+				  struct bnge_hwrm_ctx *ctx,
+				  u16 len, u32 req_type)
+{
+	if (!len || len > BNGE_HWRM_RESP_RESERVED) {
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

