Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796026014;
	b=c4c1HEgnqErmI2kB/2FMPYXoZLt1FTiGZF2rAPFljpp/5vIk9NQgDUPsJLUh0bowww4Q
	 fbDvrMn/SwtRgG6EuOXXh29MhlxME9JnxZzsfR040MDvAbjb7QKCw23KZCVu/xRbBPBze
	 lQZn8dMoCqLx5sC5jafjq7HyA3kag7ZbVe05RQEn+mTbSwKe85GqUSJ7UXuqixji2zcbZ
	 BaqDhlpAJjjiS8eF9DV2kyzkITDCHthZPWf2fsy3ffHzkbIRh06zX5regx18PA67xC4nB
	 6UjfYEM2cRPLW7HLVT/rE0faO1SdfeIUt5pE6NRM7FJIwmXPOqjO/g9rVj+2af1MNqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026014;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zOg0HJHTGbgVRzzg7c+ml0u9dUwZ/X+8tgQScwPsd0A=;
	b=4r13M8RJqkfYr78etJVHR4dCp1MmBiPUuc1O9YFZp6AJCGqwdYmNk1e07FK02BDlpgfI
	 PmmWbZKH+GXdrn1Ag/GABwY42CXTD57NXK4MzbMtXsSzjcWcT7Kj3SqNxJ5b/27xLRazX
	 2mHSB40+77jg0TD95/SF/r7g1fZcmKBUziXoi5jjXs87rYs/Kx7CVt7vNZPk33vVgATYU
	 GLMKShv+rHmKgfIgOlmpNFUzeD+ICCnBewLhNN9H36lAG4aobF+bZsZCZjSyKEtlo9p/J
	 ennLksyUdC2v4e7MeR2zkRg1cIKzep5+ze+5YxiISwvf2tjxXq3ndH6eqUOzp7JVxxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=octane.security;
	spf=pass smtp.mailfrom=octane.security;
	dkim=pass header.d=octane.security header.i=@octane.security header.a=rsa-sha256 header.s=google header.b=BouNHG2n;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D24F606A320
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 08:06:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D24F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=octane.security
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=octane.security
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=octane.security header.i=@octane.security header.a=rsa-sha256 header.s=google header.b=BouNHG2n
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b3ada81853so10180892c88.0
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 00:06:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=octane.security; s=google; t=1796026014; x=1796630814; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zOg0HJHTGbgVRzzg7c+ml0u9dUwZ/X+8tgQScwPsd0A=;
        b=BouNHG2n6vFCRD/y2AHluL+uHJ56kAxAlhwpqmpdxZlQJw+iVOB3Ti/iXsMcX+j0yd
         AzxMdfT3wRcjD3BDY7fjSucxrgTmPRFNaZcsvxezNsbGlmAbri+EXYIc95bBDzGFiA6K
         bXbEM5yssmtIyqjjAy0AstgkqH44UKbNaA3KX+4RrCX9Bz+xcDu6iXtaIOt7qjUcceH5
         dYT+TqvrqfGcpl2Ud9A5Z24e8Oyr15hcBWY96/9f3P7h8w3sWgafwgAB0EbAVZxz2hsF
         PlmXUafs14jZjWQSdb5fG0VqhDx62+H8YG7onaQ2K9+VR2eMuU3h3S78E3BB3g0wqbML
         rtkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796026014; x=1796630814;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zOg0HJHTGbgVRzzg7c+ml0u9dUwZ/X+8tgQScwPsd0A=;
        b=1090R3Bj7IdWKAHCDY3c4+oy139kLRYy6g3v/ejcIYDxt4mFpaw1Yq2rkgfOrJWG9U
         OC7c4CZpMUeOAliibwxI6P4qey///fm917QBICF6UNj1QiNLn9Yh0ZNYshthIRTfvR4s
         h/0r1DUgkiJsvVXzuY7szz9KyIBsDI760X1p2b8P8y3oER4r+jaqnj36MpQPTCaktxnY
         4XFiPfOh2W5tqHZ3XgyRszv39F4SbS60bBE7pZ7N0zLIqzO6olH9ASuMnJOK0f5oeTY6
         hfXLBifY0+0ppu66haLMi/Sujn30VJlxugJJ6I5Ey7Iw1P+SGuSetOE+nXUXGH0Pmw/H
         IO7A==
