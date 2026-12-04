Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796421181;
	b=TZyy9RwRZAAF5XZ3O/SR/EzyOPuXv91aU5gcRBd+O09PKkoRQ/hEgGlcUFoFBDE4sP64
	 ReRIL7TvqMKuv1VkMStXfAQIcPHUgyTCdPSnfrnphqqrv6Xf/VBfq+EDGVGonnPDZyN/M
	 hvDZjn1goqeD9939DEeYmFxntnkcjSuad3top/3VgFGc77R2iwCVyd7o9yarbRVnxRztI
	 gmC2ppCLKFtEGwbImqpKLXH4ED6jI2hILdpuBJaHih+e2Pj3lmMN6+ucGB7WFwVLLEXxe
	 4xYrE2QKuNkfxJhWDi/yfyjzb3C8EYXk5V5Ixt0gy1RoNWxaJIbHMz2AyEuPP2YT33Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796421181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=4u2YScFkUzmebYt0NCMgLaHOCa5Qn70LqFtpaOd+ZVo=;
	b=Bp0tLOfe8NVAiZh8Tqjafb89YHY0yx4sAzx6PGkyH+MbojSSitQ4I2o2GPcqFXyDplKx
	 VAAKb+H8bPgfRuGl5QRuHtoDRU4BbbUtD2F9wdIleGF2gL8tr4Mp7irAcwrbo9g/XoF5g
	 bmw6kDDES0S5amep9JbqO0OUIIksjDnJpFjYdeWep+90iPY80ZMS9p35nzoYmSMqGcIwq
	 3Il/yS5hDlLLHYkbUDkx/98mw/TaBH/BRfnnkgpXMnyPnKx6XONO+SB20Eer9gdzdbImR
	 QvXbxIFUag/tSR1xltMkk2wpDDGH+Z12jzgpVI3Ntrb4hNwAw/XLkBibFG7Q5BMp7xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t3ItSwYa;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1912606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 21:53:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1912606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t3ItSwYa
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b546061d58so3252718c88.1
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 13:53:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796421180; x=1797025980; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4u2YScFkUzmebYt0NCMgLaHOCa5Qn70LqFtpaOd+ZVo=;
        b=t3ItSwYa+Qxo9fcJhdOIRF3fEpG70tPie9z9tUQzUzWcYuo0PP/64ISr3gT8jUhst3
         9HiDMf1mCQg2I1elz7D2ae9DXYVDmKYfkU4uV2gE/M4V0Y4CNnJeHyjVPqUaxAJza7o4
         mfOfpw7VE4sXgDZrie8FSAZ8fEd9DXEyeFJWGJ76ZVrOlBlHsGDIZEsWB+Tr2KfoB3oc
         NLkgeel34T7qoy7fRolGae73lyz08tdyxo+Oz/eeeDxjuhDkalqrYxAGqs44tZHA0mG8
         vqwL9UBmpkcnmRdU1JXoZGSeWMzoL4ygxBinpV/5d4Tt9eriNMGEoTVGAp3DQ0WWoseq
         JRZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796421180; x=1797025980;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4u2YScFkUzmebYt0NCMgLaHOCa5Qn70LqFtpaOd+ZVo=;
        b=ycLtjKEmcC3gnDM7mo/5KYkZUGnRKr1fEXk+k7s1sl/i1fxjsqnGBoLw+ZvcUDJeEt
         xJbhJWnnh6kNRobcYZW5ClHhdmdQlYcm9gAKFp7oRsrosWdnzJ70IrhkiP65RmiHxItX
         the7rtATogdIFh/VbMfxCGRX/3rd1RDSm6Amboa6Yo2j0FvvFEGd98F4HQ756mlSwk/i
         K1YxiIkOMn8tYTjjWJRdcZ7vvN0Kdnr8Ua3kGTCftRJp/OJn8pxe8qQDUdDDPmB5/dwz
         SusP/eqI9E7zn6C5japWJKtT1NsHkVjcLr7GakrjdYCsZRbx7e+L8csoBMrkI0ko16CS
         0oPw==
X-Forwarded-Encrypted: i=1; AL+hErERFJCTAbQCV9+fPvJWguIghqlED/9D4ata6OplnsomAB0GxSg62dJVTsYiwsi5q8LWYqMXzlg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9vfAV2OP6xC7Yx5x4IlK2fqWUCQGjl9AIdFk4dijQ07AqiHERH
	AwsCpmd6Jpb6HVwN743eFyMmJXsghF5ydiQv8BDRIf/lHv1FRHYVZwIR
