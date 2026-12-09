Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816254;
	b=3gDcIuAxkEQaDk78s9Ln9Jwyao3O8OIevRnmM/1h+LGMkW2Y3Mp+IxFIvO62zhV3P7G6
	 lHGNpCIiwEAHMqS3tMIpjrgGRfwu5abn7AzxCwAAmqxoqaPS2LfUhX01BPcRCLS/05erD
	 ajaqaS7olFFDrf5bUL6WBkTB59iE3um1GuQImMnRZt4XQSL89XKm0OTgW43XBuvWBydOl
	 OqCxtCbW0j7uG3dg2NbbyApW8d315AmZvgsjbZebGksDgIhffh0NkgnCw4FWgr4wDG+jz
	 lPHhcnXQ/6hhKQj1WjOh3wDUPs+PE3vz5xkrn5WCZMY1z7NRYpe8y4splqPXkGLcZDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816254;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=/Jq+CzbV7CbRECmK3cK27vlhjXDlo/fpb99o5DDj5kY=;
	b=34Ggb3pCIDGei72fL78k16/4W/t/AbeonkRlosK3UBl1wsnWHcbApt0gVcLYQgZUvvJ8
	 eszESltrN7XY4pvIouX63pj6RKe70+7oTn49pktAlwh4gxkmE3CWaArac4Z7UFTEnNSi8
	 DYFsNc2XW5R5rz+1M098CspzHheK+GvPztdefyY7r6mM3gSpWhghzfkEkQigfLs7uOcWV
	 NI0DwZ90Qnrui7DITkeK2P4UWhE9sFd69gl/caJlPPcVMhU1X/CXUcG93wzi8hQNkpVzx
	 l4D3xlmJTzPfJKJxy2YqyW27X3sqqvLL5+RSUpwb5moaTudlNF9ls3c/jSm984fVoqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=RolpSdQJ;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 556DD606A684
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 11:37:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 556DD606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=RolpSdQJ
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-48e3b22e971so452182f8f.0
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 03:37:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796816253; x=1797421053; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/Jq+CzbV7CbRECmK3cK27vlhjXDlo/fpb99o5DDj5kY=;
        b=RolpSdQJHDF2NZVoTYE7P5a/y1VcneHdpEm+cdyyaKPyoCW2C6K/io1dVPt8T2rx7E
         jOZrL9qX4NdTRj27Bz7Si4jupafVR8WFobDjWJ7kzNc44H7npvzgkJC1SgT32xV1zJsT
         47BJ7wqgpVgIBRdiasMV14MRDjiQ8WnDD3SECpiDkS/KXxtalpVbzqy+7YnTkKF8xDGW
         SeZlhegWViCsw+CECkA9OURMDell/oque4HUZ2K1qhqmdoPGXZkC7hKzDnnWEPc+4hA0
         WmFiI9RAGoMEz2cPkkX3y+sQ0ClDqC7bBHleyS7WyqiqsXF0l1lB9wVy5Tdo0K58N8dW
         u6Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816253; x=1797421053;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/Jq+CzbV7CbRECmK3cK27vlhjXDlo/fpb99o5DDj5kY=;
        b=y0N9uB0QDiToIEZuqL7VGxtIcmRQiPwZe4SpDrvyJuGoBbRTQwMymPQOnvJN+9c6e2
         e9+fFcx82nc2r5aEOvlTLve/+r7u6HvlCU6SyU4F+4S7yrAo6PhXGMMXRw9zc40E/CWU
         +e+CUHhBe5rs1lxzU++rt3Cjgboz55QOX5uIhsNl1YeVU/uLGnW9YonebSkdzskcibuJ
         acI1R6LcWxVnbwJ1CXQQ4Aq/OQ7LeJO3MCL8tENuPt8o5ECLrqPHVytsYsf5ZlON/hiq
         oOfRQoEglVulV83ViWb9zR1rZbvMnlhYjapxaep1ta3iTC8tefBwiF6rEbTuaIPCoXAS
         MKbA==
X-Forwarded-Encrypted: i=1; AL+hErHROLtFOr9nzXjLLK8ELPkEIg+aFv22Re3y/aHEyyLQAw//Ql3kv57a8NvLwSU0SIzJdVRDe2s=@vger.kernel.org
X-Gm-Message-State: APuU4Z/dE6Qgi5+X/sAWCP0MFNmuD+35XweAEfR2bgFvDnB97Ty3Zbt6
	ijEJoNlrhZJUawF+Tot+eH8tc+MDm/S0TbTjOcwuwvuANochV+vh+ug9b6GRsXecPfg=
