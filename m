Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796195108;
	b=ws8VorD3k5b3nOnoR/ZAsy/sxDvGLuhU36qRNhN2aOexEk6FV8FP8nt42cevdvcYCuqh
	 PqbMUU5JylNd3rTT3afyZNYu6MEq0M44+bhYeKPCphvR6fXMiKVPHtAJKpYh0lqMnHBA3
	 6UBhaUW+zWSm+RqrBRZg/AXJzsos1a9JwBpmTBauyiXKAK6m4vsV+be90UkPlptiruC3P
	 XoyjRPtopar+hS67bkqp2u76P0XX+BIWm4Hl5g5QqhnVUVwJ6f1XHuYIKlHK/1f4Fj2UO
	 qV5NPno7IERAv+iJOijNDLTlRiIhXj4KptoTZvaDCeAbt6gmp2O91qE8JMCu3MboTdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796195108;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QjbEG83tHd3y7SY3FnM56spm0rNDDceXEVoeSN7XZdE=;
	b=KyKP6smE8eS5Rs6jLY+R+ZPnyI9o2qilu8y5un7jb2l2eV+DFVkpOeYe0DNphgRx70sN
	 lyutov7hmK/o8I5X8BRZP7npx5PLk47BsR0R426O0KbbWbIcwXNSWL7UiOVVN2zuQuyjE
	 7m5r1reiqsHvqqrbZd7MvGw372nkTsWUIMfy5A6cp8WAK38XA2qsUjAIFU4QLCFHFiYGl
	 CA+kHgEbLHRGwM+tSsJ3wK7lsnXqJIhfrUhamonB9m/GCO7L2dxF9Nobd3KOWR/4mRwS/
	 c25lAqxLzZ/bDWaT858Hk4mavT/g3Veps7orTc2FIHN/ug/cadICMF6HyEPtxX25MqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="a8HK/MIm";
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DB68606A336
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 07:05:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DB68606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a8HK/MIm
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5b910c838so3072809c88.1
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 23:05:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796195107; x=1796799907; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QjbEG83tHd3y7SY3FnM56spm0rNDDceXEVoeSN7XZdE=;
        b=a8HK/MImnssW5Zm1D4FfUUAzD2cVfAlbsQWRU+llh0x63T+J28s1hO0bCEfmH3/OuB
         JEslyUgn/C/vnKLpZG40J2szUsoWtKoxckiPHKqpW6b8zaCDrlTCIM0HS2zcOP0nLpX6
         qH/zeHewu9NcAfKsxbmJcFJQyXnBt2/w7Kdek/w1NlHs5i1eN+aNWPWD+4fvYRwKp9aw
         hFoIxaWjp+9ceyjLDewsWL0W1rPvQL0hgCcIgKLyQPtUWiiZKjbS9YS3YczESIzeYv2a
         V8rW8nl1HEZe2G1PvM9a7uU7pSpvrt5+90QvFV8K5vAlSOoLYEI6U13ofuaXYdMidyBU
         CE3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796195107; x=1796799907;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QjbEG83tHd3y7SY3FnM56spm0rNDDceXEVoeSN7XZdE=;
        b=jtJ3kT9uyA4ynxOmV90mr237q+C3uX3NIk4vrtd5I6a0zyR9bErESdKn8xUVzWYZpC
         Cduucatrn942a2aDrhJ8X+V8fImVMKiNUT5X/t7uDJntAzwe3ARaHPhCBYEgn1/xxveY
         1+emhvLORUPqieNgin+gEMIqoE2BdJ86MsGe31Oo+1FTxM0HWFSqSszy5tp2YFrdLEMJ
         QGN15YuKt/Lt7vhwxzaeqZ8lpHNx8SORJZ8HZZq14EsRr1+sGdEBM9HKekDpyPENqmWV
         hA3RnmR5ru57Ku8iL/Zzvh95CMVPyM7MX1ydf2HthBzwOnddbfPWzwt2LdRYkbmoagm/
         j9HQ==
