Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263674;
	b=iy0VVSmrlqBX7QBSGmFEQ5+4GqWHfOMC82ZROVALJfEaboxVunPDA6KOsDGvusAWah80
	 rjBrbW1hyz3dQ8aDR076QHTEF+lPnGlO1K+Lqvp3CWV9ImORvgmc3lV+S3dfiYhBrRzwt
	 P0FVTHE7zMXrNxwZb6cPploDqs9sv8EmoEGqA4aBH+wzJ2+qfDP5iIn6e8lIV+tdRS7/1
	 A3bLjzZwircZIZfIW55nud9eiQ3CjD0189vje4GYlpLDd3Bb/o2ckRPkYNP4/kbnaM6Tm
	 RCK2MlClQZ22kInoR6ovaEvYcrG16BX/nm1YD+BbLZ26EvzzqNQSU56W0JQirjNA8UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mpBJGru5fVBRtFtPMWi4nWU9qwL4Q/XqWqXNwHUTQ3E=;
	b=sww/EO51EdBmE5QwLjJiBMBi6rwrSm0LEX+/pquWQkpUtaCzK6KrJ2fXpabDvxmTBiOl
	 TaqPvBhurQXulXg/qMS1MzOQSU6s+dFaG4ka6yy6vXnE69X6E4q2XPJ83Z9e1csOpuYCG
	 PL1zlj4PpmujUm03l6cUP8sYNQOULWnbX9HQUeTOHyKqAjdJ8CQiBGgDwneLaAS7OmE/Z
	 wXFa3I+Se8ulc7EVHM5ORbqtUVihWj49UXKXx1IIFeE/EOJ3wYdZN6y2YGj0wJ3hqS0Tg
	 8s3LPIvUbZAuD51jWBE6ei3c+tL5ZdwITJ1QMC+BKJq63LXy1r+vndcijMr0rGshOEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c5YhOnTO;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FB7E606A32C
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 02:07:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FB7E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c5YhOnTO
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f11330e550so34724085ad.0
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 18:07:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796263673; x=1796868473; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mpBJGru5fVBRtFtPMWi4nWU9qwL4Q/XqWqXNwHUTQ3E=;
        b=c5YhOnTOicKRo/J17NlxlQEJYmOm3ZAndBc5dnsVzKubc+4gAL/8zCSwsThb32hiJa
         AK8PA4KqZ+HyA+Zjhc6h/BgKcRWqq5u9OhANAk4G3L4FM/2kESI2RVtmVWRcnAck+OSo
         CmfHgR5DgUGv4NLXdKevKlYwO7VuXVN/1o5ZYiPdtEIO3ufY8p2OfT3+lQULzUVAVyhQ
         L+KGRmMHULoZ6l2m0XFcbvsjtAdcqwGR7E9wC9I/uKIytWiz5xsLHAPI6ZmKIRArNdBu
         QV+x+GPPFhy2CvmiPSSdskwObf/4UEfbLmi2MtRFOaG9xsFOCj+hHSti8u5JJYtxaWbK
         IB+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796263673; x=1796868473;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mpBJGru5fVBRtFtPMWi4nWU9qwL4Q/XqWqXNwHUTQ3E=;
        b=gMXaftd52wPvQC8bTRH9WUs4WakImjN550YQiv5ugcU5/yc2grgS2lRYknnQKv19dt
         js9eTjP9bwaFrlEwWlTfyV3VuWaOO1VLywBCYBc22qxIpuZEbWyEyoOExK8Wlw2SzmTz
         zktDB+sqDFdV/Q0xwxGIxDjyeLq+JJ51bgaqHVrGIpvZF9ydoI7hgJHvxufWfo36e5TB
         TlZPWoCaIq7WxuyOY5EE1kBWLCdxBE1AQ8ujTu7MVU96MYr9BLpNDrWHQ9NjBbhDTHkr
         rxz8U9hD83lg8BN0xloOz1mRxl4/fEdIs0KWx2yYCOR4vn5ZMeUrIY8YB/0HrvST3u3i
         LV/A==
X-Gm-Message-State: APuU4Z9NRP39qlLLnV8hGSUvQIUN1LUeJVzTHNJRetVaBIlO7KE2BFs9
	EzyJqDhmY95oTmGZyZPCdVExzpAozZ4I/vtJCT97HKaFglMdx/Lg6OsV
