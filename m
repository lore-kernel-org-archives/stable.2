Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178557;
	b=1Z46crFCzIIdIy/QZC4pAfPq4choD4I/XV2DqxKOsz8QNZ7NsqtHWsHTkDBJVCuWF7Yo
	 MGb1uju4fdBXEL/UlUyFyd+M3D2jtQaPllh96Bo86Ulm6uB9qgQxKHWd+lUgoSAY42Roo
	 C9O3GpyZOvNMFN1bFZWgUsAUEMYDsqKFuQaAkcTjrwpTytXg8cswPFZtMBv+9D2ZzIeRe
	 FuaJKvMHktVvgMAWx7Yy6EeO9ns5UPqhIuBhi6WQdH9rB/vNRfRFxRo1Wh8CUZWWZtBRo
	 rdz7T0l2XTB0WqNI+5YfSxVb9DNXYM5plVeLx6A9+xxLi/W3dJsK/CS3cXB2gnXosuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178557;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ECdvrpeeXW6LNWOdyI6G51/JtflwTpsUTxAYV6XlRuM=;
	b=XFgPgp0uBu7sEnkALVDhG4wj0xDyAeo0U+dV43+ctbuzUqO3GEe5HbDaG63DyqRgdgeV
	 pRmCgwUkmF1xG3WcYRkgcTDfQTJNHCiiskwSME0/qd5ssrP90KEj3SjbKykkcyGWYs/1q
	 2XuLsiosKhoH94YuCIRaWUdn5eEI/Ht8kRGjpy/pVRGfkBXsuGvrs5UaNUZMu/EKIdVYX
	 FawVRIBd4lEyAjwYF3+SC5rqP5nWYkk63XgGWBNf+7QzdJzGzFVwlu3zSe/Llnjn5zLSx
	 OdfBtGMsNUcnviSq7CYpGhKVZumRptuTC8/d+F1aAcIXQODff1E9YCnJDmlO2kQ24Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k2VffCRo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D423A606A329;
	Sun, 13 Dec 2026 16:15:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k2VffCRo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDADC1F01562;
	Sun, 13 Dec 2026 16:15:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797178557;
	bh=ECdvrpeeXW6LNWOdyI6G51/JtflwTpsUTxAYV6XlRuM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k2VffCRoUUEOAEQ0a3QofTCKfgr7AioLclLZah82c9ggKzqSO4yKrGv/27fN8vcZ4
	 lyGYjnXZtF8kxPhqct7VYB3lkrlnAK2slR8A21rSlTFzBE1JRvQt5LycEJXeHdlXjy
	 MuAEJ/uPJaY877mHkBqz5XtEnMb5JG42nwtFK2qoS6w25SFRA6qysYz+vm4we/UGbj
	 yJPjBu0/3uszA+v9q1cdXC+ko1A9LikAiW7rb9NSLEGPd/d+lvShxiXMwz3w0D2KRF
	 61CyEg0vbYdONsWK21Ze+oYnS0QnQQaIStrW21YR3Rc7d9uib+h0aaKgaMaFnqZEhj
	 DlumfSnQCE/Yg==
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
Subject: [PATCH v2 06/10] platform/x86: hp-bioscfg: Account for alignment padding in hp_get_integer_from_buffer()
Date: Sun, 13 Dec 2026 16:13:24 +0000
Message-ID: <20261213161447.3225155-7-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261213161447.3225155-1-lee@kernel.org>
References: <20261213161447.3225155-1-lee@kernel.org>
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

v1 => v2:
 - Rebase onto latest linux-next (no functional change)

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
2.56.1.987.g2ec0ab4260-goog

