Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797580810;
	b=V9DD15X4dous/hvRD4m/UJFH0pc3OpQE/gE/0YgnEp1Xv2YhcOyvsQDdRQpKiIEs87UA
	 1j3w5wGVrAZA1Xf7mUjRkEPaGD6qaviy8oZvsa8/wyZ7LGvafunHc7s10NfGoq3K0iz3k
	 L9UIwnP2ssC9yBQ9E/E7Igmh6SGj1zzObt1dHEhl6uXVxFwBFuLsKhL7d/QvFwNdIuDtx
	 o2Xi4tZqjhDm+rSnRpSTZdNuxiPziV1qIndbO5w+LyRGODCPF+POi7Hq0YB9hz0yzSeX4
	 k6EY1Ahg0Gcj4KpRdGtyxrsXnZL4i3s5S3/BGvnSSEPqJ0a51F7NC36SPsdG9HqtDpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580810;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Message-ID:
	 Date:X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Puxva/qGPNTzv3dXVsTlQKkw13W5F7Dtu8UanlhaPQ4=;
	b=ydV/xDQNPgCwcnJq/WXJ4LXHV0igcAwwBwKZtQNH6VzyV4L/mPqw9d5HLzxCny0kST/w
	 EEQYT+chg+aHfBMcaxfvTd+ODDHleiG7sr9m6M9xB+1MfbSek0V3Vlkrpc1C/lZk4q5g1
	 C8bUk47SmLjOs81JIKRfK/ge/xzG5LSt3bqjybhCspBwzAWOJHaiAYmyu9SXBG7Nk9UPd
	 MtuSaCBtyAvgErZNgG7EiuZg08xW3RG6FcvhaMb+D0vF7aPA7qbSrr7nGIkCIrMEeirpK
	 ZzX1gRIcabVKYWvMmFcvQJMUx7WBkB6JZy3s2mSeRPscQ1O88ye0nSwutM83TVuANmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B6C0D606A32D;
	Fri, 18 Dec 2026 08:00:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6C0D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Message-ID:Date; bh=Puxva/qGPNTzv3dXVsTlQKkw13W5F7Dtu8UanlhaPQ4=;
	b=Lc5Ik33WgHmRJfPDS9g5PQXq/ahxLv8HmN6ln5eniNNkRS1g77Ups7RenWSgPs
	nOyasjUfvcdZh7jqapNuolKHGJ5D1+vAT6otiSqxtcdvcsxmS7x+JN8fo7ZZZxpO
	yC9kxO8JK0m6OTednhPjvS0SqlSgbLqmYOCoRINMX43CM=
Received: from [127.0.0.1] (unknown [113.200.174.23])
	by hzbj-edu-front-2.icoremail.net (Coremail) with UTF8SMTPA id BLQMCkAmKzD+5yRrRxwJAA--.7021S2;
	Fri, 18 Dec 2026 15:59:59 +0800 (CST)
From: Shuo Qin <23159100078@stu.xidian.edu.cn>
To: Jaya Kumar <jayakumar.alsa@gmail.com>,
    Jaroslav Kysela <perex@perex.cz>,
    Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org,
    stable@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    Bin Yu <byu@xidian.edu.cn>,
    XinCheng Wang <26031212453@stu.xidian.edu.cn>
Subject: [PATCH] ALSA: cs5535audio: Skip freeing an unallocated descriptor
 buffer
Message-ID: <179758078376.15012.4745210109319055611@stu.xidian.edu.cn>
Date: Fri, 18 Dec 2026 15:59:43 +0800
X-CM-TRANSID:BLQMCkAmKzD+5yRrRxwJAA--.7021S2
X-Coremail-Antispam: 1UD129KBjvJXoW7ArWUXr4fuFW5AFWfXr1fJFb_yoW8Xr18pr
	n3uFWYgF9xtw48Aa1DA3WY9r1UAFZ5Gay3Gr4UZ3WI9rnxt3Z0q34fJF17Cr95Ar4qyry7
	GFWDJayrJw45trUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9l14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26r4j6ryUM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr
	1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40E
	FcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Gr
	0_Cr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JM4x0x7Aq67IIx4CEVc8vx2IE
	rcIFxwCY1x0262kKe7AKxVWUAVWUtwCY02Avz4vE14v_GFyl42xK82IYc2Ij64vIr41l4I
	8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AK
	xVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcV
	AFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8I
	cIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r
	4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjfU18n5DUUUU
X-CM-SenderInfo: ystrkmqrqqiluy6v33wo0lvxldqovvfxof0/1tbiAQULCWsj9gGAegAAsD
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list

The PCM core can call hw_free after hardware parameter setup fails,
including before the descriptor buffer has been allocated. Freeing that
buffer unconditionally triggers the DMA allocator type warning.

Only release an allocated descriptor buffer, while retaining the existing
buffer and substream state reset.

The unchecked descriptor release has been present since the driver was
added.

Fixes: 9b4ffa48ae85 ("[ALSA] Add support for the CS5535 Audio device")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>
---
 sound/pci/cs5535audio/cs5535audio_pcm.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/sound/pci/cs5535audio/cs5535audio_pcm.c b/sound/pci/cs5535audio/cs5535audio_pcm.c
index 48b99a07e3bc18ee9c16b2824b27885b6cea67c5..9a92f417187f528d0ff48be3e188081e83824226 100644
--- a/sound/pci/cs5535audio/cs5535audio_pcm.c
+++ b/sound/pci/cs5535audio/cs5535audio_pcm.c
@@ -222,7 +222,8 @@ static void cs5535audio_clear_dma_packets(struct cs5535audio *cs5535au,
 					  struct cs5535audio_dma *dma,
 					  struct snd_pcm_substream *substream)
 {
-	snd_dma_free_pages(&dma->desc_buf);
+	if (dma->desc_buf.area)
+		snd_dma_free_pages(&dma->desc_buf);
 	dma->desc_buf.area = NULL;
 	dma->substream = NULL;
 }
-- 
2.34.1

