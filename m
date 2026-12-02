Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222673;
	b=cbMFKX9QCgujFy7AetH8srwRIINwIE5j+PQjVNJeOxkQyHJc7woolOcM75Kh0u4FKCxd
	 ViN3dvFoZLKsG8jWtZ1sdY4Ep+YpeksZzn3ujRYc6/XdcTL5IvfnIxtMAdzmK4qNSkCC7
	 ULYbJjuZMcqka3B2b3Mbrrd9YcTgCyzlbQBWRXlvFCSuuY+Gzmkl4DSRTpoW/6oChnH15
	 xYX4hf1pJp8gDFYiKA+A/JYEFKkRZKrCzfiiGOoiLTBceFBzdVOszKS9Eoqo730Xg72MF
	 zBXj/TE/fU5vFTsR4pnka/++S/hiBdI9Kg0jMIkqI2QxOr8gD2CzKCi1Jae/PL9Fy/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+Z8DjhulCp+zLA74apj3pObMTZUYT+kBKdByduSul84=;
	b=Z4LdfZPUFKmE9Mq9WFh5oLC3TrxZHnkvHdEWWapSArWXmvdQfLzXlwTx2TqMFv8ljfQP
	 dO4NPvo/3v+MXYSM9Gb0mCWu8IJhGAKCpTHCWdqvEMKA4GyFJTZ3HNTvPNm4yEWXF0I1t
	 KQMATMOneyDlHNSj4oSKdG6ON9qKrMrpKTpHuI+5cagysDO+uUcRKtb5K9iWjFlQIQcud
	 fjuoeEKFhIe0J9HmP6Qr0GmUd3qtt7OSwRiSxQidIUZtkgFa7/Y/J+0mf33vm0Vh2/Pfx
	 T+tSmP7W5pf0iE1Py2NjIGO2wfVQr5YM8wOxm47HggrkG1x+PPp3nY/V5Z+d4C0eZbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VIb1VX1j;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90EC8606A322
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 14:44:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90EC8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VIb1VX1j
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-492f0a1b685so9511244f8f.0
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 06:44:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796222672; x=1796827472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+Z8DjhulCp+zLA74apj3pObMTZUYT+kBKdByduSul84=;
        b=VIb1VX1jJqKNpqF2LMveVuyQY6rluQLZLFDCQmBj9PdQixMQZy7n7oO/UZp958SV0/
         fgBDE3Qmu8jCkM8YVYWOgrVaUKSrnGxv/caLQ0Mzes+d7tdk8QR/BOUTZZPlybIjGc0w
         Auh1tTgBYFc9X6D8jHaxP2eNjV+oy4DuGA/69lYGRuMjwkSt0BCjfFpHrgGZanpE2sU7
         Xqw2J450twT3CuFODUOQXXFWqvMtL+3bm2haWh7zauvkwltzbUNhHTijBCHlQUlwEO7U
         UC+YZbFbLTtcLmTx2jbOfplBWgqECPTzzBArCHh7aC4Qny2TxgH1AMuypdqWLRNGXZOP
         yVAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222672; x=1796827472;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+Z8DjhulCp+zLA74apj3pObMTZUYT+kBKdByduSul84=;
        b=srMtkNBuDR/qtGQUnw4WbEOPNeyCeqgRtwpLl7eERmgXmgUS5HGOSFVOvCIVHujjWp
         1DwLeEaW3X8Wcv0NsDlM16azPoO7vLPxWlIjhAnHQ7yPLIArrAKiVdIOGZV8HVa0d9o8
         ub2d4QOdENx5ZkIJMhy4/ZB/+Af8EE5GP8WBvZTYxhS2X6Vpn9T083RNpizSTqbYRs5y
         YZgKfLs4zzWjyXbh5UP3aRS2M77sycPF8N/ISDBsnr8d8JUKevJAaxQbg5/r/TwFNHa2
         Eq6xAu1S1EflbC6/AiQfqV/SaOUl6C+qc5oF0TkA1MrEonL7X9p1eK4YdOuQUDKjSa8K
         C81Q==
