Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797676003;
	b=aOz9sHJeMO3zhvc8aFf6/vC1jmUfdKqoSiAW53X3mXE8QDMoCsRyw7rdioKrOPLZpiw/
	 2rfh09PrbcUNRPdsiOcnA4baojALrQUJfvcQpejQrnMY0MRZJoP4AtRCcwIUXZLrUWXyc
	 4WN+yVxz9NgZMNG5TwrSI80pw2O2CGuedRr/QfEl+pfAh8YVVwSdOTV8yn9b42ttNc44U
	 RAR0BbHaoJXrxngKUXKl5d5t3ZKWWlnn6ftnJQp/J5fq/ydFLooDsNbpw75vnZHUcs3my
	 WE47+OzgpLg2zk1NWei0JOcTvN/4sAsobWz2HV4nEv5ihCzwTGNKKvHKFEMUO2oDB8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797676003;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mrEXH4qH5F1GpW3FegMNty5j15+0Cf1uKz1tWHxkLA4=;
	b=h8q3xRxGGedfZNE8BGwsBxKyQR/f6pZ5b4O0GeygVJIxdjwoRp77fe2NYnqOQKubyEoQ
	 XaEaOB0pL3VWXmcvSF5/EA4Ocv3Mpe0NEKaPR+yy+KDd1yw7vndJMNpQsxVIEUvR8SCol
	 lbu6Bm/15s4MvGWiZ5cjQJ8TNeuMXn1p+4dK6FaJijtUK8MhTugs652ZYUiaXhkhKxYB/
	 XINIH4XZM/bPXfZ0SW2QtgCGvEJXoA9BW/uRSiu62j461mbR7q5Fst4yqIHvc51A3ABEV
	 pZ43RyYAHsBL//IkCGt0oDxcxXef8NEWUrsLf3CbnBZsGHfD+QPipU8NqQbmy0VsQug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pSENJx1Z;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE622606A681
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 10:26:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE622606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pSENJx1Z
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso1486392a91.3
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 02:26:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797676002; x=1798280802; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mrEXH4qH5F1GpW3FegMNty5j15+0Cf1uKz1tWHxkLA4=;
        b=pSENJx1ZmpZCNwQgsY+a34Gp+cuGOMiMvOBT8UfxnJ/4ffOv7K1mbBwvsCvWjAMXsH
         akJJTQT4P24kCg9kJF5WmTFRQnZxCJqQ5UWaU3QVibqKjN1mtjYkZ7MT6VvBEwhjQLtN
         0LmsgU7JYHL0xHMLXNV9QrjS6VACcXel4GXEG2Io0toDMVWFXTJq6ZXfYhk8Qzvf9vPT
         N4RMIbUhqqdp7sgv3hvIEWba2VzrB8Jxg02diFgMcMIXOpwGKsI2c/cNoDiQThcbbTCn
         GZk3dFXYzMr9IVyj+rPXmlRxgw1WKKNLGE/HHkAW5iWhy2M9K+oBAoFbyNStPYqyX+vK
         dAVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797676002; x=1798280802;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mrEXH4qH5F1GpW3FegMNty5j15+0Cf1uKz1tWHxkLA4=;
        b=FiIVIfU27ePt6NLMqgYPq3tHatCXdbnvl+rwTUKrWT6JQ/4nLsjsRo9btIHKuRLNGM
         FdYqClIHJI3EeSZAS1pQF1YTbfjnI1BlbBdUPTB9jHgcRPbEU4Kwwm9Z0qU/pO+zGjD6
         vIDKh7Jd7W6j7FiH/7Ga91P6ZEX/Bug41Tfcm3hAtDjbZZ5v88Oabh1bL7vyygo6VhGb
         RhiDbKDuPza70oBB4B5coUS6Ie7IYqVtKvzS1iZlPVGPf8dYQIUAhc6m+jQPDnWs+BGm
         h9JL+XPrilhEYdbLrzFCjbgfNvgXghOEgIeLAN1XmUIvgFSDy+7MumBpFYRKXfQn8gPV
         K/Xg==
