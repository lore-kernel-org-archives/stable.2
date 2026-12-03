Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263680;
	b=Vs62+VFXsjxxW+QxmanmCcJIYTGFqUax8YUuN6erAciz7yImBxqEn5rwkVwwd+Fv1FE5
	 RCkJuPDVjGL90VL8cqj5rFJjpQWID3gxNyXvXcEFnJ70Zhb9DP6mJ2C0Ao47OqNOHX4Aj
	 2vd73OHeivs1F60WA7pIi/GHSiNsk4xfqylBd29afZXiZ21EJoRkepzOOCRfZuQnPOULi
	 hp1kRWgp933/Y60kste33tfkl7q3+Fg7z+jOQRSWzwvrK8/VeRcNU9XpobA/Of7eP8ASw
	 mkX5r9HFNufa8uHZ+DiHhg1E6IwgqgSJ7CLTA+RemcMqkicpNNWudV17MrhkKksXt1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=G1zg7oDnPMMLPkGbaldczgRDAJIrfK55owtXYdnhz5Y=;
	b=X8T1onWR0xwNJz5hpt1ocIiN2zz/C3MqDVUVy2wcPYcVSKQi/2NZzSmhkM2j1ozd0frU
	 f6F4DyIzqxTTbgL4kSkOyxkBOG+JVOZc1U/bBrfFwwLoV1YV+nFT+QfEkijEGrAX9GNky
	 DoPxS4x8XMYX62U5/LHENLt+ZMbp0px3GTonNDFkf9/LSh+Fb/orS8tY2XV5MQGrzdjLo
	 yKXZCeCcWRjNzC2KIFRdl4cRX2NkYVs6NsboxIAESbYtqYjBRBeDbHHgh6hCVKUKMjFpI
	 3DykpXa8SO7VUbZLmzB1Z/pSjEYWZciSOaaZjGVsN/qx/eWp8hLTXLHbIii/ewgNcag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JDDGReEe;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 113DF606A32F
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 02:07:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 113DF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JDDGReEe
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f0414c1062so83105115ad.2
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 18:07:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796263679; x=1796868479; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G1zg7oDnPMMLPkGbaldczgRDAJIrfK55owtXYdnhz5Y=;
        b=JDDGReEeIUciSdmNZcc4rnQy1EJurtJbs2e20/TjdRFzajyjLHQCsh8o3shnEqjQ2D
         gxV30SHIVRU0v4qvGkIM1QVCz0h4euldp6dIpAgjmxMd1bknR+igt/UJsRzd42itbBf9
         jR5AAzDEGkTw7v1TM77xGdzIJddV/wRh2QCsgGD1otDYV9/xsTvFW7BFASuf+ERaf/gV
         YW907oFXwOW62IOD7xAx7ywygdLIgYUUG2Uov0Ku0NAYSvoia5KyzoSzVsoH4UGOAyx7
         lGV/2CcBFTCoD72HXBJnj2YckT9ZCMMAcTwZoqtu6eCqDQgtMryIWMkmswHyB+SQBSsC
         wAGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796263679; x=1796868479;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G1zg7oDnPMMLPkGbaldczgRDAJIrfK55owtXYdnhz5Y=;
        b=VJU1jPf/IIKdcRF55wrz9Ht0GzMNFsljWHxabeIx+cpotRuMcAyOuXXZ9DBG96WunR
         u7MaNk1sRAjvTT7AqaeZ2sh7i7cENaIHJhjbh63b9XzYI5MSruLscEW9nB5EGt65OIMw
         V0GHANFfwlxvPRU7uNf1KBJ9OfT35Dv7Y9b1A4Q/U7332vzypxJxJ+HuvTobDeIqzrvT
         okuUvnd1uhqJ59vLujVRr0/OpaMnU7/NV6ZJ2jVv1+vOLokaSjEIdSNluvduDho4rNjW
         rH+ctZzwoizmybl6d8xhKBW1ZMuoTncv+73LzFSEcbft6mqgvgWTU/wDtJ54vzSi6CIF
         SypA==
X-Gm-Message-State: APuU4Z88EKHWJP073zHQctn99E/dBs3gi0HOaRoy43Kdop+PeIGjMAG1
	MKl4uTrqdfpeRSnMnLgup3Vy8sF3tdoOcE0tiBTeTQWmD6aKjCmITPrV