X-Forwarded-Encrypted: i=1; AL+hErFUaFx7Rsm6aC5yLoVuoMqXlllqLXvQschA5X+OtqYz92KccM1CEuuH53YUbydXOjuY2OOga8M=@vger.kernel.org
X-Gm-Message-State: APuU4Z9f9hP3ktOta6rWDrNmQgZSYTdCWxzPHtucUABRTLn+VLQKBotk
	hU+GX2rbSautpn3daL9Fi6/tjNqjbkpt4arczrErwTopJy4VG+e9T2TwnJ5ALXiRnZ4=
X-Gm-Gg: AZFdTZfiSqFVGBJ350XwXOXRqGiosj/XlU/r1g7eCB/vZVWwLDfBnGQKqwnVQ01t0l3
	1SOvDDj7Hq/Xcp2OJxV/rxeS0jZdSDMrNj4XRqmxBaUSGC1EJnq+K50M58PM9+qWSJ+7bCBMwNq
	Q0jfqFH0mOfdtKKP84xkl2UD75ii41xsrXPvnjBiRFGJErC8O1ESEcs6xjzlbS10bmgK5DbEttr
	dhpFKcgNUI9UeKdMVadDjWY3obAVrCxNrdNLoIvra/T2OiEKw2Pou2xk29u6SIyKUApRHItPTlU
	W/Ylijo///s2lCvhOSxE4LiLIsvhuCi1hqjeSml8jOIPDhh3sOlCunzrDGRlAfaeKWNVGqT5RXo
	SboeLrcLyiAZbq41D/lnmcdw+l6oGgo/lwKMYNf4uf+LE58efysT56rzz+IcJthwRtlSMSN+nL4
	CE31BPwXyBBZQmf4Q38y3N8fiIYNEJUfg6maI9FFIXp6rALOUmgrneb24k0rjb3jYfTlwkw+ncd
	Rexd5MmLc+JoLR/dHDLH8/rH3hqtH+V8y64gmyoWW1xc3QNQHL3SjZfOln09kpFnf64Eh/QF69Y
	DUhZ54McbNwA6nE5FVEYNgHaYt/ARZkRD1XuSXj1QcmbpWm0B283+TmdLCVCdlD30LBzGyBTl7N
	P448kQGwuxhGgXm9US8lbvW8KCKWy+OOy19zLegPWoHWtIk+ej/dWJIaudY7oi0FNEinn7A==
X-Received: by 2002:a05:701a:ccda:10b0:1b5:7477:ff7d with SMTP id a92af1059eb24-1b574780064mr23174335c88.15.1796026013604;
        Mon, 30 Nov 2026 00:06:53 -0800 (PST)
Received: from localhost.localdomain ([103.47.169.47])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556829d31sm123533184c88.9.2026.11.30.00.06.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 00:06:53 -0800 (PST)
From: Shubham Antil <shubham@octane.security>
To: netdev@vger.kernel.org
Cc: Simon Horman <horms@kernel.org>,
	gio@octane.security,
	David Heidelberg <david@ixit.cz>,
	oe-linux-nfc@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH net v9 1/2] nfc: annotate firmware download state accesses
Date: Mon, 30 Nov 2026 13:36:44 +0530
Message-ID: <20261130080645.60464-2-shubham@octane.security>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261130080645.60464-1-shubham@octane.security>
References: <20261130080645.60464-1-shubham@octane.security>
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

The firmware-download state is written from asynchronous completion and
read from receive and transmit callbacks without a common lock. Mark
every lockless access with READ_ONCE() or WRITE_ONCE() so the intended
one-copy communication is explicit and data-race tooling does not treat
the accesses as unrelated plain loads and stores.

This is a preparatory change for rejecting overlapping firmware
downloads; it does not change the state machine.

Discovered during an AI-assisted source audit using OpenAI Codex,
gpt-5.6-sol. The overlapping-download condition was reproduced at runtime
by issuing two NFC_CMD_FW_DOWNLOAD requests to a pty-backed controller.
No production incident or pre-fix kernel warning was observed. Patch
development and test planning used the same assistant.
Validated by inspecting every access to fw_download_in_progress and built
with W=1 and sparse. The complete series was exercised with a pty-backed
controller under KASAN, UBSAN, lockdep, and strict KCSAN. No physical NFC
controller was available.

