Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247994;
	b=2V/6tKxY1Ze8z2EO2hxyrTp6mQIO/lzs3fbfbbso9U3xUW5DbVGdm6F6nRA1lvqnY9G1
	 RvUudZhf/ZC56sWEGRZjc0FWWUJnIKvJ5KTRcZd1wMwnaIe3VphDctwXovuiz8UPjyy+I
	 5dbx97IJ7LoC8VuzY5Zv6m6y/GCvhBUH3coSToloiD1ZgvU28X9Q73u4Ryzcul1zKtpkY
	 Tc2HrlTXxyUB5eRuPphCMiVTITGh3hGEt4MfFZG7Qp+ANU1MIFUg+J7jKkdUlGics77J1
	 mGh/1pMMjYAcsckG6QRuhh5d4/PSdF2t8LtlwaKM0bRlyCZpd5tC2EmQ6Oh3gOfXI2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=VcXuVXNcXzc+GPpguw9tjET/IYV684a1VQyzxeCdiUM=;
	b=uBfCSC+jMB4oEtB+xS5sOKHHHLn+8tXSWcBrfBS1UY1tnPa07rD1+xZXjlhG0kgdFOWl
	 LnKfJxJCIDZcwJiISIfvqN0zVcArAbQzHztYgdeotaVVmQbYw77Rb/vM5NMAvBEDkG7aN
	 jMzi8Tki8MUInnv9uXw+DfnyOqQdizBxpBmBK4pS/j2A8xeHdlbp06ee5ZQW5+WFFzQZ+
	 hmc0cCUYhZLzpTV9H+n5nI1iV0Wf8olckrtPQDH85IlifT6hwQq0q0O03k01UaS1/d/6J
	 3upSbbvZgR5NwmHVbeLMTpBu14tcrLM0kpwCKb61cVHWdXP5vmj4Xac5l3SbsZZzV4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=uHU0843C;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C132606A6A6
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 11:33:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C132606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=uHU0843C
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so2333225f8f.0
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 03:33:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797247991; x=1797852791; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VcXuVXNcXzc+GPpguw9tjET/IYV684a1VQyzxeCdiUM=;
        b=uHU0843CAr8jO/bmAkYjrfXtMLhbSg64+1zqwODF+qVViSZAgGr4eYqWNYGTAQd3Be
         97VxWvI+IsFLbIDAWTvZAK5cbgewXAfdPXUpaEqyjTsbGIQs7fGwk3FOJtVI/0pLFpP1
         xFHu/i7awi76QA8J9vC+nF2WXP2WMSv7FqgHJkDL9O3XyhAVr3pw/Ex7TF4p86iseMIM
         yiCZd7wl3H9+WGZNQbdANXRB76/bOgWPiFGyCwZqy6NWAHMwuegZPZ4vaM68yaR2ohF5
         4tdEDXMx9UTeUv8dDEbvRgfEJw9jkwf0TT5La2mEXV0csgkQNDB/jeJy6eJnpM5lInlc
         HyoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247991; x=1797852791;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VcXuVXNcXzc+GPpguw9tjET/IYV684a1VQyzxeCdiUM=;
        b=JAoNlKqcRqsSkPr8XTjzFrDU+WpR+dAMKo4PusBoTtBBmh/ZTemUMXzKl0GSDT/dR2
         LM54/8O92Xqs3iDFV10pAWhlwDXGR/knVc8kwkIpp8l+X/bQPCVjLXrb47WbRebS1z2p
         xtWuobF/O08zM8B0basIyvzFE67PZReXT22IimcZMvp0kaGVwi9hfjMaSQsEXcQyXZNu
         3V+j0lGa9l6LxbSydYiQkB8FYCNn9pSqNZEF+Y6dyAcVvuR1ZoiBj0NCszsLkd2mEdYJ
         4gQsxatxf8TFICBPOPUQraaVGO+Mesav+f33JoM8bWNajIl6nE1VnBivs8hLQ1mUBV4s
         NAsg==
X-Forwarded-Encrypted: i=1; AL+hErGqUstrPjRCfOhXMteNxAMxsHPTvi+EgNYgzPyz9JlOC6rSGOfazHP7Is+DBexhImmP6C0OrR0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGG+2s/d/fQe0CCCx6WEEuxkTIIsu4giYsEOcvG40oUECzNTuXc
	Jqgu5Z8zCZumnyX0Gl5m64PgKCDh5+Amt1I90rQCx5M28YOren7jmB2iFOd26v0bw+fJYfv7XM8
	EckVwDo8=
