Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499918;
	b=gzf6igK9wLfcllSfj8vv6kbKbGCHXM5SPsedQznDKJMf/S9uU4EcEGEujQnUx4N/s7Hc
	 kYY66BHKNGktDrbi1N1tvnjCBXfmgBOLGjTQw2Rf9zRSKyWtHW68vOdpx7uh1fGuZ+ROc
	 CeU1zi3Iyx9Cxk/rxkuhq26KZgeGek+D3+GBLzk9BWPgaLvPv6+MdeGH29OJAHQujAWtU
	 i6rdSzO6sT39+rHqRNaAzHbj9YDDFOyLRMzxN7mAMTbt4kvRDrRdkLge9443OROi6tYFW
	 yudb5CKVJkCxF++y1l3yeU8Gbf0DOI3Gxa/xYFMzKZZEpPip4PmrjHlrmt1ZZN/lIqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499918;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=ULyLu6D0FFzhJY5LFBbO+AkBW6ESmANGwz1NE8W8qXk=;
	b=qHdDA7v1yrK9tTRANqQBVz9we2lUCs30DXrrDSwM77E6LX+inAnS+TCNo+N2UNzes03W
	 nh3ZVw/nLL5Xv9j1xxp4PEzU8kcTG9QdJN2i2yYx49Bu/Zxv1tYmdDon7wmzzD2JeTFtT
	 rLJRhxGvNVKcabAzsn3N3GMarmq4BtaWnT9v60Yo62/7uU0COGgnAlxflvEjI9wPfxaxb
	 hkGe38FdUSrTF4BXuMesL5JPJaVJB1CxGSstmBVDsOwBMDYjkWYCiyusDkRrG1/rbkRh8
	 dXNLhYq7v3bE8c/uPaZ8MqCLVLMWzL8vazLpA3IgVudXG3DRnf/x9DaCgj5twIEiLOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="s/8J/Fhl";
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81A8D606A329
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 09:31:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81A8D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s/8J/Fhl
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f0213202fdso2570245ad.3
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 01:31:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797499917; x=1798104717; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ULyLu6D0FFzhJY5LFBbO+AkBW6ESmANGwz1NE8W8qXk=;
        b=s/8J/FhlAd/54enFDQlEXxqTSN2BS+q3ALOj+3qkC+RpW4wnhmkVDc0yk31ST/LaVG
         ISjwtGkwL4+gA/npaOTjyIjlY0ZOZujrPD1pZZ2rWfxQQ3pgDGZmeg01rDgHAclUYV9K
         rM9eDHyGZ8jtC3LwxoC2a8mbeJzl+2liGSBIKcBRfNjuASuYpIdYOXnq7iGg+Eie+ly3
         K0dFSNVkZ3KF+mvrRNqj5EZ7v0vsIxaqQgZCLsX9uxhp9lYOFx4jHMcMmn36agQRo+4E
         kdUlYqm5XBYWARKHgDVn0zYLwrl8P64H3ABgHdl+nGBwv5tlBdVkr2lCrHu1tEluaxzW
         UdYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499917; x=1798104717;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ULyLu6D0FFzhJY5LFBbO+AkBW6ESmANGwz1NE8W8qXk=;
        b=MM3xVk4POO5r7NR/J9qH9/3pUNMq0I6L3XFNNS2dD7rpWWiHdMdyxuC8Q5kBvlD4lY
         81ilA6WMjm/moCxo2ZM+fl4Hw0apUJRgrh2Gp23/6WuxLXGsXeCDfXDed3bna1eI/Ubh
         3Tkcv4ODlnvYMrI0/H6CzfCA3jI7UuFk3kbfMGkyQqS7p6g/GLtPn5QUsVunsS+ZtB6f
         EhXJTgDK1aGJEVcrl+BgCwVQNSaeK4GW98EHbHtz9uuuE2HSGevr4VRS2QWTBAGaFKlG
         exTQT4V2nhGEzhDimuw1GvBxw5L6IhWPq9SbzG4h0ji8LWrV3T8vKnaI0b1CvcRIDQ2f
         kcaw==
X-Forwarded-Encrypted: i=1; AL+hErGrvEeLwJpZkQoAT1WmzPW6ZjnfGkqYI0tMASPdIBUvfP7lEHA3ssXjeQ5EbBdk+vzRXp98CnQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfoXn7gVuJTacni60Q/GPYaCuA5fRkBezBJbhZ9TCGGLzR2A9X
	fETDHW+eK+uoLeLX3xSjLo8M5nGiL4D/nZvAtK7Skd8UgHH82+2ObrsX
