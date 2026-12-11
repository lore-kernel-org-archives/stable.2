Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994617;
	b=H5wTB4J58sN29xPNiyxYL1kyofP7IyY7dGNmBmFZg5aUiMFWTYVQt72Vd3hiC2XSEOGN
	 va/ACXbUiIxseluaQws/NLMdBPs0ljeEKbvyU1AsleqtFSV1Asb7jR2OJ2OSLRmhLCIWJ
	 DiDBG+xLSb7ADwxQPjkWYXHFEtqmZOxzMoMR1ebZnlbVXrQMvR5pevb10M0EJsbHoQ3Bg
	 99n+GDx1hVwLNZhiOEJkD5fClh8GoBLD2dJVJ/3ZwmQncPLaVmFNByLV2pfVgQMVRmPhD
	 NhpshUwOFfvlqcct2DVwhhuyEpP7uatzO4LLSRzEfr1Cnukupw5hf4gKH74y5LIv9wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994617;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=09/ScQb9BjJKAn8m2WbEKe+esbUgpchFctb47KeqUKI=;
	b=J6FDS3RpAmjNoq9jCghCJQZuFtI4pvFaGErjjEgc8Yby0JcDMqx6y/L0KyPUrYxtDyx2
	 tplvXEPomZcvvs8edLCP4LY16dnsUDGdYEOypSPJmo+ASChnMg4cbC5hB9MqHCN0UTokG
	 ayZd+QfC44FhoGVWYxggIz2Q+f9H++O2qoIHCC0F4fX1sNlNR8S7ULvJELNHcyMB7nA3r
	 ZWSvgjNH2rIRvYcd/fyS0sMGsAVsUjhFsMlYt5dd6nKOXG7frKqHj2GchTX6ISq0yRgM7
	 gi0C+xJ6llSq6SKyY+3TT+HjDQF1AENn0nf+7v6uhOL/aSg4GC3IHjlWiTK+4vipKHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cQin1cAN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 333C9606A31A;
	Fri, 11 Dec 2026 13:10:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cQin1cAN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB3221F0092B;
	Fri, 11 Dec 2026 13:10:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796994617;
	bh=09/ScQb9BjJKAn8m2WbEKe+esbUgpchFctb47KeqUKI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cQin1cANftUq9yP9bB9OshZZPwFgf7gJuqb1W7S/EpIFIXXsgdMgGEYXn/fGb0mUc
	 SYAdRZ5xEk9CGk7wUIZQs9jV2lJAE7zkpypcPQyjcM1PJeoutSHLUonPLQLsowtE08
	 HSncdzFS5slUBDgGuCF6ZmXGQArGIVOJ+5TIyPeKiOMWcRVACmdAsCoxh5ZL6qqgiK
	 eO1JwqgxDx5jIZhUqv/sXW1hASevaTO/10kGGRCm4hEjMa5EZNmlZv7vMNMEhffh7e
	 WEj4QU6bIHEB+Z/Hg5kv/wsHyHjWcD0+gCET7Moc/DIQC5rG3qoklDZF/OpnyoBKnN
	 5wUIZ+fAIF+gA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Matze Braun <MatzeBraun@gmx.de>,
	Zach Brown <zab@redhat.com>,
	linux-sound@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 11/11] ALSA: es1968: Guard against freeing mmapped buffers and clear runtime buffer
Date: Fri, 11 Dec 2026 13:07:20 +0000
Message-ID: <20261211130835.3757133-12-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211130835.3757133-1-lee@kernel.org>
References: <20261211130835.3757133-1-lee@kernel.org>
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

Neither snd_es1968_hw_params() nor snd_es1968_hw_free() checks
substream->mmap_count before freeing chan->memory, nor do they clear
runtime->dma_area via snd_pcm_set_runtime_buffer(substream, NULL).
When a DMA buffer is freed while mapped into userspace (for instance
during OSS emulation or reallocation), subsequent accesses or page
faults dereference freed DMA pages.

Reject buffer reallocation or freeing with -EBADFD when
substream->mmap_count is non-zero (while still permitting reuse of an
adequately sized buffer in snd_es1968_hw_params()), and clear the
runtime buffer with snd_pcm_set_runtime_buffer(substream, NULL) before
freeing chan->memory.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Closes: https://sashiko.dev/#/bug/linux-e9c4a343-062c-405d-bda9-30c913479d72
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 sound/pci/es1968.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/sound/pci/es1968.c b/sound/pci/es1968.c
index b0abbea2a992..92ed39c87bcd 100644
--- a/sound/pci/es1968.c
+++ b/sound/pci/es1968.c
@@ -1429,10 +1429,16 @@ static int snd_es1968_hw_params(struct snd_pcm_substream *substream,
 			runtime->dma_bytes = size;
 			return 0;
 		}
+		if (atomic_read(&substream->mmap_count))
+			return -EBADFD;
+		snd_pcm_set_runtime_buffer(substream, NULL);
 		snd_es1968_free_memory(chip, chan->memory);
+		chan->memory = NULL;
+	} else if (atomic_read(&substream->mmap_count)) {
+		return -EBADFD;
 	}
 	chan->memory = snd_es1968_new_memory(chip, size);
-	if (chan->memory == NULL) {
+	if (!chan->memory) {
 		dev_dbg(chip->card->dev,
 			"cannot allocate dma buffer: size = %d\n", size);
 		return -ENOMEM;
@@ -1447,11 +1453,15 @@ static int snd_es1968_hw_free(struct snd_pcm_substream *substream)
 	struct es1968 *chip = snd_pcm_substream_chip(substream);
 	struct snd_pcm_runtime *runtime = substream->runtime;
 	struct esschan *chan;
-	
-	if (runtime->private_data == NULL)
+
+	if (atomic_read(&substream->mmap_count))
+		return -EBADFD;
+
+	if (!runtime->private_data)
 		return 0;
 	chan = runtime->private_data;
 	if (chan->memory) {
+		snd_pcm_set_runtime_buffer(substream, NULL);
 		snd_es1968_free_memory(chip, chan->memory);
 		chan->memory = NULL;
 	}
-- 
2.56.1.987.g2ec0ab4260-goog

