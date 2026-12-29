Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798541338;
	b=Z8aA2eXD7uugaI+Ay5M5z8OKnJbfejDidkn/yzPhh0jnE1Jgoevz3Fz8Wmjs/RiG/nY0
	 QCbQov7bfPAY7eYZTh1OU5wVf1nulKCV8h1+GV3MoZaFKIJA1yJYoTpxuCvOJep+2JDzw
	 vOmZecNWWlqnUVTmlPlSwKrg9da9QvRTfhqsjZJ9j4pwxs8GOFDQak7t4Z64eMo688OhM
	 nvAWAHwQDUc/2AbwHfv90iiyGy/3iykXQEBLY0B5kdah6QdwFBm2mofh7jPq8WUKOttcJ
	 jJjI5ENRI6JuMxo0NN1+D2XwgcWiDxDaHTTwXY2EzevKW8PCiGEUo/y+o2kzg+y8J+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798541338;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uIMwn7SOOCDtd7j+g8WYzmi0F376mkNmKGzOVSlYnDI=;
	b=GBB7mTuc5A8Gi655jev1qVpa0UNPDpEmPhjw7BfMA+s2J0U3zBuWRNgBPUTXa33XjK41
	 MrU4XV+UrHp4tYuomiZ5+NaEGdBtTJ8ahLnP36ftpVcn4oU+YvkL9RC9mVhRwYg0IIrHA
	 5sQq1Uy8Xpo/tCHSKslFqzuLBuvP0RybCvZpfPFOfMXIpn0oXEz0IUrMlVlahznLD1Ayw
	 Q2mKJjS2f+y6fmkdl+nm2BZUzyA7ZFxsBxfkxFSjO99rnPZoEESQCvjNnCJJyeJ1r8xLA
	 3MI17KPJNz/JsY+JpuST38/N9AAGlqL7CDertfLxbF0u+slK+QLDwK2XThfJxAFwyIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TrXywzB9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CE39606A31F;
	Tue, 29 Dec 2026 10:48:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TrXywzB9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798541338;
	b=Sqd6/51pzDNQuflpRnTw5kx02Ib9bPQQ0FTzhJMDFs5RwwewT1ccF3R+M7v1Pf9La2AI
	 K6Ce5aH9PNyMesxiRk5ZM/1BH49TgCYxVdbbYXRmXi8ioF0O+gM+23p6nSmaitXH5flp7
	 i9mSsvOgv+fM4ni1Mx/FINFQ3191frCgRR+hOUFceIJQX2TOPD6PdlFGd46BN3+RpSuHR
	 wmGHQPyqPZktmfQMPKVyWY+Lbs3B7+Lbrcig/pPF1nLtNwQNKA0B5yWEW/Rt5yJmEmh5b
	 OWP3vUUf+2i/g9fSFFcmamNx1t4XRVlmQfqrQlo3KncAGjr7RL6XDcsnNDgnh9siY3A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798541338;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uIMwn7SOOCDtd7j+g8WYzmi0F376mkNmKGzOVSlYnDI=;
	b=s9On5hGzuxGkNy7pKEgW7+hu3kvp7IGIjN57EC+oJ99/T4PdfZtByBJzaJIsExjNnGPj
	 d92IdI3d5rsBAILM5VhWZ4308IyE6mpyV9JX9uGMN+RSVzv272iRRoyV+UROeRx3MPYxo
	 Fx3ElJ1M6uqauj9k6WhsOTx2C4Xlq45tECFnoQJUawvOUECJCaKzfQMgdiVsJbyKMv8h6
	 MWAQRVyWi5tSQ/fOMNpohY5iTuFEd1H1AcQWEvRnCrCbDVU1E6JDJYCEE4ZLGmZcDx11G
	 23gFBTp4iyL2CMwmqkCaGMi3q3tv/7r6oQaEDklNVPJwiemlyhvN0nnGfJn6Zj06pxw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8EC941F000DC;
	Tue, 29 Dec 2026 10:48:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798541338;
	bh=uIMwn7SOOCDtd7j+g8WYzmi0F376mkNmKGzOVSlYnDI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=TrXywzB9kfrz68T6DEbTNqmEUMpuAItAGVpjS8FMxTfW+SuXzmKi6ZUYponIounCB
	 BiM3OSLlq8imHSFrDpNMy8CW7HLL7kOpwiSpajZcT3z3gsUyTzKgDzUCgkwwgmNUsH
	 HDI4bae1sEIOl2QzjkWNCO2DhJOZvWPZEtc425XcZqielTq4fkW3TFpjfzUSjz4liO
	 469FDq9OKSfUQKGF4N0WH2DvV8OH458b1fZyNWCUNzcOeOzvA4+Vrvpm99N4xeynlw
	 +nyKy9Ms6sLG9iewDRH987Ae1ZR+w5meY60JlfdMMEgK++OpjFmkU4+zWi0FD7Ubci
	 m2z197E0Ru0wQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1DCC95860A;
	Tue, 29 Dec 2026 10:48:57 +0000 (UTC)
From: Wiktor Krokosz via B4 Relay <devnull+krokosik.pm.me@kernel.org>
Date: Tue, 29 Dec 2026 11:48:55 +0100
Subject: [PATCH] mtd: spi-nor: do not read the status register on resume
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261229-spi-nor-resume-sr-v1-1-0811129592c8@pm.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDQAxG4atI1g04YRjQq0gXrf1tIzhKUktBv
 HtHu/wW723kMIVTW21k+KjrnAvCpaL+dctPsD6KSWpJQaRhX5TzbGzwdQK7caxjDIOgSSlQ6Rb
 DoN/z2V3/9vU+on8fI9r3H3Czidh1AAAA
