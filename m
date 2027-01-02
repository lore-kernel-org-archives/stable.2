Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.250
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798884911;
	b=Nir5rA1KtIUKE8qJLmI164l+11WC4kkl28x4azDu1hxuaHhM3/3ThRXFJV3khzOoJv/C
	 MTz6f6xj5rxTHTiIfGswV0JWuatjHnnHgcNcBnUKFYcfmph7tYZqMVn3FGDwGYXsQUqq8
	 +v6tzP3HxiXBqqVOT5QmImlkzOitypBHTvwNfn2qFCQpWesG9mzrxEK7Nc0UTl0iLQGpB
	 bsZhiVgnlym0WT989jU2VGvqrXcCE+WinklHrqUkoaJibQr7+vIhzmxKS8Ts9oum3JZPu
	 bh2g5LFpWjfzBovOjOqieT2Hia9U6pFbpAuYJoilKbagslBmnPSSZgTLWOQdcTWACpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798884911;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-USESPAMBG:From:To:Cc:Subject:Date:
	 X-OQ-MSGID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=aGti4eEAS4JanifGa9+97Ziwyiw5wxw7r4+3W9uVZZA=;
	b=cikxALXmDqddi5AE6Yz6m2nn47WXZfv0gcWsyB9MwUSSU8mPnY4jkQq8JIXktDXuD7vH
	 VkLxVM5ww290iCa63svhZTJiFT456dOLazP8tmEVcBcI1LzIQpkt+awYqQJnd4KurDOKh
	 70bKRR9P9FbrAzt4qmcaRFwhN3e4KW84AM5QZ/UJhQ9cQZPB01KYK32ttWS2Df1/WdVgB
	 zGHsKM5qLO6pUrEjoMs0fJ8CuCF8FUpO1hLE/nmFZcP8xLsVAc2pJpRLPSYvN/l1PONLl
	 V09GzcgVQFX6DrEhkbS9YXfKzy1PQ5LJ1UTySD+mmImukQZxexceU1SWEqWJSNsWu8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=URRqyE4q;
	arc=none smtp.remote-ip=203.205.221.250
Received: from out203-205-221-250.mail.qq.com (out203-205-221-250.mail.qq.com [203.205.221.250])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A890606A684;
	Sat,  2 Jan 2027 10:15:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A890606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=URRqyE4q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798884908; bh=aGti4eEAS4JanifGa9+97Ziwyiw5wxw7r4+3W9uVZZA=;
	h=From:To:Cc:Subject:Date;
	b=URRqyE4qSsdUIUee+6RmSmoICBP1yFYFpG51hJmsc2CSIoJlWTLVmQge5aC8ZiWuQ
	 ZZoFRsVQN8Nh82MKOZ+Xygl7d4ggS2TjBeMj2RYRKb62FstmShdT6/E9X6V3lnTeQ6
	 3xg9R12IlMsxaD3UZ/h5tgrUeWpj7ptfqEIuIJXE=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id 3C31E067; Sat, 02 Jan 2027 18:15:03 +0800
