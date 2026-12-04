Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400316;
	b=0cbH/LeqADJieSrhqOTljAmrKMdh8sJ5xRF6yeHGWz5dijmAVJh00/vrOEGgM/zXQ2Fn
	 MKQHo+m6TFwCTQnuWS58YbB+DJEOXg0G4TmpFTUIfmaRtYd/34cm7RVf0XzZpdPHu54jm
	 6kWCTC9ZvZU4C2QVFMtuy8C789zDpuRfHHGOAOpc1mkOAiNvLSlqokLiaEQ10eT7LncPA
	 dv6L+HyHHv6VoDhJ8LKyhkONuS6q693rIyRPNb7F//F7R9hWNizQ69YAW1pn1KotdRkfI
	 uMHvhi5WXjB1exRMI9KFKZhBMRYoKUSBxo0Tel2wpoAT75lzbfGDsc+SxovwI8iO50A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400316;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=DZCqiU0XtgzSHiHiHnUvAYq+vKgBGT4U7sDg/rRMnsw=;
	b=EuHT0GFhXDx3GUS/7l8VpreEsxeEGG5m4Vp8kAGCCe392Bapgx0vWLpK8PzCR8LpOKcl
	 nSm16W36gXG7kbcjYfVhOAXyyps0BGUkJJQc2C5tCKQnp+8ZaXFQ3JpHwOF2XL9V1FdC5
	 oxNl/pwdGDbg/ELvO+r6UHkX4Sym/jL8ouLuIzl7rKjsuu6MD/DCcjr6hcYwpysAPsE5S
	 ohSc57T82JIuwWxEKJHutG3pQUdmpZpkmdK6C7bydSL3vq2/x+qyonaRRMK3W5h/O7JOD
	 5OYeCiq7tmFayqzRczcGlZ8YrwEf5/EouVORvyOYSDvkU/qFuymPCdasCr5xq1SF2Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DD670606A322;
	Fri,  4 Dec 2026 16:05:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD670606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=DZCqiU0Xtg
	zSHiHiHnUvAYq+vKgBGT4U7sDg/rRMnsw=; b=0EnzJOQXwOYMi3NwoRb218ZL2W
	D5EIQN9Zv7zoDoScKk9os2WyRdQZU3kMFazhI6K/eH05yFgbcmHa7ulUQHJMm1cW
	oCFpkXQygSEehflCCF6BUoM36ODoFJpEk0y6cKY3PWKr+5PeMFIaUZRdsL3ZtSdI
	27IJO42GHXp9eNJNU=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.118])
	by hzbj-edu-front-4.icoremail.net (Coremail) with UTF8SMTPA id BrQMCkC20Pav5BJrocWNAg--.15481S2;
	Sat, 05 Dec 2026 00:05:04 +0800 (CST)
From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
To: Sean Young <sean@mess.org>,
	Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: [PATCH] media: ir_toy: fix urb resubmission on transmit
Date: Sat,  5 Dec 2026 00:05:02 +0800
Message-Id: <20261204160502.16309-1-25031212351@stu.xidian.edu.cn>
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
X-CM-TRANSID:BrQMCkC20Pav5BJrocWNAg--.15481S2
X-Coremail-Antispam: 1UD129KBjvJXoWxGr4DuF4xZrW5tr4UuryrtFb_yoWrtF1fpa
	90q3ySkF4DJF17Jr17Ar4I9FyYva1kXF9rKa98W3s8JFnrGr1kJ348Ka4Fqr1DJrZ7Cry2
	yrn8tFWUKa1UCrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Fb7Iv0xC_tr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWUJVW8JwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Jr0_Gr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28I
	cVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx
	0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwCY
	1x0262kKe7AKxVWUAVWUtwCY02Avz4vE14v_JwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4
	IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1r
	MI8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJV
	WUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j
	6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Jr0_GrUvcS
	sGvfC2KfnxnUUI43ZEXa7IU0H5lUUUUUU==
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAQURD2sS11oIoAAAsG

The driver uses a single out urb for commands and tx data.  A command is
completed by a response on the in endpoint, but that response does not
guarantee that the out urb has been given back by the host controller.
The in endpoint handler also submits tx chunks directly.

So when the device delays an out transfer, for example by NAKing it, the
driver can submit the out urb while it is still active.  usb_submit_urb()
rejects this with a warning and -EBUSY; the transmission then fails and
the driver tries to reset an already confused device.

Check whether the out urb is still active before submitting a tx chunk,
and submit the chunk from the out completion if it is.  Before starting a
command, drop any pending chunk and wait for the out urb to be released.

Fixes: 261463dbc34f ("media: rc: add support for Infrared Toy and IR Droid devices")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
---
This was found with syzkaller against a virtual USB IR Toy device.  The
warning was observed on 7.3.5, and the code is unchanged in v7.4-rc5 and
media-committers next.

