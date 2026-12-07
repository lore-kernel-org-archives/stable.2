Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648365;
	b=UM1FLQuWoDT5FA+sZUML+k//NR4sL+uUp4LffWFrbq4Z2BK0t3nGd9UZu/6PfG2lmVYZ
	 HNqWlZ4ZhkH/HzJ3BVergsltI8ABhnCJLaIa5fqaQlacnny1N7ejwo3kQm3SWG6s3+58G
	 c4fOdbjRBfs9e4vTtUZ2Vx0RszZnOLpdmr6RZirzat/CdMjCAaoIXYWqpg8hpNgQ3Twfe
	 tgo5fuo6PyYjLdnOKOJxsa3NM3TVMrHqw9RYvbmyVmAZ0DIkJI3U2DN1dG2HzemNI1172
	 510qwImEPVXA5nzTu1RHiwkqbTF2K39C69eJaFHPoQqAkBSIT+D7JkVIw0EizM/npWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648365;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=LxJkLw2Rs/wilv1ZQMlsb3BfTt6HlVzin/EDFHXZeKA=;
	b=uddznkKlxUwXu0t5hRbMs8iN7CkJbH+Kx+CSD7XYHR4KLInaF93VwozlgDpuatvD3LEK
	 8i3ePtxDD7fMU+4RbfIepRArkNIoZ+XVSHSkKRw0sPnth7aSKtG9xoZN5wlU2HwfrG+by
	 /adbeiUTyHj3Sh/lxWFKTnorLWE6VNJYZz6dhA46temsvzot7lvoluAApUDKSnJAXo50c
	 IrPnDuXUEfzjlOpi63RYDK24pqEa8mno0cM3mpD2bjDLF+puV/egrCxKHOx/mEojNndz7
	 P7GLSAl2mBksU0Gph8y+crVXt7YjtCE7Ygr04c3OBG/YflZfvt9MvrrF+gaG69gpAPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V7MxTZMf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08B3E606A32D;
	Mon,  7 Dec 2026 12:59:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V7MxTZMf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DCD51F00A10;
	Mon,  7 Dec 2026 12:59:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648364;
	bh=LxJkLw2Rs/wilv1ZQMlsb3BfTt6HlVzin/EDFHXZeKA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=V7MxTZMf/PprL/dz92gsbvGoMcqegxuIDMT5XOrMCVbSDRCfzKdXWLid7RKSGukc+
	 aJS1qn9/+QnypOuVdgve2YmlKy1AsyLxvn58SNjaDmVrk+c4iqXmsI81BqpWz9hZhg
	 G3PnFflqeXIB+nQLZjcw3JkWtJN9cyl8LfOMZunFB7UCI4yxXN4HCZ4qXOUXy8cu8S
	 JGr8pe3ztvkZ3ODoJzPKpKkEWPQgbpxgZ0ArR6peVrk0gzPVrE1wON5pjvVDo3SlDe
	 xtkMM4C44pFCdMITnh38JYH+MwilDw9PqrfsYJ3NbWlZcHhZP9grAktJsH/rvBdxoH
	 cb5UsafeaS5/w==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Abramo Bagnara <abramo@alsa-project.org>,
	Benny <benny@hostmobility.com>,
	report to <alsa-devel@alsa-project.org>,
	linux-sound@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 7/9] ALSA: cs46xx: Validate bank and range in DSP download helpers
Date: Mon,  7 Dec 2026 12:57:37 +0000
Message-ID: <20261207125829.3434236-8-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207125829.3434236-1-lee@kernel.org>
References: <20261207125829.3434236-1-lee@kernel.org>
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

snd_cs46xx_download() and snd_cs46xx_clear_BA1() compute
bank = offset >> 16 from firmware-supplied offsets and index
chip->region.idx[bank + 1] without validating bank against the region
array size or checking offset + len against region->size.  A malformed
firmware blob can trigger an out-of-bounds read of remap_addr and
out-of-bounds MMIO writes.

Validate bank and the target byte range against region->size before
writing to DSP memory.

Fixes: ad233a5f0f33 ("ALSA: cs46xx: Move DSP blob out of kernel tree")
Closes: https://sashiko.dev/#/bug/linux-be643bad-d1b7-4862-9838-92032d6490d2
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 sound/pci/cs46xx/cs46xx_lib.c | 28 ++++++++++++++++++++--------
 1 file changed, 20 insertions(+), 8 deletions(-)

diff --git a/sound/pci/cs46xx/cs46xx_lib.c b/sound/pci/cs46xx/cs46xx_lib.c
index 8f7e1716f2ea..7d96a2b15946 100644
--- a/sound/pci/cs46xx/cs46xx_lib.c
+++ b/sound/pci/cs46xx/cs46xx_lib.c
@@ -303,16 +303,22 @@ static void snd_cs46xx_ac97_write(struct snd_ac97 *ac97,
 
 int snd_cs46xx_download(struct snd_cs46xx *chip,
 			u32 *src,
-                        unsigned long offset,
-                        unsigned long len)
+			unsigned long offset,
+			unsigned long len)
 {
+	struct snd_cs46xx_region *region;
 	void __iomem *dst;
-	unsigned int bank = offset >> 16;
+	unsigned long bank = offset >> 16;
 	offset = offset & 0xffff;
 
 	if (snd_BUG_ON((offset & 3) || (len & 3)))
 		return -EINVAL;
-	dst = chip->region.idx[bank+1].remap_addr + offset;
+	if (bank >= ARRAY_SIZE(chip->region.idx) - 1)
+		return -EINVAL;
+	region = &chip->region.idx[bank + 1];
+	if (len > region->size || offset > region->size - len)
+		return -EINVAL;
+	dst = region->remap_addr + offset;
 	len /= sizeof(u32);
 
 	/* writel already converts 32-bit value to right endianness */
@@ -462,16 +468,22 @@ static int load_firmware(struct snd_cs46xx *chip,
 }
 
 int snd_cs46xx_clear_BA1(struct snd_cs46xx *chip,
-                         unsigned long offset,
-                         unsigned long len) 
+			 unsigned long offset,
+			 unsigned long len)
 {
+	struct snd_cs46xx_region *region;
 	void __iomem *dst;
-	unsigned int bank = offset >> 16;
+	unsigned long bank = offset >> 16;
 	offset = offset & 0xffff;
 
 	if (snd_BUG_ON((offset & 3) || (len & 3)))
 		return -EINVAL;
-	dst = chip->region.idx[bank+1].remap_addr + offset;
+	if (bank >= ARRAY_SIZE(chip->region.idx) - 1)
+		return -EINVAL;
+	region = &chip->region.idx[bank + 1];
+	if (len > region->size || offset > region->size - len)
+		return -EINVAL;
+	dst = region->remap_addr + offset;
 	len /= sizeof(u32);
 
 	/* writel already converts 32-bit value to right endianness */
-- 
2.56.1.915.g69d5ec7298-goog

