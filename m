Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798076552;
	b=TGXmp2d5ZRH5N4//B+kn+/YFTBwZzfzhpiyqDhAbQFnN6v4VsuPvsRAteSaHBpt5rYjS
	 /A0LOfBpNeHFksyMMIAvZYgclSIKt4O0xnoK025wIhBJa1Nzz3v63g1kduQC0wG/nOtO+
	 TqoUKHqQX0nX22rpA2FfE+NXe0X2OTSKPNv24tPHM9pBJt86YmmTquFVaO8dzERvzl4Ss
	 LEQwQU02pWP9nj+3dfH+nZh2GFp9WK50zhzAsgKhsOstNzhpfw7Gjk+/v1NxyDwJ3ES3N
	 UDFzMJKreafO8XzkHd4dz75B3FzemVQdiY9yXJsjJ//SCHfZmnallomDA07Q3DlRBXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798076552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wvwdWW2sN7XgZ7P6Xz5TnufMyj1EDGZ79gObLifo1hQ=;
	b=hy7iCM2ZfKxVCJ8LvY95C3JYmhnv8OfFqBJijlgx4JrfNQ79xrZQu32Tf7ZbR7MTLHg4
	 yPMUq91hJAUSn+KFYMnEjHEB+H0RozV8dq0YWlT+yPQ9NmOQOApViMHgOLXHJkaCt7NjQ
	 YFLWGneu/yC+xETlan9C7uFTn7OY5n41YwA7JPGPbCJhXkS0IxvSM4orMZ3s/EpQ9i9MV
	 qFwL3HYMAlD5iw8aMx9Bc9jiEDBsUKf4rhf4zDaWARqC02FEe6xe5JzzTehewWnwM4J5N
	 S5BHmRN3Ckx4Vmbt4VYKLmUplnj/r79Fssu1eo5YTuwjef0ogfbn+hCEvNZrolEloTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R7+RQRum;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 246BB606A31A
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 01:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 246BB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R7+RQRum
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so1564175f8f.1
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 17:42:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798076550; x=1798681350; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wvwdWW2sN7XgZ7P6Xz5TnufMyj1EDGZ79gObLifo1hQ=;
        b=R7+RQRum319zFHKycs5YZXee1t2XUDSDXh9RzQWXZUZ1hOo9cG7ObWCcEiCnuXpIka
         8khBiFojdm/FFcf9PQTt3K6UOqeEC+0bNV72bK447NdS+DbVKWjuEPBR1OxscSnCPoH1
         QVrEVShi2nfZuDvXFu78ygyxIpZkKF1VpPeGnmUt6HarG9p96LxlzknolwSd2OcxmHVW
         m7UYGxo/pjSfvvlvObUo2te4jydJyyCIvSQQvK2ajwWAUPRSmtIdTSKEkrH2D3IuGLJh
         lFeb6JiBgj/iA1QemnkFD6uuKkgfE6kLNhMi5OuTEXMqsTteyLTOVavMM3iZFZ7UPkLA
         50ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798076550; x=1798681350;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wvwdWW2sN7XgZ7P6Xz5TnufMyj1EDGZ79gObLifo1hQ=;
        b=t5Rok7ZH5LdDD9XKFkISJaveO1HaNeefQe3mLdgGBDrbq7H4zFeqIOtj4ld2ofnB5S
         DiRCtAq+I4TUS9V5nyZCcfIaKn+olUTU2Z9dExqtMJXm3pz4IKAQXSrGNysuwgx5HbeV
         58OgU/05TmYM016feh26FeCf7B15sR7re506F1x7WhMBK4pMzj/k5GsG3h5NYM+ZdNAY
         n/JSxWjv94lkT8Qtc6BIVZOdIlEVq7LFIjT+YAfqGFUaR2eMkGc6kG9t11uj2ygSqJj1
         DJwIlTex1HGeelv+XGEWTpQCZcqBeKm2gkgEcdF/xkRUpgAKHXU16LXtAhR05PCl4yhI
         2lZg==
