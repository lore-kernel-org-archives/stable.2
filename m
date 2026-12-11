Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993745;
	b=bocYNz/IXML6wLNVc0OxOrKyk/0TcNZU0p2yHwJpBRUaI4ntnSEVvOgAe0tglto6ebCx
	 Io6wAFurK0a2pj33phNJ2ArCmxIjgG0SL5vDQbxdnxIlzUS1lXdzJnkbWla+SGQJ5IpNd
	 weWnV1awIU2V3PIM64LUPsWyzDVdoZOWwlA3nJKI2VEWOEFMCjwGY+ifVy8iMj7EWeKcl
	 TF6oybXrcefOctuuIYwz+UsRa61awBt6u035WZJD3cSk1qaLi/MDw+g9Bzsj3LPnuLwIS
	 lfPKAZy3HEQp/krZGbRDdMSlgVeIk8QdGY5PMUyC160vohYT4JVrlyOatVoYTO/YQGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer;
	bh=8bDuX6GSuxWlyl7Sy9TqqNYIfoplTYZRmG65ZHRw59g=;
	b=IJwdCL4/QxmeJaTsqVl8CzP9rFmp5APNRnWtpC4EX6cx/HSpQTje7V6GS+YCKwDTB/Sl
	 aDD43ndMzZXifYXGKmzpLytUMBRTpvdu67JRFfUFetNqexZTqiiTIDT0h8432J4wksbP5
	 FZ5fQA3zCf0xDdopysf4877Pb6TQjiwH18TKoDxWnmD5Pe1k8+OJcW1qXXVFRjfL2sGz3
	 bMICi9XGjRmPo8GFqO/WFTqcjElWe4WnnndXRHRVnGrXQK8GWmQyr4Qdlwbzpt8057jtw
	 U14JJEM1Bim3qTvyd0chm8sTmf4R7ybt+P/K/T4BORMD0BW/lQj3uqfNNGn5ys9/Z8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eCiTd1zt;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62C91606A6B1
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 12:55:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62C91606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eCiTd1zt
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f47a869962so3645025ad.3
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 04:55:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796993745; x=1797598545; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8bDuX6GSuxWlyl7Sy9TqqNYIfoplTYZRmG65ZHRw59g=;
        b=eCiTd1zt4o+b1GabH/uVS/2DT+5ZPLRj5VeBBZvnOKvbsDEubJmZEv1FTQyaPjT4Wn
         Pu56F5xYFSPWDPZjOvH5iwzGGGkKiR7LJxuLL3Bp/10CHGkugloC1yATx+3XisXLsqSK
         DFexC6JSvtHj5RvE8LNEEyKK3IJkIKnGYu7mPS1IzQrqcNdnBdoC37iOj2wToL1A6zmL
         7LybIqersBvL8BaypW1mSVWK4g8/v23A+S85aOSRaQgf9JbJH0PwuSphxIOQJg1QbMSf
         79dDzCydRwk8gDtEmpo6gLhcwzC8Y9NwUy8cWMp6OPUeD8ZYu0tK6rLC0WLgIe16ZMR3
         WZGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993745; x=1797598545;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8bDuX6GSuxWlyl7Sy9TqqNYIfoplTYZRmG65ZHRw59g=;
        b=KImQpIqA5/peZ4rEFRkcf3s4GvqauP2OgWjKazY58k7MLno8I1aFtdh99QOb2y6417
         yGKdhcSQHkhzeYk8RWhc9sMNrGEH9lCjJ+17+dO5381xntkT2if6QFdtatTbSojy9xN4
         LBA8EJ2cWdJcCXBrwJV/CbIF/uq74DE6Uh8TrM3290S4GFAXagiA5qmbl0AJML1AFmLz
         DeatqtF0a2uyuBhXijdfRFebwDztgypLGC8A70JPYchBeX8CPJY6868pOxeQ3oOhVDIb
         Z/RMIqYylN5AGSfQZnLFB7FDDHhhLfppuWwlQy7pJHwnEWLFzUQERf6814bSJtIHGIOz
         Raiw==
X-Forwarded-Encrypted: i=1; AL+hErEK8I11sd4maw6UgvW4nAn0WBrQAuI3VCIuCff1wi/pLkdXcr0rQNXlgML3cDYDuNPH2EF6/kU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFW8ZcUHPgwpdGXnzKNKg69bPLy36YtPHCG8dBdQXOLl9ylcf5s
	cIVM+C8KiI61TWCLpRGkYnmA/PL0K9eDvrOH1NTzjPLuYSjaQInrEXj+8QLLVn+v
