Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798129725;
	b=Ffp0tIGmz0QrPaT2MwDaQihD3ZqU9XS/DBIuQs2fu7zo5CwF9mGhxOQ/nQzFDsvHIayg
	 b8sHt70B+LOp21SCaOIbcK0yqVYuXcjw1C17+G1Ij4DVzi2i+psoDcoTIFRqiBC+t0FFI
	 n7O0eZuphCVc6F6xWa7srWE1+AgGu5pPoCZ4IUuIAITr57RYe3CCiadOIliMXPK+0omFp
	 FKe0zPPmjz8r7jwtee5q1rj92F61slEo/frBNTJkE+jucmJzCakFjv+lcfSCbHHm7CI1z
	 dr1S55VGNZBCBjWQUgnskOCNQmoM36HeU844ec2vBFocw82LPxNkMuusD4vOV3H96hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798129725;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=85K14vP3QkFjSwzAbRmEs7atDoujgVkgKf+ZlSEZgbA=;
	b=J5/qXGGOX28tzov7yQDSPU6t9IUoxGNR8Je3oi5q9QAyA6MFe0hV4B8PiLj9fISunSf9
	 la+P8bwSui6wgSL3oA2lIJPeydALydM89yQYtR7AXnz3olDcspPQx1Xh7NebZa8cMPHGE
	 5zTZTZbjpsv1xzbe80Pc2bUGVLTf6TuHVZMUqNAGU/pGYvreIhUrHQ+JMtdyQqalqLtpD
	 SGFF2ie7oP9+N9FqXuP1QFh0SEsSRRxwockTxWPg4/bbyTUmeKTAYnIAJK8A4HpKgglJR
	 7XVm9RJl2zVzSmgvHTpnnfco+zAfse/5DdXXEE9yqiyIuzDk+heQRQpVH74TqSFh56A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EpT0+Z9f;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EC59606A31A
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 16:28:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EC59606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EpT0+Z9f
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so20454725e9.3
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 08:28:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798129724; x=1798734524; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=85K14vP3QkFjSwzAbRmEs7atDoujgVkgKf+ZlSEZgbA=;
        b=EpT0+Z9faR5Jnn/i2kmU1zuqDacSZEUfaIk/3cEmm78Ac+yFkY+u4AbVAfn4drpoOk
         K4RR9A19CY8CRptJ41hHF3jNc4XdyEGlOb/wWzr+pzN86IEHjuZ36XammQOoVTaihQkT
         ribE0oqFHvES/YNJzJIYRieNOebRm7ujbPb3qtP+EDc1duF11R8n2AQSAx1jXgyEwSl+
         M8fL9FL+1AgexCv13r9Z1NQ1cyKyahLLWLBLN+s8s1rxKmKcjtN7OaOtepbFpSBluZk9
         5c5eKzOH+iWKU11s9vNPRBKyJx71Q3Qo/uLSgI3EnXsIcYRJAFuD1nNqW4eSuEtrNWxS
         vzMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798129724; x=1798734524;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=85K14vP3QkFjSwzAbRmEs7atDoujgVkgKf+ZlSEZgbA=;
        b=r5Lu1fXF2dJT1Z8QdOwMH8v7U1KnOVrxg7EBHpWiCAy37+x0gNdA0g7DMaIXtDQFl4
         Smx8y0wLWIUzzjjRkJHsp9cpcr2NNneG8b05QQWvvzZqRebuZSvBJVgKv9eUAHZVLWgu
         /4g3O8AxH2BgLRj1vOa7DVD9t+yX+Oh5Oue82synnhnI75TlRwwKWbcqIonStgvvWyMI
         lnTpyQdQf02I4PDcUJmkivFszhiTqxCmjRTJ8hiZFEgK2MPu9LIlDKTAysJbzaBb7Gq8
         WhKIDcOzPtZirlF3YgdUJXdtIySroxS/VvcveTnTf9rHNHs22Kpk+yrHb9jo2gyEd7+9
         XIBg==
X-Forwarded-Encrypted: i=1; AL+hErG7QtkuLiFMI4rsh+In8Sz8odQY/ZSldSuTHOn1oduhsyqdGiLKCYZbg2MD2LuYtUKrO4zZIks=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdLBPCBLdAIm3ru14snReczA0ZWrpWWmceV3sa1E66+nsU4Wql
	lMdJ2e49C+BBkWCLLziCJA+R8IJ5lJaOpWfCdwsup0OROHJm/p448Yc=
