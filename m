Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260980;
	b=4H6DCd8B6Jgv6130ULldhkCiYUKBkwMwpTIkdGsuV7Sc+5SR47prN6xUr3i6aSQFEjHN
	 6vOCfgYmt71hOHvYzlxR15bqDlp6S+94+1RrHYLt4NsGAs0yHbdqgv6FpfiLTTbVOfkY8
	 lZgnCztNXKgTb4T51lnqLIoR6pP0d62icrcUfOjhl+oy0x7ILjUCorcHgcw8N75OPj5Gi
	 279TEEbkPrY0iImdIntEnFj8LRKO8LnCmyw0GudgO4/nECOf9a6Brjjuvh+DQf84kP8c3
	 ADpgHfIE4ZlDthIe1eLvZWz7dsl8Uo31fXG8tiie0o+FXNngCmIOy+sm5hJ0ZJRvXsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=llJWsCVarRlIABxBrgDCDkpi5d5dUkvov0cs0KxxG1c=;
	b=NrjBleoHv8hCWopDX4jQzpij8moOHJ97KEhPJRjFr26HHvNH5+SEqOfm+PuN+IUhGuyU
	 UOJ1CCBhtmmjbDd3mDC+rzK1Ku75AivKKtHFLPxz9CB9+QnwyB1v/R8+VzEa7kLRPLIci
	 gvo3I6ZUH7z8Ae1wP+rpt5zjOOjRihNiEDpZ/YqpkO4aQhl/ZT84Y3U/MsDpCg/7cVZIX
	 nyfctVp5Pdfu/XS64hRoA68+03o7AohrUka/1MrcKC4W1kZuSEOSk9JqjPKuhuZ/EXaI2
	 TM6/GlaHxgNhL+Zx4ArjOMkpmGNFIHdFCP3KCpKoLgj42mGF0cq627VB+3BqsFZtEBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=n+jlTDB6;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37292606A330
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 15:09:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37292606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=n+jlTDB6
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo119891f8f.0
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 07:09:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797260978; x=1797865778; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=llJWsCVarRlIABxBrgDCDkpi5d5dUkvov0cs0KxxG1c=;
        b=n+jlTDB6ICfXDOTBPVhPIdwhoaEcXNKB7abIa1ukr5grgSSxLkSkl6sXbeyANzEP9d
         4757TUSx1EQqoyZU6ksyQaAkpzYWigT6CGympk+2TsMA+aFGrjSomaKf1Uhext57nRGB
         /+vzD8R8dlJMCQMta5yBF/WVmk9cRzKFwIZMw6mKnVbieQTx6IemWSe3RkGRRn4+2LDk
         l8UaRNJAgVaEiSOu377cUB0/Z+ojqIUKGyha3owPL0kEGEzKLJ1WPzh6DYQa5Owb4IZk
         TmGMKd8YChascZDMOEDG8rX6p87FIb8JL030s9ayr8EnVsetsN27TJF4NbTBeVLDMSY1
         nMaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260978; x=1797865778;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=llJWsCVarRlIABxBrgDCDkpi5d5dUkvov0cs0KxxG1c=;
        b=WNb+ZarfKtcNB6pzaOgCB3JazTHriy4dbDk4I9PaG3vJx9juqKVKiyU6YFJ+e2X+Tz
         xWJMjkYR2m2VP0SUiw+J2D5gsPajn+HnmRSeGV1F3rIZ2qiQe8DvkUpiPXFHQOSgrj3f
         LDbi/cI/xhMhsZRPrSB2Hzc6e2wnhf/fvkb7GdIPCpqm2UJU/kmgJR79jHXYHWU2YEuZ
         ac6xCDbfdrxd4kAlcKgEOyMnglO0byvbg8A25hLkUkihACsCcH8b9BKiD5KFi8qsZAWb
         4xxAT770YGujqLtqptETJ+WzL5MhKVbmoIhqODOYE9sYS7+XfiR2BLO/C8mmQoXTd+vh
         Hsiw==
