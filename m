Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796232928;
	b=GEQeFBAYDS0XBD0Ich5ak/hbf3rLfwtLVuhn5rm8l3WIp5c8i5l88xEm3tKCmY8KLrtS
	 zVl25FjitTsIElbC6uci4qwsws/FHhLabAeTFQPEW2Iog7OraX9vyAGwxvarBEV3B6REg
	 rWsvsHdkHVWccFdYt1Hfrg0Ki5vi50kGnxZpkrBgnda4DM5rpPn1u9bAvY63ucep1bcm2
	 fFgnBHPDNjuqEo8ZHUhddUB3wqp/ozvRgGmgsSPM3ZTuvtDygEymwrrbS/FZEZTVwj5rJ
	 sQPYkGEzrEstGm4+hrQSkKW7BWU3ulSqMVSe6DiIDtm+EhjuIu/e/mnph66/sypfSfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232928;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IcYlFXUvsN7sdYAcEBbMv9O6kMnqBvJLCEE9w7vlJVM=;
	b=djzJ7iMLTuUz01iq29KG7mUNdE39wWc+nDxouq1xODfjMlaTVKPnbdBEP8AL8EB30aRy
	 vCGi7sD8iII4IHAEWGIg8U1aOHP2HxGPL0pEIIzq4b/RgK8xI8qYFI21V5eakvqbrVbjp
	 1btqvOTClRTJdhhM9QDfX8ODSrd2XGSKOxBTQL2AN79Cc/wSES7C1IHEmNmU+uJ9ZQguK
	 wJBVzxWKux/rX8BGZ7hDmXZdhZch4kxoK9zHkjrt86pW/4KtIvI1kkjvbLwqwY4BbBNM/
	 42ediLFkIStdrKUvVQQq81B04ayzVxe5s1xQcdIsjPPnTmOvPEQOAJqbN2K4m4PRIGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VQppQBXj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A242F606A337;
	Wed,  2 Dec 2026 17:35:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VQppQBXj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796232928;
	b=i0rnAziuGzF5DdKHVcf+ZnBFN84WUclfK74o8qk5lYUYBruwbAtGFyCgvz+XlvuuH5Gq
	 nJhvB3pov/H/6GFooKzrwzCFZCFxfrpmKWJ0XQ54k/ckCHFP6VBOXTTZQfryUqTOW2mnB
	 snOEkCfqt9h/a/cpSlrwG1k++fMFFHBa0IhtLggGcmb5bFzt0u9pf1CzGim7a0kdDLBEj
	 Q7G87tXIQ/jCMYO8cPv0LtQ9wofTLNSoJDPfD9wu6gyo6f5fFvGYnBslHBBQDezeCgKEY
	 FYL/SwMjDAuSkw8AjS4iUK5wCorX1+YeG2uUN7uF+JhGaTmVhI9ASFnERcJOkMU/Vdw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796232928;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IcYlFXUvsN7sdYAcEBbMv9O6kMnqBvJLCEE9w7vlJVM=;
	b=Hu7SAOhhHvGG0yAE6MTu75Lauk3Vj/Ni11RDja6irI+YGg6ksqNg0Gm7ZxZT3xnoJTPH
	 fB14jGEbe6poeFVkVIAurVVC5GtlxQLNoAmi/c8l2k82hgfjXVM7XHJfWTzovWTPTVneL
	 VDVR2WldVOueZDNeVJxkZi6Re3awuxBxILfLXNjaqXK3AAUGr4lbBEdgPYDlJJrIcCMT8
	 3h6gNa/5Hso2Ym3XYWJ4ZIZUSzdEDT1W2Pi+1+AHaLpROTq7OHbvBAYUJGAyU1Pjza8ci
	 xeiXU4t5rGpLUGtgoDAEkqoD5mQsJy9xXI3tkeg2O8bx9bCxzIuwymGWGUNTLy2wmVA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id ACB491F00924;
	Wed,  2 Dec 2026 17:35:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796232928;
	bh=IcYlFXUvsN7sdYAcEBbMv9O6kMnqBvJLCEE9w7vlJVM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=VQppQBXjNK1i0IYbh4WkMj4naRNz5Vy3osEiilzMjpZn+n9aMxLEABraO9RkTxKsb
	 W7dGlFsGPJIvrF6PqOgsN+eKsVsrf+rOHNUBP2neWVULHJD5PTE0b1l2TrxYqUqK7K
	 OWnXxOwtfy4ysuAPhzxtRKcnaXwvFOfCXqL7FnYYcFzW/kzG9lfNSrlJHcXzzJdB1O
	 wwsDtjVrTWw4yeoxLoXtP4og0aeVhpCrlIGdCm2zSfGI+r2LPDbmDGl/KtOyFJhD97
	 U4Gw51ojUQofvmtxdmCpJ2AUbkvTiTY3lRmaXgV6hywCGpand+bdRUll71rwU8igPG
	 gs8lUH2ai1yHg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 38DBD4F56B;
	Wed,  2 Dec 2026 17:35:16 +0000 (UTC)
