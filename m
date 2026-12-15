Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341225;
	b=cF/NUVPNyrQiLzivIU1kB3Vg+1HX8NrsHVeT5sFRn1+c9moE9e9eZn3dQhW00ODcmGxK
	 TlB2v3D+Hojsnf6VCjsWDfHAEoYXtdXbjYuDUz+5EWnvbpikPjbSYYtT/guPM32Xv/c+V
	 QKhRzn8iiVYfYyCw2/bitMwJ8jNDFicxEA3tqD0s/CKAv//ON6yf+ErRoUmV0MGzz0+59
	 owWCLUyz+AZjIHM5bLsidbNWLbmw76wQC5Gkkue+YAxvefdTg+7hep/t4GHy5wrXnII2b
	 cyO7mKVB3xeaF7GdCeE+loO8acQxDU4WwZV0hY1Cm5+JdSDAz8yjjNh9kpyzcGC/VIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341225;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=HSGa0XqomuXNq1DXzjm7R/u8VhKfY7nkeGStBNsOv68=;
	b=LoSMIB6Jhwvkr2zYD3lrkhiMocboVL6Pi9aW2bEPdV9baZHzwTFfEyXMaNRLUfD5kWuu
	 nhsLFEifa53aASZw+ziQOgqLXcz5COZxxoqCazqo3y0edyx0yd/4yXPU9kI9LWj9sR1hL
	 5L/xC7NWPfuyEFtYnlWbkKViPb1g/qMFMTo6VYQKLFMX4PbFmquYIkR6EUcULNrwNSP/0
	 nQhy+U2PMQ3Ai/Cmarf7xVImnZpBq/t0xk6QKkFGGd9rG4l01IKhy0QVW9IXjoN+9v6sq
	 wChbmVij1mY8GiYfMh4zAoPvwT0fCtjgAVxT3M/QRqO1FhSrMLber4rYm9sfLobXhmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5AECC606A32C;
	Tue, 15 Dec 2026 13:27:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AECC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=HSGa0Xqomu
	XNq1DXzjm7R/u8VhKfY7nkeGStBNsOv68=; b=kEAQuqxjokrEB4S/RzXGLCJm3I
	nWhpZGFXP7o3bwk/lOfGTFFo8n6av2Sxc+ECfB/x1prjtjq8UgwH4NeSazS0fiAr
	2jl8zJF01M29pDwrVtM7tC1fGV+11k0g8uS5+8c2K0z2hMuTR2wG3tl/gc/cNEPB
	wv/HCOGce9bNE+BOg=
Received: from localhost.localdomain (unknown [113.200.174.117])
	by hzbj-edu-front-2.icoremail.net (Coremail) with UTF8SMTPA id BLQMCkAW3ZPwPyFrCAZPAA--.61391S2;
	Tue, 15 Dec 2026 21:26:52 +0800 (CST)
From: Shuo Qin <23159100078@stu.xidian.edu.cn>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	XinCheng Wang <26031212453@stu.xidian.edu.cn>
Subject: [PATCH] wifi: rtlwifi: Check for a missing H2C callback in debugfs
Date: Tue, 15 Dec 2026 21:25:01 +0800
Message-Id: <20261215132502.241580-1-23159100078@stu.xidian.edu.cn>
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
X-CM-TRANSID:BLQMCkAW3ZPwPyFrCAZPAA--.61391S2
X-Coremail-Antispam: 1UD129KBjvJXoW7KrWDAw17AFy3uFWUGrWfZrb_yoW8GrW8pa
	n5G34Y9FZrtr1UAa93ZF429FyrZasFqrW2kFZFv34ruw1kJF1fKa4rWFWjgF1Yqr48tFyj
	yrs8trnxGa1rK3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9K14x267AKxVWUJVW8JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26r1I6r4UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr
	1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40E
	FcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr
	0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8v
	x2IErcIFxwCY1x0262kKe7AKxVWUAVWUtwCY02Avz4vE14v_Xr4l42xK82IYc2Ij64vIr4
	1l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK
	67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI
	8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAv
	wI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14
	v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjfUbvtZUUUUU
X-CM-SenderInfo: ystrkmqrqqiluy6v33wo0lvxldqovvfxof0/1tbiAgUICWsgA2CqkQAAsV

QEMU fuzzing reports for rtl8188ee and rtl8192de show a call to
address zero from rtl_debugfs_set_write_h2c(). The common debugfs
handler calls fill_h2c_cmd() even though neither driver provides it.

Return -EOPNOTSUPP before parsing the command if the callback is
missing. Devices that implement the callback keep their existing
behaviour.
AI assisted with review and drafting. Compile-tested on x86_64 only.

Fixes: 610247f46feb ("rtlwifi: Improve debugging by using debugfs")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>
---
 drivers/net/wireless/realtek/rtlwifi/debug.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtlwifi/debug.c b/drivers/net/wireless/realtek/rtlwifi/debug.c
index 9eb26dfe4ca928cd02e3dff277b3b0802872462c..b5d7f67e01e8530efb491f4ab3923e244f095816 100644
--- a/drivers/net/wireless/realtek/rtlwifi/debug.c
+++ b/drivers/net/wireless/realtek/rtlwifi/debug.c
@@ -324,6 +324,9 @@ static ssize_t rtl_debugfs_set_write_h2c(struct file *filp,
 	int h2c_data[8];	/* idx 0: cmd */
 	int i;
 
+	if (!rtlpriv->cfg->ops->fill_h2c_cmd)
+		return -EOPNOTSUPP;
+
 	if (count < 3)
 		return -EFAULT;
 
-- 
2.34.1