X-Forwarded-Encrypted: i=1; AL+hErEnJqD5iYf1p+evic/x+3k65qEUdq8EEv05+pYZ/DPAIICM1JVGJ0FCZI0xnAYxdXJFLGdVIt4=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2Rb+3j3tq9paWOnyrZtjFjxOnv90xhbvegtZ6Ff1AJ1Zmq3FG
	/RvjW4JSIXkszk+7xJHOwi4OGP5MULIY6wEZwwcikqdPaKAK9UY09fJAqr+nIXM1WPU=
X-Gm-Gg: AZFdTZeUpdFUbZS2sckt90I4ghU8gKGlPssiAq6/Zf+f4GIj33FEIP7vayc6gb2xhMb
	n1i0l+IOBLX+k6CKKhbzYwg1kKjt7Sg0o210kVMNQP1PJwC0PZg/LWEv7vNcT+lXW7pkzjxxY24
	HDfofO+l0BRBkh8ldAsL4pL2ZfLY3hhlOb3PDVe7uul4VF1g5NrrO0keVbWbkM1rspxDNDcsTuY
	e6gA4w+uEfP2m618her1tDPzYpYI9H0yav832JQihszCtrq4GIflSZ3b4TmUJ/T/jp3SUDA+czz
	cWnvw/Ar71pvAB8hz6ES9VMRjXUTEElTSDRIs0iRra6r10/GHA1PoV3RNFR+0wkLbtNowmq8p+O
	4QysYWiWhbyuyJxBPelmAbsd6duJoFU8ATSZR1WVCeeX3TxFFX5YDCx77einuGwYoSNAWikzC22
	RZjSAqE7U7A1DkqvRfoLGilHcX+GLWC+7GWEeVzWIGvEgKqkQixVB1Np51c3SmtJz2AT+79VKYZ
	yE9xpHpZzVGpUREevnDlDHJyZvErjqeqVMotriBE8apFOEY3m/8R0v8nTl+PHuSV+3JT32VuxvD
	ApQReUn97MVPYlmGl6XEeoOPHggZ/EOPSOGSXQxTsasqL2f4r0Y0rYuT6iK1QFei7N8At7SPW0T
	T3rudRN8bhT+ri8Mm/svNeu4o/KJRDLa6
X-Received: by 2002:a5d:5d0b:0:b0:4ce:6b61:1405 with SMTP id ffacd0b85a97d-4e8a4ee7e84mr675247f8f.1.1797260978442;
        Mon, 14 Dec 2026 07:09:38 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e873ca1ed7sm1556366f8f.19.2026.12.14.07.09.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:09:38 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Subject: [PATCH v4 0/5] gpio: pca953x: Re-check level-triggered interrupts
 that stay active
Date: Mon, 14 Dec 2026 19:09:29 +0400
Message-Id: <20261214-pca953x-level-reenable-v4-0-8ad94586bc57@flipper.net>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3XP3YrCMBAF4FeRXO9IJj+l2SvfQ7zIz3TNUmpJa
 lCk725qL3RZenngzHeYB8uUImX2vXuwRCXmeBlqUF875s92+CGIoWYmuGiQo4bRW6PlDXoq1EM
 iGqzrCSxZ2zaShNaO1eMxURdvL/h4WnO+ul/y06ItjXPM0yXdX8sFl946gpJvjRQEBGtaE4TmO
 lh16Po4jpT2A01smSniDQluNiEBHLznSqIzqlX+PyQ/IMRNSFZId/X34L0Lwf2F5nl+AvuJXTB
 iAQAA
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6090; i=alchark@flipper.net;
 h=from:subject:message-id; bh=wxrfLXw4KSuQLo+FkJHuGPxnH4sdyqpo/mlDGlIzCwM=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWQrsK377Hnt1MbrrHoLlFY3tE0u8HRKvdhr0PTcLqmZY
 /0Nm6+CHRNZGMS4GCzFFFnmfltiO9WIb9YuD4+vMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 oZGOsY4RAxenAEx12m2G/95XhaIUXRVPBramFz3+YX4lTObjB8/U7Urdn65t2uT01pPhn23BFN5
 ZkxrrXR36NvVqzdLT3l2Wckr4XeK7M0zr+evucAIA
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

