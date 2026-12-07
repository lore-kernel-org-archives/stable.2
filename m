Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666504;
	b=iYIrsdl66jHLBmSNDT2iDqleGo23gA7Y5XfX1nbVfaxj01SLfT+RqIjP99rvWOZiOcgw
	 fnKbluub6UqKiQrLg9kHdUkPPp2N51WeF67m5EWj9qxKGP9bjHYBSqZ5818/5mEnAbCqZ
	 wDAh6Uw7GsVlG8ZyfLzFm7KhJCHAxE/XAIFmL/a/B2mFbbN/yFrHKoSLIMkT/Tam/hdlU
	 RX7NmMCp+gKu+1wwEtKI+XhXYEaeC8kotZe6l/jH4Uamzukao2e3bq/z34G0Rztd7nLqZ
	 1tBEcgnBo11DldLBdOmEO1icDELWf4Xm9C5xVMjY+YPr0PBVMCwjHNnnqz2cbaG/uew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666504;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ITzXHJfNfVCu/x5FdbNxPLImamjawCAf9DNu7DsCUa4=;
	b=OuXdQrGUfczSscDnJU/vpOcKGWdjsh+GTyd+hd84poIdwWPvOf6CB+a4pbK6cjg3PBEZ
	 lXL1z2aeR9zn+35Kz40aDjkpuesQM8Ml+CCg7OoT4XFpTapKpLUpNfWsYjOBvKnh7yyQC
	 Q03cZ4AlajuFpwokg/HD4boNstLGpiukDxCyyjohui+V8sXhbXpYYI4VS+c7huqV81Lkf
	 HYLoGrUywUYcgSqQWpXFhyhnAA0UFg2TzFwlOirIudgixtkMrFa/NhsvPDEoZcIdy1bEP
	 abyurU0oGdd/PEnAsxm9Ga7ilSYGfZL8FpZCrKS4Z2G+GivJ0QGfHj4VtTWLVfEVHPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=REQqXhmH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AA7C606A31D;
	Mon,  7 Dec 2026 18:01:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=REQqXhmH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 726511F0093B;
	Mon,  7 Dec 2026 18:01:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796666504;
	bh=ITzXHJfNfVCu/x5FdbNxPLImamjawCAf9DNu7DsCUa4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=REQqXhmHo6WvO25n7RxdY8sCWzmWSZhHCnVh8nlmJNX7LTZNpil7OkX3Ov5SL+D4y
	 FEz3vjsCKqm9vSZDFA1VzCMo/6VQp+g4s1N7pXPO/q7fOdXWS7Ff3dnKHmRfcdyR3N
	 dJ9AxDMQOcKDbPUS6Cx017sgk2hoJ+RWHwvuMmq6JUHi5pchppI2VRhWhduaZ6QOOh
	 1tN2vxTSmbxZ6KaG1tHvq2QbJOQHtVyQvHcrSHBNFm8xUI4CyIXIiYubItd1K6Cg+6
	 Ri3fJZkYx1Z2tShFNOn/FdDybAgE7E9hnSRzs1Rag8PDWFZOeY9D64x0PM01UnRwAo
	 QQ3ZdsPmZHJgQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jorge Lopez <jorge.lopez2@hp.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Muhammad Bilal <meatuni001@gmail.com>,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>,
	platform-driver-x86@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 06/10] platform/x86: hp-bioscfg: Account for alignment padding in hp_get_integer_from_buffer()
Date: Mon,  7 Dec 2026 17:42:53 +0000
Message-ID: <20261207175250.1097664-7-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207175250.1097664-1-lee@kernel.org>
References: <20261207175250.1097664-1-lee@kernel.org>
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

hp_get_integer_from_buffer() aligns *buffer up to sizeof(int) with
PTR_ALIGN(), but checks and subtracts only sizeof(int) from
*buffer_size.  When *buffer is not 4-byte aligned, the skipped padding
bytes are not accounted for, allowing out-of-bounds reads past the end
of the ACPI buffer.

Include the alignment padding in both the remaining-size check and the
*buffer_size subtraction.

Fixes: a34fc329b189 ("platform/x86: hp-bioscfg: bioscfg")
Closes: https://sashiko.dev/#/bug/linux-b411fc99-dc9e-4a5e-a19f-b8833f861cca
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/platform/x86/hp/hp-bioscfg/bioscfg.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c
index e6b5489aa5ed..40f00e6159a2 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c
@@ -38,15 +38,17 @@ struct kobj_attribute common_display_langcode =
 
 int hp_get_integer_from_buffer(u8 **buffer, u32 *buffer_size, u32 *integer)
 {
-	int *ptr = PTR_ALIGN((int *)*buffer, sizeof(int));
+	u8 *aligned = PTR_ALIGN(*buffer, sizeof(int));
+	size_t pad = aligned - *buffer;
+	int *ptr = (int *)aligned;
 
 	/* Ensure there is enough space remaining to read the integer */
-	if (*buffer_size < sizeof(int))
+	if (*buffer_size < pad + sizeof(int))
 		return -EINVAL;
 
 	*integer = *(ptr++);
 	*buffer = (u8 *)ptr;
-	*buffer_size -= sizeof(int);
+	*buffer_size -= pad + sizeof(int);
 
 	return 0;
 }
-- 
2.56.1.915.g69d5ec7298-goog

