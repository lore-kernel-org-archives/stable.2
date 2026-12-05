Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796489859;
	b=vkqYXsBH4wUG0bjL/CkqQC++KATr+l/KWxQceTXM09mmJiXinodkUB0SF45w/q4kRBl7
	 Y38e0IvbShoD5RjUB/IixnwK4osche3Y/bSv6PRbeATlQKKZWJgHL25kj0C6CXTztakpa
	 CVf9Rk+cnmJF4dhVMZTcr/qHmUKqBu8/sVwWykSMkdykhlkShU4h3VqxJ19BkvGvIY0XD
	 NAVfa16zrLufnQHwSBcq5/bS6AuA0g92CQnN8T/pmRC4DDIF1nDSMLLCCrlfksVeuqpUp
	 8LW7x9KijMJd4T/J+yvyf3rMJjZPO8l0fQKHywFzQXzvH0yTscV5bqi6PUYeLymZnMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796489859;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=OIN8iewI9G3hoE1DnpyDMn+4Fk50q1UF8wewrm4XWTM=;
	b=00Yt9s4tE8tw38W0di70j6gxvFxxeVJJ0M8BMwhxe0sd8sYDl+MMeMFivdSeEXpliFiI
	 0xvJM1wjXtW/0e/qlI12c+lQkNSmhSVa6hAU3ta2pRwfEsfT4kKbn/t6xQlmYoFrHJOm1
	 weodCnICD9JFmTdXNMP1WgmXiuE1J3zR8eVUWsc129o7gAeZrtFqTSWeMz465dRJmLt0X
	 z2aHyDZYVhikUJ0/83eoHqYplMS3sZfAfQb9V3ZseP9frJnln6R7IPUVzdsIxmtO2dsfX
	 lEGCTMsACPTUsd+n2w8Pj2oHGBY/o37OBHdBLMpz3esuA2/h9hlqUCcuiQKfAsCx8Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ED3B9606A31F;
	Sat,  5 Dec 2026 16:57:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED3B9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=OIN8iewI9G
	3hoE1DnpyDMn+4Fk50q1UF8wewrm4XWTM=; b=0rbUF1IAkVjki2a/nmLhkxDnhI
	MSUnL3WhRbHBChiqktqs706Qy41zyEnAFOX9k4dYkOStTcp1EFHBNSGXcrqAXeKI
	9gVI0LR8kdLUS7dYfsVrnlejaVtRbQsG2VUMWTzXNWF7jZT9oGyBWef5xdiNHbVH
	kXZd5rRNeOGIpQOTM=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.118])
	by hzbj-edu-front-4.icoremail.net (Coremail) with UTF8SMTPA id BrQMCkAWNft+QhRrBw+VAg--.10651S2;
	Sun, 06 Dec 2026 00:57:34 +0800 (CST)
From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
To: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	"Igor M. Liplianin" <liplianin@me.by>,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: [PATCH] media: dvb-usb: pctv452e: select the altsetting only once
Date: Sun,  6 Dec 2026 00:57:33 +0800
Message-Id: <20261205165733.4758-1-25031212351@stu.xidian.edu.cn>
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
X-CM-TRANSID:BrQMCkAWNft+QhRrBw+VAg--.10651S2
X-Coremail-Antispam: 1UD129KBjvJXoWxGry5tw47Wry7Ary3Zr4Dtwb_yoW5WFy5pr
	ZxGrWDtFWDtw4fGFnxJ34Utryru3WkCFy5CFyxuw1Uur15urZxCry5K3yUZF12kFWfZFya
	qrWDXa4j9ay5Gr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Ib7Iv0xC_KF4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x2
	0xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r126r1DMc
	Ij6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l
	c7CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6r1l42xK82IYc2Ij64vIr41l4I8I3I0E4I
	kC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWU
	WwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_JF
	I_Gr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWU
	JVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJb
	IYCTnIWIevJa73UjIFyTuYvjxUsBMKDUUUU
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAgUSD2sUK00ISgABsA

pctv452e_power_ctrl() selects the isochronous alternate setting of
interface 0 and then resets the board.  state->initialized is only set
after both reset transfers succeed, so when one of them fails during
probe, the next call to pctv452e_power_ctrl() from the frontend wakeup
path repeats the whole sequence, including usb_set_interface().

By that time tt3650_ci_init() has already started the CI thread, which
polls the CAM over the bulk endpoint of the same interface.  Selecting
an alternate setting drops and re-adds every endpoint of the interface
and frees the endpoint rings, so a bulk URB submitted by the CI thread
can reach xhci_queue_bulk_tx() after its ring was freed:

  BUG: KASAN: slab-use-after-free in xhci_ring_expansion_needed
  Read of size 8 at addr ffff88800cbbbe90 by task kdvb-ca-0:0/1087
  ...
  Freed by task 1126:
   xhci_free_endpoint_ring
   xhci_check_bandwidth
   usb_hcd_alloc_bandwidth
   usb_set_interface
   pctv452e_power_ctrl
   dvb_usb_fe_wakeup

usb_set_interface() requires that no URBs are pending on the interface,
which cannot be guaranteed once the CI and remote-control code are
running.  The alternate setting is part of the one-time device setup,
so select it only during probe and let later calls retry just the board
reset.

The issue was found by analysing a crash report from a TT Connect
S2-3650-CI.  The change is compile-tested only; I have no such device.

Fixes: 4e2c53fde651 ("[media] dvb: Add support for pctv452e")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
---
 drivers/media/usb/dvb-usb/pctv452e.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/media/usb/dvb-usb/pctv452e.c b/drivers/media/usb/dvb-usb/pctv452e.c
index bc7a224d829e..a00c8e1710f2 100644
--- a/drivers/media/usb/dvb-usb/pctv452e.c
+++ b/drivers/media/usb/dvb-usb/pctv452e.c
@@ -533,11 +533,16 @@ static int pctv452e_power_ctrl(struct dvb_usb_device *d, int i)
 
 	rx = b0 + 5;
 
-	/* hmm where should this should go? */
-	ret = usb_set_interface(d->udev, 0, ISOC_INTERFACE_ALTERNATIVE);
-	if (ret != 0)
-		info("%s: Warning set interface returned: %d\n",
-			__func__, ret);
+	/*
+	 * Only change the altsetting during probe, before any URBs can be
+	 * submitted on this interface.
+	 */
+	if (d->state == DVB_USB_STATE_INIT) {
+		ret = usb_set_interface(d->udev, 0, ISOC_INTERFACE_ALTERNATIVE);
+		if (ret != 0)
+			info("%s: Warning set interface returned: %d\n",
+			     __func__, ret);
+	}
 
 	/* this is a one-time initialization, don't know where to put */
 	b0[0] = 0xaa;
-- 
2.34.1

