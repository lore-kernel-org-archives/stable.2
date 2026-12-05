Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796480053;
	b=M1asRiCytVeznmFE1zYCjHf0vrMfPQc3j5jclwWYNErKGN1ktpgQfq3/ASCtgSWwng6L
	 9L7w4z+u1OGqld6p8VQSo7Ll2aStqm5RUhBRRwbJPbi7KA8ggeUG2HNnj643SwBP6612e
	 wrALheIMT1whzjTPkJ1M5lkxjm95X8JewWobgTxYhYLra3RubcVVRyuSGup62y1gwF1tm
	 o9TczOWEUPIZ7aFMGM0JLO3Qigqmmhgt/jcNkK3pzPBMqIJZaz0UBMEwZaLAaw57XR/AS
	 wneyPmswCfLGnxmeKnXCQcOt616//yg5PRsWO0ohm2b8lbyybX1bgAjskIvXYzSiaoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796480053;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=cg3ThFwvJxiCRtwMD+dj7pjHhtEUCy9BCJu9IEJuhm4=;
	b=F2ClnfLNRJLtR3HOWMtBrio9IUCZywrkx4fh2H9R8yDM6w4QB2jVtE5Z+czw5Y3O+o7h
	 nBRY7cIo1SS8Q77i38CIcTRAl3gp90W8hbFGJdt4Tuipeb0Txd3aMEnSBDlRMNvqn2fzn
	 cY0+CNgQ0EHKvXR/4lbRAotABoE9A+WR5OnLRmpU/7Z4K04aa//rMh+d4xSJ5jLr+Zior
	 b0mTmQ/E8XOAphwnZ3k29EcL/RrK8g2b7irvBlIiOF+IRPObImG/xwgedVWMXKwyNA2ce
	 G/qt3yMcRS/MaRGVQquwPsmEqahqR5H3CbSe+hv9Vt2kutwgg1r/SCXdnKxeqopiUnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=orVTh2ga;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36904606A332;
	Sat,  5 Dec 2026 14:14:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36904606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=orVTh2ga
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=cg
	3ThFwvJxiCRtwMD+dj7pjHhtEUCy9BCJu9IEJuhm4=; b=orVTh2gau+lEFjdHVB
	4zcin3KuHyZol45sd4BjRxBPIL1hGa0SIDEbuxzP0wuG6P5cBBEhZWc5jB7bCTU6
	LcJltWwCpyAfINWIescVvBJeidf4amh5GLiUJfi6vl1lUgcPOFvMgaiEQLyNPXr/
	6Ap4zNI9MWdbMACM1m5+rNMsY=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wD3X2L+GxRr3pwsLw--.47570S2;
	Sat, 05 Dec 2026 22:13:20 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: pkshih@realtek.com,
	sgruszka@redhat.com,
	yhchuang@realtek.com,
	briannorris@chromium.org,
	kvalo@kernel.org
Cc: linux-wireless@vger.kernel.org,
	Wanhui Fu <fuwh1120@163.com>,
	stable@vger.kernel.org,
	Luka Gejak <luka.gejak@linux.dev>
Subject: [PATCH rtw-next v2] wifi: rtw88: Free the H2C skb if PCI TX fails
Date: Sat,  5 Dec 2026 22:13:10 +0800
Message-Id: <20261205141310.2678619-1-fuwh1120@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:_____wD3X2L+GxRr3pwsLw--.47570S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Wr4furyxJFWfCr1xWr1DGFg_yoW8JrWfp3
	y7Ga4xCF13Ar17Z3W5Ja1SvF1rWas7t3429rna93s5uw1UZr1rKFyYgry2yF1UKrWktF1Y
	qr4jyr9rGrs7KwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRO_-PUUUUU=
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7QDmhmsUHAB1ZAAA3-

rtw_tx_write_data_h2c_get() allocates an skb before calling
rtw_pci_tx_write_data(). If the ring is full or the mapping
fails, rtw_pci_tx_write_data() returns without queuing the
skb, causing a memory leak.

Free the skb if rtw_pci_tx_write_data() fails.

Found it by self-developed static analysis tool and compile-
test passed.

Fixes: e3037485c68e ("rtw88: new Realtek 802.11ac driver")
Cc: stable@vger.kernel.org
Signed-off-by: Wanhui Fu <fuwh1120@163.com>
Reviewed-by: Luka Gejak <luka.gejak@linux.dev>
---
Changes in v2:
 - Add cc to stable and rtw-next header. Thanks, Luka!
---
 drivers/net/wireless/realtek/rtw88/pci.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/realtek/rtw88/pci.c b/drivers/net/wireless/realtek/rtw88/pci.c
index 66d2e5f51444..025b9c1502b2 100644
--- a/drivers/net/wireless/realtek/rtw88/pci.c
+++ b/drivers/net/wireless/realtek/rtw88/pci.c
@@ -906,6 +906,7 @@ static int rtw_pci_write_data_h2c(struct rtw_dev *rtwdev, u8 *buf, u32 size)
 	ret = rtw_pci_tx_write_data(rtwdev, &pkt_info, skb, RTW_TX_QUEUE_H2C);
 	if (ret) {
 		rtw_err(rtwdev, "failed to write h2c data\n");
+		dev_kfree_skb_any(skb);
 		return ret;
 	}
 
-- 
2.25.1

