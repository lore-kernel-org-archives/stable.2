Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798221554;
	b=MAx5BiO4DF6n4DCPQICVhOfU59p09Yf3dLwzHmnf0TvK6dbQ5KCdcAaj2qhR9g86Fknl
	 YbUeVifvvRAWUSmvos/2oszOp8gAD2mAFNNCj51rJbLxZ6XrF/241aHolrSnWUmrOWiIw
	 YQAMImRgHjqvjHHm8/ilc7h19KOSxWdv62YXtFiVcYFO3RbVzq+JXAp+D2JOOXA4uPHAy
	 Pi/TL/LYwdPDXf4SHn3ORECK1YOhU33KmHPShVCEJL+UJfgZPmm8qKsuLu9L7BLuIEZ3k
	 5dL+1Q+zryuSII/8jXoW+GPRnSuAsBb/iXIj7hnd6OcZcGLRak1vko/u8by+vtpyNsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798221554;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=A3TuOoJSdczOifez1hhHSlkQLcpE02tKP1S1CDp/wTo=;
	b=zQ1ASuAZA3NCl3XNT2HCfWpZYRZ+tbNO1SUi100U1VwBZVcL9FNfk9/pamN8PTBKsHU6
	 qW05L0g4KI132rHb3+Zf7MmA0kCDOFl4Z7Nb13vJn4+cF5QYvl+Wy67VN6EMzlxy0AlIx
	 v6fC3WiA1Tpr1dlC833CdBpqIliCNeB0KhowGZgwJWgxwfX9jjDIXD6M/1JLDLaYfKrrP
	 x9wUfFQ+y/sA03qDvexnyq1vGfK9zEPpgocIPCxGpFvAdcxLVreWN6xApr+D6gDw3vYqi
	 wGWh92BBH+gmU+zepgKApELwNQ5HOKdmfTpwgr7zJlaHlFibBTpz66LasR9VGkh0WUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vw13pwjr;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF355606A31F
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 17:59:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF355606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vw13pwjr
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3bb73409ab1so2394044a91.3
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 09:59:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798221553; x=1798826353; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A3TuOoJSdczOifez1hhHSlkQLcpE02tKP1S1CDp/wTo=;
        b=vw13pwjr0/hqo72VJFLcSnYM7beeLoHq+6+QEJBH0ktPNZ4ajI1ZB2Z6mSoRjyKO7O
         TjhqjwMXn3iMSwzxkhID7IHF1rUJJZ0vNBdGqbo482gedcryXHHSAYYM9wqRGilmGYn4
         O8BAuRon2TKMH53DlzA7+P3dYnURRhRTIBzcCWdMSga52gQjdoDACQY4nDlEz2lufafF
         NZWKF91tmmqCPpdZPxZpDdmwzJuLwwnyCl3KjqxmKFvzbTc7qgrvc9pdL2PqirsfZv7I
         NtwXfsrdCYJchTFD8PX+IANzcc1J+dDdAPUUoe462HSYZiXobAztyJ0X8VwxPTCpp7Bh
         djTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798221553; x=1798826353;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=A3TuOoJSdczOifez1hhHSlkQLcpE02tKP1S1CDp/wTo=;
        b=f4jAtJuJne4WNypTU/oMTG/NrYAUJ194421fBbVfbzSMV+AiCihDOzBXYvHvTtVX8h
         kPQ5a9JyAvo4bMATKSe9ChFN8lzsDlwLI1NyoRWzTsjL7MCVOHKMn7gSGmow4fA7T17/
         5mlNId30eDxaqyZ6mPVL1+acmGyDQAg2scRs0GLZy8nBaNA2YXaiEDCM/HjR50bezKJF
         rIWEsGSBOgZkiachhKYy3lmJ5eN92A7QEJBohUA3iA5laJFY0l+4pfxzTWDrM69CJNOZ
         VWpa7Zw+GspvRgl3QY7YwaTe50VI8alIJyfpLaMC9Bw84YdMG5hIybOqL6crikLIJBIh
         2p9w==
X-Forwarded-Encrypted: i=1; AL+hErEabyh4zq9+M57/eoXHyUKjnj/YuzlRBnZj9G4PL2adWMVXo4haoSzBJoCopB+W2yKDVGwOpy4=@vger.kernel.org
X-Gm-Message-State: AB4q+uE37daw/nCrtYrMBkRJGEVf6Yi1LZVuwOI0nt2IU4FVCBkLJhoE
	cPrGDQaThA/eEtU1XvNDZgawpYynKn71FcfaZO7gHEW2ag7/hHdlJ/g=
