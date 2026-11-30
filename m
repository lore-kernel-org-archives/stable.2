Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796039194;
	b=FoPLhAjilDzB8sHepuBuisx6i2TfBo5OW9dAgvzUlvipdpGsaxKkIJ1f7wq2mtsWfhWu
	 iwYaL8W21T+XNBwrEg4frOHR8AFTsalCPP0PZsFOORFiBRxSmwEKl2JOPE+D6UgjdwnpJ
	 Ei8yCNZhZeFJua08ixhZ0l5s/2OnznV16koVrN/Rj4JV4SnefyEkbOVuWqcrqjmpOz+1K
	 EgkisAerSGex7yu6+/UqBaAE1jonUQkHPFZhv6HgKFFF400CS5E9SRVars5P5XaLvCyR3
	 odLKEhUKXSiilXrGKthUhuVPTa7LutAEzmUXC8fNZoPBcoDTcGNUkLP10n1qPS0QDcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796039194;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=B8TBoDvk71dhfKrrQ5e670Z4SKPECXNCpUmS1QJJM3s=;
	b=GZfAvHynNfbIaYsEozkx2LSkiZcd6kSCc9ssrt2t7GWOQ97WPlbNOWvivPDWQUdplCnX
	 A9SvjpzXbLHJQ+OnyOw9oE/6TOjTwwkA83nPgNWo7u9hfjkDzBwEOsUGp0PrpSGA+s8+C
	 oqxtiGCdpO6QXWxybaXZ9toqttblij06TzBrSuHH0KTV3r00MfsIxHjvrs2pyZI7VRgRk
	 H9WxQx0dA6z+0IpEvngQZT8utLh1MTZv3P4EJvS+kOkWKEs0YbeCYSag/YRLDbJEcsLoF
	 18xHaZwLqM0vcdViZ0q/dZTugERRtUtMgagkGEI/LgW69lCQB5RaGkm7bUzLZrXPJwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8315B606A335;
	Mon, 30 Nov 2026 11:46:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8315B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=B8TBoDvk71
	dhfKrrQ5e670Z4SKPECXNCpUmS1QJJM3s=; b=UfHSf6kKSJ1rMAZ+73ZdFDtkq0
	oLBPQUCUzwvZ9FBdWD/4q801a8UiCXagpZaPQ9LGRFfXatd+e5y93DI9k2LfmU9N
	P12ElrKsku4VltCRuM1YfAdVH4UB7CkFLD29PVjI3uzwEGsUdEZgTDkb1huB6EZx
	ubwQE8W2F+qSPoDOo=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.31])
	by hzbj-edu-front-2.icoremail.net (Coremail) with UTF8SMTPA id BLQMCkAGSv8JYg1rFhJpAg--.25260S2;
	Mon, 30 Nov 2026 19:46:18 +0800 (CST)
From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
To: Johan Hovold <johan@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: [PATCH] USB: serial: opticon: fix use-after-free in write completion
Date: Mon, 30 Nov 2026 19:46:16 +0800
Message-Id: <20261130114616.31927-1-25031212351@stu.xidian.edu.cn>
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
X-CM-TRANSID:BLQMCkAGSv8JYg1rFhJpAg--.25260S2
X-Coremail-Antispam: 1UD129KBjvJXoW7tF1xJFyfZryDGr17CrWxJFb_yoW8CF1rpF
	WjgFWjkFyqqryS9w15Jw4xZFyruwsxJFy7Cr929343Zr1avw1Sya4Iq34YkFZ8KFyIyFn0
	q3Wqv34UGa4YkrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9vb7Iv0xC_Zr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r
	18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vI
	r41lc7CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6r4kMxAIw28IcxkI7VAKI48JMxC20s
	026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_
	JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14
	v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xva
	j40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JV
	W8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU0U5r5UUUUU==
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAgUND2sMQkytgAAAsB

The write URBs are anchored in a per-port anchor that is embedded in
the driver's private data, but the anchor is never drained when the
port is removed.

The close callback does kill the anchored URBs, but it runs before the
line discipline is released: tty_release() calls ->close() before
tty_ldisc_release(), and some line disciplines (e.g. ppp) call
tty->ops->write() directly from their transmit path.  A write
submitted after the close callback has drained the anchor will
therefore remain in flight until the port is removed, where the
deferred giveback of the URB accesses the already freed private data:

    BUG: KASAN: slab-use-after-free in usb_anchor_suspend_wakeups
    Write of size 4 at addr ...
    ...
    usb_anchor_suspend_wakeups
    __usb_hcd_giveback_urb
    ...
    Freed by task 11:
    ...
    usb_serial_device_remove
    ...
    kfree

Fix this by killing any anchored URBs in port_remove() before freeing
the private data, as is already done by the garmin_gps driver.

Fixes: e6421583953f ("USB: serial: opticon: stop all I/O on close()")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
---
 drivers/usb/serial/opticon.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/usb/serial/opticon.c b/drivers/usb/serial/opticon.c
index 152dfc901cd8..af53ed13577e 100644
--- a/drivers/usb/serial/opticon.c
+++ b/drivers/usb/serial/opticon.c
@@ -368,6 +368,7 @@ static void opticon_port_remove(struct usb_serial_port *port)
 {
 	struct opticon_private *priv = usb_get_serial_port_data(port);
 
+	usb_kill_anchored_urbs(&priv->anchor);
 	kfree(priv);
 }
 
-- 
2.34.1

