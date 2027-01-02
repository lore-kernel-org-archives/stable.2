Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798888161;
	b=zL7jdyQj/smLfVpGC/NjijQVhRRiGsDlxV0seMiIzXYX5FMpH8g2xkwUoS8PI78iBx6c
	 HxUtqqde3BbUm2UIfteA/Wb1Wjz2D0tXZuUx7MBxIckeqE4tvB0yyqI6umj2jDhakNh5o
	 VvpmJ2PXy+l1hDc4H0OvLvJ7+p0upJr9SI/6VZDYnz/EVKoKTUB2GSUdENi3mYQlYUv5v
	 czseYOirjjM2XtjbCarKTqqpjl62g3dNFuuAtje7+CCq2B5mLDPPsZXKPKm3IhQe4k2gW
	 dAVxUi9RBBgHLxTKrSKT+shbc4GzOT5jkMGoXB5TUh8CrIUlYhPfD2Xf60Zd2vjU1pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798888161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LlWY+C1VOAo/AbW5tj03WfZjPDWsxnBsqu407udyhIw=;
	b=an85ORLwhUzRUlRW8V4Jly2XVk/aus8DfnrmWtJsxwlMC4rW6ceLxXhq3c4cEDPMsOZy
	 8IqLDugoc4gtzbJbRbYy7+F1zESTf4KT3dZfG1rP1QnwXDsmvWsB/h6z2PqL1C8+ubyWD
	 IrxCuNG24ubYltSnPVugHQvDD880UtZbdc12iQZ8YRe0axzQXwCD7wVLD4BypikL8/ruC
	 wU3FEU1NQeEPU+5R2fLGGTdv9pSByQI3AtO4eeIXvQh/z8tx619MdfJ+UQB3MadxpNL6r
	 1Wo3EPJWdoEaESooeo9jcZEZMeA4s2S/kxO0fWUpIUOo30gLfU8TI1AVCqxK5a3v6/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G4zWBPbK;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AACE606A31F
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 11:09:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AACE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G4zWBPbK
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f7a7d28898so63697845ad.0
        for <stable@vger.kernel.org>; Sat, 02 Jan 2027 03:09:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798888161; x=1799492961; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LlWY+C1VOAo/AbW5tj03WfZjPDWsxnBsqu407udyhIw=;
        b=G4zWBPbKy3XYatRRlBJ13rnTz37bz62I+iVcXPTGmiCcjVw86l0iNOEZvKZwArFl3S
         E4gKiPgmPaw32ypfxX2mmbyBfbQBgpbHryOc1W8pV8Ywesc1s8sTu86FiDcIF9QuiRAo
         MppBIJ+s9NJTzfVj2rIgFLbMMvm838mzdfxwdrBzKqZAk561c7U66MRPd7EzT4pTZn6i
         /hK2B1UBmhO3IbRSEh8uI4AEPCVWyCiADXFfbqdzkNJF4qCnIBAkEsqRAX+mmF7FjrFC
         iMzsyqjgYr+CLPc1iy5SvaEMMuRm04Ey+HxOBcv0C1Jmq1+XP9s97O82hD2XNj2cxUqG
         eh8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798888161; x=1799492961;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LlWY+C1VOAo/AbW5tj03WfZjPDWsxnBsqu407udyhIw=;
        b=ir3TVETN3IpDZRlyCcw2PwsuE5blKSHCUYrxTF5TlPxANrhgAVAq7sq0AMpDgHMFjS
         mw/9xW3xa/an/ityWsWYIseMbTp8ccn1z0hqWlpbDR74a8WC01Z6LcFbuoz+5vjdzvHV
         nHNaBDBZnml+aZhT8LiPb1WOSispQUQLNJ2FtaRVoB5Mhx5Pi2K0QGv+RsLS+5LL/v6U
         2Ag2MnjLigFj/IEaAHXa3Cvn9rUOUvvc2YKBrgdblidqya3nzhGNTiERKaCVC0dctk8L
         PkgMDa6fxT28PlrXv7m58cQhpYE1sfKoHmAUbsTqMAdswdg9Bq0CMjXRgx18kdRzSCrq
         1mzg==
X-Forwarded-Encrypted: i=1; AL+hErENVdplAABD8ZWi+zKphyVy5KFc9JsdYu08BMLgHb32cDF0x/VIJaGjk1hEhSgKDkxDkMnS3g8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdQfMjjdUpOzosxsZpr5k4BiMBOjopCuE2c9NtUPZH7e82P+ns
	dCzMswaSlnzkzGP+ZnRVGB04gdGE/GXMhPtsR/fFQhUb5iXyKFhpbydB
