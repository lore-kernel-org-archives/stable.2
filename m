Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263675;
	b=VrB8QtkDaaN2lake0dWdTmu0hAOWwxJG7Pxdyj/WRgnA7OJauV2g55ikdeWWdjMPTPid
	 gaRJhlfgPM3AybRD0DyJMHHHYfDYYDXqqy9/3YFdygqIsFVeS2NZkL+ai8/Lde+PVfNL3
	 EilbmyOm3ScozugVnMixm4yCiNxPT9uBtQ4yUdNIk7sAvUExYhOAEpmMNrxcbUy422orO
	 oEwbG0e0XgN6cMWpl2a3I3t+GI+Ak0uEigrIfVcmBsYBEUAjvsjvVoSE5Z9TAfVRPlZSj
	 /CDjwPs+/ZY+GRRm0DFp2B8lgZaIWaGO5gz+btv3tZolnb6j1L0HMDt59h3+P9UR32g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0IEWdqpi7iJ/opemLt0tqH7v//3wrpWUTqWyICITBTI=;
	b=l4GrhmJwfW2YKstcIm0gOQ9gSxKbuctNNBw6iw8D0VFiFySqxQmThe78qeMcm0OPLUzl
	 9Uk4nr4ityTKqiTNPvx0tWK+Z8hy/ySJKjxidS7L+6sSeWOybV5aaPMPduL+/XECUxjOu
	 lldgayOSfedbiULrMwui8D+HNLhDaYawlWPu07I2mh0wFLJYPXtpfgk+/GCzKQqzWHLp1
	 i2gV0GFcJfTwVGnBJz7lwNiBxB7G5gaKvPWSl5IymYDXxF3lhwOKXOdeMvrV2IMmmBUDA
	 8LFUyL6WV/jLqct04LP4SHaSUN1/o/RtEE9Hz1olfU7o+6RhCJQmJ68Kf0D8oU3oj6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cWwW4cfS;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85D80606A338
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 02:07:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85D80606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cWwW4cfS
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f02ee04378so106953495ad.1
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 18:07:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796263675; x=1796868475; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0IEWdqpi7iJ/opemLt0tqH7v//3wrpWUTqWyICITBTI=;
        b=cWwW4cfS+hYHqXBLj0Xg0bTo0Y8p/+NhxmaIHntar9Z6uH0Rnn0K0R0n1jlndLHwXd
         mpvygGQiDNXMxQnT/32KXLA8uQ85RjXdXkoKB5oxUN2x7+h6ot+28ubgEnpKUYhb9GfS
         Xr8r++wJZKzDWTHaerkA3k5Azzu8pVy4lYqFH7tgiKoMlyQwdJcYhNq/RP2hMxts+Pfp
         VUfbBHrnMNxr10n0gnPShVtgnGIwqTJWGYHTRhVIHSnVu0KqAAhE5YZjy4iQPTtbSMRz
         Qq6klAEWEDZTJvZfzSaj+9v7nX9ldiguEGfFfToXpcc38TveGUiPTBkVWraNZTbk6vkL
         4mVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796263675; x=1796868475;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0IEWdqpi7iJ/opemLt0tqH7v//3wrpWUTqWyICITBTI=;
        b=NpqPSQk5O8Ys5vuvcCDJmHcMNilXJ9T7RIDGJiXGKShIkTPAErh3bToRMo2tCweD5t
         qx3YSfzQFsI442Bur0GZy54m2diO65c9w7lkwXBQEEZVmEV1bDssisdqZtBcihSYACyS
         8rouNff7SmazMd16Fdj3uyqymAP6xMOWXtncxArX9XnwwPRGfVJNkV7N2f9PfnrErdy5
         ZxosJk07ZuCtHJ9Bow7eBhISYPFg5ZhW9TkF083Z2FcxEbcaK8gOxK6Z1MVFt05SCcUC
         /dt/7GUzHu3p4ZoosVjhK1b+9kJjlPo8GIVswYHEATAvpB2/je3sqF0GDt83V8zgghA/
         Hv5g==
X-Gm-Message-State: APuU4Z+8qLKhZQkUMbGc/wNYIRtJeJ0KVM6WTRmn3LRXxY74/rPnVMfC
	PmyVVao6sX9boC3DgL88nfqRVWtC7gh8ODGmlpDTyGGwbuuLBgejysRs