X-Gm-Gg: AZFdTZcJnbQrP2KglQGC1K1dzHmerq9sNJDwCWqH2S683Pxq8zPfDWTS64GRkXrQnUN
	n/qyZtSsFjsJJMIvGzVOtkwnB5620fWgxGDiBE7BtLDj2aYgDRHP7rzcuU/Po+yI8HlkDDea6+F
	kjLJPClEwQ2f0QN+98bR+Rn/J9/8ThRX1teuDnGh94os1vENJlP/xm4N7wOe8l8xFHcME59NtX0
	0g0BSQ30Bg05sS1oiirvlmP5reGbFVfKBNXi1YyvTNkQVhjAC3pJ30dBMQdz2oYNmDQrsNoinLl
	fahqhMD9N00q3GVarNmsNBKbRDZm4QXVBLgHLYmzvqQz4SXMRVZaRn2CfnsQiCkOYFV3PvxjHxH
	47szLAIiewjhCcWzl5UUffYoFBcd9nI9tzgxEAWVXD/7mPAqqT3n4t1WSHuIXLsvFhl9n0oBank
	TjQijh6MS8IujxscOw4uM9w7+drq5jmUcmH7UI3xOkYwiNHeF/jTZv1rvwSZw083gMdmLUVJDHf
	egTgDTqJqTj0gNSaN1QcwIT3IpmJwTLark5SN+zv9rr3ldJRNiGxWPS9gy2Ql6N7JjR9ROcWiGu
	yFJT8rhkf4gPjZQlYd8cBYOkfxbMKQ==
X-Received: by 2002:a17:902:b90c:b0:2f4:659:860c with SMTP id d9443c01a7336-2f47bb0ffabmr20751055ad.12.1796993744372;
        Fri, 11 Dec 2026 04:55:44 -0800 (PST)
Received: from [127.0.1.1] ([150.117.174.129])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9909d8sm17664545ad.29.2026.12.11.04.55.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:55:43 -0800 (PST)
From: Gary Wang <is0124@gmail.com>
Subject: [PATCH v6 0/3] upboard pinctrl support for device id INTC1055 &
 INTC1057 & INTC105E
Date: Fri, 11 Dec 2026 20:55:29 +0800
Message-Id: <20261211-upboard-pinctrl-add-intc1057-intc105e-support-v6-0-fbc3c9808073@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAMHyG2sC/5XNy2rDMBCF4VcJWneKZnSxnFXfo2Qh65IIEsvIj
 kkJfvcqgYDxzrs5s/j+JxtDSWFkx8OTlTCnMeW+Dv11YO5i+3OA5OtmxEkjkoT70GVbPAypd1O
 5gvUeUj855Kr5HAHG+zDkMkEwTSd5QKGVZNUcSojp8e79nuq+pHHK5e+dn/H1/ZTEztKMQBBJE
 NkWtdH+53yz6frt8o29SjOtdbVXJ+DgDG/aaKLSbdzqYq3rvbqoukEvlGs7S1JvdbnWzV5dVp1
 TyxuMEhuvtrpa6YLv1VXVyVmUkncyKLfWl2X5B5lW22piAgAA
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

[1] https://git.kernel.org/pub/scm/linux/kernel/git/pinctrl/intel.git/log/?h=for-next

Note: this patch must be applied to [1] for testing functionality.

Signed-off-by: Gary Wang <is0124@gmail.com>
---
Changes in v6:
- Remove Intel pinctrl patches, already applied in v5.
- Separate pinctrl upboard each logical change into a separate patch.
- Link to v5: https://lore.kernel.org/r/20261130-upboard-pinctrl-add-intc1057-intc105e-support-v5-0-2ca1440b4e5c@gmail.com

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
Gary Wang (3):
      pinctrl: upboard: fix I2C pinmux-select set CPLD GPIO OUT not function mode
      pinctrl: upboard: rename a struct variable name adl-->upxadlp
      pinctrl: upboard: add device id INTC1055 & INTC1057 & INTC105E based UP boards support

 drivers/pinctrl/pinctrl-upboard.c | 111 +++++++++++++++++++++++++++++++++++---
 1 file changed, 103 insertions(+), 8 deletions(-)
---
base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb
change-id: 20261124-upboard-pinctrl-add-intc1057-intc105e-support-e87b40e13654

Best regards,
-- 
Gary Wang <is0124@gmail.com>

