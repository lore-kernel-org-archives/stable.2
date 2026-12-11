Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953817;
	b=xkzdQg24eE4eccWUzOVgN2TmdGOugxsEInfOTlQTleXpLNywmWgmlmIRkY2wZjwkbo5Q
	 mnXvop2/N1F3IhklH5fxP7RIolDJYNPkHbhySOJrbEAh674sB3ILw/pVSFowRucl9zzbY
	 SGShytTNp563uSP3BtGKptnCel1ZVnRd/SCA878onKJ1PPcmVLfrfzZCW60iteJiAIGep
	 beZVDdoDQJD8lK8bex2SooOLu/LHbO/dBHzKcP3uOgwT58DWZnsOj2j/wgnCGjiGQbkXa
	 bXUnpZ68+FxuUwqf9QLvehKUtn/AI6/rxVo4S86Udqm9ttde0LkHa5WrMdkRXbeVfWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DE1C2mo+NtbKJm9ioteURhteA8nKe+0iyLzhy/BJYiA=;
	b=eetYRVQZaUIf2bIlGw+DZl94ztQ/DVjyCg7wyKCZxbR562FQ6QoVzxMzTDTsB5krwbcu
	 jaZE9xVE3wzmRSVjOv6GgzVVS7TQ74F5TzN0V1KPvTkxIYZNj7t97XidZDR5iuS4H9xd8
	 nHk8vpm0OiQb0M/EKloUfgjIp0t2lsD0eXmDUg30zbkLWBoqKct/KDhzlFuMiibU5agVJ
	 1dY/mfdnSzcuyqzjR9/Az9p3INyckyEV6HwAurMSk16Xbr0WP86M6+IXmbfY4AqhxoWcc
	 b1yNp6mwDskNqnAWiQm7bXAszxc4KejEWbOXBGYObnr8kRZ5vbuwMCkDsaFRJmZdvvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MRvXvp3w;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30D2F606A32E
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 01:50:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30D2F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MRvXvp3w
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-389abda70cbso278602eec.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 17:50:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953816; x=1797558616; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DE1C2mo+NtbKJm9ioteURhteA8nKe+0iyLzhy/BJYiA=;
        b=MRvXvp3wHro2dNYVfMlznfMRP0hqSLSfWwvMikcU+/jw60o1yZpM5T9m7OTSOTGYYr
         3GVt3QRu0pmZpoSP90qMhZcr7f7OtaZPyrz5VINQ9cV1SEJSgshqSxmDYqz/xg44+gAh
         /aOIrpbSTGC6nVJcx639x3PK9K4jf+XA8PXGcYYZhqSIXCwnqG2MPm4h0dfTy2ciX2Om
         ilw6SwElJgrg82xbtIYyC/pUNR9uzhhBcbsc0uWV082849QMsiAvt4+AKb3x5LCxiM/o
         cGDw1qR+gqRilsZKpl4lgi61dnvZHqOPsw+7sgN7jxDU6tCmLQpOgyYUcWgfZO9s0LrJ
         CIrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953816; x=1797558616;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DE1C2mo+NtbKJm9ioteURhteA8nKe+0iyLzhy/BJYiA=;
        b=qO8NbDZqTu4P0m6cA+Pa8Ng+11NV0zfROk6ldwtlwZsoSliHRI/IcXDFVT6vmCNLPM
         tCIPt4Dc+hgkaUaasCibBCHriSx5/zikZ4KQjolJbPIVyNPeLlOpf911R+c4zGOpcMjf
         RsMlI74+lcOtqIV4oNMcFqMhknWyO6YAvRUJkdK25445s1IrmylcUmsvTZP049AhIzUE
         BdHpd7TtTfiyelBVE2hCNH3HseiMYFgiaJowkOaws7DmDgC7043QLPF2WgHnD5Ed3LTd
         +qP09+gKDNYMiqj3PBn4izTop3Q9P1RdKjZka3HoYomLjBYrYk4DQXzO8iKnOg54MghZ
         fAjA==
X-Forwarded-Encrypted: i=1; AL+hErErC41CHmp7u0GX7D2Yxyd5WpjYeg5ckQTx4ykIRU1p7XxqbgQ4Rl1aHbpmZMuOQRLpnb+PeOU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6/DlIgwDgqHFEq3SBQRkb+bWjio5h9TQiBsU7N8qqWOohGprM
	hww1ZG3cudf8Fvqz5FumNFF/09tSCrm+6L2Z32lxchgWwX7tflvAWebbcOaEaQ==
