Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796489710;
	b=uk18emFDnc7uOx8DGGElogSfynVKCjhJBWYZ5bxbIPvyqTjo4dRdOMGNIUDuKlYtoxPX
	 EE0FV68Uv40M6YXY9ZkP0NKvbS8EBwDeQKkpkdFMhNbWredZpY1hrgHWi70vnNmRQyuGC
	 tHc4TWl5ekfU/5CL7hMCevLHlfC9zv6PkS1sg5PivfajTf84wgBkh53huFU6sHsGzmKaa
	 OJoN6f8A120VucWMi1KAizUAwKKibawh4FZKXdhCvMb3QSjrZ8aevNBy+9PudxMsxJWQn
	 r7nchyV3Gwd37+VmFecuL7lCn0PPDbNWZUtSOLU9hK+MaWsTafLG6o/Cj5BGbli8wYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796489710;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=f2h1UJqwBSVqXinQnc/kT3etKU3TCT1tmr7W8N7CiJc=;
	b=teWts1haL2MMvNyc+AWh95iogCApzP/nD3Vfg6Vo9qp39hACnmik0zgYbFmyoIpkChK4
	 AIq0sAgHeN0ym+MJKd98oUQSYrGWD1jv7NoL4D7dNRBLhuxILO1jSucjBOXBfDWxyGvMa
	 8NFnz7jEBFbcEHQL0sQLcDQjPwtFm/p9VjVJYU+bBnNDYlWqThvllXWUWaPs71jVBuh8V
	 qesTq9zBDaWOwEHzBoUkZ5mrbSOfIhzUx68Uvw8iRuIhDHjF78eEbVK0lp25pE/ZVYzSN
	 eeR7TX4QkBTydcR0zYtc6VN5Orr6xf5ypUAWwR+7D0Fw/JpavWs9cCcAc46ZNqSWvZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BBAF4606A31F;
	Sat,  5 Dec 2026 16:55:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBAF4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=f2h1UJqwBS
	VqXinQnc/kT3etKU3TCT1tmr7W8N7CiJc=; b=HM8nkgt8/+CuiyI4mAOAYcf5T/
	d8CT40DZ4tOuepz3k/EP41tMQX6kKXPMg1uojE2JPjLBw3Dv9G8XEBWL+9AgeYnk
	AMsC6gOs8M289M6kq9dF9L24n8IkKIx97Mkh4nlpyXnna/Ccd6SpBMq80ydKt3Vt
	JJ2MCqA7b7tF7OgaM=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.118])
	by hzbj-edu-front-4.icoremail.net (Coremail) with UTF8SMTPA id BrQMCkAmSgDqQRRrWQyVAg--.11864S2;
	Sun, 06 Dec 2026 00:55:07 +0800 (CST)
From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
To: Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>
Cc: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: [PATCH] media: stk1160: clamp the payload to the buffer size
Date: Sun,  6 Dec 2026 00:55:06 +0800
Message-Id: <20261205165506.4525-1-25031212351@stu.xidian.edu.cn>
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
X-CM-TRANSID:BrQMCkAmSgDqQRRrWQyVAg--.11864S2
X-Coremail-Antispam: 1UD129KBjvJXoW7uw4rZF13uF4xtr1xXrWfuFg_yoW8Cry7pF
	4akrWjkFWDJF47G3W7Aa13Ca1rZa1kXry7Gr4xZwn5Zr15JFs3ZFyrt34Ivr1UJryqyasr
	tFyvy3s3uFWYgF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Ib7Iv0xC_Cr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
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
	IYCTnIWIevJa73UjIFyTuYvjxUs8nYUUUUU
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAgUSD2sUK00ISgAAsB

stk1160_buffer_done() passes buf->bytesused to vb2_set_plane_payload()
without checking that it fits in the plane.  bytesused is only cleared
when a buffer is queued, while pos is reset every time a new field
starts.  A stream that contains an extra 0x80 marker therefore makes
the driver copy three field segments into the same buffer.  Each
segment can fill half of the buffer, so bytesused reaches 1.5 times
the plane size and the WARN_ON_ONCE() in vb2_set_plane_payload() is
triggered.

Clamp bytesused to buf->length before reporting the payload, in the
same way gspca_frame_add() limits a frame that overflows its image
buffer.

Fixes: 9cb2173e6ea8 ("[media] media: Add stk1160 new driver (easycap replacement)")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
---
 drivers/media/usb/stk1160/stk1160-video.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/media/usb/stk1160/stk1160-video.c b/drivers/media/usb/stk1160/stk1160-video.c
index 020b75fc5b2d..0543239b9172 100644
--- a/drivers/media/usb/stk1160/stk1160-video.c
+++ b/drivers/media/usb/stk1160/stk1160-video.c
@@ -93,7 +93,8 @@ void stk1160_buffer_done(struct stk1160 *dev)
 	buf->vb.field = V4L2_FIELD_INTERLACED;
 	buf->vb.vb2_buf.timestamp = ktime_get_ns();
 
-	vb2_set_plane_payload(&buf->vb.vb2_buf, 0, buf->bytesused);
+	vb2_set_plane_payload(&buf->vb.vb2_buf, 0,
+			      min(buf->bytesused, buf->length));
 	vb2_buffer_done(&buf->vb.vb2_buf, VB2_BUF_STATE_DONE);
 
 	dev->isoc_ctl.buf = NULL;
-- 
2.34.1

