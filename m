Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798139656;
	b=xMEMMdbqry02+z0GPFCMGf2RreJTvHh+GYmIYOZdjU0Z1FrmvMZ7sxzZV2mMuo2ggMy2
	 cDGpLVUmL9wyNX9qG0kNsk2HXBqD//rsFRYqwJCqhGxEw4nYRaDdBnlfFbOTZ6bCCMlm8
	 VFR8H4MmpQWkbp88wfhE3v0IQmpnYoo3rJnU4X1+0dXtbC+kKKI+aveK9sVRVkaL6GQgJ
	 jiwZMbVy1bxkUWgilDXhx94i5X9ozpz2Z2N70bKRXxWBJICbehqMzIiVLygIK40x0GkGk
	 QS2Ctbn1iAdeTfKaa+cZdUBRk8b4YjmZqMleP8pz01vDs9pqVCvBiwf5ZDfCSr0qu5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798139656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UfH4uMTb6h79k+VrrNz4HbUKFaLKEgNQQHK4OE6bJkk=;
	b=A5HpZ861ZCDzU1YdlYaAhqFrrKqmAyJcVZq8fL++x+tedeLVMQF09M/4XUzRjJxDI3bq
	 XMo3XxUcyYKfAnBbf+hh7bSDcrozQjGr251SCjGuIBYZgYljTKel68v0/bevhRXTLhHuB
	 ZdhNzImyS8TdnwQPnLvFE4gHo/kn5UbF6D9a95Dn8EMIiHG1b7oZKmENnamrT+3j3xi6j
	 KexYZx/h2juWKB7arYuVxPdztxmaVI5oOdMxHxSuZSly+o4WvNQ5/KPu+4mZeRUhRu56k
	 +YAVAM9858/KF/7noAmNkC/ywqz3lf1F4BfXUG9RlVm6Uqns8iJnSVqQchwXCOFudmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=igjLArpE;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFA09606A321
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 19:14:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFA09606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=igjLArpE
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso22685425e9.3
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 11:14:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798139654; x=1798744454; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UfH4uMTb6h79k+VrrNz4HbUKFaLKEgNQQHK4OE6bJkk=;
        b=igjLArpE/UkM32KbhNdzXawelFdAD8kvvfUJxmVBHCms/97DO8Pr2ha4r9R3ti0xYc
         Rpq9YowcNnxJOrgfFpVF7sHXHANmvpoiAuxv4IRGTuFFzvsoSW5W42xykZXu4Vg7jRMv
         JpiqrRPmj3Xu+s/jLQabUVkVuZZWqIGBqqzB2EKLnBUkyMPyFQl7kW9Yea3iSAV4oWh2
         w7FGsiNRrogF3P+JiyoTYEX89z57jamG9PUfsLTC4cOZTY1a4+Oi75fI68DqFBSCmqYu
         qSt9C0jWKxsN8H0BbQSp1H7KgAD04N+Rv7NMRDeTeof+QNAm1o9D9fkKKrhGojrOY+ww
         rd5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798139654; x=1798744454;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UfH4uMTb6h79k+VrrNz4HbUKFaLKEgNQQHK4OE6bJkk=;
        b=ABmYKD4PLWdu48jHuTodqniyFJutbRLdcctHe5sft1kKL48GYtCRb8aIDLNabShwQ+
         dh9izl667fvYrl6DZvr4xz9rNqbdYcst5ZMxYHLOYuQ0etdeAQczYv/OUPPp7XMQyUg5
         adlpIMAev2gN7wMpjjcdIcDDZOoDoMYj3gJnzC1xLmhM7XlXFMlsxsW1IMjve2JdcuoQ
         3DUILQhwTe2KavJITJQcc4AP5qDSP55DQXsFAxC36gvU/o3sw8HSs2cAwQsbMP4Pjc6d
         AwTbfh5elnYWGoSdx60iMCtgPLr955PBA16odiSuSVEpVo9lHn4ulhx4JFUDoK8jAvB5
         u+Fw==
X-Forwarded-Encrypted: i=1; AL+hErEqKF6Z5sq0rVdqD9e8s6npgxtbA6/x/in04jD0NUEuVf3w7KcTydXK7HPajwBzhsnuWvk/Aew=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6I+UIT0eUYwVSAMt1yTp0eMMPi4kfGlY3vbPa6aN1RMH5Fc0B
	FOKLHtYUTJRkUQ/ouclO7cOmNxPYEwSMNoRLDDOvxWCBW77dFO1XKNM=
