Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796978405;
	b=TtzCmxje0/WRpOxSunQStEpUs0eWW6kbM5zDYZT19RtwLwZGc53noQZROmmlml+9t0Xh
	 3jU+4Iy3+knISTV9TFY/WcOOjBIDF66HS+NgipZhN6j40uDj0a08IKjBPIDLbYdAPg1re
	 UuSBTGC0Wif9Gqnpr0szdCWihaxa53KbyVvIJu8RcyrRRO+p7jSe9Ot9eaTDmBumnhdfS
	 YWQrnOAumdnq4CqGiV7CDwW6IOC71cNNs1dYBy1oOSAh4GxKdU26eBomtjaw3Sj9N00A7
	 +IsoHRj1oV+wExZHnYpHeUdhz3TgSAY0bIiABd9Bemq8E/F4HGwPQNmH4ria/gqzrkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=uym3XhprduX/VNZKUU7qJZ/QBP8ThqwbGKO5yMMuvpU=;
	b=XjeRIfcJykdwbWd8FguT57qsG5AF7OB1MgMR8YTaf0BY0XRic6Dln4Mf1YNwJKpNY9Ja
	 Z3jRP+lsNf0xO2av2P8D3A25lWDeu13juoYXY2R8HGQ7Cs9vZV/FAKkSa5Lk0/RGM6rDc
	 T4rEkOMq2C83Cnv/nNHD+8cvW84jXYnme0Nzq8sHGo7zBd+isGzaIWt/AtZwb/oSj+4+V
	 Mg0zqz9llVF5QUOlo6Vh30lsb7+cXrEa4WzZVerrUiMpUxW7PSLqGt6vZHyldO1+BFYe9
	 ijVjkcEdY6eWrHUzneB3Fwv1Z83ifwW0MPpdm61B1dcNBYXIprWZvMfyrHg85s8tk3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b="mu/YR8wq";
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1B3B606A6A9
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 08:39:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1B3B606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=mu/YR8wq
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so321413f8f.1
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 00:39:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796978390; x=1797583190; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uym3XhprduX/VNZKUU7qJZ/QBP8ThqwbGKO5yMMuvpU=;
        b=mu/YR8wq6JkqGlpjGRaL7ETLz7lSS3NyFKeUS58PeZaqYRlrIWsMtgWg8dt/QH+R+e
         iWFW3yfv5dLPGLXeccvg4oqsiw5N4qXN8heRn8lZLITUmDdREP0w4WS2FYXbRq2ZYu6P
         889loCUBrkfajsLqVKgnutc1N16jLiGAisg4tx7r2U2igf+NuW4U10pvkzoz5d1AeE0M
         M7RzVCfFaNagBK/e+nng6Vx/wNJAmNWO9HUpc1XIJIdFVGzInIV1WhbPuhGci4NP/wIM
         7bD1wDATj/jVI3NnLqRujJ6lxD+aZm0qP/vd7oBN5SX+df/APPA/fCB4c6itVwJ5iH7F
         Qedg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796978390; x=1797583190;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uym3XhprduX/VNZKUU7qJZ/QBP8ThqwbGKO5yMMuvpU=;
        b=yL231WUKfVZuZccJ3zNpM/tkj+WpHjBTXrSDnQHxo/6FCDLBpvcvR69gTVngGEybZY
         k/dEdXDxio3GB4+k68+txzA7RvMiapxxEBTryuY1FK6x4yceDN/eONmouUR8yY3os1cK
         cgtZm0EpjbIgnXGfAJRcS5LvdepEZhaSn6Hd1b57FkZW3adPcrczu+hyIkUzXfAdd+qv
         /yumGyIv5x9yjgNoPksDcf3+22gLV1vu0TBk5bCaKJfTGy3803noOF0l7fMEEL3lyQP+
         7URrWDm7Ul48gQxLUFFcB2lU6RbQTty/XTDXFzkLfSqyzZcTjerxwiE/TtARh8Uk6Tj6
         FSuQ==
X-Forwarded-Encrypted: i=1; AL+hErGkijysJRapZCBoAYHi724fJkWezGjDaI1XcG5HTzrEYM3f+USSXOE80CpdfN55KNpNF/L6Pn8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8KRwYj56f/lC9qH1TOIX5MAS2J1ADraaf4bPaev5B1vPOTpAbK
	c5+F5G9iT/iyQYAZi6aG4LulJPcaYmsNDmhuoGNXmEH8BQaoKvzabPmhjbl6e/2vd1KE5KzZB8k
	EiUm9
