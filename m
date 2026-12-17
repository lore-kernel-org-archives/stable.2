Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797512643;
	b=FG5liaMy/OZZSCSv49WrMg/JNu9j1lFQYTzJyOtPSIUSydCOVuOs8XlLexktWQHFDDdu
	 a/kagGgf8RVifp5BkmVDfVgMK2aeDJltf2UPyPj0vjcm4Nk15hfEb35iThJbj1mCoK64d
	 jxc9/Vm+0sY0b0a1N2oakNBuAhPZVAMyU5W7mecOYI06wieTQCyjgNzPDFJX/NpkZf1q6
	 76iqQunrjY5+tbl3p3RFTeABgQxAf5SPc4bDnq/WBS5W6ZFlTd9SVly4NKBPF5Z9F6vE9
	 oGhCvdX4gNXgFjY3YI30sU7xg6Sd992dpi+xEusjQlXDoPqX64Qj6LAnrX92M7dVJpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=NHPIG3ObFQTcAJ/77dX4NnVEzZlwWlwwxcn8FFFd4Wk=;
	b=aFdVFAQTKhq2LOOAEWo1RanUxPxFjg3IhnVC5YeAfFhNVTlCBXFPK05TetXojy/yrt7G
	 lnwhqZg51OdOAnvn0m0LZvEqoYsg5O378Hbp3b9TsmBos4rlC7+Oj1Mp5DNprBZSB7l9e
	 BPuByDlm0Lki7lqtlUVFdMsC4YNqVEkdHSOD+vODfPgmnN8um9qOViyJf/V5UdOaDybXv
	 TXVxbRnK/E2KFop/NQUy1GFZzcz0XpZxItpleAF+/UNXeV1WmtTMhiphaM0XnPaLat+ks
	 9aQ7QBlt2SdqoUonMFQPq4Ba+u/Kqp0qD4rVMbaATjmUQSTGd4mIJkwVccE9ngl3npg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s8HrRC0e;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3089C606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 13:04:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3089C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s8HrRC0e
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c55ae474103so101835066b.3
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 05:04:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797512642; cv=none;
        d=google.com; s=arc-20260327;
        b=sjlRemY2nL2TTxVpiMMd3qmkPLXJfKMQYLj4XVBovVNj2xdZcudnBOgP4sKFIF7yf/
         806rJevemhqTNLGeb91lRieBfzRpTTXuHV8ZAwlIHRRWs1S01KioFBt51TuHKrVBp1ex
         fc8RGVJq3xSUBEdBCgO8CpmW9x/fH9dE29cOsLIHLUcQIyl4BZY1+12ya2tju2rAn727
         ys/uhaWIz/sgCzd7RpTcpo/c9daRy4bLzrVFcj3ype8zd48AUI2KkvJ9brESjdBV5Zjx
         a3/UisK5Pd8LEnlIeBOscaiZ/XImWVkCPoCRDRsqo9xl93SSr5rxK4n0n5uu32lwP+/w
         jL0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=NHPIG3ObFQTcAJ/77dX4NnVEzZlwWlwwxcn8FFFd4Wk=;
        fh=JFOukFLjoRg/+jgQc1WCn2v/7CAMln/2ECAjNCw4ffM=;
        b=LHootlmKKn1V7qPS9o1V+xsz6j9Rw7079POISktO5lTo7t8EfF06SRxDItH32RWy2E
         oZcrnz13Wht8vVm4/GKkaUNun/ScKHX4aj5B66NXbQGQpbYS6jyJJ80dF7QA7KKLGNKh
         11OqdLMGDrZyCN588fEcyZmiyyWyenDcjiOf1jXQWdR0/Ge0ex7GkVsXrXLeAchzXOIK
         w3pm5O17bvSFp8m0/v776wALd8OxiNaY824qA2lLeiO8ortGqiFilcO1fmwH1aAWb3r9
         yhk/O1cRNopDx+e/brZS83oE2Pl3YwqQDHFvojVVOD/AMBHA1On78CP5ZlE8gpLIfV4G
         6RMw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797512642; x=1798117442; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NHPIG3ObFQTcAJ/77dX4NnVEzZlwWlwwxcn8FFFd4Wk=;
        b=s8HrRC0eSMnlgZJt/yR3xRD13nA3aCODFBS5U1pRZI0NpOLJPahfHKVx3x8IyEB0zT
         MfYOk1m9Yx1jj4i5VRlYxUD6ikONUVeforirMg5UV2Pd0p2OpyolTV4baSV+S9Xk87Te
         hJtBW88mDuAJSe1rJo7H5VzyNqP1UJhsnrHbhsyhfGlcsmw47r5UbVLapnOZE+kOSOcr
         MnFOudSPfZ76dXiwefQxfQ3f7KwO9qTvRcEGmEogSpyKqpBnXfmz4yoOKocAT5VPocjc
         DIFauK5yzynNoKEd30THP8ypkzEypVacE4xjrVIsq1r+pcFrgJO19xWVT+LEWHKxkFln
         x2vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512642; x=1798117442;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NHPIG3ObFQTcAJ/77dX4NnVEzZlwWlwwxcn8FFFd4Wk=;
        b=Yy8d2MZ+0wTSfqN8jiP7bX4eVv5Axi6sAqNPLpdykUbOy3qFpjR/PJ2hS+AHgJJGCb
         od3RvlSNI4/IeWab/vsu1Zm0Ig7PAdAt7MYWQOmfHWpZrv4OEgF2gzjfnfltkip/D3gX
         ek/31dFZ6e7/9abdl9WbzB9quGBpJJxHiAtJBMGzBm5jGVc/PmdZJhZXXxhcYl2ULAEs
         mvBUzQSk14Maw0tOnM3YQSzfhWaHFjkCRIxNIk3ULl3KdDGpIJw9TJoQb3m1rtJFAf7Q
         4SxiQ50lI2tNwToqRZtQdjj4Uyg1zA/BonXv6d4XFWzg1lNjTAGH2YzsnLMEdb3wyyBk
         IjlQ==