X-Gm-Gg: AZFdTZfIJHd801dl5dJ9Homr5514Ukhj3amX17z6mUu4OED/GBxQpd3XoNDIi4aG6c5
	EKBYi4xorgZB0+BWbu0+LYoIux15EWSJATkm3XO/GtsQClRjt14y2Q09IM8FaoHvs8UP+YF3sfz
	0jRIOau658hmEBogxP/9z0NaI+N8vJw/Wmxh92XM7SISqV7ccZJGas64A8WcuSVIRq1TZlsvKnS
	wbncEvfgm+5VlUCAzsq82PAdquJVIUAj/jtJwRNcygfkCHmgJJzSMeuJoM45M1Npcn6X7KE9osN
	G18mDqQwS7enhBsJX+nFdiL9fSEjzNcfOtd/ZH5zMwtWIcBCqv3bUil04yfyh/FWVEaI3F97YYe
	x+Unxc4sJVcGSkUTd8bLkKAxzWcB0vAKPmWmBYlI1+1aZCx5DKPyMVc7a0lEK+xVQvXdUseJ+D4
	Gy/Qkt/owQVk6shVhco0T+kdp1bqhaclzzmHaUfEcW/9Id9Zh85GEu6y3p7IyBhOD7yUHvtU9o1
	KcdgyqcoZpWOmBw9WZ3fyFiGWJ6dT65/LAvGY5IEIj/G36l5220XOR4Pqd97ycx1/7sBIK+ZFae
	d0Osdkeb0DHVcTEDnS8bxlKhQdXX38PMvu2DcoCbiGQk8Rau9PA0BbmXUN6TApJCKUZQiMEVCdH
	SyXJLhNsucth5edqQhwo0EeLCo0tt56elq/02HvjNOotvzaxMeU12nj9iPvlE1vRZ78DR6yFg4t
	mK7w==
X-Received: by 2002:a17:903:2442:b0:2f0:2aca:6795 with SMTP id d9443c01a7336-2f040ddd6eemr401369565ad.18.1796263678620;
        Wed, 02 Dec 2026 18:07:58 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0b58fce71sm157752485ad.45.2026.12.02.18.07.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:07:58 -0800 (PST)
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
Subject: [PATCH v2 6/8] crypto: cesa - put the non-TDMA hash padding behind the data
Date: Wed,  2 Dec 2026 18:07:31 -0800
Message-ID: <20261203020733.260995-7-rosenp@gmail.com>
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

Commit e62291c1d9f4 ("crypto: marvell/cesa - Fix sparse warnings")
changed mv_cesa_ahash_std_step() to build the hash padding in the cache
and copy it to SRAM, instead of building it in place right behind the
data. The length is advanced before the copy, so the padding lands one
padding length too far, and the engine hashes as many bytes of stale
SRAM in its place.

Copy the padding first, then account for it.

Fixes: e62291c1d9f4 ("crypto: marvell/cesa - Fix sparse warnings")
Cc: stable@vger.kernel.org
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/crypto/marvell/cesa/hash.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/crypto/marvell/cesa/hash.c b/drivers/crypto/marvell/cesa/hash.c
index f6894ed7c1cc..6fcd78427b71 100644
--- a/drivers/crypto/marvell/cesa/hash.c
+++ b/drivers/crypto/marvell/cesa/hash.c
@@ -253,7 +253,6 @@ static void mv_cesa_ahash_std_step(struct ahash_request *req)
 						      new_cache_ptr);
 			} else {
 				i = mv_cesa_ahash_pad_req(creq, creq->cache);
-				len += i;
 				if (engine->pool)
 					memcpy(engine->sram_pool + len +
 					       CESA_SA_DATA_SRAM_OFFSET,
@@ -262,6 +261,7 @@ static void mv_cesa_ahash_std_step(struct ahash_request *req)
 					memcpy_toio(engine->sram + len +
 						    CESA_SA_DATA_SRAM_OFFSET,
 						    creq->cache, i);
+				len += i;
 			}
 
 			if (frag_mode == CESA_SA_DESC_CFG_LAST_FRAG)
-- 
2.56.1

