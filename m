Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797580818;
	b=hNV4MTRbK13FR85S07xTbw+Jt63oZkmQEN3Offnobn+9NiT3f+bmlJCnHwB0lptbDpLl
	 +Cgllhb7b/fdG+sJbmh/rNmNAOStauGh8ejHfDwLd4lhnUvA/fhy4ILHrbeiEDHENIJJW
	 FS+ehOwYcGvh6u9C1JRK11YkyqBkdNUV8fRxGqrRbxwGqpaaqGlb9aOiMwu+57Tau7KC/
	 37W5tNcFfl1UsaByStVOb0M68gkDcK+csuHI9Hx/vIOolubGI64Kv/0Pec9ONvwNvL+RR
	 Wh9l/u3BnwlrsFCFicHv+Gb4QEygTSRe8X6bZQ/Sl7OuBa+IC4VHr0J/uwlLmmTYrGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580818;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Message-ID:
	 Date:X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=9nrzJ4f7Jl0lU3mMV8AGRYIRMUhcY0oVnE8GyI0u8k4=;
	b=sxoVtV24JrImQuyw4H6xpgOF7dP9p3S/FAiJmlmEyMWH3HaeXLagS9OvLrfj4Ojh39G8
	 aLopXVyB59C9JtDXVG0mGr/qoI3+AS53Jojwah89IOme+2G3iZhbSh+1MfDYqFtDNp6I0
	 77rfLgl5SwkvinZ+FOMHhVZ5ruSqdzD5lkwe4WkkPzPW5zue0jaxvNGaWkYvbY9oFqMyM
	 BanTkPb9FCFP14HF4D4pG98FsDryu10ERcGtl8tAUcYsMIZFwkRFbleuI1ezDDnz3n3RU
	 bXySm9/9xf+AQ6FXxtiTfps7UNlPcVZurR7ZsKATsXq3SP4S4lAAXFdGH8gFTVMYxUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9A6FE606A336;
	Fri, 18 Dec 2026 08:00:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A6FE606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Message-ID:Date; bh=9nrzJ4f7Jl0lU3mMV8AGRYIRMUhcY0oVnE8GyI0u8k4=;
	b=KZKREmVkPXtyk8cB5oHwrnjSvNxL/ExOIv+/BIaVL0/Hr9yvEgfeXSkmAleU1X
	7HIyOBRS9UqkEEFLT1SWaDsExARTLQopNYWaM4hkBfjZccFX5vJ+bUtje31enPFA
	AumPpQLdAd3uMegSobQHaItAR3f6sIqp8UI904DYYxS4o=
Received: from [127.0.0.1] (unknown [113.200.174.23])
	by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id BbQMCkDGa7QE6CRr_xcJAA--.10005S2;
	Fri, 18 Dec 2026 16:00:05 +0800 (CST)
From: Shuo Qin <23159100078@stu.xidian.edu.cn>
To: Jaroslav Kysela <perex@perex.cz>,
    Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org,
    stable@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    Bin Yu <byu@xidian.edu.cn>,
    XinCheng Wang <26031212453@stu.xidian.edu.cn>
Subject: [PATCH] ALSA: azt3328: Avoid accessing the timer after it has been
 freed
Message-ID: <179758078376.15012.11761874042127402672@stu.xidian.edu.cn>
Date: Fri, 18 Dec 2026 15:59:43 +0800
X-CM-TRANSID:BbQMCkDGa7QE6CRr_xcJAA--.10005S2
X-Coremail-Antispam: 1UD129KBjvJXoW7ZFWUAr43Zr4fXrWDWF48WFg_yoW8tF1UpF
	Z8Cr9Fkrsaqr1v9r45Jrs7Cry5tws8KayUCr48Ww48urnayw1kKFy8G3W8CF42krykKr1a
	qa1rua45Gry5GrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9l14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26r4j6ryUM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr
	1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40E
	FcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUGVWUXwAv7VC2z280aVAFwI0_Gr
	0_Cr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JM4x0x7Aq67IIx4CEVc8vx2IE
	rcIFxwCY1x0262kKe7AKxVWUAVWUtwCY02Avz4vE14v_GFyl42xK82IYc2Ij64vIr41l4I
	8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AK
	xVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcV
	AFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8I
	cIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r
	4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjfU06pBDUUUU
X-CM-SenderInfo: ystrkmqrqqiluy6v33wo0lvxldqovvfxof0/1tbiAQULCWsj9gGAfQAAsE
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list

snd_card_do_free() frees card devices before invoking private_free.
The driver private_free callback therefore must not dereference the
snd_timer object, which the timer device cleanup has already released.

Separate the hardware stop operation from the timer callback and call
it with the still-live chip in private_free. This also avoids accessing
an absent timer during an earlier probe failure.

The driver update added the timer stop to the low-level free path.
The later devres conversion retained the same lifetime error.

Fixes: 02330fbaaded ("[ALSA] PCI168 snd-azt3328 Linux driver: another huge update")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>
---
 sound/pci/azt3328.c | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/sound/pci/azt3328.c b/sound/pci/azt3328.c
index ccca82417657b5f765f4e126bd72760d16af4186..770f508c65957b143bf7d748cdf59c3f49914b37 100644
--- a/sound/pci/azt3328.c
+++ b/sound/pci/azt3328.c
@@ -2148,12 +2148,9 @@ snd_azf3328_timer_start(struct snd_timer *timer)
 	return 0;
 }
 
-static int
-snd_azf3328_timer_stop(struct snd_timer *timer)
+static void
+snd_azf3328_timer_stop_hw(struct snd_azf3328 *chip)
 {
-	struct snd_azf3328 *chip;
-
-	chip = snd_timer_chip(timer);
 	guard(spinlock_irqsave)(&chip->reg_lock);
 	/* disable timer countdown and interrupt */
 	/* Hmm, should we write TIMER_IRQ_ACK here?
@@ -2163,6 +2160,12 @@ snd_azf3328_timer_stop(struct snd_timer *timer)
 	   Simply manually poking 0x04 _once_ immediately successfully stops
 	   the hardware/ALSA interrupt activity. */
 	snd_azf3328_ctrl_outb(chip, IDX_IO_TIMER_VALUE + 3, 0x04);
+}
+
+static int
+snd_azf3328_timer_stop(struct snd_timer *timer)
+{
+	snd_azf3328_timer_stop_hw(snd_timer_chip(timer));
 	return 0;
 }
 
@@ -2228,7 +2231,7 @@ snd_azf3328_free(struct snd_card *card)
 
 	snd_azf3328_mixer_reset(chip);
 
-	snd_azf3328_timer_stop(chip->timer);
+	snd_azf3328_timer_stop_hw(chip);
 	snd_azf3328_gameport_free(chip);
 }
 
-- 
2.34.1