X-Forwarded-Encrypted: i=1; AL+hErGrx/qbd17sbmfoZMfuhvWyQgHY5YzRrRUu1nAKYsOm8WEHrpsHxMyjBnbrlepj0mChUqxDOsM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9QA48tBWdc9WTJ4cls2mgw3FTHxv54Kma50VW87omd61eeLoT6
	EFqnKRkhZ1URs7dKKSB0xhIl9gS0EzywzHqAKu3lR+p+aeMJHQW89l77uB34fA==
X-Gm-Gg: AZFdTZd4ntlNS/1AXutTaObLCBJ7ej5+fTq0SeAZXzzOxD+uFvicET7yK1pSG5bhpLq
	F/ZlLTRixH0zEdilgizZMF+5hzSuvMKAbrYeFHnhQLJ9cf1fqDN+qKh8lS4KyVx75u0VMPdgMEM
	0SATuLvqtHbY5W9uKWCWb80ODk2ojMQbCh3QnA31Vy2/xN9oWV+pL195vSv1QcuGrRh6dfx3iBf
	v7XHlqCwrLxDb8ne+j6ZHWHMXqiY7Od3z0WcQoLm395MvrNPqnbMBu6qzMRUfMFxYCYQh/QTD5x
	dWSI12YfA85tg/rbEVOGDJFDWbmGzRZwiR+QxcdvUDMM9G+/IClrIiOWIjabuCaiiD8V53QfyHR
	tqCDKTnE/ZmWAJ5WFNAdnVsnvMFIlsBWke4enOv56P1/U7+XW9d5gDz2+9eQnc0GJ+7JUoxEZoF
	h7vkoJwLFrtXyCHkAlU+pGYxhqscpuGJJVlq/C0EsiXmY/Q5cZhgkSLQoTU83UBteg2yBuo4gEz
	b25saYajWyAIxjY+OVURr4SOZEC/dnpwvIIFu5tpTCmy/cAHS6aG/+As0hG0qSYT7DAKx9/mR8N
	8ucXhERRGM6vJPMI+y9qINtAc7njsdSHyp05ZOBZMcTN1bOnbrluSBm/OX9JkNMla648QdOHsxY
	=
X-Received: by 2002:a05:701b:450f:10b0:1b5:22fb:848d with SMTP id a92af1059eb24-1b56f87ae7cmr30467839c88.16.1796195107161;
        Tue, 01 Dec 2026 23:05:07 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c3052sm89425931c88.1.2026.12.01.23.05.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:05:06 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Clemens Ladisch <clemens@ladisch.de>,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 4/4] ALSA: oxfw: bound the current format entries to the response length
Date: Wed,  2 Dec 2026 15:04:52 +0800
Message-Id: <20261202070452.732525-5-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202070452.732525-1-maoyixie.tju@gmail.com>
References: <20261202070452.732525-1-maoyixie.tju@gmail.com>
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

snd_oxfw_stream_get_current_formation() reads the current format from
the unit into a new 512-byte buffer and parses it. A count of 254 or
255 in format[4] can read past that buffer. This response is not
cached, so the check at discovery does not cover it.

Return -EIO when the entries do not fit into the response.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Fixes: 3c96101f1900 ("ALSA: oxfw: Add proc interface for debugging purpose")
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.

v3: New.

 sound/firewire/oxfw/oxfw-stream.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/firewire/oxfw/oxfw-stream.c b/sound/firewire/oxfw/oxfw-stream.c
index 858f4b8a4656..40f0267cd1d6 100644
--- a/sound/firewire/oxfw/oxfw-stream.c
+++ b/sound/firewire/oxfw/oxfw-stream.c
@@ -501,7 +501,7 @@ int snd_oxfw_stream_get_current_formation(struct snd_oxfw *oxfw,
 
 		err = avc_stream_get_format_single(oxfw->unit, dir, 0, format, &len);
 		if (err >= 0) {
-			if (len < 3)
+			if (len < 5 || len < 5 + format[4] * 2)
 				err = -EIO;
 			else
 				err = snd_oxfw_stream_parse_format(format, formation);
-- 
2.34.1