Fixes: 9674da8759df ("NFC: Add firmware upload netlink command")
Cc: stable@vger.kernel.org
Assisted-by: LLM (OpenAI Codex, gpt-5.6-sol)
Signed-off-by: Shubham Antil <shubham@octane.security>
---
 drivers/nfc/nfcmrvl/main.c | 2 +-
 drivers/nfc/nfcmrvl/uart.c | 4 ++--
 net/nfc/core.c             | 8 ++++----
 3 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/nfc/nfcmrvl/main.c b/drivers/nfc/nfcmrvl/main.c
index 6efa83219..b9b66127f 100644
--- a/drivers/nfc/nfcmrvl/main.c
+++ b/drivers/nfc/nfcmrvl/main.c
@@ -205,7 +205,7 @@ int nfcmrvl_nci_recv_frame(struct nfcmrvl_private *priv, struct sk_buff *skb)
 		}
 	}
 
-	if (priv->ndev->nfc_dev->fw_download_in_progress) {
+	if (READ_ONCE(priv->ndev->nfc_dev->fw_download_in_progress)) {
 		nfcmrvl_fw_dnld_recv_frame(priv, skb);
 		return 0;
 	}
diff --git a/drivers/nfc/nfcmrvl/uart.c b/drivers/nfc/nfcmrvl/uart.c
index 9aedd1687..4b989fc4e 100644
--- a/drivers/nfc/nfcmrvl/uart.c
+++ b/drivers/nfc/nfcmrvl/uart.c
@@ -159,7 +159,7 @@ static void nfcmrvl_nci_uart_tx_start(struct nci_uart *nu)
 {
 	struct nfcmrvl_private *priv = (struct nfcmrvl_private *)nu->drv_data;
 
-	if (priv->ndev->nfc_dev->fw_download_in_progress)
+	if (READ_ONCE(priv->ndev->nfc_dev->fw_download_in_progress))
 		return;
 
 	/* Remove BREAK to wake up the NFCC */
@@ -173,7 +173,7 @@ static void nfcmrvl_nci_uart_tx_done(struct nci_uart *nu)
 {
 	struct nfcmrvl_private *priv = (struct nfcmrvl_private *)nu->drv_data;
 
-	if (priv->ndev->nfc_dev->fw_download_in_progress)
+	if (READ_ONCE(priv->ndev->nfc_dev->fw_download_in_progress))
 		return;
 
 	/*
diff --git a/net/nfc/core.c b/net/nfc/core.c
index f52166929..91b3274da 100644
--- a/net/nfc/core.c
+++ b/net/nfc/core.c
@@ -53,10 +53,10 @@ int nfc_fw_download(struct nfc_dev *dev, const char *firmware_name)
 		goto error;
 	}
 
-	dev->fw_download_in_progress = true;
+	WRITE_ONCE(dev->fw_download_in_progress, true);
 	rc = dev->ops->fw_download(dev, firmware_name);
 	if (rc)
-		dev->fw_download_in_progress = false;
+		WRITE_ONCE(dev->fw_download_in_progress, false);
 
 error:
 	device_unlock(&dev->dev);
@@ -73,7 +73,7 @@ int nfc_fw_download(struct nfc_dev *dev, const char *firmware_name)
 int nfc_fw_download_done(struct nfc_dev *dev, const char *firmware_name,
 			 u32 result)
 {
-	dev->fw_download_in_progress = false;
+	WRITE_ONCE(dev->fw_download_in_progress, false);
 
 	return nfc_genl_fw_download_done(dev, firmware_name, result);
 }
@@ -104,7 +104,7 @@ int nfc_dev_up(struct nfc_dev *dev)
 		goto error;
 	}
 
-	if (dev->fw_download_in_progress) {
+	if (READ_ONCE(dev->fw_download_in_progress)) {
 		rc = -EBUSY;
 		goto error;
 	}

base-commit: 30c71476d842b094651bd7712f6c8ee8716147d0
-- 
2.54.0