X-Forwarded-Encrypted: i=1; AL+hErEYzNJ/RG/mm+eG1p8FETdVczLWbeiiBADpJG+AX90ZMsxMafOELLxWsHM7H2ZU7ppjMjqRdP0=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5qvEmFBvPsCAsredvASsHEo0eygT+uJTWmbEoQpjFGM03hV0z
	ePUlZgqL/BKDSPX7g1AIviH8pmor/V5kHBxcwZAL+3ppQT0ZMtTJDQEP
X-Gm-Gg: AZFdTZfI8Ab/vXNeoNsJxCD5WKW3yAoQ3ZWnnrVZjbkiE3lObunh6C4R0EdBwelyEFL
	XfmVA1v+59A+ziqSVU2rgvUrQZsO7DFWQktjlre5km9nmGvLfWoykY3PG5lh4z2rxlLvKgR55i/
	6Exyv7zpLMwgoRfdpjFOrUbeHcJfxqkJvscHgWCrrJR/LNBCnVjL2ADMICgktJO7BZ3tatRbtZG
	6wK0EcuokgFmRiFZ8BoNcEh2xQ2ECiPo2CYTAdzrxhaLdoOL0dFumaqG222De/OrdTKhZlzY9zW
	+IVQxb4XVYojS/QI9Bj8f2ZhroB9C+iKix11KKdsIOuUtx6YO9M3NiRFuLCNL2UAqA9bKX39bs8
	3E0JXC4IeuYDBXU1DB1MO8pgpFPJ+c5DS/FnVJ8KVwmAYR+uXRt6as84YjYVLMPmbDdI+3pC6WA
	Kg3ZUExysLSmn8TOHlOlHQUF1MpveyN6WJcl4S5h3Ywr4OqlcgDDOdxjmOZxeD0GtPzuOzOiMdK
	DHEzDBHkHtUB0T/12J5Iez3tIlEzHwPRHw3x1LAKpKwHzIomEGXZdOOWcd6fTSVZe/BHgh18nUW
	HvstLx40U4ukXV3BKb43NFjEJGtaCtyk9wpbhbhSEm5AOxJlx8PCiNz2TjMhLJiS3P+GBAcZnNN
	NiNoVS/99vY/kOkTAFDJDzsmhSOZozhzCr1jwISyhUgqx8lsD3F0RdFWsPvm8HSqmcUMuHf4llF
	NlM2WFXX3uWkwk6+tpuAOr
X-Received: by 2002:a17:90b:1b0d:b0:3b3:b71e:b2f3 with SMTP id 98e67ed59e1d1-3b9b69620a5mr1127830a91.45.1797676002234;
        Sat, 19 Dec 2026 02:26:42 -0800 (PST)
Received: from arch.localdomain (ec2-44-229-123-55.us-west-2.compute.amazonaws.com. [44.229.123.55])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9afd23eb2sm2313673a91.1.2026.12.19.02.26.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 02:26:41 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/4] leds: is31fl32xx: Fix missing brightness_steps for is31fl3236
Date: Sat, 19 Dec 2026 18:26:29 +0800
Message-ID: <20261219102632.120327-2-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219102632.120327-1-jerrysteve1101@gmail.com>
References: <20261219102632.120327-1-jerrysteve1101@gmail.com>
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

is31fl3236_cdef missed brightness_steps, so it stayed 0 instead of 256.
This set max_brightness to -1 and made is31fl32xx_brightness_set() skip
the PWM register write, leaving brightness uncontrollable.

Set brightness_steps to 256.

Fixes: a18983b95a61 ("leds: is31f132xx: Add support for is31fl3293")
Cc: stable@vger.kernel.org
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/leds/leds-is31fl32xx.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/leds/leds-is31fl32xx.c b/drivers/leds/leds-is31fl32xx.c
index 513ada8445b4..a07f853c3b0f 100644
--- a/drivers/leds/leds-is31fl32xx.c
+++ b/drivers/leds/leds-is31fl32xx.c
@@ -490,6 +490,7 @@ static const struct is31fl32xx_chipdef is31fl3236_cdef = {
 	.pwm_register_base			= 0x01,
 	.led_control_register_base		= 0x26,
 	.enable_bits_per_led_control_register	= 1,
+	.brightness_steps			= 256,
 };
 
 static const struct is31fl32xx_chipdef is31fl3236a_cdef = {
-- 
2.56.1

