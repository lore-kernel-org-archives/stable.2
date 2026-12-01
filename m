Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796092085;
	b=rmZqdwXmXJIH9XU7pKxzGB2i9rKNveGx6wFKzbbCI8ZWw4nDmbcOz54LNkhI9XdJY4f+
	 wgkz6IBNMU4Cpx8gQPhQ+hl+g2i+DSbY7KGFEy5XxYWgiDipJpsYsFbjrPAm8ErYtYRjj
	 EWYj1Ihm0CK1TnqIHgjNmjjVgQYTfXTVqBsmSf5lm27wLqxJUKIf/kJj12RS56AqCGYBa
	 y88Flyr7bwejRGiEdbfW6x9XkJeCvEuE3LPauaunayAWANPnKtipV1al9RpWe07GH2+de
	 DOm+BshQKCTBFhUJXgtb2i/POPvdKIoaWqD7Si1K/9FFJ+fMCHn/foNqMjjD9Qz9AkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796092085;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jTlv/YMFu+a5+Dlrj7VjRUcQz44/u2DRZGGduJa+JCA=;
	b=KizuBP9I5ifrkxJcr9aKbK8MEYwqqTLJnGu1iJ+HpJAhVJ4G37DV5v3Xj9sQEQoVE597
	 ho8diST+RZ3J7XiOBBHjDGfxm4ThuKlIFZpUJROGFo0xw9ucsFb/uvDJ5g3sFirqbeCfE
	 KDGFd2BFrLH4ncbWqYlw87ft/D3bmFYdlr3VVPDZqISYuqoW9q49c5PDADTwar2kqhraZ
	 5ZOZMDPhPW4yFkmeti7HKzIExNwfsptSNsnGsl5JRSXGCZ7PIeBg8oSd82HDYdjCipzIT
	 vwHuez7tk0SxAxLUwumw06xk52gsO5ockH5k6Z2SW12dWjNqnlE0RapbCrw4h1I2SRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uKLAGlQG;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5631E606A31A
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 02:28:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5631E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uKLAGlQG
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-385d8a00598so19438186eec.1
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 18:28:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796092084; x=1796696884; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jTlv/YMFu+a5+Dlrj7VjRUcQz44/u2DRZGGduJa+JCA=;
        b=uKLAGlQG843Gr5H651EF7/uO+MfLEUrpyQPCQwFbtv4fjMqdI8fLTvm9/CARYd0b8O
         enHETcpX8y4/3dCeTQKJrhzJ64GEvjtFey6xgfL1gi89+dMWdkGrXdtKB9kI9YKHYd9S
         yOtLYRAlZHvaYyjkglM840P+LGHEjsB+1EP29Y17cxlQZQ7wNO0lX8/dls6rL5m5AjhS
         TtOA/gW00exGbZUbq0LCscGPlqAJ4HHSUwBh9JxH4zIzXgCrP683LIIunDmM04Yqwo/p
         AAJdZfz7x5lfFZIitt5VzCxarWOIKvQzr21Ul/WGUpKmEIMaqCgeqY9h6aC6VZWhkrrk
         BXrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092084; x=1796696884;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jTlv/YMFu+a5+Dlrj7VjRUcQz44/u2DRZGGduJa+JCA=;
        b=0Eb1RxVsqm/UpN74F4b3gVJs7v07/3g7PfRkQAolpkRCHR4Sw4j8BrI6ZzF9e+vcvg
         RgU2thNum2DjBUIQR4c7pW1FwoY5Ep6bW6eABXSHDrIOvbWoMxBKOPxwzrGM0clfC+PF
         88NEYAQYQ6u7QFn4Nl6nBvvcrCxywX5Agxx0ATcQ60fKXJIpIIPMvzq5Qr99lk9/Ukc3
         8UzLxwBZ1wM9jfkdJQImZiKEUxNLKKI1VjfjBSZwkTARJzDrQbcHIXG+0cSh5o+H+DRe
         U9SR7TO/SYDDGmi3cjiBOreD8UNIRrv04vTW2NFWYprzNYVV+8xZvATLfj5CslZXc0ci
         AEtw==
X-Gm-Message-State: APuU4Z9WTxQPeTYlERg1I7TZ2dxsXlrUC73t0AxEo4CPUuXYHSIs8y1P
	SJHN1KMbgoVy3wkwN1Z6zvpVvI8PSp6cqYS4xFg8//xQv3uEY6tPQHys/hoQiA==
