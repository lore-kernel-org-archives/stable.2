Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040362;
	b=KPQcbfbOcvo9X7fQf0fkPfyIijABtRxZYR4aNJYIyFPaCyGKdy552pEHpc3//xz4N2ZY
	 9262BHeZAplBuEvw47Le358JhHLuoVavfv8Yz+8iW8hDe7/CFAJ2ahUoCCy53zkua3Zjz
	 o5SZCynFphADLlEY2Xl4By7Gl3jJ9mfwBqepCJjtrfeRzwOHlvFqRcvrfg/avY10xBno8
	 VtXQ+ID3+dym6+CQKnCyOkjDkmfGPO3jm+Z/d466fDpBGc7dxUbcqdh5mvRhT7EifyM3x
	 7cYAVBbo3KriGeSJax5j9n0UulgAJd9rUAEU7eTzPT0BPedmh15laeryDNWOOQZeLTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040362;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Cxzy+YwJvJDqSQy1Jl6in6oZlHM5N2jA5vwSx3buFd8=;
	b=kznlLrDshAafgnh/1FjVGoRBXVBnjlVE1ZcRN3bvS/2wKCJd262WV/RMfYA6xgCZlc8x
	 EGsaQYUFK15slU34nlea9KUlJCZXynKUumQgaW/EnDfiADj0327gF+y3BRY3EwX/BDqf1
	 UoZNVOKzkd/avOBIPgYJ2L/vTil+2MdR8Kg+E3cFXfFNe51FKtzpatAIN7wtfdbZ2lRUy
	 bbjLTTuuYjLi0tOSkoKSKcGWgxk4RfW7ZS+REr97uH/j7cQVu9gyHNPwS/QCiIo2vOVPE
	 O6MzogqYHiUvJQPDR0pssDpUEfkSJzuoeLWIE04DP4eC/69GA0qv2TcM0JjNbzhM04Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7F1AE606A31C;
	Mon, 30 Nov 2026 12:05:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F1AE606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=Cxzy+YwJvJ
	DqSQy1Jl6in6oZlHM5N2jA5vwSx3buFd8=; b=IEepa59pDouFTknbt3PokrlJke
	nfh7wT5DdUd/WzSWGFV4Ouw1Re6i/ZOEPedWx2EXTr1alAAvH3WFlfuqHNYaRt7u
	pQ7L0VMQ8EsHWUPy+Cds62tIZMLOob76hH7qTpwKcgcFZzJePQ35EuD0zoAd43gx
	XaxJaOMxNkh8bI8ts=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.31])
	by hzbj-edu-front-2.icoremail.net (Coremail) with UTF8SMTPA id BLQMCkCGzAGdZg1rcydpAg--.54897S2;
	Mon, 30 Nov 2026 20:05:50 +0800 (CST)
From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
To: Johan Hovold <johan@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: [PATCH v3 0/3] USB: serial: kobil_sct: fix write path races
Date: Mon, 30 Nov 2026 20:05:45 +0800
Message-Id: <20261130120548.8509-1-25031212351@stu.xidian.edu.cn>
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
X-CM-TRANSID:BLQMCkCGzAGdZg1rcydpAg--.54897S2
X-Coremail-Antispam: 1UD129KBjvJXoWrZFW7Zr4kAFWfWw4fGryxGrg_yoW8JrWfpF
	4fKa15Ar4Dtr4fZanxAr48JF98Aws7Gry3KryaqrZIyrW5KryaqFZ7ta1SyryjkrW7JF17
	Zr4IvFWUCa9FyaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9vb7Iv0xC_tr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r
	18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vI
	r41lc7CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6ryUMxAIw28IcxkI7VAKI48JMxC20s
	026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_
	JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14
	v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xva
	j40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JV
	W8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU8K0P3UUUUU==
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAQUND2sMP9qzEQAAsm

This series fixes the write path of the KOBIL USB serial driver.

Patch 1 waits for each interrupt-out chunk to complete instead of reusing
the URB while it is still active, and stops sending on errors.

Patch 2 serializes concurrent writers so that the transmit buffer cannot
be corrupted and the URB cannot be resubmitted by a second caller.

Patch 3 moves the chunked block transmission to a work item so the tty
write path no longer sleeps and the port private data cannot be freed
while the driver is waiting on a transfer.

---
v3:
- Restart the interrupt-in URB only when the whole block was sent.
- Add a patch to serialize concurrent writes.
- Add a patch to move the block transmission to a work item.

v2:
- Check urb->status and stop sending the block when the transfer fails
  or the URB is killed.
- Only restart the interrupt-in URB once the block has been sent.
- Bail out if the port was disconnected while waiting.


YuanZhe Liu (3):
  USB: serial: kobil_sct: fix URB submitted while active
  USB: serial: kobil_sct: serialize concurrent writes
  USB: serial: kobil_sct: move block transmission to a work queue

 drivers/usb/serial/kobil_sct.c | 199 ++++++++++++++++++++++++++-------
 1 file changed, 161 insertions(+), 38 deletions(-)

-- 
2.34.1