X-Gm-Gg: AZFdTZcKtHieYTkIVdC5vav2tMGcJDvaqnPP+UNJsAQPiTYqGbPfyoQ8xe6qzl2nABs
	GqGyusD8x1RX4PdhzCgGEHvMStQ3bTYnSmT9lD9aj1u543d8KjdjIPCkoQ0/yGz4OVLgj7Z0kMx
	aWp0KfsL7cOQQ9g/eHdGxdxSJG2Hy7mDOqDZ1KPqo1fuzxDSxLrShrwiV0zsUf93Ply0es5YC+j
	/mv0IC64RKXhZkNUeGuF9FZRGzHqc1L8vDj63oKmKi9FdLBfUUXnbYNDtZ30b9zPKUF+VAr8MYb
	DdzkVKTIz3stnxS6hB8Zl/YgknSjJJD8l6oGmrARLByv0OmVZEj0myF3f+pr1ZQ6/DKzqtD/lSX
	DGyDjJAuncAchD6jj5yp7c4Nhd9FCbAM4fpbU60QxbqB9pgBGrjgrm1u2aPWdRr/iJE+nGIRzUj
	eI/B+V1iIf6WBg3+vMptjfJTqoIMBwytlttUzvUDKTpYQLcs6VMJu3//kXCm6xMjEsJrLJnygJ/
	fHgtpBpXTSz6bi33Ni8BBZoDiP1j5zxJbNncJuX9v8IgydwzAlfbJUz7ULww4jTIO0CswYAY8c4
	HpTvppS3ipzwL5CZcjddd0a0CoMxPr2RGC50727E490VfudKMzIAKy0P0xVp3Z+70wlAy5ey3z+
	ydCOuZKOcvGYXYuKyE9nTN+H+jv1CmSs=
X-Received: by 2002:a05:6000:601:b0:4c1:62a7:175d with SMTP id ffacd0b85a97d-4e4e7eb378bmr10706284f8f.40.1797247990417;
        Mon, 14 Dec 2026 03:33:10 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c209221sm8832981f8f.13.2026.12.14.03.33.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:33:10 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Subject: [PATCH 0/2] usb: typec: hd3ss3220: Fix lost attach and detach
 events
Date: Mon, 14 Dec 2026 15:33:01 +0400
Message-Id: <20261214-hd3ss3220-irq-v1-0-47cf854dcb42@flipper.net>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMPQ6DMAxA4asgz0RKnJYiroIYSOKCO/ATA0JCu
 XtTOn7DexcIRSaBprgg0sHC85RhygL82E8DKQ7ZgBorg+ahxmBFLKJWHFelrXb+6egVaoTcLJH
 efN6/tvtbdvchv/0mkNIX1AMW2HEAAAA=
X-Change-ID: 20261214-hd3ss3220-irq-030bc5be7d82
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Biju Das <biju.das@bp.renesas.com>
Cc: linux-usb@vger.kernel.org, Alexey Charkov <alchark@flipper.net>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2093; i=alchark@flipper.net;
 h=from:subject:message-id; bh=OjtApBT/5vMav6f41Y6SXrAg/DUcac2+zU3Hj7wAzKw=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWTLX/4+78ftU9UHN5QdU7IV9740s+5CzpaFPSH+q6q8S
 3807FiR2DGRhUGMi8FSTJFl7rcltlON+Gbt8vD4CjOHlQlkiLRIAwMQsDDw5SbmlRrpGOmZahvq
 GRrpGOsYMXBxCsBUr3ZhZJiULuhfkuz5efLvrpvB2c1lOwq1FnzlfJR55Fr7KymN7DCG/8Wm8zP
 cz4v7rjmxxMGvjc9KMcLL4eWGxaZX9znvcFTaww8A
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

The HD3SS3220 holds INT_N low from a register change until software
clears INTERRUPT_STATUS. The driver requests a falling edge instead, and
clears the status only after reading the attached state, so it loses
changes that come in quick succession. On a Flipper One, where the
interrupt goes through a PCAL6416A expander, the port then either stops
reporting attach and detach until another interrupt on the expander makes
it read its inputs again, or keeps VBUS on with nothing attached until
the next change.

Patch 1 takes the trigger type from firmware: the device trees that wire
up the interrupt describe it as level-low, apart from one that asks for a
falling edge and keeps it. Patch 2 clears the status before reading the
state.

Tested on top of v7.4-rc6 with another Flipper One switching the Rd of
its FUSB302 on and off at random intervals (80-260ms on, 30-120ms off)
at the HD3SS3220 port, while the HD3SS3220's status register and VBUS
regulator were polled every 5ms:
- With a falling edge, INT_N stayed low 9 times in 2800 attach and
  detach cycles; with the level trigger, never in 6800.
- Without patch 2, VBUS stayed on with nothing attached 11 times in
  2000 cycles; with it, never.

The level trigger ran with a later revision of the pca953x level-triggered
interrupt fixes [1] applied. Without them, INT_N stayed low once in 3100
cycles, as the pca953x driver does not re-read a level that is still
active once its handler has run.

[1] https://lore.kernel.org/r/20261211-pca953x-level-reenable-v3-0-5faa8dccbddb@flipper.net

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
Alexey Charkov (2):
      usb: typec: hd3ss3220: Use the interrupt trigger from firmware
      usb: typec: hd3ss3220: Clear the interrupt status before reading the state

 drivers/usb/typec/hd3ss3220.c | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261214-hd3ss3220-irq-030bc5be7d82

Best regards,
--  
Alexey Charkov <alchark@flipper.net>

