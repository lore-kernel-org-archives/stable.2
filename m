Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970129;
	b=jgiZtQMuxdE2JB+HnHQ+mfF8+/cQV2Lf5SJFLDYWpQ53RmSo/StrMvYVjGmfQjQVvNk9
	 AKukJiOEl+NH/4gPMK9iuh75ke5+Y7rJtw9RdebIc0x9knIKbuD4t6LfsdipU22eiQs2U
	 5EuP3aRc399/zxGxn6ahYQWw5421qEwLb+YhkuGlzUwYsKqCBXtkoqPBXBlMAe+nKjJX1
	 /HNsdy/bifvnscFt1Y9ddiHGDRskuuk7f6NVKr4obIExepvWaWZvoIlNz9eATWjlD2kj8
	 6VpqswZu7vpmtPOthbnJg0LtgP1q5OEFA42lbIqNSSZ7yDyN+pGd+lepRH1+8cCibUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=4jdVGeBu/xR5Ds3xha2IyuuFgL+u0U1+r/ltA4tbvH8=;
	b=tPdaAJup1GUmV8Qc6OMxu3jT7fGSaLkdSOQdLOjGOPXdZ13M2Zgwqquy0TOfsuEMsFlp
	 7ite73Xa/2jO/WMGK9GZa2N3ICyzZv9S9i2C4cNept1HBd5vXkk+ahcxEeRtgMcCRIyQA
	 2wrqrkeYe9PIairfZJAPRNMxEMnI+LGywD7KtCmFdwV5hGcTMtiA5qsjcVKEFzliETnMI
	 cy/8M8nKgPHzrEEBLPqoBtaBUmzfUqXeDJjpxC1yT4N31fle0c1TC+VALAqPzFy50P/Xy
	 1AuwbjN/XS3cz3Cp1IeGXfyii9ZS/cSzgE+kxS6zCGKeVrrVuOsLXB8DYRCrNQZiQsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=eKrWhRcL;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EC5B606A336
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 20:08:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EC5B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=eKrWhRcL
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c559930c761so149800166b.2
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 12:08:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797970127; x=1798574927; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4jdVGeBu/xR5Ds3xha2IyuuFgL+u0U1+r/ltA4tbvH8=;
        b=eKrWhRcL3+1tCbEQ0trI3XQUkvjvxgs0yW21UjSHSDr4okZSI6vi49RGRS5sw9QvAu
         XFX2OWps+uAWoNHvupf2R2OkPOfiUGV7gmmFcd7Ea+XoL7tDopgxlWyqMm6W2NpHJo3f
         tyDy9BHamGCYki0gjr1aeDSP7bHIN4mOl8lTlFtLV/BHiaRYb+1pEj98UhN7xtiZODgD
         xHLsPoS+bLuc82Wj18lnVqH/vjGgFndGIHLNQV3TUeEqGNPPRuZS2fEB6IF7XO27HSzu
         vp2R+DXkX3pPfXeCSRyMTjlNGlsPKbz8GkrtiEoQ/z0QZVaW4z2+CUsXDF+Ct7W7p+PU
         fzVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970127; x=1798574927;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4jdVGeBu/xR5Ds3xha2IyuuFgL+u0U1+r/ltA4tbvH8=;
        b=QcgLuhjTHeYxeWAEckiyOgwiQwIiuLu9ArcLSq9UJbwKYFQgyYw9Ww4QnSuGqcH1bj
         QZNRJimTZykusljf2Aji+fc4+fr6IPSVSGqsTZNUJEiTEn9vhj/NS24z3kku0PvPbBKV
         k31jqHLcRTgdPROxzVvemxjbolPOeZCr93KmclHONqkwq7RKfVD+flqnV8XUntFim6uq
         9C/JDYirQn2jL0H4O7NyUnXKRg+8nVlQxfKsf/nahc2j5p4ocPfBQEuRLMMxyNGNh2pt
         /PY9EB3/mKQMbOoRThwY650zLmc7a3B0rnn3JbHdpS67JvZj7DMO3mwpPrapJGgEJfnN
         XZQA==
X-Forwarded-Encrypted: i=1; AL+hErHxBn8OsZIFawHcgwKlbN8vHOHNA4MVKHxa8XZcvaxWrKYiBFuLbeKz+a6fmSN1xx7HYvJlshA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTc7BEq9ugvUYuyrTlCvHZmKgFiIV7h68a+d2MUxwMrwgvk0wH
	n3bgXiyeQ8qHXObPhS6Wg1Drxvz9eotf494FR2MohVLyywpvkiB9J6W3riPkU9vmlpE=