X-Gm-Gg: AZFdTZdnyZXtzCy2wmudeij+wR1DB0WCzBqeeU5qlFDkQGO9ksv+jlbP/OSmb90o+B8
	ahCV3qbZqjquII4fj5j8SraaYqTytwTiNzWpGK1Gw5bgyx7An5/YHAeZd0w/xPUQOt00uE58Z3C
	7R94+ku7oMGKS1uCI7eghIY4AVh3bXeWHSXycCqqbe0Nk8+mhjgYEUkohuquTwNziL/S8R1Ytgi
	KQ+LqkW6tpWckwtXjpIxehSSPGnt1HrOmZ+aiXLLWRusnY5nebqCKaLlInUlg2e59BsHlKQ2ckm
	2Gkr8jrKquqb301l5lN1AK0GPYCFWw3KJQZkCMDj+w5ArZCnpPxk1I8wYXIJBbZgxmMII0DxTgK
	PeJl/GkGz6I27HtgPiJUi/fmH/Ol48iqaPCsU+HuUsMg0bRlA/CS5FgywyYTiRSAoolOOyChiMW
	Iw6P5q4jmKvvqQswd9LPpk1MoXHPAmjCW4kKQ9Jke3utKAXZjHXLs52ZTz2neQKXP1Wwt9XYRGK
	Lykywis9dtUtXWktEviponZ9N57q+HO0sn1T1R8AvRcwuimDlDmFkqcagTh7XkkDaiRyjB6jmik
	RWQ9QTgGB0TORl+heYybmFYqMLAsQWmabKsfVHaRAoTd3pSVaA==
X-Received: by 2002:a05:7301:a28:b0:386:9d4b:9403 with SMTP id 5a478bee46e88-38752126cb5mr2949770eec.19.1796421179892;
        Fri, 04 Dec 2026 13:52:59 -0800 (PST)
Received: from Mac.lan ([2409:40d2:2011:872e:d932:abda:ce50:ff50])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm16688282eec.18.2026.12.04.13.52.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 13:52:59 -0800 (PST)
From: Tanuj Sharma <ertanuj96@gmail.com>
To: security@kernel.org
Cc: david@ixit.cz,
	Tanuj Sharma <ertanuj96@gmail.com>,
	stable@vger.kernel.org
Subject: [SECURITY] nfc: llcp: slab-out-of-bounds read in nfc_llcp_recv_dm()
Date: Sat,  5 Dec 2026 03:22:52 +0530
Message-ID: <20261204215253.33907-1-ertanuj96@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Hi,

I'm reporting a slab-out-of-bounds read in the NFC LLCP stack,
triggerable over NFC contactless without authentication.

## Bug

In net/nfc/llcp_core.c, nfc_llcp_recv_dm() reads the DM reason code
from skb->data[2]:

    reason = skb->data[2];

However, the entry point __nfc_llcp_recv() only guarantees
LLCP_HEADER_SIZE (2) bytes via pskb_may_pull(skb, LLCP_HEADER_SIZE).
When a 2-byte LLCP PDU arrives with DM ptype, the read at offset 2
is 1 byte past the guaranteed length, causing a slab-out-of-bounds
read.

The same bug is also reachable through the AGF (Aggregated Frame)
code path at line 1499: a 2-byte sub-PDU within an AGF frame passes
the `pdu_len >= LLCP_HEADER_SIZE` check and is dispatched to
nfc_llcp_recv_dm(), triggering the same OOB read.

## Remote trigger

An attacker with an NFC-capable device within contactless range
(~10 cm) can send a 2-byte LLCP PDU with DM ptype (or embed a
2-byte DM sub-PDU inside an AGF frame). No authentication or
pairing is required — this is reachable during the NFC-DEP/LLCP
link activation phase.

## Impact

- 1-byte kernel heap information leak (slab-out-of-bounds read)
- Reachable over NFC contactless, pre-authentication
- The leaked reason byte influences socket state machine decisions
  (LLCP_DM_NOBOUND/LLCP_DM_REJ path selection), potentially
  causing unexpected socket state transitions

## Affected versions

All kernels since commit 5c0560b7a5c6 ("NFC: Handle LLCP
Disconnected Mode frames"), 2012-06-26 — approximately 14 years.
Confirmed still vulnerable in mainline v7.4-rc5.

## KASAN proof

Tested on both x86_64 (kernel 7.3.6) and aarch64 (kernel 7.4-rc5)
with CONFIG_KASAN_GENERIC=y, CONFIG_KASAN_INLINE=y:

  BUG: KASAN: slab-out-of-bounds in trigger_llcp_dm_oob+0x1bc/0x220 [nfc_llcp_dm_oob_poc]
  Read of size 1 at addr ffff0000ce959442 by task insmod/1814

  Allocated by task 1814:
  [stack trace showing 2-byte allocation (kmalloc-8)]

The PoC allocates a 2-byte buffer simulating a DM PDU with only the
LLCP header (ptype=DM, no reason byte), then reads buf[2]. KASAN
reports a 1-byte read past the allocation.

## Fix

Add a length check requiring LLCP_HEADER_SIZE + 1 (3) bytes at the
top of nfc_llcp_recv_dm(), before accessing the reason field:

---
 net/nfc/llcp_core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/nfc/llcp_core.c b/net/nfc/llcp_core.c
index XXXXXXX..XXXXXXX 100644
--- a/net/nfc/llcp_core.c
+++ b/net/nfc/llcp_core.c
@@ -1283,6 +1283,9 @@ static void nfc_llcp_recv_dm(struct nfc_llcp_local *local,
 	u8 dsap, ssap, reason;
 	bool connecting = false;

+	if (skb->len < LLCP_HEADER_SIZE + 1)
+		return;
+
 	dsap = nfc_llcp_dsap(skb);
 	ssap = nfc_llcp_ssap(skb);
 	reason = skb->data[2];
--
2.43.0

Fixes: 5c0560b7a5c6 ("NFC: Handle LLCP Disconnected Mode frames")
Cc: stable@vger.kernel.org

Regards,
Tanuj Sharma
