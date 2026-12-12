Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797097553;
	b=RvyZTUDDjyxSE8iULoLfV2xHLu8X5sXEScQHhl+FLwFbKXmsbSJkxq97B2CXnHVw5NSY
	 YFOxHTjWr2Fn2bGyCAfr+HLiL8If5A29AsQTXpTPtHJIhOx869e9NzcL1EW/DJJWR0g1K
	 oY3jl7LHTKaV43KQmBkvIsRplNeGx4VPjDRe3+Z5EoqmlRGyL4oV2YTsUHKyJ2gwT93nn
	 sOqrSnDCMZ3JBkspLZrxXQD0zqmOjNDuvbxVdnAL/jH/9D01OmmNCLs6ON1IbSaeTOLkt
	 cM8eY71CbyNaTTpslCyE7UJWh0CFXCtME1izMkPuWyp5t9ESKUp0YrZQoS67GoDykuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797097553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=YpSe81QPtJPEttnnQwE+hPx2/fU9OalQxzDxtrxy/f8=;
	b=jf/VZgp6n4JRimIPp3m2rMix4ptqBr3BVxU19RHRDsUZcEvwi2yZk8HhXfW+A4oPxVz/
	 xyGsHuCs4OoOmDeF0tqIKH8MmCbrpef7GMshXo7I2rXxEDNQrPtOa2eS1P/IG3sq4Ducs
	 srKv0uKIaIU5zDWiKo2hO1hHhGVhciXlPBLPwrm2SgvzOE1KxeU9sL2VgqvkwWvL73dba
	 AGP3dfHrgF58E3pjWIXD6Xv3QcDQbQMaFv9gSwAEV71qHtDPCyPa7HxPcSB4AnLqPuBAf
	 cseFrXDPXA0aUFh0Ivn4T39sZqNyC+RUnkMoh/IlWpIEMUCJ+yOj/Nt6QtgB4hAWexg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gtlIpY+5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E311E606A33C
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 17:45:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E311E606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gtlIpY+5
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c554563b826so330030966b.1
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 09:45:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797097551; cv=none;
        d=google.com; s=arc-20260327;
        b=QhWJ0dR0PHFqQ4U+MQVCQpDc5iRGkEdNtBKiLr2B3igukCSB/GcJOAMMfkVsVBgM+L
         7oSWQRY2y3hHJ/K4cgvk/bxTj/8iFxb/5/9m35ZwO6SYVfEiistr3bZhhjvUWYIljV9n
         GPnrdoRywc8UAn1+23PwHXEKoIfRdckWRq2hJyxxGxMRiayd/oZ5J46F/ydCmhq4vjlf
         QXLC3FYFLqFrax7IMhnb/Tf4qCOB34cEG12R9o9jkfw/9nqXM+mMFcP1/dxM7vUfO4zO
         LsRAcK7u0CFVDVNj5e3Dhb+1wU5iV2s/j2QrUW1VQ01t7iV/ollUbsduHagcc+X0NaKp
         GFZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=YpSe81QPtJPEttnnQwE+hPx2/fU9OalQxzDxtrxy/f8=;
        fh=QS/6FH8tnW43flnFpToV2GKIrEdUJ3YpOC671LGRwWA=;
        b=UDN3vHD+GMna3hZ1FCAjSXfzRvZWUxiBWRYy8aIcoHJOhLdhXBBdx6KpDwPnv7Nf2E
         692SvFdeP7WzgwrGp+NeJxQeF86lLHeS4dJpheBAEpovIs2xMrc6Hikhbf/rcai1x60p
         lyRIP59ox6RNK8x+2lj9DjhF0PhZBbJ9vJ9uepHm/7m3euhaNQiNpW7IoNKejqKsVC9B
         uzZDgVOjP1L1LWY3KVvuO41rECxLnxxDwB6aikU9+PBqRHz0gUbdZ8oBNdb/nZjHnvwo
         zZ4Nex5tGU2+F1eaJhyWf748i/jRvns45vSWTW+/jv7wlTdgzOlaXDIh57OnUDlNffop
         WRGA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797097551; x=1797702351; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YpSe81QPtJPEttnnQwE+hPx2/fU9OalQxzDxtrxy/f8=;
        b=gtlIpY+5KvhS0wZesGRlxE/Tdxx0+zScADpFXIKGljDXPW6TFP5W0JdN372vwzSVbr
         A4av9XcKu2RXALMXNpQD8SHJXF9nO/FiSKWQ4UuvzL/PXQD0KHro3v3rYEg8nroHKM+3
         YqSrb0HiH9kE6k9yRTOfiRJxTM0p0flNYjEr5ev60MDPdBiGSjG0opXWGaBwz0lX76W+
         TiWiQDACcABLOaaUpQ4dgKQn/TeLygbdcpqxOm4ZML56MP6sXL6dkKrglE3tniG8Xo5s
         +rx1h9xX1kOyRgVzFjsmpsmOX4884OIlKzF/a/owenZ4Hoy5V12wI+d+UlGfWDxhUsjK
         SOlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797097551; x=1797702351;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YpSe81QPtJPEttnnQwE+hPx2/fU9OalQxzDxtrxy/f8=;
        b=bxbsW6XUOBrp/0AxjJJe0NAUeooWEFbpWlpD5e7pznPliJFAlRal9Mj0Xlyx1QBRdH
         C/0vSrODU/IJ5h//1THgbuy8aneFi0bi4kzoVzg1WG1bwTWOmu7RPlPF8KkgcK4Z7/CN
         E4ljAodpqkmAL9aMBesK6j+9JWhBervrvMscaKzDVVov57O2lp632IQ12XYFO4fTyWE6
         B3QpZeWXEK5xIxE7X2/OynnhjShxXmsnBoSt0ClRduboZzPE2LBT17ojSvecv+Rxie79
         kPCyVAJ4p09DluiKneQs7H93zp0N4Y+OFyINZZsf46dP8AnL+spQcoLthf9fzmnAjrKX
         9FAA==
