Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400814;
	b=eYkv/4ejNokwfOYthpw1nz2BAUF8Eido/ZJsXmxDjmubHC2d25G+FtGMuBIMcjGArORR
	 Ep4UC7Y/5z5AS9PY0JU8v2OGXIjCXwOtlBktyY/hP+mtwSiGAYG84+wA8lgBHIohyFDkm
	 +ugCCcx9bo5sLKH1ZSHq1arY4wH2lpbWcwn7RAk7twCLi2cNyA9GrJdNkIugPUx1S1lnF
	 MPczXu7eSdP1Gv456xkk97r0Ziu1rxcjnK1aHQaArLZ5YPiabEzPmt+8+DbUI1ppDM7Xl
	 QyWio3l7xJz1IWLkeWJ/3IHcVDShBr2Tdql5xy3WlqC3RdGNueE+chm/Qyiv9aA4b5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400814;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=CJQbzePNDCWbGjXLyGhkJShyLUPs33KTwgNwyZ/cIE4=;
	b=pJjaobrkgOljUTLkjeJEcyVQXCtN+lW85WV5J2DxdSMTfSasbwpa2cNKWFqbORHch6cL
	 AkqLz0H8E3ldHSlmdjHYVZV4jJce3n2Gr37QbUYuxE4ug4fA36qBc6xU7tpbQ50Z/YqbL
	 p5JHHkCFBOrYe5dZW4Mg/Oz/xDF/Gc57uj9lIRfUQn2RGdTNcFbkOaflWfC9XNgvhZmlH
	 1Wcknv/Wdj/U3k+yNpmJKPL65feZn0P9ZM78/ULsclXcqcJY/o4lV5X9pbpaus1lHni96
	 8DzhrfXqwSxLHfZ8HNuhavnvizK8Or6iL0DyBAyh9eoLHyKSec6rNrz2BHQTWtNOAMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 08A9D606A32F;
	Fri,  4 Dec 2026 16:13:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08A9D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=CJQbzePNDC
	WbGjXLyGhkJShyLUPs33KTwgNwyZ/cIE4=; b=KgSUNTPSl/cT01xsW5RNujNKXf
	6Hi4YX/yPkO1mA6204OzNiDEAycppaymWqaR6y0L0aow3cs4dlSVbgC4Zuzvlf4d
	P5Hv/VpnBp3DV8R7fhxHUJEFU3jr98WBNFprlkfl3pVUJgLlnjwVT2khif/uNDmD
	JzubgL3OIlCZilh+0=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.118])
	by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id BbQMCkAmLwKn5hJrcTeNAg--.43756S2;
	Sat, 05 Dec 2026 00:13:27 +0800 (CST)
From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
To: Takashi Iwai <tiwai@suse.de>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ALSA: line6: Fix endless MIDI transmit loop on closed substream
Date: Sat,  5 Dec 2026 00:13:27 +0800
Message-Id: <20261204161327.16858-1-25031212351@stu.xidian.edu.cn>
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
X-CM-TRANSID:BbQMCkAmLwKn5hJrcTeNAg--.43756S2
X-Coremail-Antispam: 1UD129KBjvJXoW7AFWxKFyDKF4UZF4xKr4UArb_yoW8tF1xpF
	WrKry5KFyDtrn8uayDtanagr17Za18t3srKryUJwn0vF15X3ZakF40q3WY9rWakFW09r9F
	vayqyr9xGayjkw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Ib7Iv0xC_tr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWUJVW8JwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x2
	0xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y6r17Mc
	Ij6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l
	c7CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6r1l42xK82IYc2Ij64vIr41l4I8I3I0E4I
	kC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWU
	WwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_JF
	I_Gr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWU
	JVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJb
	IYCTnIWIevJa73UjIFyTuYvjxUssjjUUUUU
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAgURD2sS2c0JAwAAs+

line6_midi_transmit() moves data from the rawmidi output buffer into the
driver's MIDI buffer in a loop:

	for (;;) {
		...
		done = snd_rawmidi_transmit_peek(substream, chunk, req);
		if (done == 0)
			break;
		line6_midibuf_write(mb, chunk, done);
		snd_rawmidi_transmit_ack(substream, done);
	}

snd_rawmidi_transmit_peek() returns -EBADFD when the substream has been
closed or its runtime released, but the loop exits only on a zero return.
line6_midibuf_write() turns the negative length into a no-op and
snd_rawmidi_transmit_ack() fails without advancing the buffer pointers,
so the loop spins forever.

That state is reachable when userspace closes the rawmidi output while a
MIDI URB is still in flight.  snd_rawmidi_drain_output() skips the
driver's drain callback when the wait is interrupted by a signal, and
line6_midi_output_close() does not stop pending URBs.  When such an URB
completes, midi_sent() calls line6_midi_transmit() for the already closed
substream, and the CPU stays in the URB completion softirq without ever
reporting a quiescent state.

Break out of the loop on any non-positive return, treating a negative
error as "no data left", as was already done for the receive path in
commit d683469b3c93 ("ALSA: line6: Fix endless MIDI read loop").

Fixes: 463a20fd3481 ("ALSA: rawmidi: Check stream state at exported functions")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
---
 sound/usb/line6/midi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/usb/line6/midi.c b/sound/usb/line6/midi.c
index af01b649393c..9a0234834eaa 100644
--- a/sound/usb/line6/midi.c
+++ b/sound/usb/line6/midi.c
@@ -48,7 +48,7 @@ static void line6_midi_transmit(struct snd_rawmidi_substream *substream)
 			   LINE6_FALLBACK_MAXPACKETSIZE);
 		done = snd_rawmidi_transmit_peek(substream, chunk, req);
 
-		if (done == 0)
+		if (done <= 0)
 			break;
 
 		line6_midibuf_write(mb, chunk, done);
-- 
2.34.1

