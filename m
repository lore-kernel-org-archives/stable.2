Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796435168;
	b=Bbu9QR6IUFto/Q2+zKKMd7Dd7I31jOYIgVf9hUBkh138o/Y+wAxOI5sTIpVwJYkWCmGl
	 /VJ24csmB/XjvSk8tRcEnWBZoyXt1GROFe2QIssHL2KmH9tcto9vSECTSg9g44Aq266sH
	 3OJ6AEBb75M/6d9+K4efpmNZdmRUxGN9sw5p69j0iUVlLSjhcZiBqXECu4cPL+n0DejD8
	 hGBDlcA0ZhI5DYImJegZ4QnBDsqBIssoNMfRE+BGwjRof48jdZtC+I5kXLAQ/8RuAnqoi
	 GHS49NjPftbZzwKIfJVZyrIVlxb73F0FcysbbQf2JnzcwWkMbj8CNFLX3Q8UzjRhMXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796435168;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=2F3Fhz3naYBDhgus42R5yF3CcXFtAcaIyMsMwSZu7V4=;
	b=ivpIzjzOkrdsf+jgyJDx74iCQy5Hg+6/AkRxhMl5b0tVEx095EgVPcAZCl1fYaxs5wpJ
	 QYRz3ARzEcmZjplUl5cp1+6Ozr/9HctlGVYzDCnoBvdFUdLzc1NGAu0lmJLwp7XI5996G
	 2YOsjyJfEmeFwllfcjVBYIdVP5WwxmUAptzcmcZ2tGxo6uA5Y37gfH/KRu5nVwo++JcYj
	 Vt5RW5hnRZtngTWsldqJP2A1BgJJdoKi3sDHTHjxyl7VviCQ4c/A9XXSeWAP5eQw+IaOE
	 bdK1jNuUPKMsY6hLwUfGSdEDNlML1pf0sVL1kkouYCk/hmOvCsXrkLHwS+8iSjtE+jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZKcan5JH;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B296606A332;
	Sat,  5 Dec 2026 01:46:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B296606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZKcan5JH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=2F
	3Fhz3naYBDhgus42R5yF3CcXFtAcaIyMsMwSZu7V4=; b=ZKcan5JH1bLr45Mi9O
	POt6linY1/86w6dW6wbkYeIhHKPvKJ4a7rSesDGV6v19BJyqfFQdsA0KpmcPubDC
	kbpuVmuxEgCiiDZn0p1lkhU4IR0uX38nMw+eQOhHN0Hc4YuiY2BvzSz37b8lqcXC
	ye7xct8W6YXyMbpuTKxg9M4XU=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD3P0PCbBNr1wilMg--.58520S2;
	Sat, 05 Dec 2026 09:45:39 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
Cc: Bryan O'Donoghue <bod@kernel.org>,
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	stable@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>,
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Subject: [PATCH v2] media: venus: venc: avoid modulo by zero when computing B-frames
Date: Sat,  5 Dec 2026 09:45:37 +0800
Message-ID: <20261205014537.19-1-shxzhaosr@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205012440.140-1-shxzhaosr@163.com>
References: <20261205012440.140-1-shxzhaosr@163.com>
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
X-CM-TRANSID:_____wD3P0PCbBNr1wilMg--.58520S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Cw4fuF4UAF4kuFy8AFWkZwb_yoW8Xw18pr
	WIkr92vFyrJF4Fqa4kA3Wkuas3C3sYqay5Gr9ruw1ru39xta4Sg3WjqayrCryDJFy7Za13
	XrWavrZ0qan09rJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pEDGYJUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7QPqKWsTbMNu6wAA3-

venc_calc_bpframes() computes half = (gop_size - 1) >> 1, then starts
b = p = half and runs

	for (; b <= gop_size - 1; b++, p--) {
		if (b % p)
			...

p decreases by one per iteration while b increases.  For small GOP sizes
p reaches 0 before the loop bound is hit, so b % p becomes b % 0 and the
kernel raises a divide error.  This happens for gop_size 1..6 (e.g. gop 3
with conseq_b >= 2: b=1,p=1 passes, then b=2,p=0 -> 2 % 0).  Both
V4L2_CID_MPEG_VIDEO_GOP_SIZE (0..65535) and
V4L2_CID_MPEG_VIDEO_B_FRAMES (0..4) are user controls, so userspace can
trigger it through the V4L2 control API.

Stop the loop once p reaches 0; no valid B/P split can have p == 0, and
the existing !found path then rejects the configuration.

Fixes: 8fc58186bb41 ("media: venus: venc: set correctly GOP size and number of B-frames")
Cc: stable@vger.kernel.org
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
 drivers/media/platform/qcom/venus/venc_ctrls.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/venus/venc_ctrls.c b/drivers/media/platform/qcom/venus/venc_ctrls.c
index 4d36c44..14ab805 100644
--- a/drivers/media/platform/qcom/venus/venc_ctrls.c
+++ b/drivers/media/platform/qcom/venus/venc_ctrls.c
@@ -40,7 +40,7 @@ static int venc_calc_bpframes(u32 gop_size, u32 conseq_b, u32 *bf, u32 *pf)
 
 	b = p = half;
 
-	for (; b <= gop_size - 1; b++, p--) {
+	for (; b <= gop_size - 1 && p; b++, p--) {
 		if (b % p)
 			continue;
 
-- 
2.53.0

