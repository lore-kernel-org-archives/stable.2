Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360526;
	b=NM9cV/6pbTfppQqc5umpAxVLx7bO1vhlsbB7JiknAQyI8Mpa0EWtEwNdPRdGgIUsnwLJ
	 rQzzcIN41M7SFJWrBs7BJLF0s7iXkQMI+6KgEtoaIQjz5oyeqMwzh8gj/kcpzQtEnIRHH
	 wzGha7b7SqiegM0zCwomY6BKRWnUzIjyJO7MlZNhY1QvzvdYVsXuTTvfijarv9nJZXg5K
	 i089rFDOXZsxNmKFKGvWWcXqTtAk+RnidJ+bizGPotmVSfcVEhpKhvlxrHETMJebrLWac
	 /856t+tb/ejPHvFjn1uo+ObfSs2L7VIYahaZZigFeMI0yKrEY/C/+EIxJYPHT++5g3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dJ/KV1Dn19U5oKLF/Je6xcU1ndvq10UK/1LwUi3lQhk=;
	b=dciHOIPi8OaXp42xfQYMYh51sANn+wWRaAQxxrXk1Erykf65f8o2IDzcgX9bH3ME+VS0
	 QRHv5i2gRBLofNgFFv5iM9PKAazAx9hSzLj/dzamLfK1XRw1FnebCpKFRSoE4dVC/CAeB
	 rUmMBrN3FozYczY1X6q7iigzK19WmtX+jAxENT3PcYjvZLIqjMSLjh6REgJhGsp3X0XIC
	 qcTU0C/7phwUVfnG7gP0o7XuUEtPff4ECYCkm+KgMx0ZWTuy0c4zOfSmTZmc8ZJQ37FV8
	 PgPsoJldWg9V12DmEzYshVOPlfzMPV5pVMCPc9+dElCSWpX7NlvEgw3pNCOEeuQQWpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qG4XMMX4;
	arc=none smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA9DC606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 18:48:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA9DC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qG4XMMX4
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3b02c6ae58cso11543841fa.2
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 10:48:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797360524; x=1797965324; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dJ/KV1Dn19U5oKLF/Je6xcU1ndvq10UK/1LwUi3lQhk=;
        b=qG4XMMX4Gdch6NzII0gANTUkpji6ybM6g+5x6GTxzU3AEq6gzmrb4md0yk9vnsWbSq
         WqoYBfD26p2eeE2a+2VTk+t2JMiuDc9Zh/gyxULm+rNsWK14b78S4SN9wBFcHolx3GZk
         CnMzhkzsP1E1oPgr/RE87+iRm0D8Mi0Y3B+TiCbKkPcrlb7J9fJ0YXB9+blF7wkNt7c9
         8+syiLdzM1Ig+tjG9fW6YWJiPSIIrq8AcrH7h2sHSXM+zeJJ6t1umbQ7Eux7Dx0bamAn
         LZiVK8i0/XMEYt9SVAXYaPqPutCCZYk7aigbWrZIvu84oACUMI8Bn8XN355ZWwIiQHUz
         Gifg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360524; x=1797965324;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dJ/KV1Dn19U5oKLF/Je6xcU1ndvq10UK/1LwUi3lQhk=;
        b=LBaSNTL4dbUbAY28dWI+itl9nYQbuEi/VHEmz93hjV0xerJDscyNIvYspax/cfqKBy
         BTuJaFmxBtkcBQNNfjwBKfIsQHVvbIxQuVLFOX7D+MivcEL4Bszi2qfTsSFFPhO7+Icz
         nNTAaJbHuq2A0AissM+9iWjvXMJDZOpCZeMDJmnd/OMmam1XIzsuF4PWx2kP8sdGpLX7
         FmAQ2YBSwxtUHOycA3Vhh5NJBwmWNoIYvIrXv1mTLKtr1ahjoYxN64E2raiZdS1v6BLO
         I3ReoKxCAmAdJyXK+NdxjDQfhALUvOhSvSkCy3EYg6icH5z4ZxFowIkzkBoaNkoR3dpH
         rFvw==
X-Gm-Message-State: AB4q+uF+HqjQJQIKjTN/WUReNEQfJxCb/EOnzKXo109lIOF56TP+LawC
	lzG4XhWpIHZygKiSWXl9wve/nTZIfbztQdz10J2Os/I4gO1Ng+ONqmVDoFKraA==
X-Gm-Gg: AZFdTZfMv/vOWtDLyij3ey1ymspidBPh2cIifYjDe1f1V4t1h5jr8CzlkzLdq5tBQUX
	Ummh6I0bBH2nvnPogVE2w6jj868ZDp8iAP+YlcoRgd6vVy07a9HCW8h9CobVtMsHMZK3FmOp273
	LKp+IVPqVBG/4C7r1sUhsh6wHjgj2bO67AincrtoskI/V0fFLp+PsBopEdvQNYE1fEM+jaZAxcx
	itj3KTmXbh4UJ9QIAyQW0vAo30YqKDq4X7qIKWy5CcofnB/YomXBgYpXjPlyvTkAAP1+20YzEzY
	g9Fbr0m+TL6jQts7RPWInnnGooeDWAtEmMDVmlkUvGyq//PHQLV2DAoi1KiEiPkIn/A3MZPMgsk
	jjoJKgBs2iBnOn0Hd7j26Clz4Td11thXc+Bd5HqAz+Ta0lfRWWBoTUJktCXTDoCu9Za3fNn9GsQ
	R6AI8FhxL7GQ1Jx1FzOgzPA2l83locEQZW2wsJB29WyAvLamDZ4eSaR119RjFDpg+XV7A6f0n4H
	ir56ADTQhquzM+2vuZ5B7Z740o1a+oQjTkVAKYtRgTSZGfmvhEn3ctwmwTHrObTDxvZpLysektm
	MXQkPZwTj8/EVZT0KUmc+V9ToXKlRjXs4psZAxXf5OpBPABVTGFCyWPH4Dta9J9Ty2ze5txnzQH
	uvW7l7mqMsuiigzhuV8dFmwTp
