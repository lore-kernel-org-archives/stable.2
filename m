Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796037954;
	b=rKnKK8vajbKGOg/kUYSHi7ogKT0n1y2uby3fxzMGg0di0HnQjU0xsvJl1JSn83pWimyU
	 zIy9Bw3HfSoIIULrJuIuF3wwm0HsQDZQVZ9mUw0jx8MU0zNcM/m+t6QNt5jXacoqJfGKU
	 d/OyFfJcdnWRdw5RB9rcRV1wY+GaaokT0nSJtpFVh4dr/Lq9yjDuFDF0WNCkkTr9cTtyX
	 hGtM2FaVV7tBwQHLgPmB8DFG1lWaGSj9yXfOVYn/eAlOlsP+pA1L7a0apeM51YqL0weqt
	 Y+0pWsjenm1b5AvsIeNB3ea9ks/bikxewZydQzmw0PUcCCj4W4pIxn3Ldu4vRADYbjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer;
	bh=+Z9Auh3RR3ROdeW3miT3X0zUbZF5jOivKDolHNhsGi4=;
	b=fBwPxV8oAoW4qwvuFV59oUuDWoPykIx3eihVKObCRFsw8/cZngwp2NyEnYTU5FUXPg3e
	 xLs9GnO0JG8Db8VE549s+hs2DVWSxyKQveiBWml8iuSUGya/RDMUJiFy1PZdYVdg9hUtc
	 XAyOHKpsR8jpM9DkE4D8cLQHVtsqK8xz2w871tQgpq9yhvCI+TBMIYJxIbzcri5+r1/uW
	 KSCSBFyhTj777J1L+dgmd6PZPOJUOBFYdOlIAOEmRC+fA/Kt/eMenyn7z5by4mT3IGjn/
	 RqGyCxXRvFWVuLDVuESIYGr3FKAhCNwyPhBXkk6AvdZ4pjcA4svD0IivQReWtfdAvSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gi6V5eWa;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88793606A332
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 11:25:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88793606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gi6V5eWa
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b421e8d111so6676521a91.3
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 03:25:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796037953; x=1796642753; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+Z9Auh3RR3ROdeW3miT3X0zUbZF5jOivKDolHNhsGi4=;
        b=Gi6V5eWalttylgy0p/V1z3Ckr7NSVyqtCri1RzWBLpDIYmL7gqFl89dBvcdWRi/2Fv
         Y3H64MtMJVLkAG59EWToGacXfK1y+2ZAPJrxx31qSD5IT3zlfWb3Nt0B+9fiNKEhxQip
         C9XB/weLmjahFMl5EcXmaGGqC9YFMDq//+lRuhNSYSEUDpCU5VHl/Py/Bwn5bHqbHEjd
         trIe1h2BmwEc+HKih0d5DA34Ita/NSdbGTMqsRDo0gptlBCn2TL9HKeGKq37pwYUT1O4
         0A5KIz/w+e/IfNC5xDgtBM/OYQwx5a7X6u+mS+EaymExml3qpL4l6c9cBLLClO2itCU8
         GcdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796037953; x=1796642753;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+Z9Auh3RR3ROdeW3miT3X0zUbZF5jOivKDolHNhsGi4=;
        b=feOmVpprrNgYDOcLqBSmRk5fTu+X8bzmr6i/vjicTKpwBeefB8D0iV56cJYB17KyKC
         w0fwc53sjGpCwS5EKP4dFRkoZuKBsnO0mRJyqCgLqZEZDRCTZP/Owr+0XEM6LszqOfkS
         bDTW+GMEoCrMVXnW1YNkEz5RnAwSA8/6pGgVzbAUvQreQ2togoeEMmZZHLMsK6xW5FFA
         pb/JACm06hrJV4RfZ/md5y8o6uoiAOJMxfixHAsLmjGDqKkWH/etGdhf/wFKwpBzobH8
         7Jasrcyq7y7tO+F2NM2pSwqKTMAGtZTQPUEMqT39YLSpTfP+lUxKrZvDTN/GQ1aFnCfm
         VxDw==
X-Forwarded-Encrypted: i=1; AL+hErGreJfPizNsbHFRBA9EKfJm6V5aPX/pn0Nr7exXiHZfqprhJ1VPKceI8qfbZx/aqTJxSCzQ95s=@vger.kernel.org
X-Gm-Message-State: APuU4Z8I/LAsUEegs7ijzCVrDfnrfQKE81di4SaOL8OIU5b3xR0O8VrN
	npnsBNQPFsB+L47oMYoJvSAsl3/RQdqOB+FQxqIyp/4eTT+i7sPsJ7gI
X-Gm-Gg: AZFdTZczoMaouux2Q6oG51asF45DGmIx4HFHuzU+9Qskp5vF/oNF/7lZzeXzrSjpwRb
	VfqdPIzY86bICWzkd/jkG+RGZkwEpphU5d4dP3+7vS9QpCIt5wZn9Peag6X65SCYKG8OXwsGMzX
	CcDj2MI12L2jlxWK5K3oLIUhq/6QY5CW1/ALByPhdxS24b9Tu9NVjcg7PDJvVrTQsgs4Dfa3HWH
	TEx3wBXgDoVHXKGCTvy4T0jXlenfVwpyv5Inm05NNK4FRjwOvfMPBUPDcVYCZN3s9eMcVH5Xfy+
	oAxXx7ndOyWgd/0Wn4m2m8czg7OnIY0RCVF9u5xm85Xn2h5QQdy3h8J/L8NMVjz9vSD+RYes+2W
	I2D5fBnEGOeUQFfr57xbPYeP23T8gKENHLNAhxeLFV1WsDxMUE2JaQn1iqyivlHyE2cOikTcc6i
	M2c1xiRAXug301NdqDr0NmDXR22AilUhEm2uim9QgSfBVP/Sa6wzU0tC31AQXPQlJqmIgTxUfnj
	e3YbesIIcpK5z8SiQm6yWGUwEVnJodfOZd1EAbVT9Qv66gLQsCwNszdcjJgKkE6zBHP5NNUq1L4
	XFAsEWE+NOo6y8amOG8g1Zug4svLL/Q=
