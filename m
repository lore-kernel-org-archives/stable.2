Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762639;
	b=zx4eGh9zYZCJK75bcrPu4v/wsE897pjkh1EGMOT+J3EbOXoLi++MQrggv/5aP2IFRdnu
	 1ZPDAQZQRpmD5LudZicw+SiVPmAlYaLjuEKjF7jkSC/EAUe/B4Kd/RnOo/9vBCryIc1dJ
	 Z9nMX/8MiKqihREeP0ff1gWpcAG2Gxglx2NFoFs2Y3gHNU3xVzH2buLteB0WcxfWaKKsB
	 KZg+JKgN4KY2aU4Q5lYkXLyDf/KQ1jt2cvBn5WELni5Wl++tbt3n7NcZeamoHIviHi+7t
	 z+rImEzbtjnI6oSFnf6IAwuHmj0y5H0lY+bvqzumPpB88zJADoegP/+Ddx36Yi2yE8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=OjEPC1daq0fi9Pedv3qBGwQmlzFo5JEbFI/gE7IJies=;
	b=PSjJDH6ztVoaUoFCXLrQzOHYYPKmqr4mD17zgJ0G2QiVjvPmIuRfe5q4b/Pd5O/IYnWL
	 OpyImbiNT/kvqoySs2wMtRiz60l1dGr2meR14nY2P///Oh9gLR6RrSfyp+iKXhaENAZOw
	 Srl8LX4TiE/3hZpOMEc1OLkwazANr+KuVcqyVlHs+rJJU8gRedjiJMNtQusgYJfWhiabt
	 ZFHDI3ab/rvQW8uB0JQDzUS6rgvrXGTFin8J7lTISGp4MGgeF92CWBKKVO8vXA70xgFln
	 bbC3CADUHFUB0TUy4mSstmB4Nmx8LLNc1JCuz0UkC9rbfYDpq68qzN9L/8yuzlFtnPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jpKsNC0w;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C2F0606A686
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 00:17:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C2F0606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jpKsNC0w
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso51592455e9.2
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 16:17:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762638; x=1799367438; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OjEPC1daq0fi9Pedv3qBGwQmlzFo5JEbFI/gE7IJies=;
        b=jpKsNC0wwKhFPMIr6JoWgZxrdZ3nmoRT7nQs89LeMA4AH0PqFEWI9zkOkv478/oIJ1
         7gB0Bg1deh1/uqhNmCBpnpYYo+yF94upEGX8s1mewE/c4Y8C11BoNwJEFuTvOZnBXH3+
         eXI6eDQ88ud7Tgdus+obbj5mDT2k8bku6SpI0hVcwBLldktH2fULAe13anFjS0UzP1HC
         uGc8pFRxzo01u3KPcHln+miHrLsE2jLJhHOmtDhaZ3JS4UL6eHFH3j1JXMEpIM6rp2Qb
         q7eA/9BpabUt0FY/xY2ZaPgzIwxp/uohB6eRBpuEexI9aUwCFybNpPODa+DJWNulyqbH
         Zuww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762638; x=1799367438;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OjEPC1daq0fi9Pedv3qBGwQmlzFo5JEbFI/gE7IJies=;
        b=1tLWcQO4melFfBFCG9u7YbEgGBZifCxa4bAgZPOCp+Jak+sbzuvHcw/La7wPGPn/Xm
         bdzQbGOt+Vv7432xeidHjse8bBOsNm8u3Mli5xLCiLNEReKKH2Q9Ie5Ct+qioOpIXyck
         ++9rStkP5OMSbjDRWq73hjvm+o2cwUzuboILirs+osvRFG6IzGqP5INnSq85fmf5nv6z
         y74wdbOPfuV8BUTzZ03x69vfRmON3YNs4tMH6eq+isrT/pD9GD0N8j79F4qzH4ghvxSI
         8Yu5M8a8T27XQOmjukKJFcS28w1a1AFcjFLsdk6Wny8mkW9op94iPwKOyl/d+x9IEqJc
         xtNQ==
X-Forwarded-Encrypted: i=1; AL+hErEFddRT4/wu7WxrxFAkULeXZma2hXlvKChGGHTrWrX0rdY+qtI6kEFwoiLq4O+6DN7X90VbsLw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEU5s8JMZRh7/yBl7cs1S9zsbXPHezR6122MWoTOmgQpDhS7hMJ
	B0ThYBsO7vGPkvP5GHxlpLljPQIKK9jSAe1+ylOlbxA4SFeYC1gVOZbB
