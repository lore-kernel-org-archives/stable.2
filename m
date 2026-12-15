Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797356087;
	b=2Q5psvtqUZI4II2ilkyKJL5aj7Eqc8rEF7NHIZFRL1SoMopyClR25304EteyjH+aRwgq
	 b1GiPI7w8fXDmOtsi835SjMYmfmlnLbW+dOhSGU9gWwLHk+iyX37fDBMzn28gFNJ5so5l
	 nlLy9Z7e6zlr+j4BkAwMMDeuFjw1qdecKIA1mJCL4GGjPlDIWzpb4gIvfFOoMgXNx894I
	 m405lHjyyZ1HdZ/0roUzNgcGZwFHPqtBhWYrGNe7u9tDUn5fdeANhKGu5BbELkcsHxo2A
	 H/8sq4KQyNRZcoDoey1+60mW6CnUWKfCgDG9HSli4OKfIQ4JmMpv9FfO7ERIr3QmUhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356087;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Sl6d9V/KCTIO0v5FPFMcMyqLLt+6v24QD1jH/Ydmi18=;
	b=Z2yRO3n0K0w3/ndLFUOh+y16zfsABHfQs0TkTNvOSdZzpuJaws/HGcv7cBx69rbXlOWZ
	 63TdfDh8pXFmhs0L5r3wbS76yl6Kf558I2H0G+xnGouoWtvcUblMtJssfE4acnXoeHN5M
	 fgIgf+bPX363YAPqY6YYQTnLjayOZDeXbQ59o2kp9k6Qe2Vuwx1jgPe5p/vFJx3uDQn6u
	 qfMNwyXt8SlaYsVSPqFINMrFDdp5ZcxYBSzgqq7weLeuAohvkAoIlm0aYslczOOmgrD/j
	 wPZG8l9f/jRMNs3Bp7yxOKQ7ImT+B6/+dmNDCxibnWqmno5afol/mxC1XfCOx2H1YQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b="iQORK/JU";
	arc=none smtp.remote-ip=203.205.221.236
Received: from out203-205-221-236.mail.qq.com (out203-205-221-236.mail.qq.com [203.205.221.236])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A12F606A31D;
	Tue, 15 Dec 2026 17:34:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A12F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=iQORK/JU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797356075;
	bh=Sl6d9V/KCTIO0v5FPFMcMyqLLt+6v24QD1jH/Ydmi18=;
	h=From:To:Cc:Subject:Date;
	b=iQORK/JUg1nV8t4O+MuUG8SAJKVeMax6N2GRsCgIoq3sCv3xVPbbIKTnLDX3d/OLE
	 nmYhpL5VjhJb6FaM9MlKRUWKDBlgCxfRpzN8tQYDbOKfAIZbjt3XY//ELYpy4swj0C
	 iKfBcHfIj1LT2dkq0bx8xn323wIAKdvYrOU+tj8A=
Received: from DESKTOP-Q6DHU79 ([61.242.135.17])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id 89F36C8C; Wed, 16 Dec 2026 01:34:31 +0800
X-QQ-mid: xmsmtpt1797356071t5sgsskis
Message-ID: <tencent_BF18E02D69DDCAFEA56A8228BC99FA366D09@qq.com>
X-QQ-XMAILINFO: Mk/FYBttBrlY3c0kWQouKKu52yaYTeJC4Sb/fewB+AfEpM82LNhpFTfmMSv5JW
	 Uy7i9BARdnc02EmY0CGVWQmhBKZlaf3Iq0dt/1Hpc43Kg67ZFKu9JNsRnvjMDIgGGxhGLUnVJxEO
	 Y2p+jch4zKHocqT1TPcVmbC+UMc0AHaTHuPP/c0VLyWAd16SVyCbso7IGaKBr8CZGSKWSUxhkaxi
	 0kbttvRnRXXp1YOLVIsmM36Fln32yc1QWoISDtZ4UY2tx1HbfXVPoF+x84rANstjTvzLImbJu+Wb
	 w9Vhh/2knzlGpGmPuwjjXqR79kIAAvhgwCZcK+5nX1SnClfHQF5x+GEYWQVtXVjD71MKvfW9xiul
	 ZHOyqWplDGQ/ZPzp8nhZ2FENURrzH8cdn7CjnqXxW3/ir2/YNgDOUYgR+yXR7FSbxPaYiu1NCgRv
	 boXocjIETM64XvIVFqrAVz29cTOUAjoT1NXqiTx9C/Yh+g+BlA6pljw170PBXcilTpox1SYdcwAG
	 V6J+aDPfyWwAX3SHXBWN1L65v4FrPT0v33LVgAiRw+Mk9c3lAF0dKKS5ddEGzY67arcHGOGtPPeU
	 RtpV2UJbQPJ7kcWfFc2IURPzRFQBRN/q4cQM7jza/kuOeHVvkqz1MnP5dZD6x1I5XUOm/QfTju4k
	 H8d42goHMg/1AATonAEcPoZbE4pk2oU+o5Rq/Ahzyz1K7iejm/K4VJ4AIPG6fzfMSdZAsGiaMbxg
	 NyZndIYwL52RUfEFxho8xrRcObgZgbpuvyW9Yxsdshb1I8tbr9FKkqa+8W4uIqRsNXhGKzGZnwzF
	 /okxj5eopEM3AzbajtACEy3KFDYt92wMZE775/PN7EvNB1LIwzrdf9RGpNPsH4sEw5oXvivJBIpD
	 Jo5HESYdwehSdGvFCukvANdDoPbjfBG3wM+44Rad4OaO83KHkoCqAst5ZGMOqMbRozbvWzGytjOG
	 Er56r1+h5u4jm9+ZTPw7Xa3ksc/bie0m5vZoMkycerORY5+JFbDElfWz2fZu/3lNoU3WRC45Hr7t
	 Tc+g6BmfCRaiAXSyOaFp1qsrhSfoA2yFLQ1RutXBJrzQQVRxZhz5/MQG4WE1pk/acEed8wqTV911
	 OqbtoSkWeszwRnKYGvYEB9vmkv0zcf6k75wwKUI3cH7gOalwEnuDf6fFQX9Q==
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Xiaobo Jin <jinxiaobo25@foxmail.com>
To: Jian Shen <shenjian15@huawei.com>,
	Jijie Shao <shaojijie@huawei.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Shuaisong Yang <yanghuaisong@h-partners.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	stable@vger.kernel.org,
	Xiaobo Jin <jinxiaobo25@foxmail.com>