The pca953x-family expanders only interrupt when an input changes, so
the driver's emulation of level-triggered interrupts misses a level that
is still active once its handler has run, or once its consumer enables
it again. On a Rockchip RK3576 board where the interrupt of a FUSB302
USB PD controller goes through a TCA6416, this loses messages in most
USB PD negotiations. With the FUSB302 handling its interrupt in the IRQ
thread, the driver stops getting interrupts altogether after a burst
of USB PD messages.

Patch 1 fixes a deadlock that is already there: suspend calls
disable_irq() with i2c_lock held, which waits for the IRQ thread, which
takes i2c_lock to read the inputs. Patches 2-4 are the fixes, all
candidates for stable as one batch, and patch 5 documents what the
emulation can and cannot do.

The rescan in patch 2 is deliberately uncapped: a consumer that returns
IRQ_HANDLED with its line still active storms on a level-sensitive
interrupt controller as well, and a cap would drop a level that is still
active.

Known limitations: an expander nested behind another one re-checks its
levels only when it handles its own interrupt, not on enable or resume;
one sharing its parent interrupt with another that keeps it disabled
handles its active levels once on resume; and a level-triggered wakeup
interrupt enabled only after the expander has suspended does not abort
the suspend. Of the boards in linux-next, only TQ's MBLS1028A and MBa8Mx
have a level-triggered interrupt (from an Ethernet PHY, which clears it
in its handler) on an expander sharing its parent interrupt, and only two
Facebook BMCs (ventura2 and rainiera6) nest expanders, with nothing
taking an interrupt from a nested one.

Tested on Flipper One boards:
- With the FUSB302 interrupt going through a TCA6416: Ping floods from
  another board at either power role, and suspend to RAM woken by a
  single Ping and under a Ping flood.
- With the interrupt of an HD3SS3220 Type-C controller going through a
  PCAL6416A as level-triggered [1]: 6800 attach and detach cycles driven
  by another board left no interrupt unhandled, where the driver without
  this series left one in 3100.
Hibernation is untested.

[1] https://lore.kernel.org/r/20261214-hd3ss3220-irq-v1-0-47cf854dcb42@flipper.net

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
Changes in v4:
- Redesign the re-checks without the per-chip state they needed, and drop
  the patch splitting the IRQ handler and bus sync into helpers (Andy)
- Patches 3 and 4: no longer lose a re-check to the order of line setup
  or resume, or a record of active levels to a sibling sharing the
  interrupt, as there is no such state left (Sashiko)
- Patch 4: abort the suspend for an active wakeup line that its consumer
  has disabled, as an armed wakeup interrupt would on a level-sensitive
  interrupt controller (Sashiko)
- Patch 1: restore the registers in a helper, plus a comment and style
  fix (Andy)
- Shorten the commit messages (Andy)
- Link to v3: https://patch.msgid.link/20261211-pca953x-level-reenable-v3-0-5faa8dccbddb@flipper.net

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
Alexey Charkov (5):
      gpio: pca953x: Don't wait for the IRQ thread under i2c_lock
      gpio: pca953x: Re-check level-triggered lines after their handlers
      gpio: pca953x: Re-check level-triggered lines when enabled
      gpio: pca953x: Abort suspend for an active level-triggered wakeup line
      Documentation: gpio: pca953x: Describe level-triggered interrupts

 Documentation/driver-api/gpio/pca953x.rst |  24 ++++++
 drivers/gpio/gpio-pca953x.c               | 139 +++++++++++++++++++++++++-----
 2 files changed, 143 insertions(+), 20 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261015-pca953x-level-reenable-aeaa863e255b

Best regards,
--  
Alexey Charkov <alchark@flipper.net>

