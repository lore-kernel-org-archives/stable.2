Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796280412;
	b=L0FNWTHupoU//Otpf/DDUbtgvdeDsjGi1mqpBJUZX0G1uRKrSJs4xkK6bBZlvg0Sq87N
	 8ck1FzLOVLu61TWeYgTnLmwy7vIeDxgYZJ5luL3fvbFQ0yuA3aiAsyz8hMLacEe88oo5N
	 O31lNcfq3XXZXIuZLLq2eYH0aC904p28U/uAjOEDdEPy+sP2wqJW2TrXxm+XKLPIRpO8y
	 keaZBzfMOEiXUgqFFcwlbma+llrKyse41bOEm2cDVhNTw6g/4vvaWpP/7uEB/EkZ1DYP9
	 EBGZm0OmvxcNvLS86706/AwYMGQfANDh46a3/elTnEig8aKV7JuFolSh4R7G1XR74og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796280412;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=tJZU7/LPVjZghKbxCS1y6tFA5j8cD988lgyxU7cwROY=;
	b=TezDjE6eWBFIEETS64RxdP+nnw7VEuPZdFNkZP1/mhQoaakTsIlrwfR8bbJ66GFblejK
	 TJd2PhsXnTFFUiGvNmi7/KfCki8PS4FYeHLA9PGttIKzucxZyLPYoEJNg1UK/2iKcTk8E
	 3YEl0ByNGAM/hpW1+oY2zPBL6wBhaY+m1pt/UCCnrEzi58Hz46CmDjjKPQr45l6FT/gc/
	 JcBEvSl/GdN6URqXMugbtDJ4RXhI/nYVywy1oQ/ZcYswt+iqdMuYVVz89N9uXEieiJkZ8
	 fYvfYfY7JKqdaXl6476wlKk2BeYSdMfjOGrwQkOT2PkrrpqM4Ul4KPqzVprrcl+/TMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tiNiySx3;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7B95606A32D
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 06:46:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7B95606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tiNiySx3
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b40d23e1adso9078255a91.0
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 22:46:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796280411; x=1796885211; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tJZU7/LPVjZghKbxCS1y6tFA5j8cD988lgyxU7cwROY=;
        b=tiNiySx34oSSFATIXuHFTAdL2E2svjRjLtOTh/I3cpUFgae8BBwbRL47Lms7a9qp1r
         UaVCN9qf2VyfgSx76JT9nAS8XMZX4iR7rx6yiTdX9nYwg3Q5GKpvoOZTBoF0KoKYo3qA
         x6KJxh550KDkBCVH3iPJ5hRGXqZayZv9Toz5odw5Gor6Ux8l2GdecJYQw1AaVkpHMvtz
         H/Ea/r9xxR0pxqihN3qH1YxrcwqtyEQ1vgzqTdIAhahxe5FMlUP4wCVFDWE5PnoSqATw
         0g5eF4hiqNH4fNxVu6OJfpfOPX4tpR0VihIzW2IQVxUkymrvdjLkzMUaElJc38gEngNx
         117A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796280411; x=1796885211;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tJZU7/LPVjZghKbxCS1y6tFA5j8cD988lgyxU7cwROY=;
        b=cb/pQ4GkqwuXDU8cCS+gKAQ4vq/cjDQ1uWJvqimLJqzK4HVY55FTrd6AnaMgmOZFrc
         UkKC4kAJ2RuJoYx4ZVkAAUzj5bCrpPGkQsw8yj6yKmgLjURiRjoZFy+Gc4GZPlu4jlAi
         qi3z/qOcHUmKXKG/JrlaCdt7xeiHRnH86tLNLgfGj/OQmQXQ+U3Ancu52m2v0uRGKPPH
         hLfJDKu8xtiwWwKTm6wXnc5JFxSNWEUDWykh/8RnEw8JlGZpVFraKzglMhdrTbSycDDD
         X4ZnZ8297yqyJnlEfd/PY08blxYQKIs8ZEACT3U4offp85HNCumg5ObJnd/53lYmk+8b
         t7Sg==
X-Forwarded-Encrypted: i=1; AL+hErF2cwHjKnpiPI2y/upZFAUFzDH+O2DpbMi0RLYkNuPg3Z3y4yHzz+KMGdpXPEaeLNURhvA2NvU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/fKYZJSCmG27aJwFOAv5tmqEvQVzXwaAbxFZMJqmoikrBT9y9C
	kZghZveixaO8g3BUND93J6E7hX18hn1RZshrSXQ2a/MqHXomCM3h48dW
