Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796220093;
	b=X5lBGWh1fhsHEONumcNN6/UlMoOWx7AbpY4FnNOui83D4Jz6CQ7OlGgwnNlTWGDT9N0p
	 z07lpR70+UmDK5V9aT7Hqfti1CxujqknAtIqtgM0dFCIYnL+A5TZtY8RydR+u2ZptKo3f
	 GrgnVIfN+IjxV7O55TAsAB1A2WDzK1SvR4BGlqwZHHouhq9jtt5cLmuUg1tBPpNgUy1/g
	 eIHsdKk8xBr3ZPzOnuAbw4RSXih99ppVldqKlkXeOACFzAPYa+pBN6488U0LvWUxghe6P
	 NJ3f8WLT80OdK8D8pP1FBlT+iyVIULhWtUSi/TbGaali6vMMar4cq3DXmSI8gv5Hj3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fNd/FT4eIT+PY1/YphKZGEd7U24MhOyn+c1xyGsuP48=;
	b=dyzp4LuM/BLzBEy55K9jQg++8QM8uaHFuY97VRbbncl3fxBOMFMa/laVuf1iuGglFFVo
	 Ex7pSTowVJH+fcf5c/MjiGeN72yryEec6d3c8lFTuxM6TarIHgSGK0EsX3r3zIu703elk
	 OE73AVOzFgCF3x07PbTLYk+vaflnM6EyX0FlKQqIK0xUZGmfOseASFtUd1nKcDv+2TFAF
	 ClYsiYc6ic3Si7SwOHUVONEb1h/Y+F+9Jt8NgJbUSfdpEtlXXtKWTHG1OQPpyaWTwBF+1
	 7/3m2ZqA3PGcQZJGFJ1bjyQ2K9wWqv+v1+EmnZKCAoD89T/kV3U8YPv1omjLnvvW11A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y7Xvosn0;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF092606A325
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 14:01:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF092606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y7Xvosn0
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso69062295e9.1
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 06:01:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796220091; x=1796824891; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fNd/FT4eIT+PY1/YphKZGEd7U24MhOyn+c1xyGsuP48=;
        b=y7Xvosn0g0u1GOOTXBrpPbLjUhH9zxqwsbFinL6MIGdP54Er1ud7v2vxdl+ykhluVw
         fCFVqJWSi2iOE3E5VlNwPlpCM8ABRik2R4bDY6LMeNZ9YhKZV4GeiQ2+KtDpa0m7OKNw
         YxTcSDYjFO/tDltZZYjmgA7D5aWGyC3t+5ZowpVixhNzMQ0+OYHr/YtAHS4wC4+gQSeh
         8ubaZNudnV0yOVtxAgbPOoQhsBkJg0EjJwYzXuw0ah1uFRzuAjeVGy6W9fC/fgWLnlV8
         /qA+b7c6XcJ1KyEFfEzG6DPeFm3q8OGlXeoQaR1b3Z/ns5nbt+BDcOyV5KMrXf28yL3W
         v29w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796220091; x=1796824891;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fNd/FT4eIT+PY1/YphKZGEd7U24MhOyn+c1xyGsuP48=;
        b=CKCVLg4uxNXQ+LFmT7yCLHMDGAh9ITCwRsImIDthY2ddAewCEhT/KTk//s39Hi1RCi
         8+bvOpDVzY3I6+ZHZVoIu32nbsL3Ghz5XaOubBl641obf+Uy2fzvHwyogsjx4wTLwOVg
         cOEGsYJ4NcbLb8DXbaYeMofzRHwEkKKEjvvTDGUqVKHt4jYPRAS2FIgso+CFbYbo3I5Y
         IEUJW4KlC2hKmFMg7Vgux7QCSiuzu7eBKQySfckD8Bcd8iVTeqJaI8/nFMyUUujhbg26
         fy2tJ0QMaiFIBtzpTfDzdbIAfvWJazcCGMtBXNUhq4a9IEw5ebeAkdDSh32dEh32XVDF
         iwnw==
X-Forwarded-Encrypted: i=1; AL+hErHOIw53OyjX4RoExqjgp4BfqVVdvrjEeoo8c2BgLw2BmkiZfGwKiMMeF1Pf2/94LNiOGU0jW8M=@vger.kernel.org
X-Gm-Message-State: APuU4Z+pFbrzv2d7Iz3nCOmQ6EgJY4X+/RQJhsZZeBiZ7o92Ci3DCMS7
	vBY/P1hEKWOA6loxSObY/uXiA0IEnp+Jr663rt6u+sh43CD9pmBaIjU5
