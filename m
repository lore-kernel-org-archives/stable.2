Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946257;
	b=PXMl9k0qecsLMtCPIIZaUZrXl6cIughJX1qk1qXQQqSNPqaTkbe/YQpPcYpit+Z5h88c
	 9fnzM4uRu+dQlzsywH5nUAva4ohfodBptkVtsZ3sxJc66Q8XgMErRzmQdHvvjPBcq8svS
	 IrMyNPzlJ77ybIEU5tEufEufIKefWtKwMc9dQJXe0f4dW2O1t4OB8eEep6KaBebQbI7W4
	 PDoj9AzzrvPZaTVuA9b7A7IIV4yxeoQcy6wFKwxrCLQqD175XLgr9rpj813yIU/+Clowb
	 Ip6w0GhK8N21BvDmgpB6AVaGp/rBLBE5mLRTvA83Fy5F3h1BB1CzcSFt1ADyOadJaBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=FHeqCWyHpAZx/DQxyZygKtK16Xs3y8Po2mFyQguF0xI=;
	b=s/CUXOl4J1SdPmD9Re6qiGasMYo9Ut8cJtfBovvYBxU8rRKb6kynzxisl4vHfV6smopF
	 KQlrcVSR9+NuUczyKUwfBlXfdGgR1OiPNZJ29mc+ldi1OQwx+/UabeKeZdv2Res7v4W/r
	 CJgdxZNZcmeasTTTvoibsHacLHlkwFcz5baBwo/813kSo2k8QPMM+zyHY2pTabzNjqC2Z
	 2pa0eX8Cr5CmfvKVON9ij29vQ/cDir0TE4YSvBaR53BwoMcagi9cseoPGyXju/nR5Z1bu
	 DltFkQ9TUhBhDWtNGFfG5lj8SAFqkFR0XQ2yHB2ES1SKapVvEv2HdqYFF1I1rKj1K5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tle.id.au;
	spf=none smtp.mailfrom=tle.id.au;
	dkim=pass header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=Tyd6nQAX;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABF77606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 13:30:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABF77606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=tle.id.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=Tyd6nQAX
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f738ca2b60so4390865ad.2
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 05:30:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1797946256; x=1798551056; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FHeqCWyHpAZx/DQxyZygKtK16Xs3y8Po2mFyQguF0xI=;
        b=Tyd6nQAXBy7y2YItiMgQ6ckKy5yFYbFwrrVY/tdPjLitL1eMeeDanzKt+59Ghaf8pT
         vqwHYAFYc2FSgS7KHaQ+ljD76GM8uhEMq/qSBNEj0zp52fT457kGrpsOTPkbK7JTbicw
         k6TnAVHT2BN60HENrd8/sM4NQlNz7mTjNFs7/g1FjdPh9fLBTUkU5HOE+UlrGB9wnauN
         iBBCTWYnCVqm975oY8A6AMiz9y+Tq3gfGwGAuTV4vqy8FW0+7aAgBM/ZYf/ayZ2qqbdS
         pPiODiQoDBGKEGKmqYuKTJ0WnJWGcNai8Z3Pp42KZT2B0bmw9TX8DTF3dKHCqnd8XeJs
         7PeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797946256; x=1798551056;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FHeqCWyHpAZx/DQxyZygKtK16Xs3y8Po2mFyQguF0xI=;
        b=abBYa4Q82STYRSndMvn+JH3t0ke5c9REnmcaGfHZ2EWNbnG9G9ZZIDw9Zxni4oqXyK
         O1A3+zxdXPLhX3DDN/21h59GLdEreZfXrkvC1tVkzurTXGB63pJZ19qKg/QXMZxnglej
         WZlCG+NgUV7LY2vRf3XFbGiJjIn2sRQZ8FirFULZTjCxv0mQLl5W2UK7ri/CotiA7Quj
         lhNeNseqYrPmD2JqKXICGs/52YSSJhEbRK8ZPLpoKQdI6xT2MVOGp0rsWxmw2qF33BJO
         GdlEOLLDYupAWAFRPos7E2R366ONzMsllA59f3dassvf0efUtMU+oddwp0W3ZqseZp/q
         dvsw==
X-Forwarded-Encrypted: i=1; AL+hErHB4rZbPHBTn2ExEJ0SsL6WXhAopOfjGsAXGuzJpLryUho4OsVOSkHeGwHXloWKQcFbtft050o=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhH6omZTdOaTErWgVCo5GA/YjpEEIXgzwDrq7FwOvOmD7abRkx
	QpRxGfdvG5QmoV3pN34JAhnXNr2TTtFYY823S9KeTL76tS8Idk8KqEEnXWK7f3lyjXI=