X-Gm-Gg: AZFdTZfCzOjDSmHZqi5WcvJb6ZiM1bVA6KMI+kSRhcakmXjEWzgd4aBZqgisFDkXpqE
	9fFLn2wVc5X6eZCPtVXnulaKSIG7gaNVH1Pngd4xDRE6YGLgMctZzIiR5fDCZwFFVGJKDK4Tacm
	5c+ufLly243mX+rk8EvHLkXvSxJzn9rbeaqUCb78gEsClHqUtfcyJgqTMt7rOI8gxgR8s5ayy2u
	F75TKIgVlN+WbqaKkh0hA5aU4Xt/sstjpdsTy27ClhkDCGwzB5tbd70oey8ABn0ON/Mtmkrpg1R
	kK83Bs1SonC6SIONCAUwJ0HLh1LsLeeikYTNxNadenpCbYqojnYMDVT8z0aCRw3lM0/NIc8fS4w
	sH/Imj1ueIc3WgGIwzNDzJqWWClshsTwsOvhpg0Q8YfK5siBVbCyFrVLdIHpvzySWiO8hhaOWU5
	7Tqb8Xdv2+uLg5GFKmvKdQrrnz1wHa4V+qoHIoYE7+9B5jq/ZqcVXCHa6ptBqOiV1dk0YUmgmon
	2klMFMoHMe7UdTtxolyvcCZ20RFkLmRleT5qjDaFylkiZTJdRmO0Fxa/X9bVJv57PdGSEs7xqT8
	PdJX5IoWhwAtxk+92WAGXadkzFaKBEFSLzAPn/Rhi+sYpHDd+yXPV1R2xDzNx6/Iy8TV9acLFEd
	iPA1TJf99jr7XJ+FH
X-Received: by 2002:a17:90b:278c:b0:3b1:bdc8:c32b with SMTP id 98e67ed59e1d1-3b41c97ac78mr45782906a91.53.1796280411001;
        Wed, 02 Dec 2026 22:46:51 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:5b9e:6509:7a57:220])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c799ced0sm2761147a91.15.2026.12.02.22.46.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:46:50 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 0/6] gpio: fix firmware node reference count underflows
Date: Wed, 02 Dec 2026 22:45:45 -0800
Message-Id: <20261202-gpio-arizona-fwnode-fix-v1-0-3899179bf9d1@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIABkQEWsC/yWMQQqDMBBFryKz7kDiwqpXKV0kZqLjIglJq6J4d
 6d18+F9eO+AQpmpQF8dkGnhwjEI6EcFw2TCSMhOGGpVN1oGx8QRTeY9BoN+DdERet5Q25aermu
 08hbETpnk/pdf75vL1840fH45OM8LgkyFoXsAAAA=
X-Change-ID: 20261202-gpio-arizona-fwnode-fix-1b8e7d9610fb
To: Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Benson Leung <bleung@chromium.org>, Guenter Roeck <groeck@chromium.org>, 
 Stephen Boyd <swboyd@chromium.org>
Cc: patches@opensource.cirrus.com, linux-gpio@vger.kernel.org, 
 chrome-platform@lists.linux.dev, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

Several GPIO platform drivers attach a parent MFD or underlying protocol
device's firmware node to their own platform device using
device_set_node() without taking a reference. On platform device
teardown, platform_device_release() drops a firmware node reference and
removes any attached software node, underflowing the parent or protocol
device's reference count and prematurely tearing down an attached
software node.

Assigning gpio_chip.fwnode avoids mutating a registered platform device
during probe. Calling device_set_node() with fwnode_handle_get() leaks a
reference on re-probe (unbind/rebind, module reload, or deferred or
failed probe). Using platform_device_set_fwnode() (introduced in commit
8877c06885ce) triggers a WARN_ON() when a secondary or software firmware
node is already attached (such as an ACPI MFD parent with a secondary
software node, or any re-probe on a software-node parent) and does not
exist in older stable kernels. Taking a reference on a shared primary
node alone also does not prevent device_remove_software_node() during
platform_device_release() from detaching and putting a shared secondary
software node on kernels lacking a shared-primary driver core fix.
Commit 6dbe6c07f94f replaced gpio_chip.of_node one week before
gpio_chip.fwnode was added in commit 990f6756bb64, making
gpio_chip.fwnode the direct mechanism for passing a firmware node to
gpiolib. Leaving the platform device's of_node unset also keeps its
uevent MODALIAS as platform:<name> and avoids pinctrl_bind_pins()
conflicts on rebind.

Update arizona, tps6586x, tps65910, twl6040, and wm831x GPIO drivers to
pass the firmware node directly via gpio_chip.fwnode while keeping the
platform device as gpio_chip.parent, since MFD core already propagates
any parent ACPI companion to those direct children. Because cros-ec
sits behind an intermediate cros-ec-dev device that does not propagate
an ACPI companion, set gpio_chip.fwnode explicitly in cros-ec and keep
attaching the protocol device's firmware node with a devres-managed
reference cleared on unbind to preserve acpi_gpiochip_add() behavior.

Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
Dmitry Torokhov (6):
      gpio: arizona: Fix firmware node reference count underflow
      gpio: tps6586x: Fix firmware node reference count underflow
      gpio: tps65910: Fix firmware node reference count underflow
      gpio: twl6040: Fix firmware node reference count underflow
      gpio: wm831x: Fix firmware node reference count underflow
      gpio: cros-ec: Fix firmware node reference count underflow

 drivers/gpio/gpio-arizona.c  |  3 +--
 drivers/gpio/gpio-cros-ec.c  | 26 ++++++++++++++++++++++++--
 drivers/gpio/gpio-tps6586x.c |  3 +--
 drivers/gpio/gpio-tps65910.c |  3 +--
 drivers/gpio/gpio-twl6040.c  |  3 +--
 drivers/gpio/gpio-wm831x.c   |  3 +--
 6 files changed, 29 insertions(+), 12 deletions(-)
---
base-commit: 799dd936553182df5770dde7f38d94c8337df75a
change-id: 20261202-gpio-arizona-fwnode-fix-1b8e7d9610fb

Thanks.

-- 
Dmitry

