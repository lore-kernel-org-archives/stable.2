Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796324283;
	b=kC7RXN1jkPhCzp/JDSsFsCrgdrqyy+Z24c9f/lhZpZ5RSZv282RhY0oAqrKCZvrwZK/T
	 h4eD9cyixfSlZ1Pblt2j52ZxCOu+8jCL2BhsGPVya4iYfuYa+WX0Bi/fZ5J9gcHq4Y1PJ
	 HhHkK7dk2LQK1eR34KHwRdmdVwueqRWFfilWLBLWimzSJc06a+Ciads3JE5RGUiKOZ3Dj
	 ET1mPaJbJv0nAx6bQsrPFjUDAUgnnwJtLGwv62Oz231F3okOTHBuPpTvNlYfqSOkkleMf
	 N6Pycv+KC10QGRuV7p0WwwhHG0HK8Tid98nAib7Pbmwk7auwW/tGoFbQm/nDkLK9+5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796324283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=NONCdbdzvsY1jQyvZEvfik8ZCQ/2d5lmGaMMj1T4fzg=;
	b=g2W8XeWWgmHqfJX7+ldJtnqqsGI0mm0n/q9k9i20AQkRGFs6YRFwiACEBsJmByCnqLj4
	 Zu3JShcRdL9hYYVJM1KUo0UWzD/lDU3/olqSSiHUM1ueLshhi0z0+iQuZXeYnlCQ8KalL
	 6KFJlAGMsxcjnCHtwsp7dUnmhXWv3heddpAdYdM1z1h9psE10MNmazWcyPdG3u+x34GGV
	 n7k2mdBq3QonZASNlcNBXm9Ws1ZBsu09RRcYPGnbElYC+5eZt5UFS6iCMrFiTMI/wR084
	 SiYb+8XRJeRtwGI7dfcRCZJdOzlj7t8UZqyrFNbIczl+ccd8qfRd8uVBW+fhri8UJ/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="CugnYa/2";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.172
Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com [209.85.167.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B314606A680
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 18:58:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B314606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CugnYa/2
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-57e49de1d8bso89781b6e.2
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 10:58:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796324282; cv=none;
        d=google.com; s=arc-20260327;
        b=pcTg5JOpwzDw2RM+5uVNTAeQ5y9HSDU3gic+ptAFqskXDGOV5zOUPUs7+DlNsI/6mE
         kDfMNnmyZ8eMZOyXf3hyjK9hz/4De3QzTul4mFFYg0r/pHz5waWjtn0iziWIY2KMkMIK
         hB0OcroatFzpqdKWscS6t4wpJl1ZtVXMzsJCOzBh9XPF57MZi5T3A4Ps1UjvBQUFOaak
         F8S2ujiZYTdw5fdE56XnVUcsUHlNBLC7OAPbNVpLbgVWMwu+5DbQVbNhpHa98iE9Q0kr
         xMxqhBjfbMea0xLDbOTfIjfcTeRPnd0QxzmwxLMZeFRfj0u+VjL/yCwkodjE9AOFgGOp
         lQxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=NONCdbdzvsY1jQyvZEvfik8ZCQ/2d5lmGaMMj1T4fzg=;
        fh=HfWMLCE0ru/ij55Qhizq23ISrHkQiIP/c+JQbfOZgR8=;
        b=roc0MInh/hWnKm7ayAPZDSEnT2fHo4eMxi0roWQ/KZLQAPuNHuXT1kTC89Ryb/Ha7f
         GpwpmWpaG8VDeU5kWT4uQ1V4FLIt1GnuMDQ+UatrX7S6gKJ0BS4I5CJ4azh5vrP2LVsa
         lkaczMGAiPghSU4pQI0CA9WMEs06MgoKbIq3JyLUGLWt3ciptiJJ3lHpi5cYPDM/uLnk
         ShhKdFiAqzGWb9E34xeTjdQvfU19uxYjFdyG7h2LcaDfvyx+XwNoEzVMGggAWbFNCqA4
         M3EdEfYO4gnz28qbEhWyttHgDVIma1C/33YCb0S81aojDJUNErdTpyiqHr6mFQId7fva
         Np/A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796324282; x=1796929082; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NONCdbdzvsY1jQyvZEvfik8ZCQ/2d5lmGaMMj1T4fzg=;
        b=CugnYa/2XxNmG7D+P+thE0O07IA868pr4qp8mD/N3RL+zR73DX/gIERhe7JMQl9BI0
         A+7rMDNn91Lb66j8uxodMvCX07NrZAA7iDv1hNn5d+wfJGiIQBvGL6nhTJQZohIQNP+f
         USaG9c9rkqHJO1JvEdq5+RSQAbwL61aaxxFiSieSUYeRfkn/nZJ1eYhOynzOHEweDOrh
         ydMK6k5pnkHXoHd1bstM6tRQjdLfpdysuhxgGc1XTa8PrSbbvWlhVC6z44QaFrswAUBb
         FUPBBmMJhKP7Gxraw4sJnU7YPoyQy+GaodNWnrtdwRnYDUNqUc7En+02h9EYNSNpAo/4
         ypsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796324282; x=1796929082;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NONCdbdzvsY1jQyvZEvfik8ZCQ/2d5lmGaMMj1T4fzg=;
        b=oHK7ptqpstO+ecig9oyfA2GomPwo0rLRZZk6aO4nx3nz0Ck1QivXC9IDKRMV/ebsg9
         jT28/NqeIXBi0CjvR+9H+ysfwDkHQ8yp2OBpXJtpgeDzcryP0F5fANX1UyT8YKQqzvCi
         0z1OFwQ68e0A47qZQYTsXURHimUJfzZuqLx7KxVROueWR0hh+anR1CCWl9eTFAAFXb6p
         zWt/hzi6AQXTkiWIU4r5zGIZ/5l4EFTenK/ZeCCxPm9WMKCTMNgvwgrLZljxINsrvSQl
         eEJctWWohf7sgZukDu8+8tBx7krZADj5fG179pd5Q9LNfGsEDMMH08QoVgz2dj1/VCO9
         qqvw==
X-Forwarded-Encrypted: i=1; AL+hErEBWYfdi6b9Z/J6ZczlFy3RTkxRkECYb6Zsw1u4yU68TlVig+1ehRgJmpXxgLudO9Ukg/XsumE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8PIWyNok3J/YG5zqYK3yaZJqVbJWvX0MrDMJl6/ub/C4FbuY4B
	mbQpZE7TXvdhEH9F96WAC41iARuqPECLRZCwNdlsGyr2a/lc2HGf0i/XoeEEwR8Lp5SVdoWUMNT
	XT5Ghyy91jv+8LKUGhpVJcWkucHBY1RQ=
X-Gm-Gg: AZFdTZcKWtd+9Iqxf/3NGBqspzpT4iLRC1gTTSJVnj1Dlke+0tDn/ArqWl0XN0R/Jq2
	pV6dQD/g3MuP2W9dCtB1yVjsvkNWystjljWY3PT9uoojQ0KG1Qmcg/ho1P8IT5tPhsCKCkId+4+
	P9YwnwbWkfGfoJktC1fL6dwgNYD//fk507T6qfwEIcVR1BWLzGUlnoYHB8fAM61hyq1MHDjoDa6
	9lEl5Nt7hRMf8Nqc4CNLqmxAJ37TP0Lr/XzvcGVPB3XfGWtxKwxbVk9zSgdcfo19tHsxwAPz3s7
	07iiWL4wBMmzEO1ji7hA6GF1gbGcSemoUlQXpxTbVkTACV4MgC673N/weNu1e5Q6Fa8aPRHk4sl
	N7iJiUP5U3D1NTQPkLGTvfxEJo9U9fbEvoULU+zZNtjXja/y1KknRy3UQmLWwuE11+w==
X-Received: by 2002:a05:6808:4fd3:b0:564:30ff:6cca with SMTP id
 5614622812f47-57a0c9c7e91mr53715425b6e.60.1796324282017; Thu, 03 Dec 2026
 10:58:02 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 3 Dec 2026 10:58:01 -0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: getfeus@gmail.com
Date: Thu, 3 Dec 2026 10:58:01 -0800
X-Gm-Features: Aa3M54rFaCNeaNJ8zrXOCnsFXAmTnbwpSnc0rqHpMIp0K8DHSmNDzxFYMYPAxBE
Message-ID: <CA+m4KrD==FhrmtZtu+U9bjRX2ySxCVu3C43eRbHQ2a=5RC0vTg@mail.gmail.com>
Subject: [PATCH v4 0/2] usb: typec: ucsi: gaokun: Validate and defer port updates
To: Pengyu Luo <mitltlatltl@gmail.com>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Hans de Goede <hansg@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	"Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, platform-driver-x86@vger.kernel.org, 
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

These patches distinguish a failed EC UCSI_REG_READ (0xd3) from a
successful read with an empty update mask, and move the connector
fallback out of the EC IRQ notifier so a later USB event can run.

Changes since v3:
- Remove redundant runtime count/mask checks and an unrelated rename.
- Explain when an empty USB event requires a zero PAN acknowledgment.
- Regenerate and apply both patches against the stated usb-next base.

Patch 1 supersedes the PAN ACK patch (2/2) in the earlier platform
series [1]; please do not apply that older patch. Its short I2C transfer
patch (1/2) remains independent and applies with this series.

Both commits cross-built as an arm64 Image and modules. Host tests cover
EC read failures, empty and matching updates, per-port fallbacks and the
PAN ACK bytes, also with the short-transfer fix. This revision has not
been tested on hardware.

OpenAI Codex assisted with source review, tests and drafting.

[1] https://lore.kernel.org/r/CA+m4KrC4-oEkg2_+_B=kn5ObqAd1ZB+f+hpe53Cmqx47LHnGDQ@mail.gmail.com/

Thanks,
Lee Youngjoon

Lee Youngjoon (2):
  usb: typec: ucsi: gaokun: Distinguish empty updates from EC errors
  usb: typec: ucsi: gaokun: Defer missing USB events per connector

 drivers/platform/arm64/huawei-gaokun-ec.c     |  16 +--
 drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c   | 135 +++++++++++-------
 .../linux/platform_data/huawei-gaokun-ec.h    |   4 +-
 3 files changed, 89 insertions(+), 66 deletions(-)


base-commit: 9357829ac604c28510b71b154cb6630af81226ff