X-Received: by 2002:a05:6512:64a2:b0:5c1:56f2:fdb0 with SMTP id 2adb3069b0e04-5c54bee2a91mr25385e87.34.1797360523893;
        Tue, 15 Dec 2026 10:48:43 -0800 (PST)
Received: from Thor.lan (nb6bp2luucgh1ubvhqb-1.v6.elisa-laajakaista.fi. [2001:99a:a58:9b00:9119:221d:45f0:de83])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm642223e87.70.2026.12.15.10.48.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:48:42 -0800 (PST)
From: "Maxin B. John" <maxin.john@gmail.com>
To: stable@vger.kernel.org
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 6.12.y] gpiolib: fix kfree() of an error pointer in for_each_hwgpio_in_range()
Date: Tue, 15 Dec 2026 20:48:41 +0200
Message-ID: <20261215184841.180662-1-maxin.john@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <2026121519-whimsical-buffalo-e63a@gregkh>
References: <2026121519-whimsical-buffalo-e63a@gregkh>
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

commit 78fe71a32cce ("gpiolib: fix kfree() of an error pointer in
for_each_hwgpio_in_range()") upstream.

gpiochip_dup_line_label() returns ERR_PTR(-ENOMEM) when kstrdup() fails
to allocate memory for a line label.

In for_each_hwgpio_in_range(), the loop increment unconditionally passes
_label to kfree(). When an allocation fails, _label holds an error
pointer, resulting in a crash as the iterator advances. Because
for_each_hwgpio() and for_each_requested_gpio*() are both implemented on
top of this helper, callers of both macro families are affected.

This was reproduced by forcing the kstrdup() to fail with CONFIG_FAILSLAB
while a pinctrl driver using for_each_hwgpio() dumped its GPIO lines.

Commit dae739137441 ("gpiolib: don't report -ENOMEM for a requested line
without a label") fixed the case where unlabelled lines returned an error
pointer, but a genuine kstrdup() failure under memory pressure can still
return -ENOMEM.

Don't pass an error pointer to kfree() in the loop increment.

[Backport note: 6.12 does not have for_each_hwgpio_in_range(), which was
 introduced in v6.15 by commit 8893516000b2 ("gpiolib: Deduplicate some
 code in for_each_requested_gpio_in_range()"). Apply the same IS_ERR()
 guard directly to the two open-coded iterators in this tree:
 for_each_hwgpio() and for_each_requested_gpio_in_range(). ]

Fixes: 6fd9c9933475 ("gpiolib: use gpiochip_dup_line_label() in for_each helpers")
Cc: stable@vger.kernel.org # v6.8+
Signed-off-by: Maxin B. John <maxin.john@gmail.com>
Link: https://patch.msgid.link/20261206192201.389134-1-maxin.john@gmail.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 include/linux/gpio/driver.h | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/include/linux/gpio/driver.h b/include/linux/gpio/driver.h
index 22a4857c8751..012d8cbbeb7a 100644
--- a/include/linux/gpio/driver.h
+++ b/include/linux/gpio/driver.h
@@ -570,7 +570,8 @@ DEFINE_CLASS(_gpiochip_for_each_data,
 #define for_each_hwgpio(_chip, _i, _label) \
 	for (CLASS(_gpiochip_for_each_data, _data)(&_label, &_i); \
 	     *_data.i < _chip->ngpio; \
-	     (*_data.i)++, kfree(*(_data.label)), *_data.label = NULL) \
+	     (*_data.i)++, kfree(IS_ERR(*(_data.label)) ? NULL : *(_data.label)), \
+	     *_data.label = NULL) \
 		if (IS_ERR(*_data.label = \
 			gpiochip_dup_line_label(_chip, *_data.i))) {} \
 		else
@@ -586,7 +587,9 @@ DEFINE_CLASS(_gpiochip_for_each_data,
 #define for_each_requested_gpio_in_range(_chip, _i, _base, _size, _label)		\
 	for (CLASS(_gpiochip_for_each_data, _data)(&_label, &_i);			\
 	     *_data.i < _size;								\
-	     (*_data.i)++, kfree(*(_data.label)), *_data.label = NULL)			\
+	     (*_data.i)++,								\
+	     kfree(IS_ERR(*(_data.label)) ? NULL : *(_data.label)),			\
+	     *_data.label = NULL)							\
 		if ((*_data.label =							\
 			gpiochip_dup_line_label(_chip, _base + *_data.i)) == NULL) {}	\
 		else if (IS_ERR(*_data.label)) {}					\
-- 
2.47.3

