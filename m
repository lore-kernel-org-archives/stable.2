Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762881;
	b=krQMo1U7Bo/pL1YTFowpBeaqrLX1heCGcDWYs0tX/hrxdnaL9198pxKyCjIRkkfK+90z
	 /ZKjsnLr1U11XrfJGEGBA+zQBrbg6gZ1Fr8AW5z9ULBuUfmIoQKm6x45+naixmkW/JbfR
	 LmtQpidnTwbyGVkKmS524wfOVEil78JPShBO6rOkhOYMixlqNCqSalUgDLi9pUFhYG7Sf
	 wwNB9MBOCY8JiPJaaxKnmaJPj/vtVQSBU5FkLlA+/anI5lvx3L23Bj2dQwmShjB3SehR8
	 wHfiB9GK7Z+dT5d5YPXt39kRpp5cv4h6s2utDy8ttC8gi2f7zJdiI15Jy9Z5alyo16A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=mXj1ZeZGQNPkf4k/HEeGG7uJZZVyQxB7mXX74rOpFas=;
	b=PM9Ms3F0vHsxWAf+16uyGkSeYE+BXkzC39XwIBNNqevP8uP1l84xNQck3jCmN4FGCMJe
	 gFYS1HqiI2NaKA8Uej7mUZgknjSkApNZYOw3GCxAro7nBH1sJSJiyk8BCdgSi50+CEuw4
	 p5nfp4KMXigWXV27rUs4ILQKq9RNIrxxvTAt5WXZnwJTVwdI5NfTp+K3M3GqHUCYPhzQ+
	 pqWcp8K5HBi1Ohdx10PMZ63X57TP429f/BjLhI9vYQL9BW0Y6TmyZ5GcNWuWVoabFG5/v
	 hqzTgrFvAd4n2CrHkZ4mnF0NjKxks9a9K9Dd2shzJwNUKO32bdw3bSoM+4r1oUsXevg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ydCn+Tkl;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D546606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 00:21:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D546606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ydCn+Tkl
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so5173811f8f.1
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 16:21:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762879; x=1799367679; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mXj1ZeZGQNPkf4k/HEeGG7uJZZVyQxB7mXX74rOpFas=;
        b=ydCn+TklMiaqqtwinVgZ/xjl7/NE80Glt+I0in737MSNEO1kcLPgkYDK18WIwyLNkH
         aA6QHAvjuV0DSMiAY3i+rLnNd4p6rgNwoS8Lhif44zZ3aWCjDJKpLEnsVP5ouIYZzG5+
         jQbx12p4PhbOWr6Svs8tzLHm9aEsMzoIvyRmsMk+ZYPdxaqsvgoE/64/jeHpyjZywsE2
         wqGSiARQ2sJxR87+UicnJvpgpxrLf5AnOzKsKKZMPVoBBQYnpWxQpCSHh3AYw/g7mKKI
         uxPKIjaxGUFkE7j6C1LOab7kzkojaxSU/4CCLUTkIYtwk/HiHB4WjrtG2ugWRXwWJ6kf
         2bdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762879; x=1799367679;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mXj1ZeZGQNPkf4k/HEeGG7uJZZVyQxB7mXX74rOpFas=;
        b=yCadeENx1xa04EpsJEIcrQTsVu/VBc7CnV5WRAnzY86cVWpoxU3Yu1mUgR4JE7CSOE
         dvf/HiF4ao1O94iuGYiaMAn8fvPAPZD3m5vEJ4QojHKkCXLGmZnGXsAxo1I5bg0pWHwF
         2Jdu838rBC5HHuKv+JGajifLH/pT6QzoI8+Zbae01UttGR6C01xLx3XypR4K1af8nF6B
         XSErypYUPWB1eFEjsu+NZ52WoJQWMo6ctpQyfubzqMG6FT/XRWLeO2Y5SHgNTuzQzvgT
         cVqBQWlebsxOminUQkMlwIZ6ZSCG6bIL7pQlM1Bhixx7Iug2P4VJIY5oSiQuIzyVapvd
         c4+w==
X-Forwarded-Encrypted: i=1; AL+hErG00fVHoE8a563kg3EgMFacC4ot7eXkMxCgp7oofUXb+AGlXEp5WdDT2ZnATnDszFhCvOgy4ZY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYJEjn4V4DESL4Uww1aHtStEOyBeujpU2iLAHkKPyXVI1pJwDg
	P1TH4kZpV0wdVLGjZu76eTgSSEw4QFBdUKgk1/nuY/aRGm3RiuGl/QKc