X-Forwarded-Encrypted: i=1; AL+hErEYOpqrxKgpnLW34GSs07uyTEBuC1dnsbnIBbLqTTmUYRAmv+RjRYmU4OVGJS35VSmKvYpASn8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNqUrSuDxaqigWLDj9wBcrztCVVfyDbb9acwjFMxGcHfa2tEcg
	wBO0Va0udMEHRjOihCp91ouNtLR/ggEd/lDzNWHgkVcWJo9+nZPnY2c=
X-Gm-Gg: AZFdTZc2Go+uGdIFmXQd9GSEAyyT4kXRVwOMFnYuhOH3ttihbSYJAF2OYkiJXBSJo4J
	DoQ2rt8t2Tv+tJQ1EJeB/N3dRlrtAiYMZELs7jlANXMqsihIC/V4iTxapsJAgdEd/Zk6fbvuAxc
	fP0LczQjyfLzEaPoE9vgVtGoKCDhhfgRZSGv1IoUKKzNOmLt5OQnZUmWvITXUbd2CksIRcoW4Qm
	TOOmdDHklnkuONYsBupV8/w1MflBYaS+iqN+HzEGMBvrT2FXcAvl2tHFZv+LgKVKHkdWh35FEd0
	YcD9Nqry2CBK9m2kdLVf+pQy3Wxs1HTnQCwHN7uaRtZM+iGcVVgk890c9WDws47jhl3G83BmW1o
	k5zfWl9vJglqvUGfBdO1hDNiNIZNEo2y+f28oeMMrgWYmg9fmj2Dp5GZc/kMwVDe56WnGPaETl7
	FATdmQuAY8zVuy0aAfX5wFUU+BOmqa3jlViXZuAzvMzMTIAg52bm9EP1Hn7+1dVaeka2A8lMxPH
	C+Oj3QVttaQ8z+Tmusya6e4nLF184xWkInuI5Y3EtSTfU9VPcPiOQoXGv89+UhylcRr4PAEZVNb
	VS2iehv+JezijVvhDhmpJ8WiMRdZfb7YCXMn39PVN04U3NCFib2A8+tG+A==
X-Received: by 2002:a05:6000:41c4:b0:4a8:2fb7:e610 with SMTP id ffacd0b85a97d-4effb77152bmr13963398f8f.2.1798076550577;
        Wed, 23 Dec 2026 17:42:30 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0a61d2a20sm12787217f8f.7.2026.12.23.17.42.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:42:30 -0800 (PST)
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
Subject: [PATCH v2] drm/nouveau/gsp/r535: validate ACPI backlight DSM return type and bounds
Date: Thu, 24 Dec 2026 01:42:21 +0000
Message-ID: <20261224014221.2569290-1-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261024205749.4045480-1-tristmd@gmail.com>
References: <20261024205749.4045480-1-tristmd@gmail.com>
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
does not exceed the buffer before each memcpy.

Fixes: 9e9944449023 ("drm/nouveau/disp/r535: initial support")
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
Changes in v2:
  - Rebased to new file path after r535 restructure (c472d828348c)
  - Added buffer overflow check on backLightDataSize
 drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c
index f5f22173fc2c1..1dec4aaebbb69 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c
@@ -1556,22 +1556,30 @@ r535_disp_oneinit(struct nvkm_disp *disp)
 								0x00000102, 0x14, &argv4);
 					if (!obj) {
 						acpi_handle_info(handle, "failed to evaluate _DSM\n");
-					} else {
+					} else if (obj->type == ACPI_TYPE_PACKAGE) {
 						for (int i = 0; i < obj->package.count; i++) {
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
 
 						ctrl->status = 0;
 						ACPI_FREE(obj);
+					} else {
+						ACPI_FREE(obj);
 					}
 
 					kfree(argv4.buffer.pointer);
-- 
2.47.3