X-Gm-Gg: AZFdTZcllCwCGRnQOsHbkR3K/YhGFEftDNlxQaehj1fyllnkFtvf5bEIby2zmAc4h/l
	infxXeTo8t+wzFqctCxYd1GuHQo99y34GSnTOeehg5JxZUn6wqrm/0hLAMPIJhbDKfYVExHu8fh
	FTSuBlcknGB22KtVU21/rFsiZlY6zbzwC1WizrNVEUPua48LqR0gD7CCGLqT+gCXBcfykiZ0HDo
	egjMLgOffNlvJsPP9iETDUbTVw0J2vm713aAin1zNds1OoybOW32BmDfj9wWlVY6649gJCVWdAo
	8YiLvgMkRrMBp2lGB2xctiBW694hn1GEtR3Q6gDSqtKNC5stDJAdp9UdQ50CTuemn9jzQ6Lgucs
	rJb/kH6ZybfuTEai3mzNUMPpQ0ygBrDqZTxN1oJO6u5X9jk7oiqykhFdS0cTHAV83Iiai4pBw/t
	YddvO0vXJB/iR4E0BAQ536rr1eucaHeWpReh5ARiYA+JqIBBNO8Pmlc0xDWIunKsauIvLCFh88H
	orlYq3eWnSb4ZOs3dyWueN5DIPZvyp0tJy82RpjFVXO1qpcu2jyL/V704cYwA3HICm2sQsRoQfc
	Vt/VajsZzDHPwGlepqJQtd3kQXm6So8xCOjbxYYjJqBVtdKWmoyUNA72bPnRDCkA
X-Received: by 2002:a05:600c:4f4a:b0:4bb:6752:8413 with SMTP id 5b1f17b1804b1-4bb8880015bmr913998975e9.8.1796220090998;
        Wed, 02 Dec 2026 06:01:30 -0800 (PST)
Received: from WIN-11-2.drag-and-code.local ([196.179.202.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbab390cf5sm678088995e9.7.2026.12.02.06.01.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:01:30 -0800 (PST)
From: Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>
To: tiwai@suse.com,
	perex@perex.cz
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/3] ALSA: pcm: Remove is_oss_stream() bypass of mmap_count check
Date: Wed,  2 Dec 2026 14:01:15 +0000
Message-ID: <20261202140117.1164633-2-ahmedabdelmoumen05@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202140117.1164633-1-ahmedabdelmoumen05@gmail.com>
References: <20261202140117.1164633-1-ahmedabdelmoumen05@gmail.com>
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

hw_params_state_check() skips the mmap_count guard for OSS streams via
the is_oss_stream() condition. This lets hw_params run while userspace
holds a live VM_PFNMAP mapping obtained through /dev/dsp.

remap_pfn_range() mappings (VM_PFNMAP) carry no page reference counts,
so the kernel cannot revoke them when hw_params reconfigures or
reallocates the DMA buffer. The buffer can be cleared or freed while
userspace retains read/write access to it.

Removing the bypass restores the intended safety invariant: an OSS
caller holding a mapping gets -EBADFD on reconfiguration, the same as a
native PCM stream. Reconfiguring the buffer under an active mapping is
never safe regardless of stream type.

Fixes: 92ee3c60ec9f ("ALSA: pcm: Fix races among concurrent hw_params and hw_free calls")
Cc: stable@vger.kernel.org
Signed-off-by: Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>
---
 sound/core/pcm_native.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/sound/core/pcm_native.c b/sound/core/pcm_native.c
index 897975e43..d77045aba 100644
--- a/sound/core/pcm_native.c
+++ b/sound/core/pcm_native.c
@@ -784,8 +784,7 @@ static int hw_params_state_check(struct snd_pcm_substream *substream,
 	case SNDRV_PCM_STATE_OPEN:
 	case SNDRV_PCM_STATE_SETUP:
 	case SNDRV_PCM_STATE_PREPARED:
-		if (check_mmap && !is_oss_stream(substream) &&
-		    atomic_read(&substream->mmap_count))
+		if (check_mmap && atomic_read(&substream->mmap_count))
 			return -EBADFD;
 		return 0;
 	default:
-- 
2.43.0