X-Gm-Gg: AZFdTZd8qyodMQa00FOgnmJgiglA+ZESu4HrOUES0RZhKTIplaWiQ8A5ycx83XWa+9Y
	9j6E4X1/gv8RL1jYOzQ0aOLVAu1R/19w/Z+oI6vWiRD3jB8z86J3if8HbQe1VB9b+6L6Zkr94ZD
	5xu7i0+URs5PjdTcgK2HqCDVH4IeBXBbdfPflwoTwiInKOTqj9wakFLroRavXWNTrrL/7d6Y0Kc
	KEHDWOe9G0pdf/NxffGy0j26TcSf3gu0uzcPNUFh3FPMCCqwJYoiimPbE1XZUsJC9G58bCA1VKm
	TjO3S59tUfQWxIHQTwcBQQ8Cml3ep85w0F38WlN2CylZDCcpkryTmUUQAs6HWrLFaC9xvI/vvBH
	8GzorgVwiC5UU2jB6p3Kk/477sDutMhTBPtsuHhT7RvXPhxdecHKC+QakQOSdj2F2lZXSwg1Wh+
	pQItBYYSSCvPSzSiqOjVlvz5dJW6eUSk/rwwFPptOAv1OZJMUJgibW17tqBmjWJK2xvCYqri/0P
	EyMPshPR6JSDL2YL0+oKddMYez98unK6l2kQDmkMA9v0SZw29i5ue/AB35ZiDTlHpPeO45P8uKP
	DNw2KHm2NkGdgQKYjNOz2Tp5g4RhV9vamKTlI0x40TB5AbnjZoh0da5wriz2qzNvOeJRSV27VXH
	b7SPVqLzY3ipJKRZfFZ4MDixOs0J6+w==
X-Received: by 2002:a17:90b:570e:b0:3bb:9909:b837 with SMTP id 98e67ed59e1d1-3bbbb7c6c97mr10112608a91.40.1798221553169;
        Fri, 25 Dec 2026 09:59:13 -0800 (PST)
Received: from [127.0.0.1] (ec2-18-236-98-174.us-west-2.compute.amazonaws.com. [18.236.98.174])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm28840871a91.1.2026.12.25.09.59.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:59:12 -0800 (PST)
From: Ibrahim Zain <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH] usb: gadget: f_tcm: detach the tpg before freeing it on rmdir
Date: Fri, 25 Dec 2026 19:59:12 +0200
Message-ID: <1798221552.1609-1-zeroxjacks@gmail.com>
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

usbg_drop_tpg() frees the usbg_tpg without going through
fabric_enable_tpg(), so a gadget that is still bound keeps dereferencing
fu->tpg after the object is gone: usbg_bot_setup(), bot_submit_command(),
usbg_submit_command() and usbg_submit_cmd() all read it from the bound
function, and the host can reach them at any point after the tpg is
dropped.  Detach the gadget first when the tpg is still connected, which
unregisters it the same way the enable=0 path already does.

Fixes: c52661d60f63 ("usb-gadget: Initial merge of target module for UASP + BOT")
Cc: stable@vger.kernel.org
Signed-off-by: Ibrahim Zain <zeroxjacks@gmail.com>
---
KASAN on the unpatched 7.4.0 tree:

  BUG: KASAN: slab-use-after-free in tcm_setup+0x247/0x5f0
  Read of size 4 at addr ff11000003b66460 by task swapper/0/0
  Call Trace:
   kasan_report+0xaf/0xe0
   tcm_setup+0x247/0x5f0
   composite_setup+0xdcf/0x7770
   configfs_composite_setup+0xce/0x130
   dummy_timer+0xfef/0x2c10
  Allocated by task 1:
   usbg_make_tpg+0x1b0/0x460
  Freed by task 1:
   kfree+0x1a9/0x380
   config_item_cleanup+0xe0/0x1d0
   configfs_rmdir+0x407/0x8d0

Reproduced on Linux 7.4.0 with KASAN and dummy_hcd: create the tpg,
write the nexus, enable, bind the UDC so the host enumerates and
usb-storage binds, rmdir the tpg, then rebind usb-storage so it sends a
fresh GET_MAX_LUN.  tcm_setup+0x247 is the atomic_read() of
fu->tpg->tpg_port_count in usbg_bot_setup().
The same sequence on the same tree with this hunk applied produces no
KASAN report.

diff --git a/drivers/usb/gadget/function/f_tcm.c b/drivers/usb/gadget/function/f_tcm.c
index 3af2841..bc9d4ef 100644
--- a/drivers/usb/gadget/function/f_tcm.c
+++ b/drivers/usb/gadget/function/f_tcm.c
@@ -1748,6 +1748,7 @@ static struct se_portal_group *usbg_make_tpg(struct se_wwn *wwn,
 }
 
 static int tcm_usbg_drop_nexus(struct usbg_tpg *);
+static void usbg_detach(struct usbg_tpg *);
 
 static void usbg_drop_tpg(struct se_portal_group *se_tpg)
 {
@@ -1756,6 +1757,16 @@ static void usbg_drop_tpg(struct se_portal_group *se_tpg)
 	unsigned i;
 	struct f_tcm_opts *opts;
 
+	/*
+	 * Dropping an enabled tpg never goes through fabric_enable_tpg(), so
+	 * the gadget may still be bound here and the function's command paths
+	 * keep dereferencing fu->tpg after this function frees it.  Detach
+	 * first: tcm_unregister_callback() unregisters the gadget, which is
+	 * what the enable=0 path already does.
+	 */
+	if (tpg->gadget_connect)
+		usbg_detach(tpg);
+
 	tcm_usbg_drop_nexus(tpg);
 	core_tpg_deregister(se_tpg);
 	destroy_workqueue(tpg->workqueue);

