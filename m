Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797159209;
	b=2i7VAlS2iSF15SyTS+Z8t/JrzGBaOk4nNlM2e9SlsoM2+tDNva57mFFx6tfheK0NEVP8
	 BkN1/TIKFl6poiJIyXnWf1I6qp1epz+/zIg8zI8CT00FZukzYCESE3hlMpf9b2l82rFvx
	 ZRl3nYNNOZ20eIHLv/053RmeHCIOjSVY0l2L6krubTXH4ueksbPLzVkzUelqUSHWZBITK
	 LkynwKS0z0NdrLsKA+j7Xwag6ZqJ4gXJDebUhWaKlLff/A5rDYcmjosuQnbAyp5br2vBT
	 WybdDLVcC09rY83tn8pTwef9w+mD7KkS5y428EA5AHWHLjPbQUaCAnJwJaaK9F5qMBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797159209;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OlXCbY+FuvVoePRUjrwx81IaXcZZwZNzeEOA2jM4wDw=;
	b=AE3G4HvKjdjIlm22MuoGoQhnxLFOeufg9ytiVmkN9x4PZciRI7nSGbH0ePLULchp5Mth
	 oaNU7hQW9HzDrAmf+TrZYOfngbbKzTGcgvQBk+oKJOdwrE/XHQzc2Feo99h52Iz0qiTfB
	 iDux7oBnopgVLb7GzX5XuRsWdwEB+GGoiazMwSvXPM1vmv+OfQK30onhpd3PXVponXgVd
	 m7VpO8FLFJz0E1LYbEXA+4VBvBzECvOjlwBXhIP0l0r4uGqUNYh0EuGbXwveHChly9rL0
	 h1nfh12qoBCDKEa2WwzkbGDpuZ/EmHXA8488z5J96CX7VmPjzrXMWgJCvUqIi39K+EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RNgNFphn;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 392A5606A327
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 10:53:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 392A5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RNgNFphn
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-389abda70cbso3065574eec.0
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 02:53:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797159208; x=1797764008; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OlXCbY+FuvVoePRUjrwx81IaXcZZwZNzeEOA2jM4wDw=;
        b=RNgNFphn5/ZpA0F+SgOqghj+t2gtURtsqpWDnSD9j7WWyZTkPWdQ/0RZbUN8PmxNv8
         OcL8OaY3aLMR2fb1GdidKy1biAXZDdQeexnXGe4l8DxOLHBbfuy94cPnWfnOx6uO2wm4
         D4DBAyCUx3CGPHVSWNtvxkCs4Hhdyzq3e54ZpjkeZWJD7w28/E27DyfX7BeJPLhRcQv+
         Z0j1fyh++rMEfAvhTop4sRW/8OkWjsx0952VEpGcwu7fk1qVxPui0ppWdV9/I5i2CC1p
         uuNy5Yach7mf9hIiZRH+ORly2C16KILy3hdqRvDcUvZGUYVE9KqzCbJboDNEGvvFZsN3
         ilRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797159208; x=1797764008;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OlXCbY+FuvVoePRUjrwx81IaXcZZwZNzeEOA2jM4wDw=;
        b=ZpIXJm7Mv5i8eg17y3Ho2ZCJ9bDl8N9wmn49x0E5x8LMHnTD4yDMPJecznHQH1bAuo
         KWrpunKg+MJMDNoB4YDnuVybKALtPOQj4ukbo9ri+1PWTjAHal6Ua8K9U832pXBPNNb3
         uVGzBy//1gsvOME5c7nLWwlozami2Qe9HBz0e3jY426fpX98tE4+Y8Q5Z92dvmj3/OXA
         wT3fSEyb+1qX1HhE/PlEggVQjv/3jcGVeOsoMscpgiCfp0+MMpGnVB3RHKeVoxHpJ7ep
         IS/COEKrZNbZ9yd42IY5GDKNdPyuhAUaVylbprKpKy2OVBhvyLejIlw7Ew2xN957wlHx
         EmjQ==