X-Gm-Gg: AZFdTZd6nEOzDLzasNMu+1oNVXxm+EPRR1ZtKzA1zH4XO/MkkJjPxIG9T74e2gc4vzL
	rmRX3ZYhmol1+cUFNK7SJqLEYjqjEXMKc6/hy9gC28+0IZqNrsfP0O9LR/aar8jV1vEN2xKxBYj
	IzcYrHFHNjFQYiTJTaLYlVlkpEK13qdzZDBVOFlzcYQovBVeQ84a8YpESN4+EMr/TLcG2vqqygx
	kMLpxI/Hw1e3PKTh67WNkIhKo5q+t6scu/j+rRE/enIdqlB+qVp+xu2NVxSxsSbDYz4cZTSoc7W
	ULTke6izQWN2JcH6/x0QvZgrIhlH3K71nG8vy7HdAq7KNfetUm5X/VRIzYMJUFPnT5HzR5+HBXN
	7JsEY1+q7E2RMUXxyXKUpQQdkUTqGOBGYf6sxE0a9lS7ioJ2A6M1N3Ym6vOg5QOjrJWRqdUy9hZ
	G8LupMel8hT27jGYb4mrYrEP4FQ+o4TvEzixFO/j2gYkcIUQ/h9wkoctEUXyOTQf2VRLYSEQpZs
	J6uHahYWoisfeBT6wmkicqJhKNHiGpFli/Aqz0/+kBECaohJSItbJVXbftD9k+166WDRQj8ipDQ
	wYvoRLe+yaa7RExqx/2fBlC852QMqARoXtMmnw9lMJfetLFyJY2kb80DS71MrolUVvT0u1o4FvV
	P9hzjMFFoRxsMgaxfiR3RiLNlvuDuCUg=
X-Received: by 2002:a05:600c:a013:b0:4bc:2e1b:ba05 with SMTP id 5b1f17b1804b1-4bc2e1bbc23mr10560685e9.20.1796978389602;
        Fri, 11 Dec 2026 00:39:49 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a33c80sm34949955e9.0.2026.12.11.00.39.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 00:39:49 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Subject: [PATCH v3 0/6] gpio: pca953x: Re-check level-triggered interrupts
 that stay active
Date: Fri, 11 Dec 2026 12:39:31 +0400
Message-Id: <20261211-pca953x-level-reenable-v3-0-5faa8dccbddb@flipper.net>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNyw6CMBQFf4V07TV9EurK/zAuSrlITYNNiw2G8
 O/yWBgXLCc5Z2YiCaPDRC7FRCJml9yrX0CcCmI70z8QXLMw4ZSXjDIFwRqtxAgeM3qIiL2pPYJ
 BY6pSIFeqJss5RGzduIlv953Tu36iHVbbuuhcGl7xs5UzW3d7hAl6FMkMGBhd6YYrqhojr613I
 WA89ziQNZP5T8SpPhRxoGAtlYLVWlbS/ovmef4CeNGJEBkBAAA=
X-Change-ID: 20261015-pca953x-level-reenable-aeaa863e255b
To: Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Emanuele Ghidoli <emanuele.ghidoli@toradex.com>, 
 Francesco Dolcini <francesco.dolcini@toradex.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 bui duc phuc <phucduc.bui@gmail.com>, Potin Lai <potin.lai.pt@gmail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-gpio@vger.kernel.org, linux-doc@vger.kernel.org, 
 Alexey Charkov <alchark@flipper.net>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5700; i=alchark@flipper.net;
 h=from:subject:message-id; bh=s8Ugx8bHl+aN5+qKSjmC05Z4LXpF/txrmEufl8cGZSs=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWRLbztTGyr6NOSmldDLxzsWSm/ybi26d4vf+CWz39zVc
 vYB6SezOiayMIhxMViKKbLM/bbEdqoR36xdHh5fYeawMoEMkRZpYAACFga+3MS8UiMdIz1TbUM9
 QyMdYx0jBi5OAZhqYT5Ghk/Rs7ZcKPzEsu7/7ku1G9RyFjXLus24PmN/bGiDxBnV1bMYGe42Sa1
 t+vrMQsJsx1/LPM4bxYU/bi6t+segmN97NXhbMisA
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

The pca953x-family expanders only interrupt when an input changes, so
the driver's emulation of level-triggered interrupts misses a level that
is still active once its handler has run, or once its consumer enables
it again. On a Rockchip RK3576 board where the interrupt of a FUSB302
USB PD controller goes through a TCA6416, this loses messages in most
USB PD negotiations. With the FUSB302 handling its interrupt in the IRQ
thread [1], the driver stops getting interrupts altogether after a burst
of USB PD messages.

Patch 1 fixes a deadlock that is already there: suspend calls
disable_irq() with i2c_lock held, which waits for the IRQ thread, which
takes i2c_lock to read the inputs. Sashiko found it in review of v1,
which made it far easier to hit, and the rest of the series relies on
the fix.