X-Gm-Gg: AZFdTZeUSlJWFP2VEm2g6iZ1PdLqq6sb3yGok3X8ixwxbR7gJWaAZ02JIWT6CxRszBC
	sTqbZtzYnu4sE0Y2vxH/d6I9JHXv71u20IWPBq6EuhYYQC35aqzyIwedSArCYX4DOMHp0TdS0m4
	JPgrtw63dZAF+p2Ts7n7we/GQJkfE+QHQRKAec9buLnP4+DVokOzRSS+gpJwXV2xV/AA8VplJKu
	Pvv0mmwDOSYSuYJV7mUyi9VbX407gBtk2sewi86C0It8ha1JB1vVysIFiLktn5CzlILOklgljpQ
	1pj04w6vod0RQkQGO/u+ts5YiBgo5p6X4au9jHlW4WXx9VsAaExbKIqPDiaI8TSMcYu/h+a92eO
	fpDiqRVijcZrA2X/mPFYpWDoR9xjOfQSZrZkx09XV+6iNLZkUcz15GPPEl4LK3DYhEDH3bdQRjq
	r7QesfW2IX+gUhpPaFJjQtQs3d6Gd0Sq7f1qpnspIHTBMlq/kX7a1BTBQyK0G7qEurcfVUkKshl
	7eADMH3IxsC7h1kxjHU6pMzNi1j/F1qbdB2Z7nFA+wnciaexZKfz6hSgwl0xSbEb6ilQRM+ib09
	ZCEVcweJL7yhUjlr4hZD5RctwJtX9fsM5MP6gdlEa4mYis5frgMYByAp/Jm48Z2AwHv4+USYMzo
	OLdcUvNW5eTXZJuG4FN3PZJZsdxs/XAguxUJcrY4ufjTuwhRb5oY3mIWKTJzMy5Pxo5P5GcAf5Z
	xXKcZmIS4MnVq7pEw=
X-Received: by 2002:a17:903:2f8d:b0:2f7:41d6:23ad with SMTP id d9443c01a7336-2f7723e056cmr18454655ad.65.1797946255847;
        Tue, 22 Dec 2026 05:30:55 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-e096-8d40-4dd5-751d.sta.dodo.net.au. [2403:4800:34cf:9200:e096:8d40:4dd5:751d])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462533ccsm8438144b3a.28.2026.12.22.05.30.51
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 05:30:55 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: Thomas Zimmermann <tzimmermann@suse.de>,
	Jocelyn Falempe <jfalempe@redhat.com>,
	Dave Airlie <airlied@redhat.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Peter Schneider <pschneider1968@googlemail.com>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>,
	stable@vger.kernel.org
Subject: [PATCH] drm/ast: Fix the DVO and RAMDAC enable writes in POST
Date: Wed, 23 Dec 2026 00:30:45 +1100
Message-ID: <20261222133045.18532-1-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit a9fb41b5def8 ("drm/ast: Clear preserved bits from register output
value") made __ast_write8_i_masked() clear the bits of the output value
that are within preserve_mask. Before it, the value was OR-ed into the
register as a whole, and seven callers depend on that: their value lies
within the mask they pass, so they have not changed the register since.

- VGACRA3 is written with a mask of 0xcf and a value of 0x80 to enable
  the DVO, in ast_2000_post(), ast_2100_post(), ast_2300_post(),
  ast_2500_post() and ast_init_dvo(). Bit 7, the DVO enable, keeps its
  old value.
- VGACRB6 is written with a mask of 0xff to enable the RAMDAC, in
  ast_2000_set_def_ext_reg() and ast_2300_set_def_ext_reg(). The mask
  preserves all of the register.

Pass masks that do not cover the bits to set. For VGACRA3 this is 0x4f,
which sets bit 7 and clears bits 5 and 4 as the code did before, and as
xf86-video-ast does with the same mask and value ("enable DVO,
single-edge"). For VGACRB6 it is the inverse of the value.

The writes are part of POST. The driver runs it at probe if VGA is not
enabled, at every probe of an AST2600 with ASTDP, and at every resume.
Nothing else in the driver sets the DVO enable, so a SIL164 transmitter,
or a DP501 with embedded firmware, is expected to get no signal after
POST. ast_2000_post() and ast_2100_post() can only reach the write at
resume: the chips they serve only detect a SIL164 when POST is not
needed at probe.

Tested on a Raptor Blackbird (AST2500, configured from the device
tree). VGA was disabled and the bits were cleared before loading the
driver, to make it run POST, and the registers were read back after it
had set a mode:

                         VGACRA3   VGACRB6 & 0x24
  v7.4                     0x08         0x00
  v7.4 with this patch     0x88         0x24

With __ast_write8_i_masked() as it was before a9fb41b5def8, VGACRA3 is
0x88 as well.

This covers ast_2500_post() and ast_2300_set_def_ext_reg(); the other
five writes are changed in the same way and are not tested. The
Blackbird's transmitter is an IT66121, for which the driver does not
enable the DVO, so the VGACRA3 values are from a driver changed to
select AST_TX_SIL164 for the test. The VGACRB6 values need no such
change. The effect on a display has not been observed: no machine with
a SIL164 was available.

Fixes: a9fb41b5def8 ("drm/ast: Clear preserved bits from register output value")
Cc: <stable@vger.kernel.org> # v6.12+
Signed-off-by: Trung Lê <8@tle.id.au>
---
 drivers/gpu/drm/ast/ast_2000.c  | 4 ++--
 drivers/gpu/drm/ast/ast_2100.c  | 2 +-
 drivers/gpu/drm/ast/ast_2300.c  | 4 ++--
 drivers/gpu/drm/ast/ast_2500.c  | 2 +-
 drivers/gpu/drm/ast/ast_dp501.c | 2 +-
 5 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/ast/ast_2000.c b/drivers/gpu/drm/ast/ast_2000.c
index 4cf951b3533d..9ba7a26c94ed 100644
--- a/drivers/gpu/drm/ast/ast_2000.c
+++ b/drivers/gpu/drm/ast/ast_2000.c
@@ -65,7 +65,7 @@ void ast_2000_set_def_ext_reg(struct ast_device *ast)
 
 	/* Enable RAMDAC for A1 */
 	reg = 0x04;
-	ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xb6, 0xff, reg);
+	ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xb6, (u8)~reg, reg);
 }
 
 static const struct ast_dramstruct ast2000_dram_table_data[] = {
@@ -139,7 +139,7 @@ int ast_2000_post(struct ast_device *ast)
 	} else {
 		if (ast->tx_chip == AST_TX_SIL164) {
 			/* Enable DVO */
-			ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xa3, 0xcf, 0x80);
+			ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xa3, 0x4f, 0x80);
 		}
 	}
 