X-Gm-Gg: AZFdTZehrk4lOjB/xo1SUTiPT2arOyF6g//iOX3GvbYJXoeZiLEB/LlDx/glrhQTVfi
	VHlrIltAofHDTUUJzXntX0avzet02LSjnb4uz0lm/qqA1o4vtgvGyxGUQ/l21vlxFBk4po2ukxB
	gQxvmWwDf9B9blmblaiIIWxRHCD5/KbmpivXicVk9T2KLzUbWrM/wsPfuoHYmhZfJF1iuWDpeuO
	ViA4cGBUz1a58Z8DMaCKK94yNo3c6cbXRAN4hzFXKwy7Ibq1P7tcic2DHvX6MvZ5qpcKJFlQzp/
	NP+8tm76dHohCZGrsXve/5Ri6sm/l3Yi7oHqN7sWzrsyU0B7DyaavYo79/NXe/KheEF4ORbiD2M
	jXB06u8+Hqdpv8klYT485ARhnss89gUOjvi50C9CFYA1ebhPVakLtD9WxqvNntKnGkcBvxpUxPy
	P1sYswbrkkF4QujBINHLskvtfhiPajvJCaDZqOxfxg9lPr42DID8oaUIJOF6adTfrZRbgF52o5M
	+uAJbMlAfZa6UoVanBfKZKt4z+f29sH2E25lBEidUKEImnhbFgTvfFR1nsu0h6ZOYsY3TRMjWXb
	t0cVGB8WdaXLs3FH7duaZ6HOa8It9Xv4Bdf7
X-Received: by 2002:a05:600c:474f:b0:4bd:c336:88d2 with SMTP id 5b1f17b1804b1-4bdcf8bff47mr169198865e9.34.1798129723691;
        Thu, 24 Dec 2026 08:28:43 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa786d8b7sm34868942f8f.12.2026.12.24.08.28.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 08:28:43 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>,
	Ben Skeggs <bskeggs@redhat.com>
Cc: Dave Airlie <airlied@redhat.com>,
	Simona Vetter <simona@ffwll.ch>,
	nouveau@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH v3] drm/nouveau/gsp/r535: validate ACPI backlight DSM return type and bounds
Date: Thu, 24 Dec 2026 16:28:34 +0000
Message-ID: <20261224162834.1785655-1-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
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

From: Tristan Madani <tristan@talencesecurity.com>

The ACPI backlight DSM handler does not validate the return object type
before accessing package fields, nor does it check individual element
types or buffer bounds.  A non-package return causes a type-confused
access, non-integer elements cause garbage reads, and a large package
can overflow the fixed-size backLightData buffer.

Add type checks for the return object (ACPI_TYPE_PACKAGE) and each
element (ACPI_TYPE_INTEGER), and verify that the accumulated data size
does not exceed the buffer before each memcpy.  On validation failure,
reset backLightDataSize and leave ctrl->status at NV_ERR_NOT_SUPPORTED
to avoid sending partial data to GSP RM.

Fixes: 9e9944449023 ("drm/nouveau/disp/r535: initial support")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
 .../nouveau/nvkm/subdev/gsp/rm/r535/disp.c    | 20 ++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c
index f5f22173fc2c1..fc13f67737e99 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c
@@ -1556,21 +1556,35 @@ r535_disp_oneinit(struct nvkm_disp *disp)
 								0x00000102, 0x14, &argv4);
 					if (!obj) {
 						acpi_handle_info(handle, "failed to evaluate _DSM\n");
-					} else {
-						for (int i = 0; i < obj->package.count; i++) {
+					} else if (obj->type == ACPI_TYPE_PACKAGE) {
+						int i;
+
+						for (i = 0; i < obj->package.count; i++) {
 							union acpi_object *elt = &obj->package.elements[i];
 							u32 size;
 
+							if (elt->type != ACPI_TYPE_INTEGER)
+								break;
+
 							if (elt->integer.value & ~0xffffffffULL)
 								size = 8;
 							else
 								size = 4;
 
+							if (ctrl->backLightDataSize + size > sizeof(ctrl->backLightData))
+								break;
+
 							memcpy(&ctrl->backLightData[ctrl->backLightDataSize], &elt->integer.value, size);
 							ctrl->backLightDataSize += size;
 						}
 
-						ctrl->status = 0;
+						if (i == obj->package.count)
+							ctrl->status = 0;
+						else
+							ctrl->backLightDataSize = 0;
+
+						ACPI_FREE(obj);
+					} else {
 						ACPI_FREE(obj);
 					}
 
-- 
2.47.3

