Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797961915;
	b=qsf4/vLDUj1ATYF0m+EEqGHj4sXj+flrYlN35f0Jgi95mPTxQWwTaM+K8scb8alID+75
	 NlxjPGQbw329nSjHhliYOEsrAPL5irqDhXFQEZOzlniRpV13h/C4zlcR1Ef8JEZkMQ67H
	 mwJDlLwvcDVmPqb79rR0EUZsB/d/kkhUYBJ9scyttZeeVrczkRzajlLhI9r88XLfVuzZo
	 L+TpN8lDr4/3+t1ScXnZV25Ydi7k3vBPu6F+jR/d7+DyRePC1SQ0RHMsWpPwXZW33sRA6
	 NkHP938W5PwdoF3KzkB9ZfWvGRMM20TSHBxy7gjbh7x+P/kvAhFPjsifoezOudQDHIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797961915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T5elsGqxQrnNXbT6NU2ftrggyF+elXezWXBqgPBSMZY=;
	b=CW0Q7xQ5aQdBhlFaeO4Uj8WkUaxxmXTK6okdqOgsYwlLvviWl4vOFz3tnNxXcjjiIHKH
	 1dzJll8U9u3xQ5reun+x2gtZ5aeGKMjT7yM3OufhJdf+RDt5a9kniGIz3oL+TzEP0i2RC
	 qYJeS4SNuCWcNxeSzQ38Ua0jbBnP2hU/W44Pbir/Lm663IqpHViwsD8va/20luSvjr95B
	 5DfqrNAHeZ914rIxFGp8/PNALgvjJvtpRTeUZlX3NPWGkbAqOrLke6cKGMCfX1vayqV3e
	 QA4M+XrGobxAH/UJxTChTMYGnPhdLRjFYnoDMOXNUuIZjwcFrjEq4IQwGXAEfFMECaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GZLoul1i;
	arc=none smtp.remote-ip=74.125.229.132