X-Gm-Gg: AZFdTZe8HsKGkJEBafg6nlQHE0UDoKpIiY7Fpf1p089zM7W7WiKg7S2vFuAbLuhY8Mq
	T01be4A81z80dA6ytqHAHEzClvCtoZvB56HIZh2M8kCr/1dl0cRdBdKu6cVMEstkeRN7SAOG2Hr
	ZX6hS2I6z9tTw8ZPfS3wHCbBEhUHpTReUCz9H441lVvWHZYfmYfQ2M/dyPNZuQD8GcTNfAMgF3I
	6X0zt9XgS22LWj5ifKkRtyh+Gg+eAjZQEBB3VPEZX1TCajZQYtv5cOYa5l73WdXY7Ldn8SfJlir
	TWcYB4NaZimhosoj0D9dVhjjbqY27wAL/cev0lHE/xpc3XpnMhSQa22o+JrFaFoBavS4XnS8I0t
	vyFX8qG7LbT1O8jk2zXoKO7Pwign7gxWluX8ggWQsyJCMUps5bxwsoTigfTpP1RntgFgGkc9wRH
	Qg0bcQQUdkbr8dWlSNwMSi9A8m2Vwg7Pvg5i6931fua7qe5sYVWGIA0uHtBvJu3m5YB/SDg9xaO
	EfYOpcppQWoGN3aewhdKMBD4lukdtOPVgA+tbdRmWkJBNNdXYH0wi8snLwJKukT0txxtRXTzoUN
	6logHcj1ejstcCu8n0OiYkom74yLpkGCbMWvB1fNjpjuFujHsfkHcknRJ7DQZ4ExngacJv4iTVz
	dzY/+
X-Received: by 2002:a05:6000:288b:b0:4ef:905a:668a with SMTP id ffacd0b85a97d-4effe7c3c2bmr46155123f8f.49.1798762879407;
        Thu, 31 Dec 2026 16:21:19 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef86d7efacsm72849226f8f.38.2026.12.31.16.21.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:21:19 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Subject: [PATCH 0/2] drm/radeon: CS parser bounds fixes
Date: Fri, 01 Jan 2027 03:21:11 +0300
Message-Id: <20270101-radeon-reloc-idx-v1-0-2ccc54b3363c@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXM0QpAMBTG8VfRubayiZZXkQvbDo606QwpeXfD5
 a+v739BRCaM0GQXMB4UKfgEmWdgp96PKMglgypULVUpBfcOgxeMS7BpO4V1RpdaV1oZA+m2Mg5
 0fsm2+x13M6Pd3g7c9wOqPXtPdAAAAA==
X-Change-ID: 20261231-radeon-reloc-idx-cdb8388582bb
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762878; l=1555;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=jGb7yQXdUpCqAy0HWaEkmzP5C6fZpRlYc4yEWrrxivs=;
 b=yNawawxW7s/fPKGHEVthWScn9tmjqcwzVd2zSTVgYz72Q1wL3sh+KK4tEzt72js3GUltawghd
 gd0J/xEn+ZnCqMp0eY11ueahzlfDGvMHZvngKGK5J3WYgQ4gxKRxxTH
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

Two missing bounds checks in the non-VM command stream checking, both
reachable through the render node:

1. Relocation indices are checked against the RELOCS chunk length in
   dwords rather than the number of relocations set up from it, so a
   chunk length that isn't a multiple of 4 gives an index one past the
   relocation array (with length 1, a dereference of ZERO_SIZE_PTR).
2. The r6xx-cayman async DMA parsers patch dwords after the packet
   header without checking that the packet is complete.

Neither overlaps with Zijie Zhao's pending "drm/radeon: Bound the IB
size of non-VM command submissions", which is about the IB size
computation itself.

Based on current mainline (f69035c81d). Build-tested with LLVM=1 W=1 on
x86_64. Not tested on hardware, no reproducer was run.

---
Orkun Emin Sarı (2):
      drm/radeon: Bound relocation indices by the number of relocations
      drm/radeon: Check that async DMA packets fit in the IB

 drivers/gpu/drm/radeon/evergreen_cs.c | 28 ++++++++++++++++++++++++++++
 drivers/gpu/drm/radeon/r600.h         |  1 +
 drivers/gpu/drm/radeon/r600_cs.c      | 31 +++++++++++++++++++++++++++++++
 drivers/gpu/drm/radeon/radeon_cs.c    |  4 ++--
 drivers/gpu/drm/radeon/radeon_uvd.c   |  6 ++----
 drivers/gpu/drm/radeon/radeon_vce.c   |  6 ++----
 6 files changed, 66 insertions(+), 10 deletions(-)
---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261231-radeon-reloc-idx-cdb8388582bb

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

