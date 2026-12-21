Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797891339;
	b=aDepQhDBrmhjluFRFQD+B1HZK3B4dmoCbSMInX/vPAXPt4QihJrS3kfMHBBiDXBPx4rB
	 /xY4jdv+MssWI4IVlGw00Ef4Q0Gx7F+g6Yb5JdaqJb/FwE+SgzS49LYXMjATLDmpdr6MV
	 hO82XY9t6TOyVvMQcbu+cxwarlnF1xGe5/snwC5OPM1LssYCXe6Fn5ZnEds8Ho8WHSHOI
	 6bg8vz0sdnCdKPlZz+eURDbV3gPr7vjcEhrSf0URwVlI5Xa7RbDBB5ZMl8aU4h+BCeZ/5
	 4FGvNmQRLiEySl9cv7NCiWeqzLFp/SSElcGRyEjPjx8Fs0Cyyg33vfEuFcuvkmTaazw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797891339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zyYGwLwMtTs9+FcBGWU89qXN7e0Kik5Hv/fATYjMFHw=;
	b=X8wKjVv4L+Kni3b5s6MEv5n+ygXOGFBBf0QCTI6VEjgHukBFy62tY/yrUNDTY0LIFOk7
	 JOwbVPYM0yTuragTij4gCYeBuQ/U3wOAgnzL476rC4HYkQ2SIJfUt01u+1Dl+lASmd+KM
	 fH2inF5enNxcaiurbGaW7A6K3uHb32QuFC0cArl/+rSVR7QOGbDQCIVcTWPdELEXAtrqc
	 oJcMhdTQ/iZ3G5BLo4hSxcKA+UHSnSuyqWzmawnKQvwP7AUI5agxhXL1uWIjDSU5mNDyh
	 OCcSulIfCywgcBt0BN1NnQe5a2CX78eOcFf1EWicpUc66eodp9nEgBp7UyvEd9Qv7dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qm8N1Ruq;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8053C606A333
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 22:15:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8053C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qm8N1Ruq
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-720bbdbdbfbso145326eaf.3
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 14:15:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797891338; x=1798496138; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zyYGwLwMtTs9+FcBGWU89qXN7e0Kik5Hv/fATYjMFHw=;
        b=qm8N1Ruq38zFa/7F+ku2n6nESnUAMYRJaHFzbCbcjKTRRRD2LYfATW6ZXlPDdOMdWa
         M9X9cQNnUk8jNUm5/34s5sXeDZwX3ndVABTRtKdxC+K6FhlrVWoQHBBb9SELpAkwSjmM
         iFKGWfdbKWXg30F0Uog/7eIQqdhXAeczGN7xKjsmfWDE8yIYq9SnvhUvaqlVwdMG2f5W
         fow8yfoqmOnBR0p3R95vFXNhd2P/21rAbs8RHbNuE/UmGbC96pf2lZ14hH0fXW1efkX1
         Te9NplfGr9vYxhTdJhyZMMo3yIFvpmqTQwc1nSQBl547694eCi0Ywvz58nOK73O8E2p/
         gPBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797891338; x=1798496138;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zyYGwLwMtTs9+FcBGWU89qXN7e0Kik5Hv/fATYjMFHw=;
        b=Ep5M9Cak4Puxl2iHwZ0+gZhdA6KnNfXF3xzninvOnaTZQM+/ZGFzXXbJI428jYGozs
         GM7rLcZmX4+OvmbbloDGugIrOfYybrxHN2FfaYKdeb9/QagOwMvlLhdekT2l82fiQYCG
         1Z7YzfMEGamGt0vR3O8mG/RL5qdjA9fnmLNYgek/4KeFs7jWGx5B/Ie8wRRPPkz9KgEF
         iIwtx9MoEYjzerWxUDiQ9T+vu2lTUBVNFk+uaRFvpxfP8EZy11Wz8lYnIBzpv5gfO+rR
         Ks8lN4Gy7LjVWxG4E9jvJt8ayosvlIiPxLd9X5Lk+gT+f9RVTGUrNYq2iXDkoOUy5+q6
         QOew==
X-Forwarded-Encrypted: i=1; AL+hErFZB6W5a8D+Zq+2u5fAYQW+XlBPgKlgAgCVKBueGaSfuZKqdnKj9N68b6mM5erLI4bNKk6fJ4w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHbRyy140o9lwpNUWZqmrRKBx2csUX4L1QEKLBYpKiFwmSfoAj
	gktFu+aCq1QK9Z0p05BHtNEnN8H4VzleZ0woQC58J/YnjzrnnHzGGhrOVatbPs4l
