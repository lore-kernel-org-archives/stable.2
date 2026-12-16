Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421670;
	b=1oXh4J/VC+dFkGzGVaiCtns95oYyErmQKWDQb1xhhoF935wvm8sMgyMqJzsdVE2ua9g2
	 QLfMamT/Yuf0ER/oHKqJQUttW+FDWYEfvpiUESxQvcgXKD3m+lWH76b93DNIqNIgxe9Om
	 fS7qvYZun7/Jz0zFovu4VaZMobWpYOCmTMRNwq4AerMhyCBgK8OGxovoHXF5khW8APiT9
	 FGjdSOceWTg/vn7XcMPid4fLGxPuSUNGgozmmEMuDRsF6+ZMx9Icv4WGJtYnrazXUTMFJ
	 nByXW+LRcuJCmW1ik4usNq2nF8xQahJxZ3P4ZTSqFUgFt14jm6QjGdk95ZEpexrZHMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421670;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=z4/LMvv/0HgzczNyyU/7wUdRu2NOTi43AIl6jAf6GjA=;
	b=OxEqe76RyTxceXzpKoPbc4emtYx/z/5zUJYEehkayEwaB5Z9X525+NlVFXs6zwUnlchC
	 jZEUPzYk3kkspxKERfN1Iuer/vWprM+d6LIN8/NcQ0ug1pT6n3NZ7zqmkefrPXTAlXYXf
	 /GmfBBTWRvdr5DSZ96WaA6ymGOHtETYvonFfGd/h3EIsO9NPNHsP3Li9zJPds2icD8yBV
	 ebkLYTq15bsWo8d/UN3sJH0bNrP+hxeQQnGMJQjjAKwwC9YEDDhGvCFIUMkPhRkvwjkoG
	 1hbfYYmN2jnTC+YMAczpjjilt7zCM1e1e+xKgXU15G4nRIVOqC2RLluQ8v+Z05BhgCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AA38A606A32D;
	Wed, 16 Dec 2026 11:47:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA38A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=z4/LMvv/0H
	gzczNyyU/7wUdRu2NOTi43AIl6jAf6GjA=; b=gw/tB9ILb7DFxgUp1Bze/7iX9k
	zE+4E0eH8nnabqJMgO08DTMzL0pAtoaBHeTRegWOnM4oEnNFFSvE3L5QiqpeXmFs
	vXC+YexfLSi81zMTliIv1PdWLmnt+5TigDSYcUmrKL5V3jc+De9RpKb3DADCQ2mK
	OegOjlDbgMZ08W9PU=
Received: from stu.xidian.edu.cn (unknown [113.200.174.75])
	by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id BbQMCkB2mY9ieiJrCLRZAA--.3230S2;
	Wed, 16 Dec 2026 19:47:47 +0800 (CST)
From: Xincheng Wang <26031212453@stu.xidian.edu.cn>
To: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>
Subject: [PATCH] ALSA: emux: register only the hwdep device in snd_emux_init_hwdep()
Date: Wed, 16 Dec 2026 19:47:45 +0800
Message-Id: <20261216114746.115115-1-26031212453@stu.xidian.edu.cn>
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
X-CM-TRANSID:BbQMCkB2mY9ieiJrCLRZAA--.3230S2
X-Coremail-Antispam: 1UD129KBjvJXoW7uw4fCFW7Xr1rXry8XFyrWFg_yoW8uw1Upr
	9xGF90krZ7Xr4a9w4UZF47WFy8CF12ya9avr48Ar1jkFyDCrWSvFyFqrWjy3W5tr48ZFW8
	ZFy8J3Wvga93AaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9vb7Iv0xC_tr1lb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r
	15McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vI
	r41lc7CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6r4kMxAIw28IcxkI7VAKI48JMxC20s
	026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_
	JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14
	v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xva
	j40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JV
	W8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU8Za97UUUUU==
X-CM-SenderInfo: yswqjiqsrskkut6v33wo0lvxldqovvfxof0/1tbiAgUJBWshVOCBVAADsj

Registering a card can probe the EMU10K1 synth driver synchronously
from device_add() for the sequencer device. At this point the device
is still in SNDRV_DEV_BUILD because __snd_device_register() only
updates its state after the registration callback returns.

When the synth probe creates the hwdep device, snd_emux_init_hwdep()
calls snd_card_register() again. The second walk of the card's devices
tries to add the same sequencer device twice. The nested device_add()
fails with -EEXIST and clears dev->p, which the outer call then
dereferences:

  kobject: kobject_add_internal failed for emu10k1-synth-0-1 with -EEXIST
  KASAN: null-ptr-deref in range [0x0000000000000068-0x000000000000006f]
  RIP: 0010:klist_node_init+0x24/0x150
  Call Trace:
   klist_add_tail+0x2a/0xe0
   device_add+0x116c/0x18d0
   snd_seq_device_dev_register+0x45/0x100
   snd_device_register_all+0x113/0x1b0
   snd_card_register+0x107/0x6e0
   snd_card_emu10k1_probe+0xa57/0xe40

Register only the newly created hwdep device with
snd_device_register(emu->card, hw), matching snd_emux_init_seq_oss()
and snd_emux_init_virmidi().

Found with syzkaller in QEMU. Compile-tested on x86-64 with W=1.
The fix has not been runtime-tested.

Fixes: 7c37ae5c625a ("ALSA: seq: Rewrite sequencer device binding with standard bus")
Cc: stable@vger.kernel.org
Assisted-by: LLM
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Xincheng Wang <26031212453@stu.xidian.edu.cn>
---
 sound/synth/emux/emux_hwdep.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/synth/emux/emux_hwdep.c b/sound/synth/emux/emux_hwdep.c
index 14b990cf3..8f8dca451 100644
--- a/sound/synth/emux/emux_hwdep.c
+++ b/sound/synth/emux/emux_hwdep.c
@@ -129,7 +129,7 @@ snd_emux_init_hwdep(struct snd_emux *emu)
 	hw->ops.ioctl_compat = snd_emux_hwdep_ioctl;
 	hw->exclusive = 1;
 	hw->private_data = emu;
-	err = snd_card_register(emu->card);
+	err = snd_device_register(emu->card, hw);
 	if (err < 0)
 		return err;
 
-- 
2.34.1

