Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798825623;
	b=kqsCfuxe1BULTxj295csp1cioEqUT+jJV+bpiiA61PlQYFdEIo0saoAgMEeNTs/Gudeq
	 4LrbyBraCDjrLTACZNk5w42EecN/a+xqAVjohdXatIQVEclL+vZ6Mj+n+5p0C9seCbz3O
	 00D0QRrkOU9N2eSAIJTsO7bSMnGZUx8d/uk2xcZ3OAsVd9DWa6f/HlKI8RnnJjs4RJ64r
	 AEyj9HaY4hM4JED+DALihDnr7hfPed3mvmbsPpJESMxTmi2KNvcdWLQbeQLA3zMYhShr/
	 LtpK5cLPqy7PdSLAG9oatxC5AouOXFE+mV+Uz6MVCVMA4tnlRybdFe4WW+k4PmVpciA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798825623;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=CIzIEnQ2ss10+cCaw0pk8TV1VkahdKsIkOmUHkyzKtk=;
	b=SMp7ChDKAGj3SPMhC0HmjzWALUDNkl8NybdKbWIGM0HtWWYBudp86V7/XGELxMKe8P8b
	 MzkhS89Ci95RiUN5sYS7hrtj9SwQSkCJcoTniZaf5GNGstG07s2+ucEKHB7bD17b+hY2e
	 C4yvqEfYuhY+Pf4Nou4ShMYbB7LNczGaNwc10puYZTWXtfN3ms05vsuqM84SZgVGGSoV+
	 9M1DH1+Z3MLLXpa7wWHzj1lCTZc/QjG28X13IjSmoKEYOF2ejUJAVsmdWe2nLanCFjzyR
	 5xTEctV+LvxN5hNVrG8p5lIfdPltNsRQuDdcm4ye8Mmcu4B/5O34IpxL2FewmiW7miQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=invisiblethingslab.com;
	spf=pass smtp.mailfrom=invisiblethingslab.com;
	dkim=pass header.d=invisiblethingslab.com header.i=@invisiblethingslab.com header.a=rsa-sha256 header.s=fm1 header.b=C+dgUkrT;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="3k3HfkK/";
	arc=none smtp.remote-ip=103.168.172.158
