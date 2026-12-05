Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464507;
	b=r1MKiGrMt4Kr9tCEGHVrqMBoZU9EZaF2QbTBTsmmS/6smPHOBsV4Z1mKzcyYzmJi2sf4
	 Vv2GF9WUW0nW0tg28yL5HAEqfnCxWoBvSYb99JTLcDGvLBIfHveSCpgW6NOVpbgtYbK+1
	 1wIQjmiF2R9RanPjbvcwdmTarMiWIKbRV9O4+wPkXV6lR0MQwDJbK7Dn7SNkgyAmKm/75
	 FgPqOrZoh1riQjM72N/GLrPGUfkCfQsJSybMGiLMCom4inniYNLrRKctjN6oL0wpAy6GR
	 Fs8p9BgCio49xu3r9NV6gnCmT6nUG2h2ZfuA2YFm/fOdxoqsUC89Y2Vv9oXen6Ufp1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464507;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=GwUeCOb1f7Nr4h5gcMAXF36h+VfLuKGzRj2olnb4qlg=;
	b=clHMnPb7yOSaYebSgP2CkSp8Jt9YIFyjpRI5eahKZmrAgenEp+Do42zEkaKdyuNhbNMh
	 DoEPNoqzsTqSDY/F3y9w2jy4+dqQYud/0nflN3mj9g+3md5AhNXVLp7q4KhCRDvZyNLYJ
	 WC+NM6l+mCT1IBvfu9VrjLPJ3qO3uN1K8CYWZJ86V52X8xSHwStXwBaHgHl3hgvuH3jKY
	 9HKPPKrPINEvItG4R5JuGHlbkI9ekfv3pR8/T5lwe1RccYm7e8khBEKCodNz4m3BJ4y1N
	 895JgGdezwDyx2vpQqWJbYAVWSk67O2hCBISBkRfIUAvxIxFNs6v38nRzZF19wwg4Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 77A81606A330;
	Sat,  5 Dec 2026 09:55:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77A81606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=GwUeCOb1f7
	Nr4h5gcMAXF36h+VfLuKGzRj2olnb4qlg=; b=U+D7kCJ2XH1kvBhUUIVhTzJXVZ
	C+DvMNYyLxxA/TtRXbE2PIiSaQ4xOPlh6RRxx03xs6thQyTB9ytVUkH0gwjYbna7
	osCjbsTOKd9B8EgbQUJvGHvaZE+/dqW1DAAQaRMU5QDIhwPCNpi1UQ/4kapPYGc2
	Ojvs1OsbAndkFAqII=
Received: from q.localdomain (unknown [113.200.174.40])
	by hzbj-edu-front-4.icoremail.net (Coremail) with UTF8SMTPA id BrQMCkB2lPpv3xNr2gOTAg--.9331S2;
	Sat, 05 Dec 2026 17:55:03 +0800 (CST)
From: Shuo Qin <23159100078@stu.xidian.edu.cn>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	linux-wireless@vger.kernel.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>,
	XinCheng Wang <26031212453@stu.xidian.edu.cn>
Subject: [PATCH] wifi: rtw88: Unregister all hardware state when PCI IRQ setup fails
Date: Sat,  5 Dec 2026 17:54:54 +0800
Message-Id: <20261205095454.114293-1-23159100078@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:BrQMCkB2lPpv3xNr2gOTAg--.9331S2
X-Coremail-Antispam: 1UD129KBjvJXoW7KrWUZrW8try3WF4DWw45Wrg_yoW8XFyrpa
	15Ca4YkasxKF4j9a1UZay29Fy8Ca97XryUuFy0yw15urnrXFySyr1YvFyDZ3WjyrWqyF4U
	tFn0yr17Wa90kFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9vb7Iv0xC_Cr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r
	15McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vI
	r41lc7CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6r4fMxAIw28IcxkI7VAKI48JMxC20s
	026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_
	JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14
	v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xva
	j40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JV
	W8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU8gBMtUUUUU==
X-CM-SenderInfo: ystrkmqrqqiluy6v33wo0lvxldqovvfxof0/1tbiAgUSCWsS2c12oQAAsm

rtw_register_hw() registers the LED class device and creates debugfs
entries as well as registering the mac80211 hardware. If the following
IRQ request fails, rtw_pci_probe() only calls ieee80211_unregister_hw()
before freeing the hardware and its private driver state.

The LED remains registered with callbacks that access the freed rtw_dev.
Use rtw_unregister_hw() to undo the complete registration, including the
LED and debugfs state, before releasing the allocation.

Fixes: 4b6652bc6d8d ("wifi: rtw88: Add support for LED blinking")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>
---
 drivers/net/wireless/realtek/rtw88/pci.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/realtek/rtw88/pci.c b/drivers/net/wireless/realtek/rtw88/pci.c
index 66d2e5f514447b9779d1f58f8fe9a4a647df7850..e6ee32d59c11ced61223d0f26523cf091aaf3bea 100644
--- a/drivers/net/wireless/realtek/rtw88/pci.c
+++ b/drivers/net/wireless/realtek/rtw88/pci.c
@@ -1897,7 +1897,7 @@ int rtw_pci_probe(struct pci_dev *pdev,
 
 	ret = rtw_pci_request_irq(rtwdev, pdev);
 	if (ret) {
-		ieee80211_unregister_hw(hw);
+		rtw_unregister_hw(rtwdev, hw);
 		goto err_destroy_pci;
 	}
 
-- 
2.34.1