X-Gm-Gg: AZFdTZepxs8Nl434+JhmJxvLcgNIWGKDIFanPHjiPtmNfN7OrGVEdNTFBoHpTsBA1fi
	2pSJ6vw+O+SsF0RU796Je7EhM6KgoVYXcEE7asiDLa8Nr/Gz8CLjgDGBS/fOgEeAw3agwmZkcuH
	cRKPjnyG24qRycmxMOw2WVAMTCTYJ3eINoKEQwS2taMLa+Wag06uHMoMA52knf3JOXMQiN31Dq/
	D/qBDpRqzoIP5/UO/DnvTH602poSSma2hsBrkpYXz+EWK86BhVxDviadrKRbtzI48GKMQzO7b5z
	FjAPr0pto3U38vFuZmk6b7L0cwWDeKuxoyl9wFuVTA7Zin9BtePK9e32juZHPs0v9QHF+6m9Apy
	Ou6Mm06T8kBU6KG6VVh1Z0Wd3v3VTSVx3dNa5//iamibHq1x1/GxfqE+EWH4vXWCIx0GJ9KkxXA
	Bk4+Y9T4r6EAGxtbLuAIYcEm6AySPw0uq2JZfY5LU0ZFSteoSHm2FewP+00aYapzMvRwAz80bZ3
	rTqx3/0oHEzxm7CEK7DfV4/A3O7AuC4GupzQJSTKlgOR8szm6RKtLRsflz5ZqZFGvsM7402NG/7
	FZXoMyjfvMyDGHS0rhefJvgJS3vrUnotpXpdfeHHDF8R/AUvBXFSsPRs32MKM1BwaBt7h4Ulxrr
	SMh/tRK4rbJzPRpyMxNYQO+bYl0vCWh1dt8EHktZPA0W4TB/owQ2GGWsTEbY=
X-Received: by 2002:a05:6820:c8d:b0:725:ffb1:facf with SMTP id 006d021491bc7-73ac93ba91dmr64830eaf.90.1797891338294;
        Mon, 21 Dec 2026 14:15:38 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([72.29.204.230])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6a4bff4esm6161629eaf.10.2026.12.21.14.15.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 14:15:37 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Bjorn Helgaas <bhelgaas@google.com>
Cc: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] PCI: Keep the size found in a bridge memory window as optional size
Date: Mon, 21 Dec 2026 14:15:34 -0800
Message-Id: <20261221221534.54405-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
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

Until commit f909e3ee3ed1 ("PCI: Remove old_size limit from bridge window
sizing"), pbus_size_mem() did not size an unassigned bridge window
smaller than the size its resource had. Now a bridge with nothing behind
it loses its memory windows when they are sized again, for example after
the bridge was removed and rescanned: they are disabled as unused.

Such a bridge can have hotplug slots. For a conventional PCI bridge that
was found at boot or by a rescan and whose slots are handled by acpiphp,
is_hotplug_bridge is not set and no reserve is added, so the windows that
firmware had set up were the only room for a card added later. That card
now gets no memory:

  pci 0000:04:01.0: BAR 0 [mem size 0x00020000]: can't assign; no space
  pci 0000:04:01.0: BAR 0 [mem size 0x00020000]: failed to assign
  e1000 0000:04:01.0: probe with driver e1000 failed with error -5

Request the size found in the window as its optional size, which is
given up when it does not fit. Do this only for a window that still holds
the range read from the bridge. A window that was released, as in the BAR
resize that the commit fixed, or that could not be claimed or assigned
starts at 0 or has IORESOURCE_UNSET, and a window that was sized as
unused before has IORESOURCE_DISABLED. A bridge that gets a hotplug
reserve asks for that reserve only, as before.

Fixes: f909e3ee3ed1 ("PCI: Remove old_size limit from bridge window sizing")
Cc: stable@vger.kernel.org
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
Tested in QEMU (x86-64, i440fx and q35, SeaBIOS) on pci/next: eight
topologies, six "pci=" settings, 22 steps each (rescan, remove and
rescan of devices and of bridges, SR-IOV, hot-add through acpiphp and
pciehp, resource_alignment); every device, resource and driver
compared with the unpatched kernel after each step. Without the patch
the card added below the rescanned bridge fails as above; with it the
card works, as on 6.1 and on the parent of f909e3ee3ed1. With
pci=hpmemsize=0,hpiosize=0 the unpatched kernel fails the same way for
PCIe root ports whose slots acpiphp handles (QEMU q35), and the patch
fixes that too.

One step is worse with the patch: a 512 MiB BAR found by a later
rescan below that bridge is not assigned, because the kept window is
not sized again. The parent of f909e3ee3ed1 and 6.1 do the same, and
so does the unpatched kernel when the bridge was never removed.

The old size is part of the window's one optional request: when it
does not fit, the optional sizes of the devices below (ROM, VF BARs)
are not added either, as with a hotplug reserve. Before the commit the
old size was required.

Not changed: a bridge with a hotplug reserve gets only that reserve
after a rescan, also where firmware had given it more (QEMU
pcie-root-port pref64-reserve=).

Not tested: a BAR resize (no such device in QEMU 7.2) and other
architectures. By reading: where pci_read_bridge_bases() is not called
(arm64, riscv), the window resource starts at 0 and the patch does
nothing.

Found with the help of an AI coding assistant.

 drivers/pci/setup-bus.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/pci/setup-bus.c b/drivers/pci/setup-bus.c
index e9b6fe8ee52d..9ce277dc8ab7 100644
--- a/drivers/pci/setup-bus.c
+++ b/drivers/pci/setup-bus.c
@@ -1304,6 +1304,10 @@ static void pbus_size_mem(struct pci_bus *bus, struct resource *b_res,
 	if (resource_assigned(b_res))
 		return;
 
+	if (realloc_head && !add_size && b_res->start &&
+	    !(b_res->flags & (IORESOURCE_UNSET | IORESOURCE_DISABLED)))
+		add_size = resource_size(b_res);
+
 	max_order = 0;
 	size = 0;
 

base-commit: 42afe1f0e3020f9235be74e308c649a25470ac51
-- 
2.39.3 (Apple Git-146)

