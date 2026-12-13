Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203728;
	b=UboBo4Jsizb6B6WTQfdg+HFf/olVwLQ7Q5vDr65OEe30D+wryS+o6YwA7hdrURCOwnsb
	 VhPGX9NMPAPCnMSfmyAULuy9MtDuFPAsP2cfyyWdG8T1WUmBlvUCewo4mJGRN0910JOU8
	 MgYJxmjACJ4A0sn8Bc8iPi0sVDRZsSg5i4yFpKHatmc/1pdGvFTznZu4ifs3ymTHQzzfq
	 BCtU7BwSFmLRArmCkpvca2M7bfJ/eWKTFBE+yP0RG8O8IpSqUcXPGyKPTRZO6ZxvuPHDm
	 eyY7JkUw/UVt6eD/WBZZ8Jq0jhjUadMEaXB86Y1XcFXV8dSC0RFmghJ+J0NxlxDnLqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203728;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VEtNQHULe5Ku5fNV8vcwLexfx2F/2QNdCbVQbVJsxU8=;
	b=XCZ9oaKnwVSL5HH9T/bc9kRod4jBfXv9DsC3SVOnEvzFg92Hbs3eqTHvcH8zPK9gvlpq
	 TbpdUgJVSiIEnLR8pez+1lTMTYGsmmlPsKU5qA7c55I25HHhU2721TmZQQUYza3ct0oVM
	 jJQx35hwzWQ1nlCxyH0hhP5irpKyDj2Y4byArPyr6sc81NJdAfC+j38AQDy1bonBSiGfa
	 7eBJWKanLYmp623Sct2ErCMTSo52tOvDtPpsBkQZCl7hNKdaxdaJwv+o9pmUKZCRHYA3W
	 aI60jW9m4hyQbs9a9jXCp9uG3kTW/xXJQQqd2TCyt0DMXwLiFk7lelT8FLiHxn+FNWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0qEbmZK9;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D847606A327
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 23:15:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D847606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0qEbmZK9
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so3396827c88.1
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 15:15:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797203727; x=1797808527; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VEtNQHULe5Ku5fNV8vcwLexfx2F/2QNdCbVQbVJsxU8=;
        b=0qEbmZK92k6LV4RqmP90DAf9nHsU8ovoQg7C81ggWGVrD8Yz6hU1HEq0g3noo6ZeDb
         VSsw8gnIKBUeawYCnYnsvYMX7V/UZO8VHt4ociRWMpchcVOy4HX1mcnp0ARzmNmboULj
         co4rW5qoq0/FwUto01MeQTMj7IZjXNEp7LGrvdNsr8I0ofF/xUHTuEMKGJnGX1tgCAfb
         nH/OHQBvMvM9m1CjP2gcWUuVuaaYvkHG6eKGqDX8rFX00NBhCGejdJDdFuuoQMn6NsWS
         +dx3uqiZXlmKIVHs+03UKFqS/16bUPw0G88zqc2M7W/OKskYrYEkKQIXTRWt9XYCkirh
         4Kdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797203728; x=1797808528;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VEtNQHULe5Ku5fNV8vcwLexfx2F/2QNdCbVQbVJsxU8=;
        b=wrNPKpj8fsj2LR7NRaX0Im34o8dar4Zev2ymgxghrUgeHmux5u9IXi9dlloE9A3MLt
         B60OJrghYNMZ26N4cADj9uZJSttWT7hnFlEddPrF8W1jcd5vH89SqQghIJ2+zsf8XcpZ
         r5P6wudyQ7Aj26mVll27DRu5JLfIxWxwn9rGkrW+fSDk5Lb+otru9pAQX2BjUotM0Aky
         FYoJ3D7gwoggqhIVQEkG5tmzw/DZBO+FFFsw+T3zkkruMN89nbotfo4+DsDvp0krnowM
         fWK96P37ilTuPc0tcp6uQ7MmGwuSfuMrgy9excVH7J4hS/Orp4TehAolPA1mzOA9mJpw
         2kiw==
X-Forwarded-Encrypted: i=1; AL+hErFtBAeOWbJraYBsEUoD1j+tA/m2pzMtmq+HZPdQkcnFuiJLJNdoIrA4GB93TgKvbOa2EQs443M=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Rj+noYpqBfnCzhBZ66RmegfAPIfVAisBC85b4kgyrqasyKLfe
	8qt2k8yy7mEZsVAD2MEKZP0peZGrtaUTwNeAbUFbimXLaB2rt8Lvxa+TOqo96w==