X-Forwarded-Encrypted: i=1; AL+hErF8UFDJD8hsJkNoQx2Bx0As2II8+I7SDssLRxbUh3NcUglxMmRn32aYREq7Zu71ropcxIMrmrU=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9uOj6/Fb7TmVK/tS8qJygsuv/erRujIr2DOkjojmWnhSzZ/rn
	FenlxykW+w7P5XMC7Kz9fkYOwUtRm5JThzoOo0+hLo9e7DFmahilit3TbgpEomg0R5FldV7W5nl
	aRTYS20UsD5QWwxiCnavdZtLChd9cFFo=
X-Gm-Gg: AZFdTZchdgtczKoGUQMjAqtwnc7epm6GLLdm1dD9Iie7FCA0zCAcYNbW9tBRH+kga8k
	1kFoMP+LZjmBZ9nsePAP8RY1DSP8innCKxoyStGfFCCrYB7pp8LWOj9Kj2sQeraBSfAZRoox72q
	SKGY4j2ABnFjAnE+aBKp1vuVlOv24tz27yq+xfuZpShMdEg6i2f5ANT3u5N6hO/2KBte1h1hVnL
	ytl76uWbq3CEodRmekUPeUJgJSU7A6jVqr7JQKiOZjV+3pel/CYVZ7wg7pNyWUpc1pQt6+bGarj
	Hi2Fx0cFcI4yFsuxeJBvnvgAaF3ALSUvgrftP2mUR3bza+FUurguux/T2udGgYjNbrBxxfEv5XZ
	/Fm07+wp4Guaxyvkh6C0Eh+tyGrl6WMc1J34ajOikBLgWcG3QPIBdYv9Zm98=
X-Received: by 2002:a17:906:4fd0:b0:c52:7613:9b3e with SMTP id
 a640c23a62f3a-c56a35c04bdmr131539566b.18.1797512641327; Thu, 17 Dec 2026
 05:04:01 -0800 (PST)