X-Gm-Gg: AZFdTZdrzOnladbRq/uJFC+Q5WxOOqWENPnqBdDpDhprYOnwMUvN4vQMwIBKKlkhhYZ
	4+nCeQAF36HP9JFjpfOjDDXWK+CemaKUfI4EFRWG2dAt2cteCQR0UOAbHDlIgHWGoroEEg5I2nl
	R6Kpr3v6GcCBP0cGUGVhXX4BPtWoHyMM9JQgWZ6usevAUJa6AQY+7mokpcVN47heOrWzIZYCRxr
	k0LR0FTvDYMXm4X2zeMEovuvzgDorlS6Su+v12zS/r3lhaSsqLaSdqSRt+Zr3JeKqdwVqMvjBpi
	zKKLOiWl5t3ECavOwjQ87wdwHfERkR8Aqlw+6VqM0cuPd0sR8xjxESemaCv4a8VGGT5TSYU+Roe
	gpQWp2BTca9pjuPh/R8bWhoWlElYbBCmF92t6TfoGtySbANQqX1WuBGjNfwKZJ6Yg0tDZpQEXsd
	B8iU8odQGVpBvw49Mmbobv71Wb1w7hLWjywihTk85kkvDhSA95H11O7wugJ4hMYxV6dLH2E40SE
	rGi0i6jCfdTXm+Hy0OAO30AQP2ySX4zLYTFPw+V91ccOD7v6El2tnJOaRYh7zRV/rQxq6QmG/8t
	Vu5pCUgP9lE+xODs6MIIk4VccqRpDLsGoF60Lxr5ZFUaQTV9uwcp9uty2nxFw86x73EgnsGJVOs
	Hc3tE0OXy6rZCfE6vQ3QAamQGxZaRqi2++Ig0zJaKlpiZpEnj
X-Received: by 2002:a17:902:f685:b0:2f7:395c:56e4 with SMTP id d9443c01a7336-2f772126fd7mr292679245ad.25.1798888160572;
        Sat, 02 Jan 2027 03:09:20 -0800 (PST)
Received: from iris.localdomain (sangam.nsit.ac.in. [14.139.226.237])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad16esm284199785ad.60.2027.01.02.03.09.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 03:09:19 -0800 (PST)
From: kaseravanshnsut@gmail.com
To: sean@mess.org
Cc: mchehab@kernel.org,
	linux-media@vger.kernel.org,
	Vansh Kasera <vansh.kasera.ug24@nsut.ac.in>,
	stable@vger.kernel.org
Subject: [PATCH] media: rc: ir-xmp-decoder: fix divider left in nanoseconds
Date: Sat,  2 Jan 2027 11:08:50 +0000
Message-ID: <20270102110851.1436-1-kaseravanshnsut@gmail.com>
X-Mailer: git-send-email 2.53.0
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

From: Vansh Kasera <vansh.kasera.ug24@nsut.ac.in>

The XMP decoder rejects every frame, so no key is ever reported. Infrared durations were changed from nanoseconds to microseconds, but the 2000 that is subtracted from the divider was not converted. This makes the divider negative, and the decoder drops any frame with a divider below 50.

Subtract 2 instead, which is the same 2 us as before. Tested with rc-loopback on the Raspberry Pi 6.18.71 kernel: 0 of 30 XMP signals were decoded before this change and 30 of 30 after it. It has not been tested with a real XMP remote.

Fixes: 528222d853f9 ("media: rc: harmonize infrared durations to microseconds")
Cc: stable@vger.kernel.org
Signed-off-by: Vansh Kasera <vansh.kasera.ug24@nsut.ac.in>
---
 drivers/media/rc/ir-xmp-decoder.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/media/rc/ir-xmp-decoder.c b/drivers/media/rc/ir-xmp-decoder.c
index dc36b68..69ab688 100644
--- a/drivers/media/rc/ir-xmp-decoder.c
+++ b/drivers/media/rc/ir-xmp-decoder.c
@@ -87,10 +87,10 @@ static int ir_xmp_decode(struct rc_dev *dev, struct ir_raw_event ev)
 			n = data->durations;
 			/*
 			 * the 4th nibble should be 15 so base the divider on this
-			 * to transform durations into nibbles. Subtract 2000 from
+			 * to transform durations into nibbles. Subtract 2 from
 			 * the divider to compensate for fluctuations in the signal
 			 */
-			divider = (n[3] - XMP_NIBBLE_PREFIX) / 15 - 2000;
+			divider = (n[3] - XMP_NIBBLE_PREFIX) / 15 - 2;
 			if (divider < 50) {
 				dev_dbg(&dev->dev, "divider to small %d.\n",
 					divider);
-- 
2.53.0