X-Gm-Gg: AZFdTZdJ972oALnF10MPrp7xQK/qnyW+1e9Yh7NED6UdSCVSZUMWrxoUsccewdE6jGP
	MATZjXn17EeTMGXD7CBpVqMp3MPVjC10DmBL5KzfC3uMkrmR/lLyQ/Uf9h8N0/qihjdYInvz6h5
	5HhCwBA03VV7b2nmwQHH5qWNeFZMWyP4AD/i8wA8UxwMkRVm3DOn6LXR0hq0//FnjEDZW31kfoA
	5CszqjOTV85fjUDO1isQG/xqmUFdowM+zf8JH2I+dG0FkGJQR/+0Ul8FaIr0s+7g5vYCMR6h/2Q
	cHQs/SF9DYQ/l0PYiXOdkFwKbltGlp/yQ6yI/K5iOjFoD6LmWKHtjD+2JgD3RguHn12XMcX6IAE
	CywOdRxGrpJfzgo+T8heRdR0i4dDb1nq54ZMYSAiddPnHREb3xcVCjBF/ckaeIoiM18aIG5z0u8
	oBcNY+pvZgVsK+ikna7HUnPQt3uHcUhO0W491rmkRmOxnr6gpf6sSJpVqIo8LucwRwQ+vzj/I53
	7dyU7MVTkA78TnFVL0l8T0MDQox/2YbmTxeI/+p4g5Bc22pf4cXgyju0huYilzUQR4ylp7kMStG
	J2paawR5p3WR8KjUNbKmyt0IZFbPBUZWGpKyvc4rJFMwXxSReNHbQWQL7rpAdzPOhMA5g21xne/
	ysxbVZfCc7a6LDJfpOaHtbi7jgCaFb5D82NR8flGpXIZVikaPjFRoEkze/Ehd6XTOIXvkyJGWoO
	0JsBm6Wfv2Ae2MJErUBxbdbDU=
X-Received: by 2002:a17:902:db08:b0:2ed:790:b8f8 with SMTP id d9443c01a7336-2f03ef5a24fmr466543955ad.2.1796263673336;
        Wed, 02 Dec 2026 18:07:53 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0b58fce71sm157752485ad.45.2026.12.02.18.07.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:07:52 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Srujana Challa <schalla@marvell.com>,
	Bharat Bhushan <bbhushan2@marvell.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Rosen Penev <rosenp@gmail.com>,
	Boris Brezillon <bbrezillon@kernel.org>,
	Arnaud Ebalard <arno@natisbad.org>,
	Russell King <rmk+kernel@arm.linux.org.uk>,
	Romain Perier <romain.perier@free-electrons.com>,
	linux-crypto@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 2/8] crypto: cesa - do not allow unbinding the device
Date: Wed,  2 Dec 2026 18:07:27 -0800
Message-ID: <20261203020733.260995-3-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203020733.260995-1-rosenp@gmail.com>
References: <20261203020733.260995-1-rosenp@gmail.com>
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

The algorithms are static and a transform holds a reference on the
module, not on the device. Unbinding the device through sysfs therefore
leaves every transform allocated earlier in place: crypto_unregister_*()
only stops new lookups and warns about the algorithms still in use,
while the driver drops the device pointer and devm frees the DMA pools,
the SRAM mappings and the engines. The next request on such a transform
then dereferences freed memory, and the algorithms' reference counts
are left inconsistent for a later rebind.

With the bind attributes suppressed, mv_cesa_remove() only runs when
the module is unloaded, which the transforms' module references keep
from happening while any of them exists.

Fixes: f63601fd616a ("crypto: marvell/cesa - add a new driver for Marvell's CESA")
Cc: stable@vger.kernel.org
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/crypto/marvell/cesa/cesa.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/crypto/marvell/cesa/cesa.c b/drivers/crypto/marvell/cesa/cesa.c
index 9913c850a861..e2e16f6ad8e7 100644
--- a/drivers/crypto/marvell/cesa/cesa.c
+++ b/drivers/crypto/marvell/cesa/cesa.c
@@ -576,6 +576,7 @@ static struct platform_driver marvell_cesa = {
 	.driver		= {
 		.name	= "marvell-cesa",
 		.of_match_table = mv_cesa_of_match_table,
+		.suppress_bind_attrs = true,
 	},
 };
 module_platform_driver(marvell_cesa);
-- 
2.56.1