X-Forwarded-Encrypted: i=1; AL+hErG8VBuFiIdkJt7x+3QBFPROA9UcUsJg18y6tMkeLmhgLoe7TRQ9/0aBNpROUCTXGf4HmPiKOa4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9RGjVGwLy5ypTXW+WhWYuOt8vvzMVe7fHouwVfizSfQm+ixFuP
	6dg49cQqlkUXKlPzpi9tGl2Kh5KMl88vp2Qj+rw5Q43xdusj/+l9F884JDtbr9HCBFJdMtFnnbr
	kdxzbRwxdF1PWkwurH9XKa2UxARH07rA=
X-Gm-Gg: AZFdTZez0NGkQF7zpW8anr2DTGFdFcwr0/D1Xm+wL1ONoxbMt8YiN27B47gLXexINFv
	zrM8IkWB/im5lvT7zPw940H2TCVAt6xv2yKDlmghOA9MlSABXw3ws57NYM7MtiIE64GiUNlVSN1
	PEKZWY63H0RyFcTAwYWdNZmvAyZDxRnDUHZeONTlixA4qQN0sFNRRbvQIx+r3Erwra/nunwNrt8
	028UsYEHyezSoizCZoh4dxqk0UVV68YCebnBXJ8NwaUdSrvMiQSKu17Qk4eAex3Oj7h1YLyl0O8
	2xh+qVeHE5Cj9j7RyxOWkOuAB30bHB1KWr6EE1LXzqJJOq6LsV96C9PdTmXthUZ2NQlP+AkxxsA
	FXH5as61ubD0YycPn2SyOFfkCPBwtfsCNiQHqVuZYtpOFObeBJI1I6Y/wNw==
X-Received: by 2002:a17:907:b40c:b0:c52:5185:e6eb with SMTP id
 a640c23a62f3a-c55e936c1b4mr195585466b.4.1797097550999; Sat, 12 Dec 2026
 09:45:50 -0800 (PST)
Received: from 539206464776 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 12 Dec 2026 12:45:50 -0500
Received: from 374130946952 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 12 Dec 2026 11:39:51 -0600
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
Date: Sat, 12 Dec 2026 12:45:50 -0500
X-Gm-Features: Aa3M54ogxSLi4RLr7Rkr1YnsnAerh-OU6QbfoU5u9qmLprKSjydkfJMskoAJcqY
Message-ID: <CADjP6_DcFfzn3MvzurrSkXAoA=ybCQeGkV-_7JqCYXHj1fPjrQ@mail.gmail.com>
Subject: [PATCH net] net: atlantic: drop redundant PCI state restore in atl_resume_common
To: sukhdeeps@marvell.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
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

Fixes: 8aaa112a57c1 ("net: atlantic: refactoring pm logic")
Signed-off-by: Joshua Warren <joshua.s.warren@gmail.com>
---
 drivers/net/ethernet/aquantia/atlantic/aq_pci_func.c | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/aquantia/atlantic/aq_pci_func.c
b/drivers/net/ethernet/aquantia/atlantic/aq_pci_func.c
index c15506667b54..9b6c7bf04215 100644
--- a/drivers/net/ethernet/aquantia/atlantic/aq_pci_func.c
+++ b/drivers/net/ethernet/aquantia/atlantic/aq_pci_func.c
@@ -400,17 +400,11 @@ static int aq_suspend_common(struct device *dev)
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