X-Gm-Gg: AZFdTZdsellk93/Tqof1HrV0TLt+/kgzTtRZmIUAj4CGqgeVIqszLItFzlPWbRh6WnR
	nTIyxPy/X7WDHf1oRS09IXi/79LQTodQiWc6y6A5qWmMnfnui/EDPc8Z/ElNg6iqN8vNH0/+J/K
	ZKBGajH2OHEDEzubFUcnVPRFuwraJm7RAvBWmfQBkaVONby1Iq6AJtC5Wmjktg+meSfTCKVxyi/
	UwFOO0OMoSAqZM1nqr6tKH8SVWM0LkLmUZWei65KDJGbpP7G/MQn1eOwsuwtZN4jw0j4GDLjogT
	MSML6OLLwrijBasPzIHjE5QyJps/o/OrbXEMlJJLPfxZoO3jWsB98B07c0VUHWoK73xxraakFXl
	iGfGZXcvV5o6taHrYFcQZoKt9TZHhw3bTxUTK7iVQJpcsP1Uerkb9Kgq5VHsb4DptnpTlv0uoC7
	y9moTaPceSfbYQzhApI5+FjuxSQ9FCMCRfM2J3MBQfGKpy3oEuq5fI/IZxGbuejOdGD6AiCzDGu
	qAXqWzgR3SliuwGNu0TN3wDJlS1JT7T5roz8njVsu7WOeuWzYRPwcUc5Ab5DpNSHtU/tqZxDA5M
	GdgLIRZ3UgD0S/qAZZPlLWgCHMcPvytc9HL1C9FB
X-Received: by 2002:a05:7023:e54:10b0:1b5:43f6:74ee with SMTP id a92af1059eb24-1b6250e20e4mr2885065c88.1.1797203727525;
        Sun, 13 Dec 2026 15:15:27 -0800 (PST)
Received: from kq.cs.ucr.edu (kq.cs.ucr.edu. [169.235.27.223])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622138eabsm17068229c88.7.2026.12.13.15.15.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 15:15:27 -0800 (PST)
From: Zhengchuan Liang <zcliangcn@gmail.com>
To: Bodo Stroesser <bostroesser@gmail.com>,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	Andy Grover <agrover@redhat.com>,
	Nicholas Bellinger <nab@linux-iscsi.org>,
	Zhengchuan Liang <zcliangcn@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] scsi: target: tcmu: Fix kernel address leak via UIO sysfs
Date: Sun, 13 Dec 2026 15:15:19 -0800
Message-Id: <20261213231519.1506827-1-zcliangcn@gmail.com>
X-Mailer: git-send-email 2.25.1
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

TCMU copies the mailbox pointer returned by vzalloc() to
uio_info.mem[0].addr. UIO exposes this value through the world-readable
maps/map0/addr sysfs attribute, leaking a live kernel virtual address
after a TCMU device is configured.

This copy is unnecessary. TCMU handles mmap faults itself and already
keeps the pointer in udev->mb_addr. Use that pointer in tcmu_vma_fault()
and remove the assignment to mem[0].addr, which remains zero-initialized.

UIO uses only the address's page offset bits for its mmap length check.
Since vzalloc() returns a page-aligned address, zero preserves the mapping
behavior.

Fixes: 7c9e7a6fe11c ("target: Add a user-passthrough backstore")
Cc: stable@vger.kernel.org
Signed-off-by: Zhengchuan Liang <zcliangcn@gmail.com>
---
 drivers/target/target_core_user.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/target/target_core_user.c b/drivers/target/target_core_user.c
index 481b16f3e61e..6348a5ef0457 100644
--- a/drivers/target/target_core_user.c
+++ b/drivers/target/target_core_user.c
@@ -1892,7 +1892,6 @@ static void tcmu_vma_close(struct vm_area_struct *vma)
 static vm_fault_t tcmu_vma_fault(struct vm_fault *vmf)
 {
 	struct tcmu_dev *udev = vmf->vma->vm_private_data;
-	struct uio_info *info = &udev->uio_info;
 	struct page *page;
 	unsigned long offset;
 	void *addr;
@@ -1910,7 +1909,7 @@ static vm_fault_t tcmu_vma_fault(struct vm_fault *vmf)
 
 	if (offset < udev->data_off) {
 		/* For the vmalloc()ed cmd area pages */
-		addr = (void *)(unsigned long)info->mem[mi].addr + offset;
+		addr = (void *)udev->mb_addr + offset;
 		page = vmalloc_to_page(addr);
 		get_page(page);
 	} else {
@@ -2258,7 +2257,6 @@ static int tcmu_configure_device(struct se_device *dev)
 	info->version = __stringify(TCMU_MAILBOX_VERSION);
 
 	info->mem[0].name = "tcm-user command & data buffer";
-	info->mem[0].addr = (phys_addr_t)(uintptr_t)udev->mb_addr;
 	info->mem[0].size = data_size + udev->cmdr_size + CMDR_OFF;
 	info->mem[0].memtype = UIO_MEM_NONE;
 
-- 
2.34.1