Received: from 374130946952 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 13:04:00 +0000
Received: from 374130946952 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 07:39:39 -0500
From: Joshua Warren <joshua.s.warren@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 13:04:00 +0000
X-Gm-Features: Aa3M54qbUGW-Tiya4oSc3TW7C0PX-rrHDeVXQD9U67v9W3273AfZqvb2mKLlsUY
Message-ID: <CADjP6_BWD0opw9QBK3hANUUzkTG+cvOMJW-LA_FTGGZZiSyRfQ@mail.gmail.com>
Subject: [PATCH net v2] net: atlantic: drop redundant PCI state restore in atl_resume_common
To: sukhdeeps@marvell.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

aq_pm_ops uses generic dev_pm_ops callbacks and relies on the PCI PM core
to save and restore PCI configuration space and power state across sleep.
aq_suspend_common() never calls pci_save_state(), yet atl_resume_common()
unconditionally calls pci_set_power_state(pdev, PCI_D0) and
pci_restore_state(pdev).

If system suspend aborts after dpm_suspend_start() and before
dpm_suspend_noirq() (for example on an early wakeup event, another device
failing suspend, or pm_test=devices), pci_pm_suspend_noirq() never runs
and pci_save_state() has never populated pdev->saved_config_space. Because
pci_restore_state() does not check dev->state_saved, atl_resume_common()
overwrites PCI_COMMAND (clearing PCI_COMMAND_MEMORY and
PCI_COMMAND_MASTER) and the BARs with zeroes before pci_restore_msi_state()
sets DisINTx+, leaving PCI_COMMAND at 0x0400.

The immediately following aq_nic_init() -> hw_atl2_utils_soft_reset() then
writes HW_ATL2_MCP_HOST_REQ_INT_CLR_ADR (BAR0 + 0x0f08) to a
memory-disabled endpoint, triggering an AER Unsupported Request, 0xffffffff
MMIO reads, "atlantic: Boot code hanged", a WARN in aq_a2_fw_deinit(), and
a -ETIMEDOUT (-110) resume failure that leaves the NIC unusable until
driver reload and PCI reset.

On normal resume, thaw, and restore, the PCI PM core already restores D0
and saved config space in pci_pm_resume_noirq(), pci_pm_thaw_noirq(), and
pci_pm_restore_noirq() (and guards the error path in pci_pm_resume() and
pci_pm_restore() with pci_dev->state_saved). Drop the redundant calls from
atl_resume_common().

This issue was observed in production on an Apple M5 Max MacBook Pro
running Linux with a CalDigit Connect 10G Thunderbolt-to-10GbE adapter
driven by atlantic, where it reproduced on every sleep cycle. The fix
was tested on the same hardware and resolves the resume failure.

Fixes: 8aaa112a57c1 ("net: atlantic: refactoring pm logic")
Signed-off-by: Joshua Warren <joshua.s.warren@gmail.com>
---
v2:
  - rebase cleanly onto latest net tree
  - document production discovery and hardware testing in commit message
v1: https://lore.kernel.org/netdev/CADjP6_DcFfzn3MvzurrSkXAoA=ybCQeGkV-_7JqCYXHj1fPjrQ@mail.gmail.com/

 drivers/net/ethernet/aquantia/atlantic/aq_pci_func.c | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/aquantia/atlantic/aq_pci_func.c
b/drivers/net/ethernet/aquantia/atlantic/aq_pci_func.c
index 7a4afd25d240..c58cf898647b 100644
--- a/drivers/net/ethernet/aquantia/atlantic/aq_pci_func.c
+++ b/drivers/net/ethernet/aquantia/atlantic/aq_pci_func.c
@@ -399,17 +399,11 @@ static int aq_suspend_common(struct device *dev)

 static int atl_resume_common(struct device *dev)
 {
-	struct pci_dev *pdev = to_pci_dev(dev);
-	struct aq_nic_s *nic;
+	struct aq_nic_s *nic = pci_get_drvdata(to_pci_dev(dev));
 	int ret = 0;

-	nic = pci_get_drvdata(pdev);
-
 	rtnl_lock();

-	pci_set_power_state(pdev, PCI_D0);
-	pci_restore_state(pdev);
-
 	if (netif_running(nic->ndev)) {
 		ret = aq_nic_init(nic);
 		if (ret)

base-commit: 41c6ccdec670217047a390d35c2c86289a7cb470
-- 
2.39.5
