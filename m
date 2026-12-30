Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.88.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655083;
	b=uA5KcoAUfTVJfx9Ei6W38NTWB8GxnMXfq2GVJ4fMryoI+xNjPMW8iWafxzcUXw9Iim9N
	 zwU0mXQG7ws7CcskJ7i9M9ZrCLXLFiY9S2EtCkO1qN3iiTVzUZ+biZbsP94FH49BU05bb
	 UQMlPXAwdYAKLVSLviMTX9BvXL1wujlhPJE3tjQ2yWL6AloDpk5360QKlpa5oM+udd2FK
	 pfIurh7xKE7lTB9v+vcQZ0VV9AaeZbxw8jP3f3wewVhGLym/QWu6OnCvZw2VPEc7A2UJk
	 Dq8ZvFddS2HcSTvwm8z0UEjZbHW7MlFR8km5tn68UA0OKXogvmUGWU3PXupWWnsp05Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655083;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Info-Out:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-JNJ;
	bh=YpgrWOmiyNNZj1mKW1dQx3I2oOpKyxbv5KIpWRms45s=;
	b=CKnRUlAXIsoyByyRRR/unWtaRBM6l/e/+31l4gf9R+T0PJSwPgDd6Itym25frLlLoLRP
	 ESF/5SVLyttxuqwkaQjUi2ABcTRI2GWCLABX1SzOoG0BKj4nT/8y1vcHkwx7ZpWc2U47N
	 6kq8oMxYb/1CA18DriPasBm7bGC9LkTDgBXO6Oodm53wsxfvJAZOH2v92XVg/WHjsc2ld
	 qwx02G/n8onv6BcqLUNW0eakYneXrGbLBijHFgzLgl686RX3kJpA3tG+p+JvBTPIm4GZP
	 2F5x3mrYiN0vQEeovCsfqTbDMkO1+0vX0erMvp1hgMU5cxqX0IvEkgYCF92n6MZHJuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=BkJ9XZml;
	arc=none smtp.remote-ip=57.103.88.14