X-Gm-Gg: AZFdTZeaBUE9baAOEtPLteuzlsosAbZeikXIUhHDou6CWxP+ou1Gz0MAkk8qrB5X0q1
	SDaLRw1zDi4yalgyl7osf2apApxgOFrvZvz2rzSsb+fkS6WM5/dd609xNtVVEuxJ1gTUqEnTFIR
	YjegoaZRWd1pzMHJ/A7TpsPlSwGfTcC6CsZxrV8o+ccWv3/yjJdJiGCC/CdLKXhzXK7zhCMK1rR
	bDDPWFfEx65cXyTsjwz9EEOHYFrkMlJQ0HDjX0vintnVvdsul8QY4HNk9i1Kbc9S6GssAivlCmA
	p1L4Ql17C8LPIzpFatJ2tWD4ElT3vp/EHhflWIfGMO4XeVa3QYwafka+cp6lx7EadufihQON+ka
	KpWoo53u/tihtCENuvKdS+bzvDezKyOJJ0veSDS8z8bUbcttWoUhDrywV1WN2AVmEwWHrAnfwxU
	/ydIecDDen7618KxIKn9cTax2EbomNPiqfSP/pJBhC+07x6g9tbKsfgfCQKWqxUdrw+1LAjtcbY
	1nnWx4j3/uWbAB45LHbGhnx2CLIdXTY4AqM5zfsZ3lxqPywezYPAoHmm3wU/mm7nU3YhjDPLxTS
	XPF5gq0LjkFVSdF0da2emh8OkroyQotuovzdp2/RFWfT4rk=
X-Received: by 2002:a05:693c:8843:b0:386:b429:fe0 with SMTP id 5a478bee46e88-386b429175cmr23296266eec.16.1796092084417;
        Mon, 30 Nov 2026 18:28:04 -0800 (PST)
Received: from henryzhang62-XPS-15-9500.. ([24.7.106.8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385d2b93dd9sm116478427eec.24.2026.11.30.18.28.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:28:04 -0800 (PST)
From: Henry Zhang <henryzhang62@gmail.com>
To: stable@vger.kernel.org
Cc: Henry Zhang <henryzhang62@gmail.com>,
	greg@kroah.com,
	jjohnson@kernel.org,
	quic_lingbok@quicinc.com,
	linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org
Subject: [PATCH 6.1.y 0/2] wifi: ath11k: fix ack and average signal strength
Date: Mon, 30 Nov 2026 18:27:57 -0800
Message-Id: <cover.1795996801.git.henryzhang62@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <2026112814-habitable-falsify-b2ab@gregkh>
References: <2026112814-habitable-falsify-b2ab@gregkh>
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

Backports of two ath11k fixes from mainline (v6.11), as requested in:
https://lore.kernel.org/stable/2026112814-habitable-falsify-b2ab@gregkh/

  94f228ac4f5b ("wifi: ath11k: fix ack signal strength calculation")
  aadeee47e9d7 ("wifi: ath11k: modify the calculation of the average
                 signal strength in station mode")

On firmware that reports signal in dBm, 6.1.y adds the noise floor to an
unsigned ack signal and to the average signal, so "iw station dump"
reports incorrect values, including impossible positive values.

aadeee47e9d7 applies as-is. The 94f228ac4f5b backport omits the
dp_tx.h Copyright-line change, which does not apply to 6.1.y; its code
changes are identical to upstream.

Testing:

- A full x86_64 kernel and modules build on top of v6.1.193 completed
  with CONFIG_ATH11K=m and CONFIG_ATH11K_PCI=m. Separate W=1 ath11k
  builds before and after the series completed without warnings or
  errors.
- Runtime-tested the same code changes on a QCA6390 (hw2.0,
  fw 0x101c06cc) with Ubuntu 6.8.0-149. The stock and patched ath11k
  modules were built from the same Ubuntu source. The stock module's
  srcversion matched the installed running module, and the patched
  module's srcversion matched the module loaded at boot.
- The affected calculations and field declarations in that Ubuntu
  source match 6.1.y; surrounding source differences do not affect the
  patched code. I have not booted a 6.1.y kernel.

Representative station dumps from separate boots, using the same AP
and frequency:

  station dump              stock           with the two commits
  signal                    -63 dBm         -63 dBm
  signal avg                 98 dBm         -61 dBm
  last ack signal           102 dBm         -60 dBm
  avg ack signal            -97 dBm         -60 dBm

  (Beacon signal average was -57 dBm in both boots. Both boots also
   completed 60 gateway pings with no packet loss.)

Lingbo Kong (2):
  wifi: ath11k: fix ack signal strength calculation
  wifi: ath11k: modify the calculation of the average signal strength in
    station mode

 drivers/net/wireless/ath/ath11k/dp_tx.c  | 16 ++++++++++++----
 drivers/net/wireless/ath/ath11k/dp_tx.h  |  2 +-
 drivers/net/wireless/ath/ath11k/hal_tx.h |  4 ++--
 drivers/net/wireless/ath/ath11k/mac.c    |  7 +++++--
 4 files changed, 20 insertions(+), 9 deletions(-)

-- 
2.34.1

