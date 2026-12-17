Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534671;
	b=lFaAG1B+pg5uWuGLPacLgLxOByCUK7qwoHeFH17G6U2rj5mwty3lWau2HjYknVPtgJE0
	 VLlxcDNtMdw1ijcLAh4GG1SRzmOld0Fz7hwJ2jzmGqvojwjunyMEBzSPi0Q64AHY75F/6
	 Wzwc0+VLRjMz5WX1xhZ4Diwo0AOJYzvj4yERDlkTybkFPDT1UQ8UsRFmOHMdWX8t6vVcS
	 wPwaDt0Vpgl84BtoFUUkcWwxtsDvlrEJ4xLu2Ebg7Z8MRJg3n/Y1tZpKBhOmHTrlBewHZ
	 sfbT3qnshr18zK/LKHBe9tkJviaxW93J/9o+oexJLsE0SCZGG7YaYD3kgvXA996eERw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BJQ2+o/lBP6+1MoEJieZk0FtzO9RR61uPmxSLNK2TCk=;
	b=sdKbW4/tNapSJxtrMIMvGlF48bl1YCCUO7hPBDvMLSlqf2CnzruGzIYFi29kZHEcbWdy
	 I90A69SgLFAnEhhknODOL97cBLAWqO/uRoSAB1k999vFgUu3ZbYB+kELLlENeGuZd8DTC
	 8rp50BcXlRiLrYsbIeL3liXFUMIgS66dS+WX8bKcZVJQMm5NkAU2bmggp0thfyo20QUJ2
	 uITVmrKZAqnRadw+WD5DkZGPb6EXKl+XN5SxU65wcQ1c9s96S7MGopB6TA0ys60iFURKF
	 BAQFfvd3rDuR0JIZ+JbZ0kl6dSNh9FDkLM8p34c2RQXRiXOewuezLDDENn55zd3wmtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oMSirU2T;
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB792606A329
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 19:11:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB792606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oMSirU2T
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-924234c90b7so10035906d6.2
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 11:11:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797534670; x=1798139470; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BJQ2+o/lBP6+1MoEJieZk0FtzO9RR61uPmxSLNK2TCk=;
        b=oMSirU2TfnlgvoE9A6/QGvM5WoA5hOwlxH/dYkVd/yXPxGyeIm/Gnd4iL3IiSyUTsE
         E/LtuMee6fh7tGju6i/fia6MoCqIpuq7cku9laEukvlCI4o08Z4KnxEwYoEj/oty9/R6
         dNRMbiGzTKlMRsw/1YXIpqVRajqIKIcNDL0fUonQDq4DXO3CYZgCDSwfrIbynN8UQpkp
         K7NHDfM0pCTkRNFrefFKdYQGNRFS5+3Xf1woP9vK77qDOgoEuRgasqOdu3RmvFdBu/2S
         swpqdn82HXolHDnNDXzIesMHPmWeslnYYnojl0S4EZet6PAhwsaQ6mR+IsSXA03BMaW8
         abXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534670; x=1798139470;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BJQ2+o/lBP6+1MoEJieZk0FtzO9RR61uPmxSLNK2TCk=;
        b=c6Q54vL+sffW+sOYDHLQ3CxM8lfM3Y1MT4KB6WE12JD9zpMQdHGmxismclrYkzx6dw
         iV4dY/H+eFhnfisIBkRMYmWbsSkvnvgHYmRJ9frcFkjYCPipSCpIJpX63qNM/lPx6wU8
         ggrTi94vO6/fxdxo897lj3RW1CeW3tTxcm/fulICgyZc06jhz1WMr/zHigB833NOy+vm
         s9P7pb6dGjU5tdFKK1G/ZVtuohiydbPprNL7v+sSYWt4AJDtMJrgrbCJ2pubq3QeWTjS
         b+WxlW4x/LcpsAn5veZJBtZPLDfeFkb1KXHagtR4PW5xsYGwEDnD4sB2q4aeD+byFSir
         Lnpw==
