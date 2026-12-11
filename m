Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984216;
	b=k9O+vXWXe/8UjYHXyxpvIQLj2dsSwAh6vF5fE6WGgtFgm8OLwmrlT83Vq886M3oimq39
	 KP6s5dwnytpYXjPEIMl0KuhXJGroXv2PgmfOwV1RwI8Ex6p3aMy+C1vJgcBW4fSEqgzT8
	 OMDpKJDLPcf8R5AQZBKq8PXmEjsIhG3cp1jU121ws/vtrnywHS6Cr6HIui8lxB8p9JrFu
	 PKre36EL7SvfNjeg+xnKheWpWcuf+5zfBL2akYJZ0a/eVEGKaNXpq5hUWaAHNZ9YikHWg
	 H99tWqF1DjIkqEcbOK16tD/UD8pI9h5apzyNdFAdHlwzzhjmc0RBoewLu0Gg3I1wVBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984216;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YTni+U3JwOHvPqTaErd1+PKwSqnJxzhbzokRRpT4XyQ=;
	b=D6y8s5cYiT17OS58RJG4mVMQNA36PZTcF+8k42R7ZkweKT9y1lnczcx5JSP1fQBKq3Va
	 gmMG7HqyOQsbnRlY6OG9aZluMN4PbHjrHEH/p/RCI403n4dBbP7YBKNwsy3kxXHdJSxhf
	 DxyK+HrD0JIZRsPb4Ia7yGzW48jR0mhtV14vFNm1PFVEknqJe9qCb6ZxhRXYCjxqn7eRA
	 OmKhDlhxc32s19hTE2cN/Oil+pvKKyPFZwsGNaKKKrQoZs7NTgFcb87EKFqrmo0TjrsQh
	 7eiFJxTs2wdtb6zzFklWgNn+9aiVr6WvMPVD2AlMlFzpFHlkIhzp0PAnddaG3wL1mzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=tYEgIIGz;
	arc=none smtp.remote-ip=115.124.28.218
Received: from out28-218.mail.aliyun.com (out28-218.mail.aliyun.com [115.124.28.218])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87785606A334;
	Fri, 11 Dec 2026 10:16:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87785606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=tYEgIIGz
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1796984212; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=YTni+U3JwOHvPqTaErd1+PKwSqnJxzhbzokRRpT4XyQ=;
	b=tYEgIIGzUBtC1mb3ALbCvfr2vheTKBrbREXN8yPtzyOiy2XMwPp96eNHo5GxRODNrzrSXlza5NntF+Tg3Z1ZLONm5W1OnuP7z5vIM9SRLQppt9VsFldGdkfqmd6/2U974vZHiGNnO5cMBiZ8c9GVd9GZbKCGs8HumTb34+0cyTc=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07652946|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.00174985-0.000186077-0.998064;FP=18282894785168360154|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033032106048;MF=zhugl3@xiaopeng.com;NM=1;PH=DS;RN=9;RT=9;SR=0;TI=SMTPD_---.kLYi.fC_1796984210;
Received: from DESKTOP-UL5U09E.xiaopeng.local(mailfrom:zhugl3@xiaopeng.com fp:SMTPD_---.kLYi.fC_1796984210 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 11 Dec 2026 18:16:51 +0800
From: Guanglei Zhu <zhugl3@xiaopeng.com>
To: syniurge@gmail.com,
	shyam-sundar.s-k@amd.com,
	andi.shyti@kernel.org
Cc: guozh23@xiaopeng.com,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Liu Chao <liuc63@xiaopeng.com>,
	stable@vger.kernel.org,
	Guanglei Zhu <zhugl3@xiaopeng.com>
Subject: [PATCH] i2c: amd-mp2: verify the read length reported by the firmware
Date: Fri, 11 Dec 2026 18:16:50 +0800
Message-ID: <20261211101650.1859783-1-zhugl3@xiaopeng.com>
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

From: Liu Chao <liuc63@xiaopeng.com>

amd_mp2_process_event() copies the received payload out of the C2P message
window when the firmware reports a successful read:

    int len = i2c_common->eventval.r.length;
    ...
    if (len <= 32)
            memcpy_fromio(i2c_common->msg->buf,
                          privdata->mmio + AMD_C2P_MSG2,
                          len);

len comes from the firmware response and is only checked against the size
of the message window. The destination is the buffer of the message being
processed, which has msg->len bytes, and a short read is legal, so a
firmware response with len larger than msg->len writes past the end of the
buffer.

Only copy when the reported length fits both the window and the buffer.

Fixes: 529766e0a0114438887382a68d97341fbf8349fb ("i2c: Add drivers for the AMD PCIe MP2 I2C controller")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>
---
 drivers/i2c/busses/i2c-amd-mp2-pci.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

Verified by compiling an x86-64 allmodconfig kernel with this
change applied (zero warnings).
Requires the AMD PCIe MP2 I2C controller; not exercised at runtime.
diff --git a/drivers/i2c/busses/i2c-amd-mp2-pci.c b/drivers/i2c/busses/i2c-amd-mp2-pci.c
index 5b41d18b62d3..364dcb5425dc 100644
--- a/drivers/i2c/busses/i2c-amd-mp2-pci.c
+++ b/drivers/i2c/busses/i2c-amd-mp2-pci.c
@@ -149,7 +149,7 @@ static void __amd_mp2_process_event(struct amd_i2c_common *i2c_common)
 	case i2c_read:
 		if (sts == i2c_readcomplete_event) {
 			amd_mp2_pci_check_rw_event(i2c_common);
-			if (len <= 32)
+			if (len <= 32 && len <= i2c_common->msg->len)
 				memcpy_fromio(i2c_common->msg->buf,
 					      privdata->mmio + AMD_C2P_MSG2,
 					      len);
-- 
2.50.1