X-Gm-Gg: AZFdTZcSqsrvfPrlNcFYhmpTEyLbBX3hXdl7tjFHSULm+lnFZ2d90yGwY8JyTv3PYUY
	683m4xD2tkeNj/3CzQQ/VxZmq+0UaJnbeFiiZcbgiNO7d8wrSwU/eNa3Y7DT/69xXB5egnOi5Yo
	bRItHghb54trPY0vUXkFcvWK8dvdqDkwN7Ivgoyj3BL1gEaRRfC/xdauTcqSehZD5Bm1zPS8xfD
	a4rPWEjIPVOHC7/x7ZrLhu4ieva414vHfn4atvE/WrHb9bblwl2ut6dbNYlQb3O/ozWLkBp9jBO
	7+F6tnvMFI3DgDYTgzHmhrC4xhgpqpmf1skUNCXPVcfhVgrVsC32kffACHcxMYE2kqnR/1in/gi
	yal2rtSKOBM/zMPgzWxiaed5fY0RP73A4DyVZ4OnhCkZoEpBfRhGVR1JBqbbdba7yEnMN56av/1
	tiAsFDJg4V5e0FqolIdr2O13V0VVDrtGrxE0/z2BfgX+yLLIlgYDHlgb9c1omIr2xuTLi4/pBDe
	lqqgkS2TZwDF8p1Bl1xve7GFFdmVelvdepedW9Evw2BetwaXocx6vglTrN0qVxxbplNacM5rMCB
	zAQmIULUyXd81cqPee7g2Mpc4a0chGIuQ4w9
X-Received: by 2002:a05:7300:4306:b0:386:319b:fb0f with SMTP id 5a478bee46e88-389e36af8aemr1095704eec.38.1796953816176;
        Thu, 10 Dec 2026 17:50:16 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77f1be4sm389445eec.27.2026.12.10.17.50.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:50:15 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH wireless] wifi: mt76: mt7996: bound short firmware log events before parsing
Date: Thu, 10 Dec 2026 17:50:11 -0800
Message-ID: <20261211015011.2959371-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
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

mt7996_mcu_rx_log_message() only validates sizeof(*rxd) + 4 + sizeof(*tlv)
for unified firmware log events, then advances four more bytes past the
TLV header when computing data and len. A truncated event between those
two lengths yields a negative len passed to %.*s and
mt7996_debugfs_rx_log(). Likewise, mt7996_debugfs_rx_log() reads a 4-byte
magic without checking len >= sizeof(u32), and fragmented skbs can leave
header or log bytes outside the linear area.

Linearize the log event skb once with skb_linearize(), validate the full
4-byte post-TLV offset, and check len < (int)sizeof(u32) before reading
FW_BIN_LOG_MAGIC.

Fixes: 98686cd21624 ("wifi: mt76: mt7996: add driver for MediaTek Wi-Fi 7 (802.11be) devices")
Cc: stable@vger.kernel.org
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7996/debugfs.c | 2 +-
 drivers/net/wireless/mediatek/mt76/mt7996/mcu.c     | 8 ++++++--
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/debugfs.c b/drivers/net/wireless/mediatek/mt76/mt7996/debugfs.c
index a39ceba..3019726 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/debugfs.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/debugfs.c
@@ -1036,7 +1036,7 @@ void mt7996_debugfs_rx_fw_monitor(struct mt7996_dev *dev, const void *data, int
 
 bool mt7996_debugfs_rx_log(struct mt7996_dev *dev, const void *data, int len)
 {
-	if (get_unaligned_le32(data) != FW_BIN_LOG_MAGIC)
+	if (len < (int)sizeof(u32) || get_unaligned_le32(data) != FW_BIN_LOG_MAGIC)
 		return false;
 
 	if (dev->relay_fwlog)
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
index 73d107d..a934428 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
@@ -682,21 +682,25 @@ static void
 mt7996_mcu_rx_log_message(struct mt7996_dev *dev, struct sk_buff *skb)
 {
 #define UNI_EVENT_FW_LOG_FORMAT 0
-	struct mt7996_mcu_rxd *rxd = (struct mt7996_mcu_rxd *)skb->data;
+	struct mt7996_mcu_rxd *rxd;
 	const char *data, *type;
 	struct tlv *tlv;
 	int len;
 
+	if (skb_linearize(skb))
+		return;
+
 	if (skb->len < sizeof(*rxd))
 		return;
 
+	rxd = (struct mt7996_mcu_rxd *)skb->data;
 	if (!(rxd->option & MCU_UNI_CMD_EVENT)) {
 		data = (char *)&rxd[1];
 		len = skb->len - sizeof(*rxd);
 		goto out;
 	}
 
-	if (skb->len < sizeof(*rxd) + 4 + sizeof(*tlv))
+	if (skb->len < sizeof(*rxd) + 4 + sizeof(*tlv) + 4)
 		return;
 
 	tlv = (struct tlv *)((char *)&rxd[1] + 4);
-- 
2.43.0

