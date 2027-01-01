Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762787;
	b=qg/eqT3J45fA6Ut2dYSg/eAza6ndf0cONSDjpjcMg2cpAHiSt09EzKkPDXboohMtqs6i
	 3mxIRhUs6ZBQky4ypvV5wLy0V68EREhFkaBDdxNaR0di0o6TJtS1jrwv4r+tZ+HF54q0b
	 53ilOly+tLb2bJBY77/RiInxT+gnANMd2RksUN9ADoJZDMVcnWh2BmgeUnpR5PLey3exX
	 SNiZs0tFVi3XObDRG9sYW7Kq43HhowncMrNIQ0u9MHiaPW6SEH2l3yYMfp1hVsqx0pjeX
	 ZCLuDKjfiu7WvW3BwZjywARr7IZ69DZIJMICNdWO+koXqkcz/v9j/gQ+sc052RManpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=WbqJ2XCH22sMaGAS014r2wYUwQFOIOkEPkcCoTRNccM=;
	b=NsYYZNwLgrKiMcscuUTc3BFBLVpZBqn+dnDqbdncnRVqe/S05+b0YSM3j16rCmF+kaaU
	 GKb9BeTiLtGblahAUk5Z9CQSGpai0jWzksDcE186dui7nc7eBup9xtHmSuOPD50NBh+7n
	 81NBkJHm5/LTyxN3SQMXRPZqlloJb1/5Ovw6syIL7mQ6CwuV9avrdEbExIyGL9Wfxy4KK
	 t1GXU9jD3nbocbnmTSI5EAqJedC0VexYRJU8otD6X08NNKLc3TrmEw7URWOMC6QctUWJF
	 4TgWVRt33AcjfjrYmGE8xOMcYxTNq+jCjoFKIetZIGlUjXPbwnd4tU553EAfGAkijYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L+7pP9h7;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC302606A685
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 00:19:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC302606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L+7pP9h7
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4f10ba7c9beso6180901f8f.0
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 16:19:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762785; x=1799367585; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WbqJ2XCH22sMaGAS014r2wYUwQFOIOkEPkcCoTRNccM=;
        b=L+7pP9h75PVuM/jldhr59QsgIXsIut1T737gz7S17XZQdeVSzGlFfJM644CTZz3Puv
         GpH3gpRp5xhCLPAy0y5XlW9H/XOpiwbfUfw7K13vHqTR8YS9b7gRhGZReXb9TWbSeIKq
         o7HxA3RhE8cCzmo5O0iyGlvND6Vaft+o6MPC27MhKtOPJLMzeNAufr0BwThRODzua/MU
         FiUt1n6mpQeg7rMUqJBNsJtDsYbcyr3UijZZTavxxy8Wg8T8VTW7kg+W7LB1NH/ejCJG
         xIGireOzzUx3A681Yo+EQsnjvDSMQYIR+jhk4Rhw5oQ/RqN5/C8KJw8SEvsWcumhUU0e
         VxLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762785; x=1799367585;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WbqJ2XCH22sMaGAS014r2wYUwQFOIOkEPkcCoTRNccM=;
        b=vQjZ3ONIs06xOILnrJWKfZk52IEFppDYWcJOaKid+wtlB48mSyxxgAlMXxe690ci23
         hFvD/mRK2NK6KUfKrgPIv+F4jqaXYniuKMMW7wjkvwshCDEhjPSfCUA9sdGJeg8t7iwU
         sNyj4WsDZyye9NyVCE67HQYw0EOA1Szzj6ifkstwSerXv/QZfZE1Yzd0qFUvbgKQr/c+
         VhfsZGY1j1d8azlhg620YZ4R53jFDEbR5D+dWh0a9oPr83NUiKYd2Y2Ma2pToW4TmR5d
         Xlf29F0Zixy76wrTEp7rQfpE3RoHDcwwnegtsy8+3YPO+UhPYUseBsw25ipZYzxDPHib
         3vGw==
X-Forwarded-Encrypted: i=1; AL+hErGCexKTzbV5Zlvt4DZPHFCiYMWvvgTDII6wOq1Ewo2hG34jrjykRcsmqJboCI3/Bi/SNJotEcI=@vger.kernel.org
X-Gm-Message-State: AB4q+uExGCVBtv1WtvxGSvWjfAeGag2EvaijEuiRgn7G9ILFgQrn0Erd
	8No7mbZVUa6BamswhkfGpBfwjrjlg+YsoExq2Y/sgC05xRSeX3noh9sf
