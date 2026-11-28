Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795885103;
	b=3m0evbdliNQfpENe+z/hk1lyHjfXFaL6LKaTFCqj3395iE+jXhzFYm4tOLRimrB6BRvD
	 BEQ0DAl4qj+efY6vfuVQ4vsNRXhYSpA8UnFA6cCr1MliFxJMhoZpBWgVPVwI8z5jRZTm/
	 H9vnWUBT+BWqhvLKQDIJwl34CG9BJlTkhl4uRELRln/n74H81soJXRduYze+ch4jqEcr1
	 KCwhugH1FBzRZBCbZDGSYZwq73ZRTytuReUDajUx5leTN85cIYKFrDzoOdJSCtgGF2HIw
	 ms0kjqpFdSJYMDPqKPMgOZzWjfibQ40yCo6Y9lLGO0EuMI410z97qRBa52e8VrXkSbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795885103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9ILCeNtw6TJMqEBerWeWNF4jhp1/rFCO5JoGYAlQeqU=;
	b=fcnB+x2o/Ygbfs1Ft5WqdikoRzoSKBMH/Fnhu1dTk6aROJf7BP4jNxVIrpV4jKKE7qHq
	 X4CkYW6Qgnj1/AsWPdTYQKm3ppIM3OkO0GTatlh6vETTvngy+4VSSrh9odlFkpR+eXVdb
	 ZgCeBhcSnn/OCGhjjZj8nYKHSbU4cgdeoQA69WbYdz8o3/+j1MuHLlD0n79T5DIeM1XBH
	 2dn7cPVNsLh2+v8Cy5pb5FOPirhBFXCYp7XVY6icwwkcVyu1NoOIqEW5up3UME9c8wfKo
	 fzH52hbUqckAepWNUMNSqRYVZxkwfmgcu6ADVhwP7nBYMdJjcm7z1ebRnwnMBPC0BHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cKP8AQzM;
	arc=none smtp.remote-ip=209.85.216.68
Received: from mail-pj1-f68.google.com (mail-pj1-f68.google.com [209.85.216.68])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9FD5606A321
	for <stable@vger.kernel.org>; Sat, 28 Nov 2026 16:58:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9FD5606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cKP8AQzM
Received: by mail-pj1-f68.google.com with SMTP id 98e67ed59e1d1-3ae6b4c669fso7681889a91.0
        for <stable@vger.kernel.org>; Sat, 28 Nov 2026 08:58:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795885102; x=1796489902; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9ILCeNtw6TJMqEBerWeWNF4jhp1/rFCO5JoGYAlQeqU=;
        b=cKP8AQzME8tLzuG8qYhT3Fc6sKoLVFUaEqJoi+z3JahKDKRjMiUJEDhlgL0FKeVrSG
         5yJU337rD/3pjYEoHHkJGzErNHKILa/+b/I/5aMUqtfLEOrVGcVgUri5honcG83dIJkW
         behfFksP7EnyaOAt2kvUNSIMVKrarOd0b7+LMXo8Eo1cBgruo9fWsPJbPOJZVZeqflYb
         596GvHpDxEPzG4iBmhbi+Tp0FclKQVbBc02cBSJmIWxHVOgMMFz/HamDsYHJocGnbvV+
         jAN1DVSzslx+5DPu7YEf6K6F+1ff2wjMzC6bIptR+GBf8typX5RdKEEuMEa+Pibcb3Lc
         FTEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795885102; x=1796489902;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9ILCeNtw6TJMqEBerWeWNF4jhp1/rFCO5JoGYAlQeqU=;
        b=xJ9013DS0JQ7dce/MK6eDi8NoBpsQ5vInzEWWtkU1inHjTUsNfnEFYvgTlXbPlsKfr
         czlKae3EKgkw8/kn40buxYSw4WoJD4s0ITHxSVKGqc6REKbQyChfQTCmBxGzcBBzkTuV
         ESl4lxE1Z1tB81wWZ3scyAObuz41dwSMXWfSXOSv1YQn2nH5BC06MpobeJIn4kjLx7Ou
         +y3GgNvt2N/wU8lJuR6lASxX7pma42DGg+oh8bucRcxT6CHYzH2pLeWwG7G0GSpi5zhy
         3Y9LU2yFKgimOfG6tsSN8HKg+tWuust8td6kHjmt5z0ZxsNt7vlL/RydfBVyv8oZo1Ld
         iQ1A==
X-Forwarded-Encrypted: i=1; AL+hErGL2BVImpQ2sQ5WTC2bNiExaWOA0pkD/cC4D3M7FJoLaF0ejwyROdkDj+ItNCDg/BDemZR0KHI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+QubUtA5Yntmjx+p85DjZcp87LaKCVKOoT8m3sAE1k3ExGRRWe
	R8AajhtcONDybFbjYmW5NLrmvI4BJBy7hK561MV389g29pR/QGUVlL4t0qaGzFlE+kiBEw==