X-Change-ID: 20261229-spi-nor-resume-sr-40441f2e9661
To: Pratyush Yadav <pratyush@kernel.org>, Michael Walle <mwalle@kernel.org>
Cc: Takahiro Kuwano <takahiro.kuwano@infineon.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 regressions@lists.linux.dev, stable@vger.kernel.org, 
 Wiktor Krokosz <krokosik@pm.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798541336; l=3662;
 i=krokosik@pm.me; s=20261229; h=from:subject:message-id;
 bh=dMgOvm0fWPpmahWcWsAWsw08SYc/ukF9BDvO4/qIZ3g=;
 b=GXlPAyDBFSn+ABGwfKZX8eOpJO3tIOJS3e+fNurqiYDUqPuxhzpgiA6KAvjs/SnUtOw6SN2d7
 JPrv1iIRKuwD8NnB+FC/mz48I+kAnuCw1a4lDTj7AyRaRQkdFuFhEnI
X-Developer-Key: i=krokosik@pm.me; a=ed25519;
 pk=jVC7A8ojxH4+0UJ3pBGh4+ZExEDEedGcvMNUICCGILU=
X-Endpoint-Received: by B4 Relay for krokosik@pm.me/20261229 with
 auth_id=2038
X-Original-From: Wiktor Krokosz <krokosik@pm.me>
Reply-To: krokosik@pm.me
Content-Transfer-Encoding: 7bit

From: Wiktor Krokosz <krokosik@pm.me>

Commit b7b63475903c ("mtd: spi-nor: Create a local SR cache") added a
read of the status register to spi_nor_init(). The value goes into a
cache that is used only by debugfs. The commit message says that the
cache is initialized once during early init. However, spi_nor_resume()
also calls spi_nor_init(), so the flash is now read on every resume.

On a Surface Pro 8 (Tiger Lake, intel-spi 8086:a0a4, Winbond w25q256jw),
this read can delay resume by 5 seconds. If a UEFI variable is written
while the system is running, the SPI controller stays busy until the
next reboot. The read then waits for the full INTEL_SPI_TIMEOUT, and
user space stays frozen during that time.

These are the times with pm_print_times enabled.

Before a UEFI variable is written:
  mtd mtd0: PM: mtd_cls_resume [mtd] returned 0 after 42 usecs

On each resume after it is written:
  mtd mtd0: PM: mtd_cls_resume [mtd] returned 0 after 5000068 usecs

To reproduce the problem:

  efibootmgr --bootnext XXXX && efibootmgr --delete-bootnext
  systemctl suspend

It is probably a firmware bug that the controller stays busy. Even so,
the kernel does not need to read this register on resume. Fill the cache
in spi_nor_scan() instead, so that the read happens only at probe. The
cache is still updated when the locking bits are changed.

Claude Code was used to find the cause and to write this patch.

Fixes: b7b63475903c ("mtd: spi-nor: Create a local SR cache")
Cc: stable@vger.kernel.org
Signed-off-by: Wiktor Krokosz <krokosik@pm.me>
---
I found this on 7.3.1 with the linux-surface patches, which do not
change anything in drivers/mtd. I tested the fix on the same kernel.
After a UEFI variable was written, mtd_cls_resume took 1 usec in both of
the resumes that I tested, and the screen responded immediately.

The controller was still busy during that test. Reading 4 KiB from
/dev/mtd0ro took 3 ms before the variable was written. After the two
resumes, the same read failed with ETIMEDOUT after 5 seconds.

This version is rebased on spi-nor/next. I compiled it there with W=1
but have not run it.

I have not bisected this. In 6.19.8, the resume code does not read the
status register of this flash chip.

I used Claude Code to track down the cause from the system logs and the
kernel source, and to write the patch and this text. I ran the tests on
the laptop myself.
---
 drivers/mtd/spi-nor/core.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/mtd/spi-nor/core.c b/drivers/mtd/spi-nor/core.c
index 91e140f47..0a7015a50 100644
--- a/drivers/mtd/spi-nor/core.c
+++ b/drivers/mtd/spi-nor/core.c
@@ -3169,7 +3169,6 @@ static int spi_nor_init(struct spi_nor *nor)
 	 * protection bits are volatile. The latter is indicated by
 	 * SNOR_F_SWP_IS_VOLATILE.
 	 */
-	spi_nor_cache_sr_lock_bits(nor, NULL);
 	if (IS_ENABLED(CONFIG_MTD_SPI_NOR_SWP_DISABLE) ||
 	    (IS_ENABLED(CONFIG_MTD_SPI_NOR_SWP_DISABLE_ON_VOLATILE) &&
 	     params->flags & SNOR_F_SWP_IS_VOLATILE)) {
@@ -3532,6 +3531,12 @@ int spi_nor_scan(struct spi_nor *nor, const char *name,
 	if (ret)
 		return ret;
 
+	/*
+	 * Only debugfs uses this cache, so fill it once here. spi_nor_init() also
+	 * runs on resume, where a busy controller stalls the read for 5 seconds.
+	 */
+	spi_nor_cache_sr_lock_bits(nor, NULL);
+
 	/* Send all the required SPI flash commands to initialize device */
 	ret = spi_nor_init(nor);
 	if (ret)

---
base-commit: ded8be76c0fa9ec26ffa03e8da27c0f60f0c8c1a
change-id: 20261229-spi-nor-resume-sr-40441f2e9661

Best regards,
--  
Wiktor Krokosz <krokosik@pm.me>