X-Forwarded-Encrypted: i=1; AL+hErFmeTRE612z3tSotqeYT3rTDBJpditFhkwgK+nr/6itSBnBfIaLDvsEHQLQVOP6BeA93zZkClQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEv0gAFQY3wjn58iukdrGGJaieO2c0JiF5XSASE44Tr9ByuMd34
	D5WLbYZzNBSFn+Tk0fGLdKoe6A9nT3Ml5o15ZIC+voK5+IK8vFXnr684gnbuB8ngJXPVGA==
X-Gm-Gg: AZFdTZe4kwyVY/exrAqtIZZsrLBmZQwePn4ohfKHnfM5p5x/v9++naHn5KsusQNfvsC
	omPD93m8jWHOU8+4LiD5JbAfV7SPvRsEop5Ca73+3QKvqinsnrxyivMB242Uei/j8tip3gq4VAs
	b6XR/JCVBrGCRIl/2eSCtJQjtkzakXVODg7/3qF66o4Z21hmv2YRbLlP534iNPT9DsBzaUs317V
	adtbv5dDUg9+uLfdcvDmWbmAKOsUJAZJ4fxUIOoUyNYzmkNoXrhXozeczzyIFV2YINJEVfdqC7Z
	HqGCqVV01X5tgdAWDSkt8DzpJyC3FOj8q8YG4Ro9MH7H3cUY4R8ldeeu8QRm7/2eDtp0CvMwfFe
	NHiN4ERN3Ls7cTfYSetNAtlXrBARqyOKFfgBYgDL4xW05aM4TEeWHGlobsw47z7467pDfyM6O3D
	AbFRTfHphcz+RBxZ4axVm3eGPH1e9nNVAFzBeAPVx7VserWQJ9fiQYgLwBbnXfTMCN21A6YLWMk
	ucVFT5nQgoio/WUQmo4nSndOWOVcFieXZ6LL3Gi57lJyyB2kc2LZYZ3XemHiev+uhImm96N0Lnt
	GsrdyrWX3kTY+pp/JU1DvQUpw3z/v9PZkALqEh+8kWqq5FrQlGxrD8vhmeB3fhrybkgjPGV8Obv
	WOSzjOM9VAu0h4QHtYbaW1w6V1g==
X-Received: by 2002:a05:622a:452:b0:536:72b4:b84a with SMTP id d75a77b69052e-56050a34fe9mr45828761cf.42.1797534669661;
        Thu, 17 Dec 2026 11:11:09 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e09d058sm51741381cf.12.2026.12.17.11.11.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:11:08 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: "Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] vhost-vdpa: fix 32-bit truncation in vhost_vdpa_va_map()
Date: Thu, 17 Dec 2026 22:11:06 +0300
Message-ID: <20261217191106.18-1-ndokutovich@gmail.com>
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

vhost_vdpa_va_map() computes the file offset of a mapped virtual address
as:

    offset = (vma->vm_pgoff << PAGE_SHIFT) + uaddr - vma->vm_start;

The shift is performed in unsigned long before being widened to u64
when added to uaddr.  On 32-bit kernels, a VMA mapped at a file offset
at or above 4 GiB therefore produces a truncated map_file->offset.
VDUSE exposes this offset through VDUSE_IOTLB_GET_FD and
VDUSE_IOTLB_GET_FD2, and the vDPA backend uses it to locate the file
mapping backing an IOVA; the caller can therefore access the wrong part
of the file.

Cast vma->vm_pgoff to u64 before shifting.

Fixes: d8945ec41120 ("vdpa: Support transferring virtual addressing during DMA mapping")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 drivers/vhost/vdpa.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/vhost/vdpa.c b/drivers/vhost/vdpa.c
index ac67e7eef7b1..ab35a3330bbb 100644
--- a/drivers/vhost/vdpa.c
+++ b/drivers/vhost/vdpa.c
@@ -1167,7 +1167,8 @@ static int vhost_vdpa_va_map(struct vhost_vdpa *v,
 			ret = -ENOMEM;
 			break;
 		}
-		offset = (vma->vm_pgoff << PAGE_SHIFT) + uaddr - vma->vm_start;
+		offset = ((u64)vma->vm_pgoff << PAGE_SHIFT) +
+			 (uaddr - vma->vm_start);
 		map_file->offset = offset;
 		map_file->file = get_file(vma->vm_file);
 		ret = vhost_vdpa_map(v, iotlb, map_iova, map_size, uaddr,
-- 
2.43.0