X-Forwarded-Encrypted: i=1; AL+hErHmpKg6bCLR9Y2sDwkUHJN8FtqNUQvB9HZ4MG+25bBEG+BMtnOED6Xt8QPPEXtGBLgYw5wttfs=@vger.kernel.org
X-Gm-Message-State: AB4q+uERuWGFzDj840yB5gapISNLi6/G2bI6vOUlzAkbmQc/XF7lr7Td
	FXytOaQetLPF1NJRPiuKAUEdhaxD+PlK7Qx/XaEHnnAjbsW+egc/SlyL
X-Gm-Gg: AZFdTZcgKMjRX9EXbD3dldlubmFYtGktw8M8Pa0DAOiUxLRmvynCRcAQnNFFGU55rBJ
	xkFkdiEWfn+iWQp+zWVsqYsU3eukLaCbZw2xAcsO7ChLfTOcWNHcDD60cE9B1ULPuKiGvHoWNCQ
	LjT51sYiZHXfNIrjGv9YJxnbAsjZF13mjsBCjiaDA6JcFUn+OSpMzmdTyWR9QjO7S3y3T32Isas
	iTZ11DPjunjV6IwChztZIdDrc91SeXrlCou2PxZjQGgC4XGesgjsXCvEyvYW/wBeCQeazOCnqf8
	LvcMgdiby7mUXBMTlRYwXwACHkyAnAubY0hRCEqfCKDlRF+/avpTrdW6zhQW292AJ5uH1njJ5+o
	+o6Razn0g5MwgFKKMtMrJpIjxX1saBhqeWGWQH70KZWbz4TBfZzUdplKzIbmYXdKek0AYuhCe1i
	TRKPo+ZXnR0mc38L8wYImLCNm5kMNDFckH8Ht3tshFTYjyd8K3Uy0Ch499jo5WDFcn7rwPT4wD0
	AKO8lioZlhn6Wkqkts7Qk3c5OysBoukXz7dpqncsKryJqhghGUUONBkQV8eRmqZCYBLEyEVp33s
	ysWQVv3JafYiyLK30h5wW+SxNA0ddlSe/RC3faIm
X-Received: by 2002:a05:7301:3807:b0:387:5b34:9388 with SMTP id 5a478bee46e88-389f644eabdmr4696354eec.40.1797159208265;
        Sun, 13 Dec 2026 02:53:28 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ad6d9sm25738386eec.15.2026.12.13.02.53.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:53:27 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	nkapron@google.com,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] usb: gadget: f_ncm: reject a max_segment_size too small for an Ethernet header
Date: Sun, 13 Dec 2026 10:53:07 +0000
Message-ID: <20261213105307.238479-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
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

ncm_opts_max_segment_size_store() only checks the upper limit of the
value written to max_segment_size. When the function binds for the
first time, ncm_bind() sets the MTU of the network device to
max_segment_size - ETH_HLEN, without going through the MTU range
checks of the network core. A max_segment_size below ETH_HLEN makes
that subtraction negative, and the MTU wraps to a value close to
UINT_MAX; a max_segment_size just above it gives an MTU below the
minimum that the u_ether network device accepts.

Reject a max_segment_size that would give an MTU below the minimum MTU
of the network device.

Fixes: 1900daeefd3e ("usb: gadget: ncm: Add support to update wMaxSegmentSize via configfs")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Tested in QEMU (arm64, KASAN) with dummy_hcd: before this patch,
    writing 0 to max_segment_size is accepted and usb0 gets an MTU of
    4294967282 after bind; with it, 0 and 27 are rejected with -EINVAL,
    and 28 is accepted and gives an MTU of 14.

 drivers/usb/gadget/function/f_ncm.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/gadget/function/f_ncm.c b/drivers/usb/gadget/function/f_ncm.c
index 247a7fa41e37..db7f92b4efd6 100644
--- a/drivers/usb/gadget/function/f_ncm.c
+++ b/drivers/usb/gadget/function/f_ncm.c
@@ -1676,7 +1676,8 @@ static ssize_t ncm_opts_max_segment_size_store(struct config_item *item,
 	if (ret)
 		goto out;
 
-	if (segment_size > MAX_DATAGRAM_SIZE) {
+	if (segment_size < ETH_HLEN + opts->net->min_mtu ||
+	    segment_size > MAX_DATAGRAM_SIZE) {
 		ret = -EINVAL;
 		goto out;
 	}

base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.43.0