Patch 2 splits the IRQ handler and bus sync into helpers to make the
following fixes more digestible. Patches 3-5 are the fixes themselves, all
candidates for stable as one batch. Patch 6 adds a brief doc paragraph on
what the emulated level-triggered interrupt logic can and cannot do on
these chips.

Note that the rescan in patch 3 is deliberately uncapped. A consumer that
returns IRQ_HANDLED with its line still active storms on any
level-sensitive interrupt controller as well, and a cap would drop a level
that is still active, with nothing to retry it for an expander nested
behind another one.

Deliberate limitations worth mentioning:
If an expander resumes while another one sharing its parent interrupt
still keeps it disabled, it handles its active levels once, and leaves
one still active after that to its next interrupt. A level-triggered
wakeup interrupt that its consumer enables only after the expander has
suspended does not abort the suspend, and is re-checked on resume. Of
the boards in linux-next, only TQ's MBLS1028A and MBa8Mx have a
level-triggered interrupt (from an Ethernet PHY) on an expander sharing
its parent interrupt, and a PHY clears its interrupt in its handler.
Only two Facebook BMCs (ventura2 and rainiera6) nest expanders, and
nothing there takes an interrupt from a nested one.

Tested on a Flipper One with the FUSB302 interrupt going through a
TCA6416: Ping floods from another board at either power role, suspend
to RAM woken by a single Ping and under a Ping flood, and USB PD
negotiation with an iPhone 17 Pro. With a 50ms delay added after each
nested handler to widen the window, v1 hangs in suspend under a Ping
flood, and v2 and v3 do not.

[1] https://lore.kernel.org/r/20261127-fusb302-getsourcecap-v2-0-6770eb1e7945@flipper.net

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
Changes in v3:
- Refactored for clarity into several smaller fixes, each with a shorter
  commit message (Andy)
- New patch 6 documenting the emulation of level-triggered interrupts
  and its limits (Andy)
- Place the new bools in struct pca953x_chip next to wakeup_path, where
  they take up existing padding (Andy)
- Patch 1: enable the interrupt on resume only once the registers are
  synced, rather than disable it again after a failed sync, which left
  the IRQ thread a window to spin on unreadable inputs (Sashiko)
- Patches 3 and 4: have the IRQ thread clear a pending recheck as it
  reads the inputs, and not read them while the registers are
  cache-only, so that a recheck racing with suspend is no longer lost
  (Sashiko)
- Patch 4: hold off a recheck only while the expander itself is
  suspended, not while its interrupt is disabled, which another
  expander sharing it may do (Sashiko)
- Patch 4: wake the IRQ thread only after dropping i2c_lock (Sashiko)
- Patch 3: check a nested interrupt's descriptor under RCU before
  reading its state (Sashiko)
- Patch 5: abort a suspend only for levels that a last read finds still
  active, and forget them on the next suspend (Sashiko)
- Patch 5: check for active levels on suspend only, not on hibernation
- Note the limitations Sashiko raised on v2 that remain, and why
- Link to v2: https://patch.msgid.link/20261209-pca953x-level-reenable-v2-0-cc0431b9484c@flipper.net

Changes in v2:
- New patch 1, fixing a deadlock between suspend and the IRQ thread,
  which v1 made easier to hit (Sashiko)
- Patch 2: read the inputs again in the handler itself rather than wake
  the IRQ thread, which would deadlock with suspend (Sashiko) and does
  nothing for an expander nested behind another one
- Patch 2: do not re-check a line switched to level triggering while
  it is disabled, as enabling it re-checks anyway (Sashiko)
- Patch 2: re-check on resume the lines enabled or left active over
  suspend, and abort the suspend for a wakeup line left active
- Rebased onto next-20261208
- Link to v1: https://patch.msgid.link/20261130-pca953x-level-reenable-v1-1-a989d2505da4@flipper.net

---
Alexey Charkov (6):
      gpio: pca953x: Don't wait for the IRQ thread under i2c_lock
      gpio: pca953x: Split the IRQ handler and bus sync into helpers
      gpio: pca953x: Re-check level-triggered lines after their handlers
      gpio: pca953x: Re-check level-triggered lines when enabled
      gpio: pca953x: Abort suspend for an active level-triggered wakeup line
      Documentation: gpio: pca953x: Describe level-triggered interrupts

 Documentation/driver-api/gpio/pca953x.rst |  23 +++
 drivers/gpio/gpio-pca953x.c               | 248 +++++++++++++++++++++++++-----
 2 files changed, 229 insertions(+), 42 deletions(-)
---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261015-pca953x-level-reenable-aeaa863e255b

Best regards,
--  
Alexey Charkov <alchark@flipper.net>