X-Received: by 2002:a17:90a:d2cf:b0:3b0:9781:ee8b with SMTP id 98e67ed59e1d1-3b41c9e46b9mr33913954a91.26.1796037952715;
        Mon, 30 Nov 2026 03:25:52 -0800 (PST)
Received: from [127.0.1.1] ([150.117.174.129])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b217a5bsm25503535a91.0.2026.11.30.03.25.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:25:52 -0800 (PST)
From: Gary Wang <is0124@gmail.com>
Subject: [PATCH v5 0/5] upboard pinctrl support for device id INTC1055 &
 INTC1057 & INTC105E
Date: Mon, 30 Nov 2026 19:25:33 +0800
Message-Id: <20261130-upboard-pinctrl-add-intc1057-intc105e-support-v5-0-2ca1440b4e5c@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAC1dDWsC/5XNy2rDMBCF4VcJWneKNLo6q75H6ULWJREklpAc0
 xL87lUCAZOdd3Nm8f130kJNoZHj4U5qWFJLeepDfhyIO9vpFCD5vglSVIyhgFsZs60eSprcXC9
 gvYc0zY5RqV9HgHYrJdcZgtGjoIFxJQXpZqkhpt9n7/un73Nqc65/z/zCHt9Xie8sLQwQInJEO
 zBllP86XW26fLp8JY/Sgltd7tURKDhD9RBNlGqI7zrf6mqvzrtumOfSDaNFod51sdXNXl10neJ
 ANYuCaS+3+rqu/x4gwz4EAgAA
To: Andy Shevchenko <andy@kernel.org>, Linus Walleij <linusw@kernel.org>, 
 Thomas Richard <thomas.richard@bootlin.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Daniele Cleri <danielecleri@aaeon.eu>, 
 JunYingLai <junyinglai@aaeon.com.tw>, Louis Chen <louischen@aaeon.com.tw>, 
 BillyChou <BillyChou@aaeon.com.tw>, linux-gpio@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Gary Wang <is0124@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.13.0

Add support for "UP Xtreme ARL","UP Xtreme i14","UP Squared Pro 7000",
"UP Squared i12","UP 7000" and missing groups and functions data for 
INTC1055 & INTC1057 & INTC105E.

Fix pinmux-select set CPLD GPIO OUT not function mode for I2C pins
on the AANT0F04.

There are no compile-time dependencies for each file, all pin groups 
functions data will forward to set default when pinctrl upboard probe.
It shows an error when run-time dependencies are not mapping to right
groups and functions.

The pinctrl-upboard is provide additional driving power and pin mux 
function through native SOC pins->FPGA/CPLD->hat pins for flexible board
level applications. it's probe from ACPI device id AANT0F01 & AANT0F04.

Signed-off-by: Gary Wang <is0124@gmail.com>
---
Changes in v5:
- Update the fix patch to use `if` statements for improved readability.
- Link to v4: https://lore.kernel.org/r/20261128-upboard-pinctrl-add-intc1057-intc105e-support-v4-0-029071f417d5@gmail.com

Changes in v4:
- Add an index for ish_uart.
- Update the fix patch using a better approach.
- Link to v3: https://lore.kernel.org/r/20261126-upboard-pinctrl-add-intc1057-intc105e-support-v3-0-81d35c9ba246@gmail.com

Changes in v3:
- Update detailed description in the cover letter.
- Update fixes patch detailed commit messgae.
- Correct the I2C group mapping names for the UP Squared Pro 7000.
- Link to v2: https://lore.kernel.org/r/20261125-upboard-pinctrl-add-intc1057-intc105e-support-v2-0-c8079f8f569f@gmail.com

Changes in v2:
- Add missing SoB.
- Fix CPLD I2C pinmux-select by good method and update commit message.
- Link to v1: https://lore.kernel.org/r/20261123-upboard-pinctrl-add-intc1057-intc105e-support-v1-2-f2322a91686d@gmail.com

---
Gary Wang (5):
      pinctrl: tigerlake: add ish_uart0 groups and functions for INTC1055
      pinctrl: alderlake: add some groups and functions for INTC1057
      pinctrl: meteorlake: add some groups and functions for INTC105E
      pinctrl: upboard: fix I2C pinmux-select set CPLD GPIO OUT not function mode
      pinctrl: upboard: add device id INTC1055 & INTC1057 & INTC105E based UP boards support

 drivers/pinctrl/intel/pinctrl-alderlake.c  |  40 +++++++++++
 drivers/pinctrl/intel/pinctrl-meteorlake.c |  32 +++++++++
 drivers/pinctrl/intel/pinctrl-tigerlake.c  |   4 ++
 drivers/pinctrl/pinctrl-upboard.c          | 111 ++++++++++++++++++++++++++---
 4 files changed, 179 insertions(+), 8 deletions(-)
---
base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb
change-id: 20261124-upboard-pinctrl-add-intc1057-intc105e-support-e87b40e13654

Best regards,
-- 
Gary Wang <is0124@gmail.com>