From: Matt Moeller via B4 Relay <devnull+matthew.moeller.kinze.com@kernel.org>
Date: Wed, 02 Dec 2026 11:34:54 -0600
Subject: [PATCH 1/2] leds: is31fl32xx: Fix the IS31FL3293 reset register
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
Message-Id: <20261202-for-upstream-v1-1-709b6da8706b@kinze.com>
References: <20261202-for-upstream-v1-0-709b6da8706b@kinze.com>
In-Reply-To: <20261202-for-upstream-v1-0-709b6da8706b@kinze.com>
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, Daniel Mack <daniel@zonque.org>, 
 Jean-Jacques Hiblot <jjhiblot@traphandler.com>
Cc: linux-leds@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Matt Moeller <matthew.moeller@kinze.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796232915; l=1650;
 i=matthew.moeller@kinze.com; s=20261202; h=from:subject:message-id;
 bh=WmMYKLinl1fBgft4DkaxJmnowFDgPwhCJQ6mZ6QOeqk=;
 b=HvLuQ2Eo8cBPwe5nCOJgc9wrNAthMDScIFW+olu+8QEcOcGfFpXR684ZPlNvWTzdB5dFAPdyo
 TN2HeDmN96aAvV/p9bfi+Z7QT8Y+/AtKl+MjosRlUTCmKxF/PMAiZ7D
X-Developer-Key: i=matthew.moeller@kinze.com; a=ed25519;
 pk=JySOK4I4nq7IdjCTDrJ2bfdeioLfzUkXqkJX1bcv9Hc=
X-Endpoint-Received: by B4 Relay for matthew.moeller@kinze.com/20261202
 with auth_id=1722
X-Original-From: Matt Moeller <matthew.moeller@kinze.com>
Reply-To: matthew.moeller@kinze.com
Content-Transfer-Encoding: 7bit

From: Matt Moeller <matthew.moeller@kinze.com>

The IS31FL3293 datasheet (Rev. A, 09/22/2022) lists the Reset Register
at 3Fh; there is no register at 3Ch. Writing the 0xc5 magic to 0x3c
does nothing, so is31fl3293_reset() leaves the chip in whatever state
it was in before probe.

That matters when a bootloader has already set the chip up. On our
board U-Boot turns the status LED on in current-level mode (register
0x02 = 0x2a, current level registers at 0xff); the chip then ignores the
PWM registers this driver writes, and the LED stays white whatever
brightness is set.

Write the magic to 0x3f. On that board, writing 0xc5 to 0x3c leaves
every register as it was, and writing it to 0x3f returns them to their
default values (register 0x02 = 0x00), after which the brightness set
through sysfs reaches the outputs.

The problem was found and this fix written with help from Claude
(Anthropic), and tested on hardware.

Fixes: a18983b95a61 ("leds: is31f132xx: Add support for is31fl3293")
Cc: stable@vger.kernel.org
Signed-off-by: Matt Moeller <matthew.moeller@kinze.com>
---
 drivers/leds/leds-is31fl32xx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/leds/leds-is31fl32xx.c b/drivers/leds/leds-is31fl32xx.c
index 513ada8445b4..2abc2d2fb29b 100644
--- a/drivers/leds/leds-is31fl32xx.c
+++ b/drivers/leds/leds-is31fl32xx.c
@@ -45,7 +45,7 @@
 #define IS31FL3293_CL_REG 0x10
 #define IS31FL3293_COLOR_UPDATE_REG 0x27
 #define IS31FL3293_COLOR_UPDATE_MAGIC 0xc5
-#define IS31FL3293_RESET_REG 0x3c
+#define IS31FL3293_RESET_REG 0x3f
 #define IS31FL3293_RESET_MAGIC 0xc5
 #define IS31FL3293_MAX_MICROAMP 20000
 

-- 
2.53.0


