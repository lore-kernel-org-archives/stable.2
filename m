Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442644;
	b=Vu1DT6GzKZWcF2aonkK8UtMWWjoEQriwB4cIpoSd6ZrmPdY3gVmL2OkuQhhUtB+C4E4g
	 7JfckQhf3ZJfQReyKEN1dWkVkl8K4XMtVJ5yPXQM8wh+ga/zJ/Kpdd8j/isgJp62WDuHS
	 VI9zRn0yY3er4gCsoG2qHpbJBmaBEsk3345PrNYLYsxu1YfwbmxPScgbCTDdxG/EGtkUI
	 dMKDgvYxLBGvijn/J0Ac1xxYUBf9BmlYVRRe9LAH/u68hncaQSupzozXVCgJibFDRI6vd
	 KHy5lDCFrZHCLC+gjg1uBCiKIUWG/lCnRGXtxNVMd9tqfJEbc83LHJ/LXth3CqNxsdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=wPVYiu6DHCBtJ0nibo7SES1OdsW7eekjcgFWcUIxe0U=;
	b=LrK04NibbxQ3SpLuW2c6lC9OLtRRq23Wvj/WCu0l5GMKcZhbuj67vYrkQpBMfaEd168c
	 ZMA0oSs9shvnr7f+FQpw58k+XC0WmcCzuONH8n0s0LRsnzI5c36XAVyDjyHot9ZZlimz/
	 SzqO9SaISzo/uNCt4TsGu73PX/RKD65Nci540xwLIHR+jFrpvxovlzURBf0vOdulr7PAN
	 T7t55dJc6xMaz821t8amztd/TjoLo4ifX4hvMB3WfWXgQJsx1OUrcEnVBawrGonIxzPtz
	 nrVpn0Q8lYC7RHCFxLUD/cVd27OwirLBBkZQowt8PH/rA7FJsKiWbW0g7qL7X5lQPsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l33U7WSI;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14EC9606A327
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 17:37:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14EC9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l33U7WSI
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b546061d58so5233450c88.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 09:37:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797442643; x=1798047443; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wPVYiu6DHCBtJ0nibo7SES1OdsW7eekjcgFWcUIxe0U=;
        b=l33U7WSIewEeZ/fRYDwQiphuZIugCVncT5PrcPXLbBlOoabLbfrSxMuevsOxVWqTZY
         uTx/xlWqzGZAKvbXgKrArEwYOAlW+/eiKlfnFjt83tKLmrfnSUmm5017U6Mf9l3OMyqU
         FQ/3TMQ6M/c4YxVELSLNtcEmmAlRjJbt8boFlMc3pp/QU22UGRGAaljdZp+U28a4ySnF
         o5fS0JVI+yw8YfaEi5Oe+6dU5Ws8amn7d/Reaj5cBF8B4NJVyfSB5NDaaGE1HH4Gvj/z
         EMNzlB5k1Yz9BNLCJSmyhkLOTtY74buAgTcKF79TL4R6x80fgC00MJ34sDEtKE6TP70q
         oezw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442643; x=1798047443;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wPVYiu6DHCBtJ0nibo7SES1OdsW7eekjcgFWcUIxe0U=;
        b=hQceA4c5KJ51xXZ9O/iVK7V7cYbUkXiP7i3CEEwU0pze6dyNogoE5wW09DCNTw7UPi
         W0MDRZhXpvVgk0tebICRNjvKFI+N8zpScbEAXDm3/NTf85PUxoibLlleniu78fYEs4BB
         sq/a7SwZgNzZyCFqcuiOs+0R5F2BmuEGNCFzpW47Lr7J4EvBHsjYA9t783iWTuqFh7/F
         WnwzYmsVuNp6zz/UenauRzNszegSs3+98YcIH5iQR2Fdc1nltmyaa97XXUfpSd4stmpB
         x30omD+czsZPwMJUM225NmZevaUGouRM39I1iFOTXQX0UiWrT4g/7Lt25uCBUnnLzR0Z
         4prA==
X-Forwarded-Encrypted: i=1; AL+hErHv1qfq4ClVuwmy7EeEsNQIDz+bRAUUQQQ6W9TuREmfYN6ykGP9xGU24V8a5gezGIWmJvnveoI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHELGC1s7xSBYg7NOnZ2qGrHZem0Ds96kEr+6Qlr1ertn9MTIUH
	yvDSseRj0AxpJdLH/458xLEjysr270hYG/j/3OjIv5vAK26SG64eOpxQ