Received: from outbound.ci.icloud.com (ci-2007b-snip4-1.eps.apple.com [57.103.88.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 421C7606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 18:24:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 421C7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=BkJ9XZml
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-central-1k-10-percent-1 (Postfix) with ESMTPS id 9462E180133D;
	Wed, 30 Dec 2026 18:24:40 +0000 (UTC)
X-ICL-RepId: 01a2c832-7853-7bda-b225-7857c9a4ea5f
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1798655082; x=1830191082; bh=YpgrWOmiyNNZj1mKW1dQx3I2oOpKyxbv5KIpWRms45s=; h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type:x-icloud-hme; b=BkJ9XZmlyU10NV26NIWDzik6DVeHZf56kueRm8GThygsWjEJzCzycm50YwAcXFvGrhKE9nGFgfqEK9iTiTGDXnxBSofZ8EQLDb117EaX8iN9fsU/a8blKGjvvNuK3/6RSS0StzBh6IUfGTDtgFQ1uX3QoKONGH7O8/Gm7yYMxYnttQuxBYrJbHxU6KNHz8mkGW7rs1QPalLML2azyWMhP/JO21+d9nRmSn1iydjN6Sm93poeoRKBi3sEgMrgPO0PLypxrg9rJlUWR9limrnHh4yex6KRy2Q0zophOeMn8yMmCJkUoad6FQCNNsIYAS/u88K+rOXAhwkMBEHoha54NA==
mail-alias-created-date: 1798386034529
Received: from localhost (unknown [17.57.156.36])
	by p00-icloudmta-asmtp-us-central-1k-10-percent-1 (Postfix) with ESMTPSA id AD2FA1800C92;
	Wed, 30 Dec 2026 18:24:38 +0000 (UTC)
From: =?UTF-8?q?Paris=20S=C3=B6zbilir?= <paris.oss@icloud.com>
To: stable@vger.kernel.org
Cc: pepe.schlehofer@gmail.com,
	pkshih@realtek.com,
	linux-wireless@vger.kernel.org
Subject: Please apply baad96aeac74 ("wifi: rtw89: regd: avoid freeing devm-allocated 6 GHz band") to 6.18.y, 7.3.y and 7.4.y
Date: Wed, 30 Dec 2026 21:24:20 +0300
Message-ID: <20261230182420.10020-1-paris.oss@icloud.com>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Info-Out: v=2.4 cv=A5v5rKWG c=1 sm=1 tr=0 ts=6b354c68
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=M51BFTxLslgA:10 a=x7bEGLp0ZPQA:10 a=F800Xm4j85IA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=FseGFa0Ubrda8wqeEFuV:22 a=rTYalSTkCNLXJ8AnNgZk:22
 a=v3ZZPjhaAAAA:8 a=wSPVg8UhnCYBc76bshsA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfX3h8xrozLnYW/
 GAw7xLqkMuiVaz7RVjvnZgm4uC7N25sKXsm3dgyBm4Mkk2THQ4iEOqzOQ6B9ne7F3WjIvfoqesM
 ZEHeudYQ9vwy9CPi05S0Ghk3/zE2UA9D55oYKnBDa+6IIL2jch8K/FJNhQiCMtV7rtp6J05GCia
 Oc0JXuBqZptuRRp7M1MBCNM6KC8OxwysXAMaomztZ6o7XLBYhkgDvLSPiBpa9Op72BP+Jd2+Vtw
 Cl378SYGq3510HVlSYz4njxLQkwRQmo87KSkYUVLpRNdgsXQufZK9b0b5lhGMTVhx93S10QUI7g
 kbZ309gfIydt0OabGu0T62LZYtslKnq7/6QddOx3eFzo/Cr9wAhVq7rg8jti38=
X-Proofpoint-GUID: dJ3Bc9DrXkyvsKhNeOs52z8An7R1KMwG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfX+xLAXm6y79Pp
 3IYm8OLeCpHAoLR67k5iKZXLqkEvXzhFHA7+s1BTNzIRWnEetWj+yt+TWJfKNDYnj3DaHM/sZta
 jkqsXXoGp//XtMqe2t8DQ0pqmSeaZnE=
X-Proofpoint-ORIG-GUID: dJ3Bc9DrXkyvsKhNeOs52z8An7R1KMwG
X-JNJ: AAAAAAABEsq523xpPS1sHcYkpMdyaBUTV409+eiLzRK4x9t2hH2BlZbXDrPwB0/ZYgwIQi
 RkWYZazjKuDq6LIT0N6zHrawioW4S15k98ymdF8d8smFABW5b5+CY586y23u2E6SKW/f6D
 bS9C35M0H/XXeMkJmOL2hp69l0ZjUZXMJjOJ8njFuGRRTkL4FcrVRCzFx/zXxaFUDJERjT
 m0bF/0L2ERCtY6powDY7Eu0WXg4KGyVKi3eb967O/hK/QrF1dVudNjq0LBpVRZy9J9kV51
 yVc7q0Gi9Jh78g9DJgQrV9qVzdCg8uSwFpNKcyu571zSBi1EhEOpV+tU0Fvh9/EVjfwu7T
 hS/pfS2QbBJiKQMMj+elqY7vvRbpz7yJvGLXBd+JJHoXa37JCuFM47LHukDI/QI4SRTAZN
 8p+PAd71bVRJK/pYVHRNlWQgcyi/yO0VLKy6O6bpgh+/T8NOGsJYkknqWe7jvpxIIWyyZb
 oKmYuK/3xW3xxTp8bkPZete0ZSXllGSI4M/jhAUk9FYGlKMzbrOEFXTVzDX5kuGZcgBcQq
 Ewsgk1QzlRq2QElHwU05D3hvg59x2cHWbm5Y8ROPCvIhKqtXSmIXeM0y85KPqQkOwXIi6h
 E19RGeA/MjXjDL9eIjD6VUJF+JTPO/ZoCwf/u1w1/4VO4hd4hCV7B5as4ZQTdRTIztGNKH
 QGsKIWOkyJZ1WsfImEa/qPI3YmbWgck+boHzGaOmYZTOS5qJ+dY5eOI+Ezj11rxwTcFjOl
 KnpPy7eCPyb5eBsmV76iiHNPfgYbjG0N1XSSkKqDXeKN5d11hpZC+LJexa9O+IH6b1mXC2
 GNumXhsf+zPunVUiuikb+w/6kkyAAjXb0dKvkFIoT2U7thczSboi2ygPnXN+f+ko3qAile
 fOpumJL4vDEmD7SO768xsmVoARJ0f1EhWYifqlNrsy91pOP0C4R/NBYe2XvPS+Chq7nLNY
 4h+WkL32EpptDO7A/qc/deRszkp40MsHkvAwK8ZzkNRBQobsj9v2MrL7kZ0mXd5pj/MeeI
 Loji6CUWHWLTy+vHB7/mHtcsUxdNyLHrE8iX1m9BpGAFQFED7VAETBKNODk1KTqSeg/LPp
 l6BK0qAqC+g3mm+gpuB1EPDGR2Sxvdrz+Z4gG9DRXDYvHAv2W9K6xdKMQXuyP2gyx/zBKs
 7/3laJXX0+uWN/eDAaw2KoffI+iJ11FnLRhT4W+S/twj1YJXVELHT7VAupHwR63QNuW3qV
 euOiEJJMQvLypQnrya/iUhU7besOzYPqRznG2ncEnRfY2QddE2JklxvQKe8dNqRReOYTqC
 0r+3KemEE1nFI=

Hi,

Please apply this mainline commit to 6.18.y, 7.3.y and 7.4.y:

  baad96aeac74 ("wifi: rtw89: regd: avoid freeing devm-allocated 6 GHz band")

It fixes 145df52a8671 ("wifi: rtw89: Convert
rtw89_core_set_supported_band to use devm_*"). All three trees still have
the bug. The commit has a Fixes: tag but no Cc: stable.

The changelog describes a second free at device teardown. On my laptop the
first free is already a problem, on every boot. When ACPI disallows 6 GHz,
rtw89_regd_setup_6ghz() passes two devm-allocated pointers to kfree().
They point 0x28 bytes into the slab object, after the devres header, so
the slab gets corrupted during probe.

Hardware is a Lenovo ThinkBook 14 G7+ (21TH) with an RTL8922AE. With
slab_debug=FZPU,kmalloc-* on 6.18.69 (distro build, rtw89 source identical
to v6.18.69):

  BUG kmalloc-512 (Not tainted): Invalid object pointer 0xffff8b98b4ec2028
  Call Trace:
   slab_err+0x6c/0x90
   free_to_partial_list.cold+0xfe/0x15b
   kfree+0x3a8/0x4a0
   rtw89_regd_setup+0x1fe/0x880 [rtw89_core]
   rtw89_core_register+0x2b4/0xb30 [rtw89_core]
   rtw89_pci_probe+0x95a/0xb60 [rtw89_pci]
   pci_device_probe+0x14c/0x390
  FIX kmalloc-512: Object at 0xffff8b98b4ec2028 not freed
  BUG kmalloc-192 (Tainted: G    B   W          ): Invalid object pointer 0xffff8b98b5f39868
   (same path, rtw89_regd_setup+0x206/0x880)

Results with slab_debug enabled:

  without the fix: both reports on 3 of 3 boots
  with the fix:    no reports on 3 of 3 boots, Wi-Fi works

Without slab_debug this laptop had random oopses in unrelated code
(ALSA, amdgpu, driver core) on 6.18.y and 7.3.y, mostly around boot. I
believe this bug is the cause, but I have not run the fix long enough
without slab_debug to be sure.

I only tested the fix on 6.18.69. It merges without conflicts on the
current 6.18.y, 7.3.y and 7.4.y branches. 6.12.y does not have
145df52a8671 and does not need it.

Tested-by: Paris Sözbilir <paris.oss@icloud.com> # 6.18.69, RTL8922AE

Thanks,
Paris
