Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796574809;
	b=lnOdozvt+L2OFOdQS8yZANVq3yMnqQVBfVPkxCKd94ElbgAzL5Cl5LG9DgX2S3mrAVPr
	 58A/OUl2XKroHlPDyGgwOLP8DDBsanJHaeUvGHXdur4ZTonSEr2JdSwULdQDOypsqGal5
	 V0fYiMG51/efGXsl+Gw1b8QQULIRqiHDx+KZhvgRn3cmtzYyE23oc1W7LykD987uDNrUl
	 EAeIIMAKzJqNUP2YCDLUzMFklMcdw/0aA18aeT3bmGQmehD6zAuqcb65wGZt/jvSi+5Tn
	 MP6vt3Y4uy4O8kZosHHq85VflTtoh7l2cEt/V5DzvVprEkvTqVBIr1My7t0LGczCRuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796574809;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=xibqGFDmQ3rULu1cE9qxDq/Pc0nZWI6qSRQgmEVYBHA=;
	b=WpYuIV+onMGuuf0wBKBIJ1efZzTpGkhfexHeFf3+yohUigVEAhOB8iOOuwHHXb4dJ5fO
	 rmjdflonZPYfvd02zZ5ZBrCFiR7yRxl1l/hSttxm5xDlrl9VQgmNqxeGdx8MV5CCsdGll
	 K0T04ns+S+KVZIlBffXd9iQ3hWTjU4TAREwYJvMYDt8EzrCuCURUQ8J1443vyTf4DyhlI
	 V6qF6jzNWWMG/q3URlkvOi4Yvq5D9R1UYcaoqMob0smVkhgkuqkzO6o7skKR4VZ1ABCvp
	 cQBquu57mRbhlqvEWkN0NXt+7kr38f6Wua3d6IbJL8fboUtq7Fbo/hSWHJpVLvqDCdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C11BE606A31F;
	Sun,  6 Dec 2026 16:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C11BE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=xibqGFDmQ3
	rULu1cE9qxDq/Pc0nZWI6qSRQgmEVYBHA=; b=Vm2UdgjuRckugqXGZLfZdmxZFF
	Akv7yF5DgRdGjgKd37a91K1RUjzQsYgqC5tGtYI91Xsv7Pd2i1aH8DK0l23IZ5ZY
	PEXrSEjyzwgXuK16fgRK1A8VSv0zL6StpMTeZaWHfE2E5FCK1ZoQGAnFXh8bbwkL
	usqLMORgZXRtJ2Rhc=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.72])
	by hzbj-edu-front-2.icoremail.net (Coremail) with UTF8SMTPA id BLQMCkD2u5JUjhVrC38AAA--.515S2;
	Mon, 07 Dec 2026 00:33:24 +0800 (CST)
From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
To: Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>
Cc: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: [PATCH v2] media: stk1160: keep the payload inside the buffer
Date: Mon,  7 Dec 2026 00:33:24 +0800
Message-Id: <20261206163324.3371-1-25031212351@stu.xidian.edu.cn>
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
X-CM-TRANSID:BLQMCkD2u5JUjhVrC38AAA--.515S2
X-Coremail-Antispam: 1UD129KBjvJXoWxXF4kJFWrCF1UCr47CrW3KFg_yoW5WF18pF
	W5trWDtFWDtF47Gr1kJa1fC3Z0va97JryUGr47u3ZIyr15XFnYvFW3Kr109w15Jr1xCasr
	tF4qg3sxuFWj9aUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Ib7Iv0xC_KF4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x2
	0xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r126r1DMc
	Ij6I8E87Iv67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l
	c7CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6r1l42xK82IYc2Ij64vIr41l4I8I3I0E4I
	kC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWU
	WwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_JF
	I_Gr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWU
	JVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJb
	IYCTnIWIevJa73UjIFyTuYvjxU3b4fDUUUU
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAQUTD2sVdX8KMAAAsW

stk1160_buffer_done() reports buf->bytesused as the payload of the
frame, and bytesused is a running total of the bytes copied into the
buffer.  The total only matches the frame while a frame consists of
exactly two fields: stk1160_process_isoc() restarts the field at every
0x80 and 0xc0 marker by resetting pos, but it leaves bytesused alone,
and stk1160_copy_video() then writes the new field over the very same
lines.

A stream that repeats the 0x80 marker therefore copies a third field
segment over lines that were already written, while bytesused keeps
growing.  Each segment can fill half of the buffer, so bytesused
reaches 1.5 times the plane size and the WARN_ON_ONCE() in
vb2_set_plane_payload() is triggered; a long enough stream can even
wrap it.

Account for the part of the buffer the frame actually covers instead
of summing every copy.  Setting bytesused to the end of the copied
range keeps it within buf->length by construction, so the reported
payload stays valid even when the device repeats a field marker, and
the videobuf2 check keeps catching real accounting mistakes.

Fixes: 9cb2173e6ea8 ("[media] media: Add stk1160 new driver (easycap replacement)")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
---
v2:
 - Fix the accounting in stk1160_copy_video() instead of clamping the
   payload in stk1160_buffer_done().  The clamp only silenced the
   videobuf2 warning, which already clamps the value by itself, and
   left bytesused counting bytes that were written twice.
 - Drop the claim that gspca_frame_add() does the same thing.  It drops
   overflowing frames per packet and only trims page-align padding.
 drivers/media/usb/stk1160/stk1160-video.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/media/usb/stk1160/stk1160-video.c b/drivers/media/usb/stk1160/stk1160-video.c
index 020b75fc5b2d..e93b0a739cfd 100644
--- a/drivers/media/usb/stk1160/stk1160-video.c
+++ b/drivers/media/usb/stk1160/stk1160-video.c
@@ -167,7 +167,8 @@ void stk1160_copy_video(struct stk1160 *dev, u8 *src, int len)
 
 	memcpy(dst, src, lencopy);
 
-	buf->bytesused += lencopy;
+	buf->bytesused = max_t(unsigned int, buf->bytesused,
+			       offset + lencopy);
 	buf->pos += lencopy;
 	remain -= lencopy;
 
@@ -212,7 +213,8 @@ void stk1160_copy_video(struct stk1160 *dev, u8 *src, int len)
 		memcpy(dst, src, lencopy);
 		remain -= lencopy;
 
-		buf->bytesused += lencopy;
+		buf->bytesused = max_t(unsigned int, buf->bytesused,
+				       offset + lencopy);
 		buf->pos += lencopy;
 	}
 }
-- 
2.34.1