Received: from mail-dl2-f4.google.com (mail-dl2-f4.google.com [74.125.229.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1465B606A333
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 17:51:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1465B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GZLoul1i
Received: by mail-dl2-f4.google.com with SMTP id a92af1059eb24-1b5e3f5d33eso600370c88.0
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 09:51:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797961914; x=1798566714; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T5elsGqxQrnNXbT6NU2ftrggyF+elXezWXBqgPBSMZY=;
        b=GZLoul1ikX//dT1xLnIMrQkZsmQXW4b/cElzNCkcLp11UAAKqwtNIJQUAm+sa+SIvq
         Kq6IuG4NZYGW+MSJjxUZytOgSIq79W9x3C3ZemINnK6FKL4MECaxne3HBt0kkAL7vJQ/
         OpFKJW1RmFkoPVUAUZlwICYOAj8fhZwYHISSAzZYvxjTD5TVexm+moZoMx7fFLZp/Cpb
         Utoo7iKhyclyPtrpX56ItzvcznsxM7Agtb0/GHK5R1z1bg5/mPFnjjrneiUgKHUc3FHf
         TWYuGWQMuzrnzlquyS87XZsUs0IDH3VBee88V+MIWuCnOZYnC7ceij4RnDN4uVXBINq2
         dw3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797961914; x=1798566714;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T5elsGqxQrnNXbT6NU2ftrggyF+elXezWXBqgPBSMZY=;
        b=FY4QqdmngAp/MTxVfD6pza95ICOSY+NxpVHcgOhiwbpQuDgn0I8BAqDYPE80nqp2A0
         XHSzrDsdivJtzNMPKg9PMT+JAI/PfCRNgbdol4NsBxD/Y+b8LLhOZl2fjRqGAPii7ycy
         0j704Ab8F7FREKqpbQcWca2z+gRHhWq0ZkQ0D4UbRCyoyWpt0RGCw3XdLfH3hYiv53cw
         /ywzYDG00+4ok8Y1xW1a/tQvidLOxLUorptIZeK2YjnZyiH11AW9aiMFWF7PkD5TvD6g
         DPZoJ/qp7At0x5IMnFuB0aa2cSaVLDv76yTrvjOU/5c32wy8N0JJIIEpGu+diERSfhhE
         CHBQ==
X-Forwarded-Encrypted: i=1; AL+hErGS3N2Mm0nzjWiSKBWncr+Gas1yh0QeANNwZGYgP89XWLuS1KrODZZFSGOClk0b5BR48PHK5pM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGg1HAHVDh4MZ5OuikUvTv8Q6+eYOIo6gxXfHRbjy9idhiu+3Y/
	DuFsB6/Gne+pfoxq7Ox9VQ22RMCIsFQ0kewRsb+v/vxLs+buJ8sFbiA=
X-Gm-Gg: AZFdTZeqLp/aGShDsdlSLFNJGhc4EAOA68k7v569W4UAGsn0rezElBfKoC4kAv34aaH
	QJJOfd+ItdXlkTAggONmDLVUUczfYwZryIH3QIpRwYieSrdvSGHIP2KM8oRjAWh0PuPr7V7qW3V
	52W2wpX0mYiYb4g7qHcjbRv0yIsPmHzgtyiuUcyCm0LSPCBXPQqrMob52kQuN6oZAquah/w6Kur
	Bx9F9T3ZYrU7Eelg+RVEcVUHwmd+sULygsJDZ4SZ7QqCWq402F1Jvd7rBj97rULYyq4l4JCcNXz
	M6FaZUePgS8RAI8/ljzJxN4Eb2hCAzZQ6TR2cWsUj7MJglffSfbJsW8Y6mzajrAnnONK9FrQX0O
	2FhjzPCwxBS3uzPF0LApw6Tu8EKdoNDWeoSKoUlyw1pUKOtmb3qD1613pzaeaHm98tHfVZnqYjJ
	Lym23dg+WXHW7iynmsY493Eump3CP2STXwGfxovw4zEi6gVi9asTFhFCYnrsfk/Oxz5t8bCVNa7
	rIsCSs5BTYA7St8K1IgZL3xX220jlrAkUlIA0xsTf8CWXJD4mAqMKmAAXsXsXBlYB81Gs7//3GG
	kEHQLzhLa+avs/67krH+gEdtqFSa/q46u+5YkIMCHA==
X-Received: by 2002:a05:7300:2d06:b0:35d:4185:5395 with SMTP id 5a478bee46e88-38b182a1962mr4018131eec.16.1797961914184;
        Tue, 22 Dec 2026 09:51:54 -0800 (PST)
Received: from localhost ([2a09:bac1:36a0:40::2a5:84])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm9441980eec.15.2026.12.22.09.51.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:51:53 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: Harry Wentland <harry.wentland@amd.com>,
	Leo Li <sunpeng.li@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Rodrigo Siqueira <siqueira@igalia.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Alex Hung <alex.hung@amd.com>,
	Takashi Iwai <tiwai@suse.de>,
	Fangzhi Zuo <Jerry.Zuo@amd.com>,
	Simon Ser <contact@emersion.fr>,
	Daniel Stone <daniels@collabora.com>,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Sashiko <sashiko-bot@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH 1/4] drm/amd/display: Fix EDID leak in dm_helpers_read_local_edid()
Date: Tue, 22 Dec 2026 23:19:24 +0530
Message-ID: <20261222175049.1212607-2-muralikrishna2444b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222175049.1212607-1-muralikrishna2444b@gmail.com>
References: <20261222175049.1212607-1-muralikrishna2444b@gmail.com>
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

dm_helpers_read_local_edid() returns EDID_BAD_INPUT when the EDID does
not fit in the sink's 2048 byte raw_edid buffer, or when the connector
has no EDID property blob. Neither case frees the drm_edid that was just
read, so it is leaked on every detection of such a sink.

Free it before returning.

Reproduced in KUnit with a 17 block EDID: kmemleak reports the leak
without this patch, and no longer does with it. Not tested on AMD
hardware.

Fixes: 648d3f4d2097 ("drm/amd/display: Add sanity checks for drm_edid_raw()")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-5db7be8c-2e59-46d2-b3bf-37e1b52f73e4
Cc: stable@vger.kernel.org
Signed-off-by: Murali Krishna <muralikrishna2444b@gmail.com>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
index 2bab812dd0bc9..bf73d6ba51f54 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
@@ -1382,8 +1382,10 @@ enum dc_edid_status dm_helpers_read_local_edid(
 		 * count can hide (e.g. HDMI 8K sinks).
 		 */
 		if (!edid || !connector->edid_blob_ptr ||
-		    connector->edid_blob_ptr->length > sizeof(sink->dc_edid.raw_edid))
+		    connector->edid_blob_ptr->length > sizeof(sink->dc_edid.raw_edid)) {
+			drm_edid_free(drm_edid);
 			return EDID_BAD_INPUT;
+		}
 
 		/*
 		 * FIXME: amdgpu_dm today does not consider the HF-EEODB, which
-- 
2.43.0