X-Gm-Gg: AZFdTZcUMo+6PFar3gHfQ6jBqWFvtw4EHxGih6bWT1HfLPT192ALQ7RQBRnf65d9Xw1
	MsVhVvEwEWNAMrnHSEm3txn4Fnjf3CtzklEe7JaMR8jUqn6eIxrD81h3fCxOPd9Lvumv6o3V+9w
	gePDqM/DbkUK5fSfCsw1ij/yt57XRiSKn0QhhGJS6Ly8dr0BsGLUHTAqZcQQhuvu5VEyVQl4xWR
	zhNQYt/2uMYoQ/DoIlKITeDz+Y+OyMAPD00oojGU+0kXMcTqhRudjeLrA7CGBOy6VHKW474mc9A
	u4x8pi5CgGP4qzMQKAg/fu2UWfe3/diUOerRmvq5g3R49T5UeRJTyj4Bq0PhW+tlwOERLr4YA32
	6VGgveL1dXc460TsGQLSpmxrYk2LkX8/nTG36qKou7Bx7huACNP1KtTS7mJ4XTSOoSBSU6I3Shh
	EdpXb3ZdrJHKgCQA4lOLJVdvyHoYSUAY3YHHri6x5333Z7cywaAjKRrb2wR9wEaGzTFdq6FDsJ+
	e+jMpgePf+GONsP1vKCwj6p+1e/f1VzKwMPxuR0NTOekM8yjuhq4mTg7URIGT6hm5X5VZfaqeis
	j/z2ryxzwdqq2KYCxOxPEbHy/IVeR2cqnWJPARy1+pY3oBhehAv3F6Ih6g==
X-Received: by 2002:a05:600c:800e:b0:4bc:3ac9:31f1 with SMTP id 5b1f17b1804b1-4bdcf8ecfb2mr412347675e9.33.1798762637485;
        Thu, 31 Dec 2026 16:17:17 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm72202096f8f.25.2026.12.31.16.17.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:17:17 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Subject: [PATCH 0/2] media: HEVC: don't index the DPB with a missing
 reference
Date: Fri, 01 Jan 2027 03:17:09 +0300
Message-Id: <20270101-hevc-ref-idx-dpb-v1-0-4e0a5c5e8604@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMSw5AQBAFryK91gkjPnEVsaCnh7ZAZhCJuLvGs
 t5L1QWBvXCAOrrA8yFBllkhjSOgsZsHRrHKYBJTpCZLcOSD0LPT/US79mgduYKrvKKuBNVWPeX
 8kk37c9j7iWl7O3DfD4tpJnd0AAAA
X-Change-ID: 20261230-hevc-ref-idx-dpb-dfcf6e858ca7
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil@kernel.org>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Pengpeng Hou <pengpeng@iscas.ac.cn>, Maxime Ripard <mripard@kernel.org>, 
 Paul Kocialkowski <paulk@sys-base.io>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Detlev Casanova <detlev.casanova@collabora.com>, 
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 linux-media@vger.kernel.org, linux-staging@lists.linux.dev, 
 linux-sunxi@lists.linux.dev, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762635; l=1814;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=RygpTVDBrVi4g8YXCKisiDhdL7HS6cpKaLVqC72ped4=;
 b=8cCQnVJCVKq+mJz+XB+sKItL7ms04CFE6LNzq7E+BnmUln7gDxQgy5CpQ/bLdHgYqoim+8rnP
 Etov/X+EsgVB41UHqOZ34cQRnOkX4ewL3IM3AZ5/rEFrlaDtEKKhWnX
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

Commit afbe4bc252d9 ("media: v4l2-ctrls: validate HEVC active reference
counts") bounded the number of active HEVC references in the core but,
on purpose, left the ref_idx_l0[]/ref_idx_l1[] values alone, because
userspace may use 0xff for a missing reference. cedrus and rkvdec still
use those values directly as an index into the 16-entry dpb[] array of
the decode parameters, so such a value makes them read past the array.

These two patches guard the DPB lookups in the drivers and keep writing
the index itself to the hardware as before, the same way cedrus already
skips out-of-range H.264 reference list entries. Only cedrus and rkvdec
consume the HEVC slice parameters (visl only traces them).

The index part was first raised in Pengpeng Hou's "media: cedrus:
validate HEVC slice reference lists" (23 Mar 2026), which rejected the
values in try_ctrl; review moved it to common code and then limited it
to the counts because of the sentinel, so the DPB lookups themselves
were never guarded.

Based on current mainline (f69035c81d). No reproducer was run and I have
no Allwinner or Rockchip hardware. Build-tested with LLVM=1 W=1:
rkvdec on x86_64 (VIDEO_ROCKCHIP_VDEC=m), cedrus on arm64 defconfig
(VIDEO_SUNXI_CEDRUS=m).

---
Orkun Emin Sarı (2):
      media: cedrus: h265: don't index the DPB with a missing reference
      media: rkvdec: hevc: don't index the DPB with a missing reference

 .../media/platform/rockchip/rkvdec/rkvdec-hevc.c   | 38 +++++++++++++---------
 drivers/staging/media/sunxi/cedrus/cedrus_h265.c   | 20 +++++++++---
 2 files changed, 38 insertions(+), 20 deletions(-)
---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261230-hevc-ref-idx-dpb-dfcf6e858ca7

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

