Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797086083;
	b=tB8/xmuuvzjDvXQjE6bKbN/pNrJvY0rfNyBKm3grJjVczlmTXLjVLQwG71GkC+eByUMk
	 B5ONQmXDeElaULEYf5EBVhrmwszebdp0WlbPZhss8sNQkwMA5vYpsnNi18HQ+KOuJJiMy
	 yNmE8Z0B/LvrnqnWEUaPTmTGpA6ZXgPXRKANUXsuEEjqlSfPMjVGYg0YTGUoHdoHSD4zA
	 HNcgz4r6NBtj0J+9IivU8Xd1gdhd58RpM3z3FQXdPsYTrmGzRQtkCgb93C/tcxCwb+ohg
	 aUODZLmYQFFukzplqIL7QTMSllFjOIlNTMknV6MPhB3q1TTR9r1cGVVbYgR2ND33VBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797086083;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=YgYQkCOQsl0EnrZbpjKik8/6tc2wtYkVH6dNOqYzF9s=;
	b=DEszbSUbHvcLpfGaRdS+XxRmcE4sIojQQ7wi+y0YvHEOutnKDwHLDPqUT6SIC86Vtbmv
	 cCIFI1GhCBF+Gcv4IZeEWW8++cAf/EFDJA6UNNiLD/MCCbOvEgyrQrAty6Cwr67Y7YJbx
	 WOj3ylorbjwZ88kD5Kxy8qre/atb3TkRGRZE2fvrvJk8wY1Fgl2Z2uldA4N+roQDBO7Ww
	 YCGf14sJ04D8YdYuUYvieM5M8NdetsO9O5WBXCdlv6aquxHchyQW2L8Y4Ned97ybpfGn4
	 1i/WmdK84Z5jNkyLRh4UkH24TDCsN657aFHm5HHYOw/7bzbxSHN1ZmTcwLLVtP2MHlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C7EFB606A31A;
	Sat, 12 Dec 2026 14:34:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7EFB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=YgYQkCOQsl
	0EnrZbpjKik8/6tc2wtYkVH6dNOqYzF9s=; b=QUJsHT5Ye93EXuafSw6xG5tbGF
	BEk1ZfSUzM8tCc/SE5YfdiiSLy6kj8vQ1yyRm5WKKI9URLKHCq1R0bZU3PTlkwhC
	hpcdr3UW7qGW/gsn77FhA17i06IuS6PTa6gUsshlBVWCym90Jsz7VTRDE8JA2xBX
	V3qeufP9tro9fV+x0=
Received: from q.localdomain (unknown [113.200.174.35])
	by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id BbQMCkAmS5FyWx1r6AAqAA--.30062S2;
	Sat, 12 Dec 2026 22:34:34 +0800 (CST)
From: Shuo Qin <23159100078@stu.xidian.edu.cn>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	XinCheng Wang <26031212453@stu.xidian.edu.cn>
Cc: Michael Krufky <mkrufky@linuxtv.org>,
	linux-media@vger.kernel.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: [PATCH] media: tuner-simple: Bound per-instance RF input overrides
Date: Sat, 12 Dec 2026 22:34:25 +0800
Message-Id: <20261212143425.216324-1-23159100078@stu.xidian.edu.cn>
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
X-CM-TRANSID:BbQMCkAmS5FyWx1r6AAqAA--.30062S2
X-Coremail-Antispam: 1UD129KBjvJXoW7Cr4rCr1fAF1rAr13Kr4fGrg_yoW5JFykpF
	W3u34YyFWqyryUta1qyw47Zr1rJ3y8Ga98Gr98Kw4Fvr1avrna9r9Ykw13WrnxC3s8AF4a
	kas0yF15Wa15AaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9vb7Iv0xC_Cr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r
	18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vI
	r41lc7CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6ry5MxAIw28IcxkI7VAKI48JMxC20s
	026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_
	JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14
	v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xva
	j40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JV
	W8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU8q-e5UUUUU==
X-CM-SenderInfo: ystrkmqrqqiluy6v33wo0lvxldqovvfxof0/1tbiAgUFCWscDt9ktAABs8

simple_tuner_attach() assigns each new tuner an instance number from
simple_devcount, which keeps increasing after tuners are released. The
atv_input and dtv_input parameter arrays, however, only have 64 entries.
An instance number outside that range causes out-of-bounds reads when
attaching the tuner or selecting its RF input. A KASAN global-out-of-bounds
read was observed in simple_tuner_attach().

Check the instance number before consulting either parameter array,
including the input-selection diagnostics in simple_tuner_attach(). Keep
automatic RF input selection for tuners without a parameter slot, while
preserving the existing overrides for instances within the arrays.

Fixes: 65511611dd0a ("V4L/DVB (7407): tuner-simple: add module options to specify rf input")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>
---
 drivers/media/tuners/tuner-simple.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/media/tuners/tuner-simple.c b/drivers/media/tuners/tuner-simple.c
index b52cd8bd07dd07cc02d71ec659bdb84f5f2bdfb3..d091641ec0da9a9d0ef07bf6d96539ee18030d3b 100644
--- a/drivers/media/tuners/tuner-simple.c
+++ b/drivers/media/tuners/tuner-simple.c
@@ -413,7 +413,7 @@ static int simple_std_setup(struct dvb_frontend *fe,
 		break;
 	}
 	}
-	if (atv_input[priv->nr])
+	if (priv->nr < TUNER_SIMPLE_MAX && atv_input[priv->nr])
 		simple_set_rf_input(fe, config, cb, atv_input[priv->nr]);
 
 	return 0;
@@ -821,7 +821,7 @@ static void simple_set_dvb(struct dvb_frontend *fe, u8 *buf,
 	{
 		unsigned int new_rf;
 
-		if (dtv_input[priv->nr])
+		if (priv->nr < TUNER_SIMPLE_MAX && dtv_input[priv->nr])
 			new_rf = dtv_input[priv->nr];
 		else
 			switch (delsys) {
@@ -1116,8 +1116,8 @@ struct dvb_frontend *simple_tuner_attach(struct dvb_frontend *fe,
 		tuner_info("type set to %d (%s)\n",
 			   priv->type, priv->tun->name);
 
-	if ((debug) || ((atv_input[priv->nr] > 0) ||
-			(dtv_input[priv->nr] > 0))) {
+	if (priv->nr < TUNER_SIMPLE_MAX &&
+	    (debug || atv_input[priv->nr] || dtv_input[priv->nr])) {
 		if (0 == atv_input[priv->nr])
 			tuner_info("tuner %d atv rf input will be autoselected\n",
 				   priv->nr);
-- 
2.34.1