X-Gm-Gg: AZFdTZcMbdbw5gif3R9qrAUQFexjwgVkECsRLMOv/+fjYOq9iPQTZ+sSifNo+uSYIkw
	j924JQQJCJgZ7KTTwc6/Zo8E9HTY99VNcfnj2fNKhC4rIwp7OJe3JquYaIhW5jgBp7ItegA1P7h
	IIkbX1JXq7AY0LvlLpe2c/CjG53v8x2+ntM/1IIC78oeiUJ1H+xTqn80AThGWT9Dvx6wa8C6pto
	JMcMHCMguvyRN0fODcX+yZb5dFOITB0g8TAZrhyXxVod/ojSfUbkbqDTcwja1yHpE/J7U2QJbgp
	du/SkL3th422fs7E//w9x3tlMwSPj5FLhx3NzXuv1V177P4ch5uCLX0fzYnLHJdipNsqK1AEpl5
	9xwvfJQye1h8nZx10P7xa4gx2GnbbgyVsHh1dsmeIAMpGqMnTyoO8CO8F78dr0Ydlh6Tq9cW3rF
	iOecXbEM0jn8jwxG6ZtfuX7Eg0iKt8tkE3ke7P9eg0VXeLDuy3v//Tw/MgP4aqvYiCdeOGyA26T
	WxBgjoBDIZf7FwBcnhtYlbTfLy3tMGS3IW783MdU3P3mls15aH7lvkPhPkhnY2Vpv9H+g63vgN6
	/CGeuW3cXB9yP9G/SpBLPGZS9m0KwJhEuOXoarZyGNq9J4rkUhPRkf3l7jec7GpHs1shV/l8wba
	xv8D0aM415YEzVEupmAzmlZs5hYNmV5GiLVXfhBInBjoyI6Y=
X-Received: by 2002:a17:902:e889:b0:2f0:a8b5:431d with SMTP id d9443c01a7336-2f548a007d0mr13883035ad.21.1797499916843;
        Thu, 17 Dec 2026 01:31:56 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5332fc90bsm31823015ad.21.2026.12.17.01.31.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:31:55 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Michal Wilczynski <m.wilczynski@samsung.com>,
	=?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>,
	Guo Ren <guoren@kernel.org>,
	Fu Wei <wefu@redhat.com>,
	Benno Lossin <lossin@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	Elle Rhumsaa <elle@weathered-steel.dev>,
	linux-riscv@lists.infradead.org,
	linux-pwm@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 0/2] pwm: th1520: fix polarity handling and waveform rounding
Date: Thu, 17 Dec 2026 17:31:36 +0800
Message-ID: <20261217-batch4-work-v2-0-41a94471a302@gmail.com>
X-Mailer: git-send-email 2.43.0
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
X-Change-ID: 20261217-batch4-work-8b0ed732ed2d
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

Keep each started channel's latched polarity consistent between waveform
rounding and register writes. Handle constant levels and disable without
changing that polarity, and recognize retained configuration at probe.
Choose a new channel's initial polarity from the rounded cycle counts.

The series applies to v7.4-rc5. Each intermediate commit was build-tested
on x86_64 with COMPILE_TEST, LLVM=1 and CLIPPY=1 for rust/kernel.o and
drivers/pwm/pwm_th1520.o. Source-derived host tests cover six-channel
constant levels, disable and restart, nonaligned inverse waveforms,
rebind state and 1,098,240 rounding inputs. Three negative controls detect
regressions in polarity selection, disable writes and constant levels.
The exported patch emails pass git am --whitespace=error on a clean base.

Changes in v2:
- Honor the latched polarity during waveform rounding, including constant
  levels, and report unavoidable offset rounding up.
- Track logical enable state independently of the first-phase register.
- Keep START out of disable updates and seed rebind state from retained
  channel configuration.
- Exclude full-duty and saturated counts from initial inverted selection.

v1: https://lore.kernel.org/all/20261217-batch4-work-v1-0-aace55174d80@gmail.com/

---
Shengqiang Zeng (2):
      pwm: th1520: preserve latched polarity when rounding waveforms
      pwm: th1520: choose polarity from rounded cycle counts

 drivers/pwm/pwm_th1520.rs | 114 +++++++++++++++++++++++++++++++++++++---------
 1 file changed, 92 insertions(+), 22 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261217-batch4-work-8b0ed732ed2d

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