X-Gm-Gg: AZFdTZcSjOkNv+LyWs193SAx3sUGsReyzpAMGipvmunTyr1SgMNq0ShVtIPfisUDoGH
	7f7NMXQuCs7pbPjF2ieJeBkVlueJRQK2dOy3iLdQuR232jIkatWwPyjf8o4X4GD1EzY11dF4ip+
	ZJnajDyUau8fSBeo5nYNYmjeoIbclfHd9YQssPRaxN2jJOM7XMbW3NnYwKQ8epIKQwfoKVrK3hE
	lyk4EYcJ9PffkX06RA6lZ0sg24Km9gKZf5O7ljbitiRl/HkFt8p1rK/KLQcVU27NrjfYD9j47mJ
	oOFjBlH3rDLZxpCSkn9WPplIqUwuG2Z4xQwvtJyR/NECIzOV2iZSBcJVZ0DQHuypEpCOClqwXYD
	FOzTtVjgfDT57y+DzHwkYXXG98h0mm3XUydqaRbN9dhSGIHfpAvswofla3N+8NTHO0ldccK4rTr
	E7Kzpx+sGK9MWnH5KvZ6aE8/XDw7Gha+0Y0SBptoMoUzQ+jivB/QV71zRFLMzefxrkEKZN8ubTO
	qChL6V8zslcABcDGPJSpWjaKZdIC83LtgLQJKY+Fe62qWGuqGC9bB7qWPOJsLq7hkVmvQNJtj17
	b8NVpj3Du3W84cktSqdRtK5RGwFvTqXrvzBjT6IUxNF4044=
X-Received: by 2002:a17:90b:2247:b0:3b3:fe38:d8d4 with SMTP id 98e67ed59e1d1-3b40a5f92ddmr23046039a91.34.1795885101740;
        Sat, 28 Nov 2026 08:58:21 -0800 (PST)
Received: from AERO17.orionisli.com ([64.118.149.232])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cea770asm15102730a12.3.2026.11.28.08.58.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 08:58:21 -0800 (PST)
From: Pufan Jin <cyan2254650260@gmail.com>
To: Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] reset: core: translate GPIO specifier via of_xlate for reset GPIO devices
Date: Sun, 29 Nov 2026 00:58:14 +0800
Message-ID: <20261128165814.740455-1-cyan2254650260@gmail.com>
X-Mailer: git-send-email 2.56.1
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

In __reset_add_reset_gpio_device(), when parsing GPIO arguments from
firmware nodes, the code assigns:
  offset = args->args[0];
  flags = args->args[1];

However, this assumes a direct mapping between the devicetree GPIO
specifier argument and the driver's internal GPIO chip pin offset. While
this holds for controllers using the standard simple 2-cell binding,
it fails on GPIO controllers that implement a custom of_xlate() callback
(such as Tegra's tegra186-gpio, where GPIOs are addressed as
TEGRA186_MAIN_GPIO(port, pin)).

This leads to two issues on such platforms:
1. Wrong pin assignment or lookup failure: Since args->args[0] is not
   translated through chip->of_xlate, the GPIO hardware offset passed to
   PROPERTY_ENTRY_GPIO() does not match the chip-relative pin offset,
   causing the driver to request the wrong GPIO pin or fail with -EINVAL.
2. Unparsed or corrupted flags: Devicetree GPIO flags are not parsed
   through chip->of_xlate(), preventing drivers from translating or
   validating custom cell flags.

Fix this by looking up the gpio_device from args->fwnode earlier,
retrieving its gpio_chip, and invoking chip->of_xlate() when the node is
an OF node. The resulting translated hardware offset and flags are then
used for subsequent reset-gpio device registration.

Fixes: c721f189e89c ("reset: Instantiate reset GPIO controller for shared reset-gpios")
Cc: stable@vger.kernel.org
Signed-off-by: Pufan Jin <cyan2254650260@gmail.com>
---
 drivers/reset/core.c | 35 ++++++++++++++++++++++++++++++-----
 1 file changed, 30 insertions(+), 5 deletions(-)

diff --git a/drivers/reset/core.c b/drivers/reset/core.c
index 1ae7ca1e8..ce524820b 100644
--- a/drivers/reset/core.c
+++ b/drivers/reset/core.c
@@ -1072,6 +1072,36 @@ static int __reset_add_reset_gpio_device(struct fwnode_handle *fwnode,
 	offset = args->args[0];
 	flags = args->args[1];
 
+	struct gpio_device *gdev __free(gpio_device_put) =
+			gpio_device_find_by_fwnode(args->fwnode);
+	if (!gdev)
+		return -EPROBE_DEFER;
+
+#if IS_ENABLED(CONFIG_OF_GPIO)
+	if (is_of_node(args->fwnode)) {
+		struct gpio_chip *chip = gpio_device_get_chip(gdev);
+
+		if (chip && chip->of_xlate) {
+			struct of_phandle_args of_args;
+			u32 of_flags = flags;
+			unsigned int i;
+			int xlate_ret;
+
+			of_args.np = to_of_node(args->fwnode);
+			of_args.args_count = args->nargs;
+			for (i = 0; i < args->nargs; i++)
+				of_args.args[i] = args->args[i];
+
+			xlate_ret = chip->of_xlate(chip, &of_args, &of_flags);
+			if (xlate_ret < 0)
+				return xlate_ret;
+
+			offset = xlate_ret;
+			flags = of_flags;
+		}
+	}
+#endif
+
 	/*
 	 * Later we map GPIO flags between OF and Linux, however not all
 	 * constants from include/dt-bindings/gpio/gpio.h and
@@ -1086,11 +1116,6 @@ static int __reset_add_reset_gpio_device(struct fwnode_handle *fwnode,
 		return -EINVAL;
 	}
 
-	struct gpio_device *gdev __free(gpio_device_put) =
-			gpio_device_find_by_fwnode(args->fwnode);
-	if (!gdev)
-		return -EPROBE_DEFER;
-
 	guard(mutex)(&reset_gpio_lookup_mutex);
 
 	list_for_each_entry(rgpio_dev, &reset_gpio_lookup_list, list) {
-- 
2.56.1