X-Gm-Gg: AZFdTZelZZtyJ0CgRTbrR9NhazPVDotLeJXybCPToHW0ShinC3OrMuZzajoWWA5fE4G
	77b2eM5ppOOuSN2GCyKOGnTtsuUyrfTnJ9Ss72yukEXxCW4RdsgN14s3+Rluo1BT3uTSCfujrOM
	zx9bKfslYzGlO0YGfDrw4sH1jkIdC75pwce8IVttrVcLXIYqM5euvK2iZ0mCAc2q1AEEYaRPigC
	83l9YaY5hHnALZs8+0JFiDlg4m0zCFWoLTaiuVcAzcvqKKFMXuj18uOUogP/hBd4lmE0vqtxA5u
	J7WLewA5b2oJkt8PrOdRmX5ghrP5u+pYl4KqaL4L9EF8sVZkcry+N4ZP1vxGU+aJ6LjkXdrCU2c
	fBcrOLTz33unH4EtNGzMal3KtkXumN3GKggQvGgdxg3ELIjTi6jDOLOxYLJW3qm3RpW2K3Nnure
	Wzah+0Mb+t+iQ/rA6Ni5wwFqels0I9g2nvOzdWBvaJOIhQphLVlqSHsStwTOkwR52FiFkDFbAA2
	nXbIwwQgXeJvLtUH4/6l44gtQYXF/zgFU0Gvsl7DkPZxn63+gUfMS7neaWLdQg/otXnFWv3wjfM
	I6+RxjVTgbiW/sZGH2eMwrJT94/is5bCT9k/Dv8s1wFP7DRylNALtP+UV16fYeBt0YVEJnU8mop
	2wO6KNNehcmjCy/qen5+OIiLM53kARTG/zUNuSiM=
X-Received: by 2002:a17:907:3e99:b0:c2e:6a4f:a88b with SMTP id a640c23a62f3a-c59ea4cd657mr225601466b.0.1797970127474;
        Tue, 22 Dec 2026 12:08:47 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a632b6bsm273808266b.51.2026.12.22.12.08.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:08:47 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH 0/4] phy: phy-google-usb: fix module ownership and runtime
 PM lifecycle
Date: Tue, 22 Dec 2026 20:08:42 +0000
Message-Id: <20261222-lga-usbphy-rpm-v1-0-e94f1ea817d5@linaro.org>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAMrYKmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyMj3Zz0RN3S4qSCjErdooJcXXNLI9OUVEsjC4NEcyWgpoKi1LTMCrC
 B0bEQfnFpUlZqcgnIFKXaWgCloDzUcgAAAA==
X-Change-ID: 20261222-lga-usbphy-rpm-7925de9280a7
To: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, RD Babiera <rdbabiera@google.com>, 
 Neill Kapron <nkapron@google.com>, Naveen Kumar <mnkumar@google.com>, 
 Joy Chakraborty <joychakr@google.com>, Roy Luo <royluo@google.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-kernel@lists.infradead.org, google-soc@lists.linux.dev, 
 linux-phy@lists.infradead.org, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, linux-samsung-soc@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2

Hi,

This series fixes four lifecycle bugs in the Google Tensor USB PHY
driver:

- UAF on module unload
- UAF on PHY probe-failure
- ensure PHY runtime PM works regardless of fw_devlink settings,
  runtime PM status matches the powered-on PM domain from probe attach,
  and clocks and resets are released only after devres destroys the
  child PHYs
- ensure gphy->dev cannot runtime-suspend while the PHYs remain
  initialized

Cheers,
Andre'

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
André Draszik (4):
      phy: phy-google-usb: fix UAF on module unload
      phy: phy-google-usb: fix UAF on probe failure
      phy: phy-google-usb: fix runtime PM enable order
      phy: phy-google-usb: fix premature runtime suspend

 drivers/phy/phy-google-usb.c | 78 +++++++++++++++++++++++++++++---------------
 1 file changed, 51 insertions(+), 27 deletions(-)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261222-lga-usbphy-rpm-7925de9280a7

Best regards,
--  
André Draszik <andre.draszik@linaro.org>