The change was compile-tested with CONFIG_IR_TOY=y only.

 drivers/media/rc/ir_toy.c | 54 ++++++++++++++++++++++++++++-----------
 1 file changed, 39 insertions(+), 15 deletions(-)

diff --git a/drivers/media/rc/ir_toy.c b/drivers/media/rc/ir_toy.c
index 58b23d08a897..9633ae04317c 100644
--- a/drivers/media/rc/ir_toy.c
+++ b/drivers/media/rc/ir_toy.c
@@ -68,6 +68,7 @@ struct irtoy {
 
 	void *tx_buf;
 	uint tx_len;
+	uint tx_pending;	/* chunk to send once urb_out is idle */
 
 	uint emitted;
 	uint hw_version;
@@ -77,6 +78,24 @@ struct irtoy {
 	char phys[64];
 };
 
+static void irtoy_tx_submit(struct irtoy *irtoy, uint len)
+{
+	int err;
+
+	memcpy(irtoy->out, irtoy->tx_buf, len);
+	irtoy->urb_out->transfer_buffer_length = len;
+	err = usb_submit_urb(irtoy->urb_out, GFP_ATOMIC);
+	if (err) {
+		dev_err(irtoy->dev, "fail to submit tx buf urb: %d\n", err);
+		irtoy->state = STATE_IRDATA;
+		complete(&irtoy->command_done);
+		return;
+	}
+
+	irtoy->tx_buf += len;
+	irtoy->tx_len -= len;
+}
+
 static void irtoy_response(struct irtoy *irtoy, u32 len)
 {
 	switch (irtoy->state) {
@@ -165,7 +184,6 @@ static void irtoy_response(struct irtoy *irtoy, u32 len)
 			// send next part of tx buffer
 			uint space = irtoy->in[0];
 			uint buf_len;
-			int err;
 
 			if (len != 1 || space > MAX_PACKET || space == 0) {
 				dev_dbg(irtoy->dev, "packet length expected: %*phN\n",
@@ -175,22 +193,13 @@ static void irtoy_response(struct irtoy *irtoy, u32 len)
 
 			buf_len = min(space, irtoy->tx_len);
 
-			dev_dbg(irtoy->dev, "remaining:%u sending:%u\n",
-				irtoy->tx_len, buf_len);
-
-			memcpy(irtoy->out, irtoy->tx_buf, buf_len);
-			irtoy->urb_out->transfer_buffer_length = buf_len;
-			err = usb_submit_urb(irtoy->urb_out, GFP_ATOMIC);
-			if (err != 0) {
-				dev_err(irtoy->dev, "fail to submit tx buf urb: %d\n",
-					err);
-				irtoy->state = STATE_IRDATA;
-				complete(&irtoy->command_done);
+			/* urb_out may still be active; the out completion sends it */
+			if (irtoy->urb_out->hcpriv) {
+				irtoy->tx_pending = buf_len;
 				break;
 			}
 
-			irtoy->tx_buf += buf_len;
-			irtoy->tx_len -= buf_len;
+			irtoy_tx_submit(irtoy, buf_len);
 		}
 		break;
 	}
@@ -206,6 +215,13 @@ static void irtoy_out_callback(struct urb *urb)
 	} else {
 		dev_warn(irtoy->dev, "out urb status: %d\n", urb->status);
 	}
+
+	if (irtoy->tx_pending && irtoy->state == STATE_TX) {
+		uint len = irtoy->tx_pending;
+
+		irtoy->tx_pending = 0;
+		irtoy_tx_submit(irtoy, len);
+	}
 }
 
 static void irtoy_in_callback(struct urb *urb)
@@ -238,6 +254,11 @@ static int irtoy_command(struct irtoy *irtoy, const u8 *cmd, int cmd_len,
 {
 	int err;
 
+	/* the in endpoint can complete the command before urb_out is idle */
+	irtoy->tx_pending = 0;
+	irtoy->state = STATE_IRDATA;
+	usb_kill_urb(irtoy->urb_out);
+
 	init_completion(&irtoy->command_done);
 
 	irtoy->state = state;
@@ -246,11 +267,14 @@ static int irtoy_command(struct irtoy *irtoy, const u8 *cmd, int cmd_len,
 	irtoy->urb_out->transfer_buffer_length = cmd_len;
 
 	err = usb_submit_urb(irtoy->urb_out, GFP_KERNEL);
-	if (err != 0)
+	if (err != 0) {
+		irtoy->state = STATE_IRDATA;
 		return err;
+	}
 
 	if (!wait_for_completion_timeout(&irtoy->command_done,
 					 msecs_to_jiffies(TIMEOUT))) {
+		irtoy->state = STATE_IRDATA;
 		usb_kill_urb(irtoy->urb_out);
 		return -ETIMEDOUT;
 	}
-- 
2.34.1