Received: from fhigh-a7-smtp.messagingengine.com (fhigh-a7-smtp.messagingengine.com [103.168.172.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D9E5606A68A
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 17:47:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D9E5606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=invisiblethingslab.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=invisiblethingslab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=invisiblethingslab.com header.i=@invisiblethingslab.com header.a=rsa-sha256 header.s=fm1 header.b=C+dgUkrT;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=3k3HfkK/
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 9D8F114001E5
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 12:47:02 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Fri, 01 Jan 2027 12:47:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	invisiblethingslab.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to; s=fm1; t=1798825622; x=1798912022; bh=CIzIEnQ2ss10+cCaw0pk8
	TV1VkahdKsIkOmUHkyzKtk=; b=C+dgUkrTNTR/W2oFeu2aQ56QsGmuz2wIFCYsJ
	Jer2O9BSZ2+9Lxva1uBAXyJpRAqELRIOZ43QR1DNEEy/RU0Xj35iucYPCS0Auk+o
	TBwwYdmbm1oT/ZCMcVtqKXnH3mpWynUf4QOfqUsV8KiSCXnVypiP9jq8UEd3DuyD
	vHtatEC1X2X3G8gt4TJgfij2B+r3uv9jBy4FQo+xU1pl2wh7DVyADnEk/7dBY4+u
	Mayoirgt4ycjK0anym3JMeJS5L27TUgh+3GM1L2RjpRPoACanIx2yPr/swzCh3kl
	K17DfCsGW8pR/sy0Q3NSiHybI5i4SlNheqs0/rLb8lin+Zc7Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798825622; x=1798912022; bh=C
	IzIEnQ2ss10+cCaw0pk8TV1VkahdKsIkOmUHkyzKtk=; b=3k3HfkK/022OhxZJM
	jC7QWoV59Nbwi+oMljBEi7kvywh6poKMyfBMZEi6mvHFt4UWH9qQxP//HrYW3fBI
	p+bTLv5i+vOlmtsmxNJAH4loENW24/YE0Bp9ku7DDrUAOSZvU5BUJdYKwPQ3SBP7
	YfbTA95MhpBvPZf7gRePKlBHM+i1/rpZuyqETRXsmJXJEnWZHow1/Xi7u8/IRBAR
	dzpmWaOnIpD41SzDttp+lOIPhLgrBgyK7Qn5dEwfcmLpMEDtrBv1+PSSeRrZpE8t
	wrgVgUv0SKbtpK7tv2YWH4oylOrns66doyGXxmq2d0IvyZ08XjMnjuqgqgCRCIXl
	DniHA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=invisiblethingslab.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798825622; d=invisiblethingslab.com;
	mf=PHZhbEBpbnZpc2libGV0aGluZ3NsYWIuY29tPg==;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:qbAPrZ2CWjCbKGEIk9fRFbTsgM7faANNntL9uGa5CcQffgT
	aRYrh1lInXh9v8BrRQT6gJBC8cEIFJfpzqs1EJAE8JTAyxO3i+urG3fSoR8fRcE8
	t2re1Q8YYZu5fEFUYeqB0C2qUQynx0uPo4Qu1qYex185PieWuUrhVRc/qys42T4Z
	atfV3dzt0VFoMG1uNu12+lwIelj6/BJCeSxc3S4GwWHN2LLRMz3dQbbs1Sr+SRBu
	lA/kN/Zho6gCRZ+GGdw7UEKiZBUmxIOGCtVnqfRtx7A6cApY/zCXk5FqSMu2zTSW
	VM53U3jQX69KP/TPAKp6EGvC0QN1XbaG9cbai4g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:g+PXaMgouejBtv1vDZANSx4UnUMlGmyrqiHB66m0aMs=:QspLRb+9xITHY6PtG3nunagJaprsJhNZmWArtWU1+xc=;
X-ME-Sender: <xms:luY3a3-RRtL9jbFvpV-FrTZMKgyCGca16QhDwHUE7T3Ljh50Y32ShQ>
    <xme:luY3azRM9s8Qmt-fMH29ZUbw6uq-PXosgLwmvCwV_cdD12gmL8LnYPpw8R6ooKS45
    OJN05AmFp-bRFXhWwqnLBtW6OYJPlu_Q9jh1m5AmNJ9v0zz5qMX>
X-ME-Received: <xmr:luY3a5W9wA5yzsGVR-lWQvm7D_PFPzuNTQTobvs7y8ttsbB58Ymo0XtkYo5-8ptvhKf1AWdjp9c-rokUOdr_bQUUKc_ztA>
X-ME-Proxy-Cause: dmFkZTEMd7ry5D0gKZBVGGfzgkgEcS05UYEDvBt2Trwwg/486EHp8FYWfBDx06MNzjdokM
    Fv/2o/UDjPrEebQGkJ6mZCGvPiOeOtmcV9OqElcX+qwKsWMoFCETa/kYM8uv0xDsUkJbeL
    5ilooRVg/sEh5NvhWXuYkne71o996oGdwFSaWGQopumYGnOmiioqDGxUQmKqAD2lTds27F
    H//OFPYCrBNMhxK9n9bPiuLSHevlMce2sLj+mBvB0q7OENhb6f5H5h6OHtisBAtJW+jY/a
    nLvBnvagPLeVaHH+90ahiNc0hGA+aJkm9X9Q8mozwraapx+ahsBzxKOAcKgon1ro/bCUNj
    687RPOSDOAgOiH/5hQCNa5JH+Xobc0QATesr0KC6NgOP9VH7sgGS+n9QjopDrMDv0izLeD
    nfa2tyqsDKCQiTpUqmaBf3UUV5cb5QwNtJmrAPVOVQct3zw4Y8U4E7FIf+QZPs68YbhzlM
    BFgM3wdO5rhBbOgfgpcp1SZHTGB2aXIB1to7jkujxrZXe4vf8kQBCaQHpxzLbO1pD1cdn3
    YbBXoSn4aktJYceUVna6dzy4O1UuJ0nq316TFv1vM/n+uWTVx8rQM18slkYntw5I88yiZX
    c7H0IBa/aTK7Ub3QZsnThbe01FpzMDDuLCLapNkoAEa5OyeOFYzCNoj3S2Mw
X-ME-Proxy: <xmx:luY3a18Woa5O8A8Qw3mXpefYNg0tYpUFD0n8fxRQ32SQNXJ4jl8bqQ>
    <xmx:luY3a51x_1gkgrnjVS9u-Q5-xhu8_OYDj_s8aQVlAt2WBuL-u2Eltg>
    <xmx:luY3a6eCx86ktwHw4KFbQJG25AmGauMwXBbsyMgx6nZw-2SoU1Bm9A>
    <xmx:luY3awBLDzuw61ZBhFutSUjx6Xgt23wa9eNhdp3RTKN098wKSrBJVA>
    <xmx:luY3ayx3yJmP6LXsg5yl2nXnWOXrdJk9obkuQT4GRH7q2SEzfVd54l9i>
Feedback-ID: i001e48d0:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 1 Jan 2027 12:46:59 -0500 (EST)
From: Val Packett <val@invisiblethingslab.com>
To: 
Cc: Val Packett <val@invisiblethingslab.com>,
	=?UTF-8?q?Marek=20Marczykowski-G=C3=B3recki?= <marmarek@invisiblethingslab.com>,
	Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
	Boris Ostrovsky <boris.ostrovsky@oracle.com>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Oleksandr Andrushchenko <oleksandr_andrushchenko@epam.com>,
	Jiqian Chen <Jiqian.Chen@amd.com>,
	Huang Rui <ray.huang@amd.com>,
	Jason Andryuk <jason.andryuk@amd.com>,
	xen-devel@lists.xenproject.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 5/5] xen/pciback: Support devices without a legacy IRQ
Date: Fri,  1 Jan 2027 14:45:52 -0300
Message-ID: <20270101174635.42972-6-val@invisiblethingslab.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270101174635.42972-1-val@invisiblethingslab.com>
References: <20270101174635.42972-1-val@invisiblethingslab.com>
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

pciback under a PVH dom0 would unconditionally try to query GSI info for
all devices, but some (e.g. Intel Thunderbolt XHCI) do not have a legacy
IRQ pin. Skip GSI setup in that case.

Return -ENOENT to userspace when a device does not have a GSI assigned
to let it attach the device in that case.

Fixes: b166b8ab4189 ("xen/pvh: Setup gsi for passthrough device")
Cc: stable@vger.kernel.org
Signed-off-by: Val Packett <val@invisiblethingslab.com>
---

Previously:
https://lore.kernel.org/all/20250226200134.29759-1-jason.andryuk@amd.com/

However, instead of returning -ENOENT from xen_acpi_get_gsi_info it's much
simpler to just skip the call entirely if there's no pin.

---
 drivers/xen/xen-pciback/pci_stub.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/xen/xen-pciback/pci_stub.c b/drivers/xen/xen-pciback/pci_stub.c
index 9eba7a982300..c7eeb607d71e 100644
--- a/drivers/xen/xen-pciback/pci_stub.c
+++ b/drivers/xen/xen-pciback/pci_stub.c
@@ -243,7 +243,7 @@ static int pcistub_get_gsi_from_sbdf(unsigned int sbdf)
 	gsi = psdev->gsi;
 	pcistub_device_put(psdev);
 
-	return gsi;
+	return gsi == -1 ? -ENOENT : gsi;
 }
 #endif
 
@@ -456,7 +456,7 @@ static int pcistub_init_device(struct pcistub_device *psdev)
 	}
 
 #ifdef CONFIG_XEN_ACPI
-	if (xen_initial_domain() && xen_pvh_domain()) {
+	if (xen_initial_domain() && xen_pvh_domain() && dev->pin) {
 		err = xen_acpi_get_gsi_info(dev, &gsi, &trigger, &polarity);
 		if (err) {
 			dev_err(&dev->dev, "Fail to get gsi info!\n");
-- 
2.56.1