X-QQ-mid: xmsmtpt1798884903trokwmgx6
Message-ID: <tencent_FB38DD9C0A37A11F780534991689D30D7707@qq.com>
X-QQ-XMAILINFO: OYXWay26yMMdwYDMnszu4zHN0TvkGiSYJLzk48d+0xXy7U4ztmfs8Ok2GP5q4A
	 fZ5Fm8UfLUlJ29m/6DRf1i1Gyz/Bep5kjY9wFFJdGYHl2+2GPMU6P6rMmmHkVI/hUljDIToF1yRz
	 7lQ6YmceT4OXSpbaWnaaWvDurx5AFXwlJC3jOo5tN9Zg5RdS9UvaHXcruZCbiXwRVkMS8m+Y1QvZ
	 aWDhUcO0TTkTDH9RpEk3jC6QCl2llrVO3mmiunhuZ97a+w2aX07Qa1oT+AgAsLXCNVTGR/LbfgCg
	 PEr1mvg/UHU5/jb0uobIE3fzDLroHCSH9Gmm6dcQK3vsjnGojPy/7mBLxOBYor5hS63BidJ2TMlh
	 G4VhlrGL3EfRdoYRDAFwcdg4pNg6mZ5s3y+6jQx9DpQaxSAlYXRFljYGdMFee6cZbXeDyn9CabJU
	 lK0Gym/i5V0/BK5+yjIK+S/n0Bbx0YAKPBAtZbE10RYMPHijSW/ZTN9BlGU2chCK4OQXR84ZnXHE
	 4+afWZiASq718dCCmZ9QwNgZFDaFMsE5SYhPAKGLvdquMHA1rH++RdtzTXNZXJbYUpyaWqiObwe9
	 ejQefGEIYWhG+h2/1hXQV95PltnI8YoO7WFrGrSwakW7EMJO8aiUqeTGjXWPZ4AbVzJlHy2jA/1+
	 I/tM0rg1bAyNMAKbHDMqMm35irwZBWJZ3wXWRIeoRrWUFSH/6tHnfdJR7HRDk/TpIdU80tBUPufq
	 KMNc26XaGSogCAa/5WgWgRa6u7GXjWHOZxM76ShsVhopef5Q6XHCXqKOIYFN55dQmcYkY/iedN/E
	 lzDF/xlCTaOBMVaZBp5MMuuFtEPVwfwuOZBnAzjAAydVwOZzHD+Q8eF6K66LePRzl1YSk5SkVymB
	 jKvtlbf3zzJ3xd5WMBM1dtEcPaygMAqsxYIMoFJ4CbojHTyc78wXiyHvZiLzf4noIgKJfi5dcrQg
	 VEvbbFlp37vwph1wNBVlKsJilSubim8+KRNu99W5P/uoQwaQEXqB9t99fumiJBidsPm1kdv73s50
	 bLErGA8bZZs1P4RYVfBeTkqPayyqdA8U70BESuJMIzA/sO949pR9PPUrTppyQAOYKc5AxZSPn7Ck
	 W9TNv1caCkRCyzTTc=
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
X-QQ-USESPAMBG: true
From: Jingyi Sun <1045704958@qq.com>
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: linux1394-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Jingyi Sun <1045704958@qq.com>
Subject: [PATCH] firewire: ohci: depend on PAGE_SIZE_LESS_THAN_64KB
Date: Sat,  2 Jan 2027 18:14:52 +0800
X-OQ-MSGID: <20270102101452.31238-1-1045704958@qq.com>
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

The OHCI-1394 DMA descriptor fields `req_count` and `res_count` in
`struct descriptor` are 16-bit little-endian values (__le16, max 65535
bytes). However, drivers/firewire/ohci.c stores PAGE_SIZE (or
`PAGE_SIZE - offset`) directly into these 16-bit descriptor fields in
both asynchronous and isochronous reception paths:

 - ar_context_init(): `d->req_count = cpu_to_le16(PAGE_SIZE)`
 - ar_context_link_page(): `d->res_count = cpu_to_le16(PAGE_SIZE)`
 - ar_search_last_active_buffer(): compares `next_res_count` against
   `cpu_to_le16(PAGE_SIZE)`
 - queue_iso_packet_per_buffer() and queue_iso_buffer_fill():
   `length = PAGE_SIZE - offset; req_count = cpu_to_le16(length)`

On kernels configured with 64KB (or larger) pages, PAGE_SIZE (0x10000)
silently truncates to 0 when converted via cpu_to_le16(), programming
zero-length DMA descriptors and colliding with the `res_count == 0`
full-buffer sentinel in ar_search_last_active_buffer().

Restrict FIREWIRE_OHCI to PAGE_SIZE_LESS_THAN_64KB, following the same
pattern used by VMXNET3, so the driver cannot be built into kernels with
incompatible page sizes.

Fixes: 7a39d8b82165 ("firewire: ohci: Asynchronous Reception rewrite")
Cc: stable@vger.kernel.org
Signed-off-by: Jingyi Sun <1045704958@qq.com>
---
 drivers/firewire/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/firewire/Kconfig b/drivers/firewire/Kconfig
index 7e1d4b2c440b..418b965dc818 100644
--- a/drivers/firewire/Kconfig
+++ b/drivers/firewire/Kconfig
@@ -115,6 +115,7 @@ config FIREWIRE_KUNIT_CONFIG_ROM_PARSER_AND_GENERATOR_TEST
 config FIREWIRE_OHCI
 	tristate "OHCI-1394 controllers"
 	depends on PCI && FIREWIRE
+	depends on PAGE_SIZE_LESS_THAN_64KB
 	help
 	  Enable this driver if you have a FireWire controller based
 	  on the OHCI specification.  For all practical purposes, this
-- 
2.43.0