Subject: [PATCH net] net: hns3: fix copper link down on skipped MAC config
Date: Wed, 16 Dec 2026 01:34:31 +0800
X-OQ-MSGID: <20261215173431.106-1-jinxiaobo25@foxmail.com>
X-Mailer: git-send-email 2.52.0.windows.1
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

Commit c711f6d1cee9 ("net: hns3: fix permanent link down deadlock after
reset") changed the explicit MAC speed/duplex configuration condition from
"!mac.autoneg" to "!mac.req_autoneg", so that the user-requested autoneg
state is used instead of the hardware state read back from the firmware.

For copper ports, however, the new condition is never true:

 - hclge_configure() initializes req_autoneg to AUTONEG_ENABLE, and
   hclge_init_ae_dev() only re-syncs it from the firmware for non-copper
   media, since autoneg on copper is handled by the external PHY;
 - support_autoneg is only reported by hclge_get_sfp_info(), which
   hclge_update_port_info() never reaches for copper media, so it stays 0.

As a result hclge_cfg_mac_speed_dup_hw() is never called, the IMP
firmware reports the MAC rate as unconfigured and keeps the port link
down.

The link-up path cannot recover either. hclge_mac_adjust_link() calls
hclge_cfg_mac_speed_dup(), which returns early when the requested speed
equals the cached mac->speed. Since the cache is pre-populated with
cfg.default_speed, a PHY that negotiates exactly that speed results in
the command being silently dropped, and tx_timeout storms follow.

Fix this by additionally requiring support_autoneg, so that ports whose
MAC does not do autoneg always get their MAC speed/duplex configured
explicitly. Fiber behavior is unchanged, as support_autoneg is set for
those ports.

Tested on a 4-PF HNS3 NIC (19e5:a224) with a YT8521 copper PHY: f0 and
f2 both link up at 1000Mb/s and tx_timeout stops increasing.

An AI coding assistant (Claude Code 1.2.2, glm-5.2) helped analyze the
root cause and draft this changelog; the fix was reviewed and tested by
the submitter.

Fixes: c711f6d1cee9 ("net: hns3: fix permanent link down deadlock after reset")
Cc: stable@vger.kernel.org # 7.2+
Closes: https://atomgit.com/openeuler/kernel/issues/9784
Signed-off-by: Xiaobo Jin <jinxiaobo25@foxmail.com>
---
 drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_main.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_main.c b/drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_main.c
index e6af939c1c19..a33401c565f3 100644
--- a/drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_main.c
+++ b/drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_main.c
@@ -9488,7 +9488,12 @@ static int hclge_set_autoneg_speed_dup(struct hclge_dev *hdev)
 			return ret;
 	}
 
-	if (!hdev->hw.mac.req_autoneg) {
+	/* Copper ports have their autoneg handled by the external PHY, so
+	 * support_autoneg is 0 and the MAC speed/duplex must always be
+	 * configured explicitly, regardless of req_autoneg. Otherwise the
+	 * firmware reports the port link down and tx_timeout storms follow.
+	 */
+	if (!hdev->hw.mac.support_autoneg || !hdev->hw.mac.req_autoneg) {
 		ret = hclge_cfg_mac_speed_dup_hw(hdev, hdev->hw.mac.req_speed,
 						 hdev->hw.mac.req_duplex,
 						 hdev->hw.mac.req_lane_num);
-- 
2.52.0.windows.1