diff --git a/drivers/gpu/drm/ast/ast_2100.c b/drivers/gpu/drm/ast/ast_2100.c
index 5cf8ad9c3446..6c73aecdc541 100644
--- a/drivers/gpu/drm/ast/ast_2100.c
+++ b/drivers/gpu/drm/ast/ast_2100.c
@@ -385,7 +385,7 @@ int ast_2100_post(struct ast_device *ast)
 	} else {
 		if (ast->tx_chip == AST_TX_SIL164) {
 			/* Enable DVO */
-			ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xa3, 0xcf, 0x80);
+			ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xa3, 0x4f, 0x80);
 		}
 	}
 
diff --git a/drivers/gpu/drm/ast/ast_2300.c b/drivers/gpu/drm/ast/ast_2300.c
index cbeac6990c27..1fcfd5be5ad9 100644
--- a/drivers/gpu/drm/ast/ast_2300.c
+++ b/drivers/gpu/drm/ast/ast_2300.c
@@ -69,7 +69,7 @@ void ast_2300_set_def_ext_reg(struct ast_device *ast)
 	/* Enable RAMDAC for A1 */
 	reg = 0x04;
 	reg |= 0x20;
-	ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xb6, 0xff, reg);
+	ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xb6, (u8)~reg, reg);
 }
 
 /* AST 2300 DRAM settings */
@@ -1320,7 +1320,7 @@ int ast_2300_post(struct ast_device *ast)
 	} else {
 		if (ast->tx_chip == AST_TX_SIL164) {
 			/* Enable DVO */
-			ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xa3, 0xcf, 0x80);
+			ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xa3, 0x4f, 0x80);
 		}
 	}
 
diff --git a/drivers/gpu/drm/ast/ast_2500.c b/drivers/gpu/drm/ast/ast_2500.c
index 03a67ec9684b..bafa31c0960d 100644
--- a/drivers/gpu/drm/ast/ast_2500.c
+++ b/drivers/gpu/drm/ast/ast_2500.c
@@ -566,7 +566,7 @@ int ast_2500_post(struct ast_device *ast)
 	} else {
 		if (ast->tx_chip == AST_TX_SIL164) {
 			/* Enable DVO */
-			ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xa3, 0xcf, 0x80);
+			ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xa3, 0x4f, 0x80);
 		}
 	}
 
diff --git a/drivers/gpu/drm/ast/ast_dp501.c b/drivers/gpu/drm/ast/ast_dp501.c
index 6d6ccfad1415..beb373c3e13a 100644
--- a/drivers/gpu/drm/ast/ast_dp501.c
+++ b/drivers/gpu/drm/ast/ast_dp501.c
@@ -408,7 +408,7 @@ static bool ast_init_dvo(struct ast_device *ast)
 	ast_moutdwm(ast, AST_REG_SCU02C, scu02c);
 
 	/* Init VGA DVO Settings */
-	ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xa3, 0xcf, 0x80);
+	ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xa3, 0x4f, 0x80);
 	return true;
 }
 

base-commit: 56077dbc85d0f998062d59b2ae44ca01bcfbe7d4
-- 
2.56.1