X-Gm-Gg: AZFdTZea6aICEPrS38T5gMjrO9AHiyXxRKzPwcFJ3loGrR8is1vALwOZfrnsO52b03i
	vc40RIbfUxEesfm8+/rX52TpRFRWlIQquViNoS/F1ewqDYZLtC5VdNzNmJtiDAG7YfUV/HbWOJN
	eElIhE/01M7y8G7g2m0vPxpclvkWv504WygjUYxmpejtYGipio+FrAumliq0h4C1waHuGQXBkhD
	XfUHwNCrGPL50ngYQjqnm4PysEUFfwfjSo52SlBEnui6VvhHGpb2VCh44FBG7rLadf3bbUZy/DI
	juOs5/xaTUNCt66BGo2LdZrrTUFgNmh5i7gyupGJNEz+3f6A/kI1O2hSUQAsBelUgXJCOp/fbfC
	VkJ7o3MtsaEwpfbW5ouEIZDfXZLRYPUHSzSMe1PvUDVWV2woC5kur6mfV0ajKb8CvdoSwRQsBO2
	TPMlaLtCIs0fNCQXDseHaDhofu71MsIKKwt17ffVNge/BeDdZNrH2B6A67L5PNnokA9w+5RW+Wr
	NrNUaiSPOniX0YAUF24BCaY02Tl+DbNuWsaqKfsNt2t1VfkPT8y7tAFn9Q8Ml9+HDZ7ARMHaC0C
	c0P4LU89Wb9LDqmw7qrISoQ2zatDVke0B9A6Uge9fU5LAYVQMnAc4+Z4PnOZyv1PCfbxmez6sti
	dsjzO6aAS6tvCeq4GfeAkmEbLkXNJ6vMoi9Ll07D1Sbvj5HRwDZwLhy0xMW/WJM+3RM64Z7zCmD
	rpuw==
X-Received: by 2002:a17:902:f652:b0:2e2:d77b:e587 with SMTP id d9443c01a7336-2f03f1cee76mr480491145ad.18.1796263674629;
        Wed, 02 Dec 2026 18:07:54 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0b58fce71sm157752485ad.45.2026.12.02.18.07.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:07:54 -0800 (PST)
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
Subject: [PATCH v2 3/8] crypto: cesa - hash the last full SRAM chunk before the padding
Date: Wed,  2 Dec 2026 18:07:28 -0800
Message-ID: <20261203020733.260995-4-rosenp@gmail.com>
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

When a hash is longer than the engine's total length field (0xffff),
mv_cesa_ahash_dma_last_req() pads it by hand. The padding is placed in
SRAM right behind the outstanding data and the two are hashed by one
operation, or, if only part of the padding fits, in two.

If the outstanding data fills the SRAM payload exactly, none of the
padding fits behind it. That case adds no operation for the outstanding
data at all and transfers the padding to the start of the SRAM data
area, overwriting the last payload-sized chunk of the message before it
was hashed. Every message longer than 0xffff bytes whose last chunk ends
exactly at the payload size (1920 bytes with the default 2 KiB SRAM),
for example any one-shot digest of a multiple of 1920 bytes, gets a
wrong digest.

Hash the outstanding data with its own operation first, as was done
before the padding handling was rearranged.

Verified on an Armada 385 (WRT3200ACM) against the software hashes,
with random lengths up to 140000 bytes: about 10 of 40000 SHA1,
SHA256, HMAC-SHA1 and HMAC-SHA256 digests were wrong before, all of
them of that shape, and none of 60000 after.

Fixes: ab270e7055e0 ("crypto: marvell/cesa - rearrange handling for sw padded hashes")
Cc: stable@vger.kernel.org
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/crypto/marvell/cesa/hash.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/crypto/marvell/cesa/hash.c b/drivers/crypto/marvell/cesa/hash.c
index d2fe96d865bd..9fd3d5c32312 100644
--- a/drivers/crypto/marvell/cesa/hash.c
+++ b/drivers/crypto/marvell/cesa/hash.c
@@ -607,6 +607,16 @@ mv_cesa_ahash_dma_last_req(struct mv_cesa_tdma_chain *chain,
 			return op;
 
 		padoff += len;
+	} else if (frag_len) {
+		/*
+		 * The outstanding data fills the SRAM payload, so none of the
+		 * padding fits behind it. Hash that data on its own before the
+		 * padding transfer below overwrites it.
+		 */
+		op = mv_cesa_dma_add_frag(chain, &creq->op_tmpl, frag_len,
+					  flags);
+		if (IS_ERR(op))
+			return op;
 	}
 
 	ret = mv_cesa_dma_add_data_transfer(chain,
-- 
2.56.1

