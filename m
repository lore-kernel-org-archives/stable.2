Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910479;
	b=wh8OG3LuDWrHI7ZLZJPQwCi5JSoYr5AQoFSfRqtrHZdIieQB0eYjaSFml3N/9FhCKGmZ
	 T1/LyW3yi3mYZ/BdFd5p7cKHQsBq8a41KK5+3XBaLIsiMSqwScOsVWwvGQAOOtD+P2eB+
	 2YNDUh8dwwfa88lJHZyczqBsIf4qtNMNAY/y0dGOds8q16/FEmEyOLxdqvnJ7WsxrlEpE
	 A3IJQ+iAx89y4jdSu11HOoHRz/4FAc1um/Bld4vo9IRf2ZJ0OJyKXHv+wFj3Bn4ZWX0ws
	 TbvfZqXqR9zWD/j7g1X3BwdzlApepGn2+OTtWUOI+y+PfUr9ccS5fjdYS2kyWRIxtQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910479;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=UWCP1CXm8kFiDF7Nt/Nl++sS340BFyqgNY2ctCF2DYo=;
	b=CkCEu+tMXPgkzIWgxtZJCap0Ksu6NI9jXlTHrzaJSVStDrJ2BXckf4kM3U38a2y3K1ga
	 xqkQyBJ4MxRqvoptrGac4U3AfK1hMRZ1sH4WSa/yWUcSOzQ2iyKvMBcLQWx5Hhtm6Eobp
	 a3JChxYOOpkeGZ3S4gOQhHXBhk+VEf7LDLHkZ9EgLje/gn/sIQceXL24J5AmbUOqe9ALW
	 sm/Eg51a0o7kNL1xOIatOFmKYkat18jAvDR03TEweGG5g764grxbYvnqugQY0IF49bWq6
	 pKKXAVwCQQGRhRSOwohMCxgcxQm7KRTrf/U9+d15mfKflaQrRGcTrL+rq9/6PLItr4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CrrhOCpY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B64D606A31A;
	Thu, 10 Dec 2026 13:47:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CrrhOCpY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53B121F00936;
	Thu, 10 Dec 2026 13:47:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796910479;
	bh=UWCP1CXm8kFiDF7Nt/Nl++sS340BFyqgNY2ctCF2DYo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CrrhOCpY9OCU9AJOXtoeR94fh+JY5Py/Ps6M/nHf91vpaQH832EMaWHOb5bicRdBF
	 LZuMZzQA6g0ggZlqNI0JyfRZykE7TNh5vuwP6i5czY1HNP2/QsYe5x/cNHJ0CMkKzv
	 4eI4Qa6yjHGqqQUTGNcvtNGoYNshWu5nTyHkPg1kCYbegUax0BcZtmjTKGj+VaXucB
	 E45pYm1glziTHTLGFr5jnWgLJOLCoQA2FXGbI84dCHfoOmf04KMehEbYfycP5Ei6JM
	 61f9dY9POGBHGPPO/ceTpWScg9UGR3B1nmeAxWJb2+EPyMMRO3vllCgKHcBiIWASIO
	 Ei81Y7NXFxHPQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Srinivas Kandagatla <srini@kernel.org>,
	Anatolij Gustschin <agust@denx.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 5/9] nvmem: eeprom_93xx46: Reject unaligned writes on 16-bit devices
Date: Thu, 10 Dec 2026 13:46:25 +0000
Message-ID: <20261210134717.2443039-6-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210134717.2443039-1-lee@kernel.org>
References: <20261210134717.2443039-1-lee@kernel.org>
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

eeprom_93xx46_probe() hardcodes nvmem_config.word_size to 1 even for
16-bit (EE_ADDR16) devices, while eeprom_93xx46_write() silently masks
off the low bit of count and returns 0 on success.  A 1-byte write
therefore silently writes nothing and reports success, and an odd
offset is shifted down by eeprom_93xx46_write_word(), overwriting the
adjacent byte.

Set nvmem_config.word_size to 2 for EE_ADDR16 devices and reject odd
offsets or byte counts in eeprom_93xx46_write() with -EINVAL.

Fixes: a8ab316ab125 ("nvmem: 93xx46: remove nvmem regmap dependency")
Closes: https://sashiko.dev/#/bug/linux-2aded405-6835-472f-bb94-d76d40cc2d96
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/nvmem/eeprom_93xx46.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/nvmem/eeprom_93xx46.c b/drivers/nvmem/eeprom_93xx46.c
index fe50956a3e67..976e25e4669a 100644
--- a/drivers/nvmem/eeprom_93xx46.c
+++ b/drivers/nvmem/eeprom_93xx46.c
@@ -282,10 +282,11 @@ static int eeprom_93xx46_write(void *priv, unsigned int off,
 	if (unlikely(!count))
 		return count;
 
-	/* only write even number of bytes on 16-bit devices */
+	/* only write even offsets and counts on 16-bit devices */
 	if (edev->pdata->flags & EE_ADDR16) {
+		if ((off & 1) || (count & 1))
+			return -EINVAL;
 		step = 2;
-		count &= ~1;
 	}
 
 	/* erase/write enable */
@@ -513,7 +514,7 @@ static int eeprom_93xx46_probe(struct spi_device *spi)
 	edev->nvmem_config.reg_write = eeprom_93xx46_write;
 	edev->nvmem_config.priv = edev;
 	edev->nvmem_config.stride = 4;
-	edev->nvmem_config.word_size = 1;
+	edev->nvmem_config.word_size = (pd->flags & EE_ADDR16) ? 2 : 1;
 	edev->nvmem_config.size = edev->size;
 
 	edev->nvmem = devm_nvmem_register(&spi->dev, &edev->nvmem_config);
-- 
2.56.1.987.g2ec0ab4260-goog