X-Gm-Gg: AZFdTZerTGMTpvBdlcOAt5UvdskKNhFf1aQP+jup2/vaWbCL4CHDGBBTrxu4G7qAtlD
	17awq/kpWhdokLw7EhR4sueDUNuGlWJyyYusUWsA5Jr6o/gz6QxCRi87SKI99G6vE+sP4om/nEO
	r2spjWgDjjsML7tb3ppqCQjms1+/oNzumi39kjKCkQJuTLDYvOASQKVuCONoU7qH3WHUbmgIbdC
	ddW1sgNbQnzhG3oVMEJkvtducBQEky0daMF5oQZxK8XLE89xCSJN/nUHZYAyjT7feN4f5JZ7fII
	D4i8Fd5+qzxfnPWKDERNBskQHmtvt2TR+EVZgYyTRvhYX5wNb7GXWG8oEtLMIDcLm+cuHT56lGn
	LPf7rErZI2bpL7lUvohO8Z+7bzSoU3xdm8K6ThSFh+gaRW8z7tWyD2p22x9gnaPfhwZBBVjxpiU
	T7C7B2FGqyN29+FwkQHS0hD+rEl5P/Wx3/FdODsvqgZgm/q1ZIFS+9172JedPrXJuP23xYAG0R8
	XORvKlo9Uj2ozcvNetGEub9p0M2SjC9mYjCrGWItI8D4Z8o0vUf2aQg8vra84u9ER4Uh3yXXoDz
	6H83IBDXemY7dYa99fE7s7FP3Nuh3bgP6bzqUiTjJMZXGMewFz7XJxmwwVwtFgCxQbIOkfAeVw2
	IwjjjPOoPRQ==
X-Received: by 2002:a05:600c:c4a4:b0:4bb:e306:b046 with SMTP id 5b1f17b1804b1-4bc0ed28519mr51190605e9.27.1796816252650;
        Wed, 09 Dec 2026 03:37:32 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11db9284sm26981825e9.15.2026.12.09.03.37.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:37:32 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Subject: [PATCH v2 0/2] gpio: pca953x: Re-check level-triggered interrupts
 that stay active
Date: Wed, 09 Dec 2026 15:37:07 +0400
Message-Id: <20261209-pca953x-level-reenable-v2-0-cc0431b9484c@flipper.net>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNTQ6DIBgFr2JYlwawGO2q92hcfOqz0hAkYImN8
 e71Z93lJO/NLCwiGER2zxYWkEw0o9tAXTLWDuRe4KbbmCmhCimk5r6lSuczt0iwPACOGgtOICq
 LHErrhm1nH9Cb+RA/65Pjp3mjnXbbvhhMnMbwPcpJ7rszInPxL5Ikl5yqsuqUFrqj26O3xnuEq
 8PE6nVdf8Ih0ovQAAAA
X-Change-ID: 20261015-pca953x-level-reenable-aeaa863e255b
To: Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, Potin Lai <potin.lai.pt@gmail.com>
Cc: Emanuele Ghidoli <emanuele.ghidoli@toradex.com>, 
 bui duc phuc <phucduc.bui@gmail.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Alexey Charkov <alchark@flipper.net>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3048; i=alchark@flipper.net;
 h=from:subject:message-id; bh=ywCMug2FAOh5q3to2r7FjLhZPeJ0qK8lBhUnPr/5lCQ=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWRL2ubNCpq+/abclvPMvPnHjCz/h928GDl1xVXT76FK7
 NdU5t9U6ZjIwiDGxWAppsgy99sS26lGfLN2eXh8hZnDygQyRFqkgQEIWBj4chPzSo10jPRMtQ31
 DI10jHWMGLg4BWCqX9Qy/M9R38QYedTwQNGxHfxbA/vunIpyi7+lxSveNNuu7YoVSyIjw9onLHN
 3VnDqvtMrbbh5K3PDvqcnTrOZ7/ir5rS+K2D5KiYA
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

Patch 2 makes the expander read its inputs again after handling a
level-triggered interrupt that is still enabled, and when one is
enabled, as a level-sensitive interrupt controller would raise it again
for as long as it stays active.

Patch 1 fixes a deadlock that is already there: suspend calls
disable_irq() with i2c_lock held, which waits for the IRQ thread, which
takes i2c_lock to read the inputs. Sashiko found it in review of v1,
which made it far easier to hit, and patch 2 relies on the fix.

Patch 2 does not cap the rescan. A consumer that returns IRQ_HANDLED
with its line still active storms on any level-sensitive interrupt
controller as well, and a cap would drop a level that is still active,
with nothing to retry it for an expander nested behind another one.

Tested on a Flipper One with the FUSB302 interrupt going through a
TCA6416: Ping floods from another board at either power role, suspend
to RAM woken by a single Ping and under a Ping flood, and USB PD
negotiation with an iPhone 17 Pro. With a 50ms delay added after each
nested handler to widen the window, v1 hangs in suspend under a Ping
flood, and v2 does not.

[1] https://lore.kernel.org/r/20261127-fusb302-getsourcecap-v2-0-6770eb1e7945@flipper.net

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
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
Alexey Charkov (2):
      gpio: pca953x: Don't wait for the IRQ thread under i2c_lock
      gpio: pca953x: Re-check level-triggered lines that stay active

 drivers/gpio/gpio-pca953x.c | 142 +++++++++++++++++++++++++++++++++++---------
 1 file changed, 115 insertions(+), 27 deletions(-)
---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261015-pca953x-level-reenable-aeaa863e255b

Best regards,
--  
Alexey Charkov <alchark@flipper.net>