X-Forwarded-Encrypted: i=1; AL+hErHRwNye+fORU2hXhYNmvseB6EYCbUFYBR8LqyHBol39i/a6IPOntkeBD9g8uclRcPDbU/B1hLA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+xRGUQUOL7sZ9R8lMdbQ4vgUWWPt0/gRVgb+rIoLffCnGF2McR
	msqCtOtdkvtP+UrMJWIlBWWzhRx6BeZ55Mkaiq0gFfPmMQv2SaZha1EaeGFS
X-Gm-Gg: AZFdTZdIxV6OieOrdNPZoP6d4Xg1ybFLhVXVxnPAZHb/95ZTzubTZZyOJZpuMlCxYaI
	O78R/jqfAWykQuRv4JCd+nsWcm6Ne7xcCI/micFyI3Z1cd/PH4dy8ie930DcPQfP1wubioFScoc
	y/tPD7lan0xXrTe6iZSfWdS6WqLNUWI6q+BJalTeVw6iexKBzKnP6VrVKpHCIsSW+yIgKhB9Tuo
	qEK4G98VgcfL44Cye87mxXza/ucN7OtvXS+0koXeLIHuHAJH3vkwcGF2tIPWn7PPpbaahLsM6d+
	P5QPkrrp2CYO/Rkv1q0I4g4rpAGmb81VIzCmeFL691VdGsYKDKdqE557jD47usdP4WhquiZzhnh
	zdnDRX0Us1WTACYHCeYuS9wJDtTwIjXkw95wQ/XPJollnRYUw3dJHMait6JyzccS/prkpPahWFt
	eCinP6K7e8bK6IeSDqzQpiKOz5Y9Sdv34pvj0342Q60Kp1bjrDm+ELF6jdnp0jQKsyd5tXW6uoF
	SuLx+ltggeavAnpN3MkFFsnB1LLPAj3+/IYu8Sb404SXHGLOLnVUtvTUeQkivAwOymbLhRSxM3S
	IxO8O5oC0Q+0hDA=
X-Received: by 2002:a05:600c:4f4a:b0:4bb:6752:8413 with SMTP id 5b1f17b1804b1-4bb8880015bmr916555345e9.8.1796222671708;
        Wed, 02 Dec 2026 06:44:31 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8533579csm933585255e9.2.2026.12.02.06.44.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:44:31 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH wireless] wifi: brcmfmac: ensure tailroom before zero-padding SDIO writes
Date: Wed,  2 Dec 2026 14:44:22 +0000
Message-ID: <20261202144422.4187803-1-tristmd@gmail.com>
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

brcmf_sdiod_skbuff_write() zero-fills up to 3 bytes past skb->len
before passing the aligned size to sdio_memcpy_toio().  When the skb
has less tailroom than the padding needed, the memset writes past
the allocated buffer.

Check skb_tailroom() and call pskb_expand_head() to extend the skb
when necessary.  This is always called from thread context so
GFP_KERNEL is appropriate.

Fixes: f935e48bd9a60 ("wifi: brcmfmac: zero-pad SDIO write to 4-byte boundary")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
Compile-tested only; no SDIO hardware available for runtime testing.
The tailroom expansion pattern matches brcmf_sdio_txpkt_prep_sg()
in the same driver's SDIO TX path.

 .../wireless/broadcom/brcm80211/brcmfmac/bcmsdh.c    | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/bcmsdh.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/bcmsdh.c
index c6dd4148a44ce..315e64ee206f1 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/bcmsdh.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/bcmsdh.c
@@ -323,8 +323,16 @@ static int brcmf_sdiod_skbuff_write(struct brcmf_sdio_dev *sdiodev,
 	req_sz = skb->len + 3;
 	req_sz &= (uint)~3;
 
-	if (req_sz > skb->len)
-		memset(skb->data + skb->len, 0, req_sz - skb->len);
+	if (req_sz > skb->len) {
+		unsigned int pad = req_sz - skb->len;
+
+		if (skb_tailroom(skb) < pad) {
+			err = pskb_expand_head(skb, 0, pad, GFP_KERNEL);
+			if (err)
+				return err;
+		}
+		memset(skb->data + skb->len, 0, pad);
+	}
 
 	err = sdio_memcpy_toio(func, addr, ((u8 *)(skb->data)), req_sz);
 
-- 
2.47.3