X-Gm-Gg: AZFdTZc4W5soKH7TU4uu/L36hfhdCaWtPI2763rmGPyXehsIhdCchn56R3+V8RckRYm
	yo4z1BZTA6ydQB5V60uODOPHNrV5GDuhC0Q+yngy7U0pnsO9lhrr/PlvlIngu2Pi1S1kxtG2SVX
	Q2CD0xLUdAKXTTlL4gNADuS7rgpCDKXv3tMd2wn+COrj8Jg51/ZRDr62UejAeQcHDnei3AOLH42
	k4K+/wijuyNmvvWizRrRsVpndaxJF/PkJdFPueJ3o1pXcMC1b8ppzxC5gFg3RHYjwDpwD1R8vMA
	I/v07XBOjeCv/C2T2PJvQiRuTM9TOq77pEcuzs3XggctxANaE8EhKz6FTpHpHqtgoJsYPmptpkT
	ipcFOYhkFZEsPKpaL3vbsBXREo6v4gQW5BMIxi9rFldbxCxyH0b5ojc7TRsKMDBYOXXD+KIxfFy
	1+reBx0CkR4QSafqOqTsx/F3Ec3mTO29WVJF7SMrzHkWsaNUKG04Aliu5mW29XaivJktPSa6jIp
	KKnvYUlOKf9sky0DVGGRM8CGTLyenOCXq6seNOm8d9QV5e4kRQk2/rN64gQre/hGBdnNkpfrIFe
	rpOyEmo7Qydjmj1T/0gCwI30XaW0EwNBXz9yKwbLdVdy0mWMrUCWu+5VDDItsMp9CzTKlMv7gXF
	cBxttFVgzHuBnKrzGFWvIIgOzTNSxiw==
X-Received: by 2002:a05:7023:d21c:10b0:1b7:71dc:8d7c with SMTP id a92af1059eb24-1b8e7ed6bcbmr3166324c88.1.1797442642914;
        Wed, 16 Dec 2026 09:37:22 -0800 (PST)
Received: from LAPTOP-7QFHI5BH.localdomain (p1188144-ipoe.ipoe.ocn.ne.jp. [122.26.33.143])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm12239515c88.1.2026.12.16.09.37.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:37:22 -0800 (PST)
From: Minase Ray <nemu1.2500.o.o@gmail.com>
Subject: [PATCH 0/3] pinctrl: mediatek: mt7981: Fix wm_aice group names
Date: Thu, 17 Dec 2026 02:37:18 +0900
Message-Id: <20261217-mt7981-wm-aice-v1-0-f98ec6b99943@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Nz3dwSc0sLQ93yXN3EzORUXRPzpOS0FAsDy8TkZCWgpoKi1LTMCrC
 B0bEQfnFpUlZqcgnIFKXaWgBQZix1cgAAAA==
X-Change-ID: 20261217-mt7981-wm-aice-47bcfd809acc
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Daniel Golle <daniel@makrotopia.org>, Sean Wang <sean.wang@kernel.org>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Minase Ray <nemu1.2500.o.o@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797442639; l=1053;
 i=nemu1.2500.o.o@gmail.com; s=20261215; h=from:subject:message-id;
 bh=5Ph5XaWLCIm6TYAILaoKBagnyyad6YrnZyYi8y8hoAY=;
 b=/88hVqp3EUEkEuqiVnklsE7VX63+FsZmRYpIw3ZXVw0mDaAtBUMVn8yLIRly3lTEyVHLi5+Fb
 nQsEopaV7bfA9osT5Vja6SakptMDyM2KYm0UG6y1MBiM9Ete+QQDEm4
X-Developer-Key: i=nemu1.2500.o.o@gmail.com; a=ed25519;
 pk=9wd0CUTSeF6wZ8XfZxKudI3ko8o+Fe2XFmlv3pc3Q4M=

The wm_aice1 and wm_aice2 pin groups of MT7981 cannot be used. The
binding and the driver's function list both use names that do not exist.
Fix both, and correct a typo in the pin table of the binding.

Patch 2/3 can be applied independently of the binding patches.

Tested with dt_binding_check and a compile test, not on hardware.
Prepared with the help of Claude Code.

Signed-off-by: Minase Ray <nemu1.2500.o.o@gmail.com>
---
Minase Ray (3):
      dt-bindings: pinctrl: mediatek,mt7981: Fix names of wm_aice groups
      pinctrl: mediatek: mt7981: Fix names of wm_aice groups
      dt-bindings: pinctrl: mediatek,mt7981: Fix pins of wa_aice3 group

 .../devicetree/bindings/pinctrl/mediatek,mt7981-pinctrl.yaml          | 4 ++--
 drivers/pinctrl/mediatek/pinctrl-mt7981.c                             | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)
---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261217-mt7981-wm-aice-47bcfd809acc

Best regards,
--  
Minase Ray <nemu1.2500.o.o@gmail.com>