X-Gm-Gg: AZFdTZcAmoLaAy6Z+i+TqhJ3tlQUVvrru191VO5TIPzM3QatYZ54lF0PGTOMp1jdiyp
	EIb9smugluZ64U3NLFkDuSduNaAfIScq/w31JlabVFuPzuPUMbxvwB5YGmT3rbDsHNK4Vntj8BH
	k1/VK9ucRL/u7qa0+da3aBlcnGpy+s1IGM/aLRaQ55EuonI4bhZa+J0fhI+e86uS9o1uLfcd2OC
	Nt4YCDW2DEw8v0Rj2lKukv58cZMLMc7RA83Oi0EndeJZnv04Y/krdbpQfP7tP+1t3RaQ0oRNzdm
	D5ajPTsguNFMYTV8oIDD6ai4qi15eAYZEPtpr3G071ukB4ga7+p/jFlfUESUNLNQmw0qGc64CE9
	WnzGqrpC46s+iMDxbkIbTOtUkuCYqiRRINJUVL3gYoCOAP1ijdbBt7qL5dAn//E9ENS4R5MOlwD
	++VJDKBYVWlT6BisXGL6g1mwYTpizXNuE6EIBy7VKIjwzIBxjZOCeWgg+rcgB9aRuV9D8xfDZdF
	UJTY0/ipMDSoNfzOpny7oIrvOHa8y8qWtZNw1X2BXKC/HhMjAb5V+XIQT3idCGlsmWNQ/ypXIQR
	5cmV+kwv4UFK4ZsKvc+iAXljTMf6wPW8PyEyJ6JPZCAlFS2IGTsIyKacfg==
X-Received: by 2002:a05:600c:4f50:b0:4bd:93ff:caad with SMTP id 5b1f17b1804b1-4bdcf8f01b0mr448516405e9.33.1798762785188;
        Thu, 31 Dec 2026 16:19:45 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effb00e476sm58929030f8f.41.2026.12.31.16.19.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:19:44 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Subject: [PATCH 0/2] drm/imagination: Free list size and address checks
Date: Fri, 01 Jan 2027 03:19:37 +0300
Message-Id: <20270101-pvr-free-list-grow-v1-0-847827ac9784@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBA0avIrDvQpKKhV5Eu1Ex0SlGZiVYQ7
 27U5Vv8v4GSMCm8sw2EFlYehwTzyKDt66EjZJ8M9mkLY18Gp0UwCBH+WCN2Mv7Rl3npcutdcA2
 kcBIKvF7T6nNb5+ZLbTxPsO8H7TeZQXYAAAA=
X-Change-ID: 20261231-pvr-free-list-grow-d747842d8f8b
To: Alessio Belle <alessio.belle@imgtec.com>, 
 Luigi Santivetti <luigi.santivetti@imgtec.com>
Cc: imagination@lists.freedesktop.org, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762783; l=1668;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=S4zyVC9k1EvPIV6ASRGZTGUzv0h6xpnKFCKl5um7RGk=;
 b=0u/tM7k0lTyldOr5VffybgNjPdnIT6ydPM2qdfhT0KpAo7EUv36BewNFPzukhga577d7IrlLJ
 wgvxX3dxd/7Dxy65myh2zyQqkFqvO5QKkeWEIzVybXsuEco0AGCvsJt
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

Two checks around the free list memory.

Patch 1: the create ioctl accepts grow sizes that don't fit in the
remaining space, so the first firmware grow request can make the kernel
write outside the free list buffer. The only thing I couldn't check is
whether the firmware refuses to request such a grow on its own.

Patch 2: the free list address is checked against the mapping that
contains it rather than the mapping that starts there.

A related issue I did not address: the free list keeps a reference to
the object, but nothing stops userspace from unmapping
free_list_gpu_addr afterwards and mapping a CPU-accessible buffer at the
same address, as far as I can see (pvr_ioctl_vm_unmap() and
pvr_vm_unmap() don't look at free lists). The firmware would then read
the free list from that buffer. Fixing that needs a decision on how a
mapping used by a free list should be protected, e.g. refusing to unmap
PM_FW_PROTECT mappings while a free list refers to them, so I'm only
reporting it here.

Based on current mainline (f69035c81d). Build-tested with LLVM=1 W=1 on
arm64. Not tested on hardware.

---
Orkun Emin Sarı (2):
      drm/imagination: Don't grow a free list past its maximum size
      drm/imagination: Require the free list address to be the start of its mapping

 drivers/gpu/drm/imagination/pvr_free_list.c | 20 +++++++++++++++++++-
 drivers/gpu/drm/imagination/pvr_vm.c        |  2 +-
 2 files changed, 20 insertions(+), 2 deletions(-)
---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261231-pvr-free-list-grow-d747842d8f8b

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