X-Gm-Gg: AZFdTZdj32glgh186FCCzK5n+5puMu8wNCginHBt2fCYdxsbSlcfc0wmGihTOQ621LH
	+tkpXBxJtKtOFYq6HE4eIJTl/+Tnt0yIts61A/N8sNDc1GYPYfLNtbcn7NfyEsJJWF0R7hYa9FE
	cTJiXyW76XyCULk0K14QO8I0aYhpN4jXytWfWQXu321tjOtm+PZUWJgubVMETMkoMj339ixeSSB
	9IDc3129tCOqGufkrrnT5etQ8cr3pUFBj/Hd9bBuNJyPYLlTpWn1MCKPbH2qXOr8tHAuBJNQ8Ke
	dAMkHb6y18r4BcNJshjcFKTd8Pb/KOEkWZXi3dOT2tczjqkEBa2N0NsqZdztqe2UU5Ka5HXM+cT
	/pz1UqcGCtVrT2uCEwFpTe47dMqs0zAqVSa6YDja6f48ZAPGdLpLQYez2nS6NcK6krn3hJtKrc2
	seIrx9i0NXffvTCWiCYY0cNqEckTEij5OIAEbdkjA3R5rwGVi7GcOp8Bic2HS/szcf3rbjCDw1z
	XO1Llh392Q5siyrL59ErW1fYAgTM+xTfLgNwDq/O/tJXqwyduiHmC3v5E7+XQwdYCMKC3TPS4qw
	Gv/6IERgwTioci8+sJPAMEWQCgEKAFvAbMLOAUI3SzThyYraXtLp8UD+yrYqqrPZkcDHPhw/XW+
	E+J/Mtj2VZk54iT7SGznBH3rrHKD4pX+f4jF8rn6q/DrEOAvj5jwYFQeT8lQ10QGGsWH94ggAiE
	IvUMHJ80Dl1XAsW+4N3EUQqsjahRjgp/Mk
X-Received: by 2002:a05:600c:a47:b0:4bb:e7e2:ad1b with SMTP id 5b1f17b1804b1-4bdcf8b79d0mr181250155e9.6.1798139654029;
        Thu, 24 Dec 2026 11:14:14 -0800 (PST)
Received: from sulf.tail786eaf.ts.net ([2a02:2455:84a1:4000:121c:56e5:bcac:230a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3635415sm237877955e9.0.2026.12.24.11.14.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 11:14:13 -0800 (PST)
From: Daniel Betz <dnlbtz@gmail.com>
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: Johannes Berg <johannes@sipsolutions.net>,
	Andre Eikmeyer <dev@deq.rocks>,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH wireless] wifi: brcmfmac: pcie: Select the PCIe core before the mask read at resume
Date: Thu, 24 Dec 2026 20:14:11 +0100
Message-ID: <20261224191411.2522142-1-dnlbtz@gmail.com>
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

brcmf_pcie_pm_leave_D3() reads the interrupt mask of the PCIe core to
decide whether the firmware still runs, and takes the hot resume path
if the mask is not 0. The read goes through the BAR0 window, which the
function does not set; the hot resume path selects the PCIe core only
after the read. After a hibernation on a MacBookPro14,3 (BCM43602) the
window points at 0x18001000, the D11 core, when .restore runs; a read
through it returns all ones, and the driver sends the D0 inform
mailbox message to a chip that has lost its firmware. The restore did
not complete. In the one run that left a log, the NMI watchdog
reported a hard lockup of a CPU waiting for the PCI config lock; the
machine booted afresh and the image was lost.

Select the PCIe core before the read. The mask then reads 0, and the
existing remove and probe loads the firmware again. Treating all ones
as not running is not enough: with .restore always taking the remove
and probe path, without the selection, the image was lost in 3 of 3
hibernations as well. For PCIe cores of revision 64 and later the
read uses a fixed offset in BAR0 and does not depend on the window.

Tested on a MacBookPro14,3 with brcmfmac from master (a79543c10b20)
built against 7.4.0: the image restored in 2 of 2 hibernations, and
Wi-Fi reconnected 4 and 5 s later; without the change the image was
lost (1 of 1). The same line on 7.3.9 and 7.4.0: 2 of 2 and 3 of 3
restored, against 2 of 2 lost without it on that machine and 3 of 3
on a second MacBookPro14,3 (7.4.0). 10 of 10 S3 and 10 of 10 s2idle
cycles on 7.4.0, with a PCI quirk that cuts the chip's power in D3
(sent to linux-pci), reloaded the firmware as before. A hot resume,
with the firmware still running over the sleep, was not tested.

Fixes: 4eb3af7c1df3 ("brcmfmac: Add wowl support for PCIE devices.")
Cc: stable@vger.kernel.org
Signed-off-by: Daniel Betz <dnlbtz@gmail.com>
---
Andre Eikmeyer's series "wifi: brcmfmac: pcie: S3 suspend and resume
on the T2 Mac chips" (2026-11-07) changes the same function. Its patch
3 takes the remove and probe path when pm_resume_via_firmware(), which
acpi_hibernation_leave() also sets before .restore, so a restore would
go there with the window unset: the case above that lost the image.
With both applied, the selection has to come before that check.

 drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
index 00ecb9c..85e1466 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
@@ -3098,7 +3098,11 @@ static int brcmf_pcie_pm_leave_D3(struct device *dev)
 	devinfo = bus->bus_priv.pcie->devinfo;
 	brcmf_dbg(PCIE, "Enter, dev=%p, bus=%p\n", dev, bus);
 
-	/* Check if device is still up and running, if so we are ready */
+	/* Check if device is still up and running, if so we are ready.
+	 * The BAR0 window is not known here: after a hibernation it can
+	 * point at another core, where the mask reads all ones.
+	 */
+	brcmf_pcie_select_core(devinfo, BCMA_CORE_PCIE2);
 	if (brcmf_pcie_read_pcie32(devinfo, devinfo->reginfo->intmask) != 0) {
 		brcmf_dbg(PCIE, "Try to wakeup device....\n");
 		if (brcmf_pcie_send_mb_data(devinfo, BRCMF_H2D_HOST_D0_INFORM))
-- 
2.43.0

