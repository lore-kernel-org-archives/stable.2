Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938329;
	b=ulCM0V/58njshqwQ2oFifMdOLGhMRH49eRDmHQQsrbGakd3c0PWYRnpZ8wLrasctkoJZ
	 nA4oTF0oo7bri0zwS2S9JvxBPwJMmyrzA7v/Rr0pOK26OoG4v06aPtsmG0v3HdXtqG3SF
	 pJxsBzD7UgfoWA+Uq3H8sLM3CqW4F12Cj1/2+D0lYycCPj48mJENCKksidZ2I9TVSKNv8
	 lbNvJum6suoMjKswqgE72mMBuwjkd0v0ocVYfjQGJP20icDC/Mqs67R4bsZfhEOLqst+X
	 UWJP2HSsOG5xvDsLQNJ4xAinZbCqAy4yUdlWFn+dBZ5QK0m1YrEjmYBcvcZLHB8+gcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938329;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UJfGOmsoN4M09pZUVbPraI9BzmIE0KKXpnx3ntzy/R8=;
	b=PsBSFV8jl45aEgBlbqtLZyUMJscoHLTfPS2J4div6F+XrJfiw+jLxI0HJFXg+JOMSCUZ
	 fCf8hXtMTKTO+5oqTHzkDEG0s7JUFFOiDTo/xA+OFUM5VMOWDIeWz31bmSTLzMO+HRpaR
	 Riv/rjmIDFgKqC35VZQbjSvEUnEOywepr36BfNeQz00/25k161T9CsIYsyDwDlhY1hHkl
	 myT1esKl+/igHAmPrWvhEOvzvyJkwFWq9hMMvieTRp/XznGCwRLue87ZTHK9DJFO3y01K
	 tU6M/KohFBIkzKV9mOGVSZ6ve6WNHNRe5JPUtBYqs0ayRMSz5UOL03Qy+WnqXT7ts6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qzNPRNXf;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D0A0606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 11:18:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D0A0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qzNPRNXf
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so5591545e9.2
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 03:18:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797938327; x=1798543127; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UJfGOmsoN4M09pZUVbPraI9BzmIE0KKXpnx3ntzy/R8=;
        b=qzNPRNXf2BM7YgeP1tSaYhRhCUoVpU7d0RkFFU5EbLEgKM+EiJsZpBvah8aBr+pBlQ
         5O5+SvkgTGjlB0JLADhAnJ0oVSVamem/mWGzXS+Mho/DPIq8Ktkpryab8zpe6x7dBG49
         SHjedfawh9VEkmtr+DEAUUqb1WzQl2ikIsJ7emPxHusJSOdtwwXjBMVKObIeCej4MGgI
         1kEpaQ5Dpx4e8NsJChoWS7vp232lcHeuF1rCncgoA+zXkqDOslTs7lrzgcratD07YTU5
         ou5fIWOwpdk8nUzls+2lmslNyBLrEmRb9OkKH8BnHDQGMcjUB9bhbU58IFOJTrLsOQHo
         IF6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797938327; x=1798543127;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UJfGOmsoN4M09pZUVbPraI9BzmIE0KKXpnx3ntzy/R8=;
        b=UTKtxmViX8fEnryYnqGK+78GyN2GLZUepWAOxUXL5P5CL0MLCFapN+PC9cEJtOAu6W
         l/wTbzgPY9hG0b+BuDR9ZejOnbZ4bxtcpRnLSo6jSBEc5Oe7mIDQI+UjwSu/Rm/8r4Hc
         BBUvJexh4HfkaUFzgQ/Pel6y9LiXbyrjiP06SEE/KSL76FRbl3AzPVPiZp4oRpCs5TYO
         tbUbbueAZBeHDPjNJedlQki2J+Jx9TzfsO1aYZm6mvTHOvR+TZLZJ0Q6sZOJIxLozwhK
         sJYM5BOJLUVMWBEURy4B+1UHn4r1fsP6ME0HrcAGohmpI7QXkkGGDeDr443nrnZtj80k
         j1/Q==
X-Forwarded-Encrypted: i=1; AL+hErGawiIcF9KBmgfS4t9CYbrNxFltX6Uj7ju4K8H5PVl9AWV4mnAnM5/uTvgWNmW5Eq+EnE/Q46c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcyx0M0tqjlUcWgqlMARSF56ZI/8+/8kh3Rh4OfLiBkRruE0fe
	AnkvInHKxWOxesRZyFXWvXLLAZuClqU2SW9soh1Wlh618qua2YgNkikv
X-Gm-Gg: AZFdTZdvNBJjrbqPVNYSCY9ml569vnvPRXVqC7Puz/6pleVFQgBmCb5bLWRLPrXCGbf
	LtapVQIcoMAre64QIyGBLxU42S+lCFlOD9csImHJgw0222+KWFvOlfAzGWY2hoCFztJXEQCx85g
	OfXCb9c8Y5fcMyGTDXqnb2nIlYVH8oVpdhNkYJMixlKDL0LZ7/9BeJmcoqgpyghqb6ADbAgZGVk
	/0c0zQ7W0gT0gDGUGy7VOKZgaHpprk3uxb9ea8bo9SiXpBD/WW+TdyTs7MtMSweEbCGAS6C8du3
	8pkRAp9tmCqyKZEj7UTuez2F0LECSu4c8UftZXyIJYs4rxwSdmTZrhqdrt8idXL427g2IP5zbvR
	66papcUG30XH3Nf5Voqic05OyMMMnhzTPhwWGCWb0MAzdTod5FC6BNOVuHMx729V/+RF2uLjgF6
	ReZDYL9i61yAidt39sQ1l0Nw0s4/yj+xbfv7rEWVDF4Zw9KvenDGqol6XJ/Kfu1QcLT53HKjIb7
	3QmWF6iwelNQIIv6A0ga6Zzo5rSzEw0b6/Tp5gmkr5GdieSTmCoTWoRfEfFRbOdNFXFQKgh4PO1
	GGbMWliYJH3ZXirspmovEKGSHSz98i1jQuCMNdGQSnwJcPCWO59573hv/ulOlFLR9a2u1KXs9VU
	ggMrmlNmSXnLKTEyasjky5xxMJ8/DKpfgTVz3KCYcDFEljpYofX1cGTy1//IPUaWojnrJ06DgUR
	Fj9ldDmFDzoVS3JMI8CjHp9JfOj/UDMW5TH/s=
X-Received: by 2002:a05:600c:4049:b0:4bd:d10f:ff0b with SMTP id 5b1f17b1804b1-4bdd1100130mr19473005e9.32.1797938326654;
        Tue, 22 Dec 2026 03:18:46 -0800 (PST)
Received: from fedora.tail98ccd.ts.net (p200300e12744f50086a5c995564dea67.dip0.t-ipconnect.de. [2003:e1:2744:f500:86a5:c995:564d:ea67])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm263743545e9.15.2026.12.22.03.18.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:18:46 -0800 (PST)
From: Christoph Loy <loy.christoph@gmail.com>
To: Bjorn Helgaas <bhelgaas@google.com>
Cc: linux-pci@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Christoph Loy <loy.christoph@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] PCI: hotplug: Assign bridge windows when rescanning non-hotplug bridges
Date: Tue, 22 Dec 2026 12:18:03 +0100
Message-ID: <20261222111803.35010-1-loy.christoph@gmail.com>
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
Content-Transfer-Encoding: 8bit

On a Dell XPS 15 9570 with an Alpine Ridge Thunderbolt 3 controller,
hot-plugging a Thunderbolt dock after boot left the Thunderbolt host
controller (NHI, 8086:15d9) unusable: boltctl list did not show the dock
and the thunderbolt driver failed to probe the NHI.  Booting with the
dock already attached worked.

The root port is managed by pciehp.  The NHI sits behind 03:00.0, a
non-hotplug bridge that pciehp does not enumerate.  The Thunderbolt
firmware powers the NHI up a few seconds later and sends an ACPI Notify
event, which makes acpiphp_native_scan_bridge() rescan that bridge.
Because the bridge was empty during the initial scan, its memory window
had been disabled as unused:

  pci 0000:03:00.0: disabling bridge window ... (unused)

acpiphp_native_scan_bridge() then only sized and assigned resources for
the subordinate bus:

  pcibios_resource_survey_bus(dev->subordinate);
  pci_bus_size_bridges(dev->subordinate);
  pci_bus_assign_resources(dev->subordinate);

pci_bus_size_bridges() turns the bridge window into a request with a
size and alignment but no parent, and pci_bus_assign_resources()
allocates the NHI BAR inside that unallocated window.  The allocator
treats the sizing value as a real address and places the BAR at
0x00100000, inside system RAM, while the bridge hardware does not
forward that range at all:

  pci 0000:04:00.0: BAR 0 [mem 0x00100000-0x0013ffff]
  thunderbolt 0000:04:00.0: BAR 0: can't reserve [mem 0x00100000-...]
  thunderbolt 0000:04:00.0: error -EBUSY: cannot obtain PCI resources

Assign resources for the bridge itself as well, using the helper that
pciehp and shpchp already use.  pci_assign_unassigned_bridge_resources()
sizes the bus below the bridge, allocates the bridge window on its
parent bus, assigns the devices below the bridge inside that window,
and programs the bridge's base/limit registers.  The NHI then lands in
the free hole of the parent window:

  03:00.0 window -> [mem 0xca000000-0xca0fffff]
  04:00.0 BAR 0  -> [mem 0xca000000-0xca03ffff]

Calling the helper on the enclosing hotplug bridge is not an option:
commit 77adf9355304 ("ACPI / hotplug / PCI: Allocate resources directly
under the non-hotplug bridge") moved away from that because resizing
all hotplug bridges could reserve extra I/O space over ACPI GPE
registers.  Assign resources only for the non-hotplug bridge that
gained a new child.

Fixes: 77adf9355304 ("ACPI / hotplug / PCI: Allocate resources directly under the non-hotplug bridge")
Cc: stable@vger.kernel.org
Signed-off-by: Christoph Loy <loy.christoph@gmail.com>
---
The fix and this changelog were drafted with an LLM assistant and then
reviewed, built, and tested on the affected hardware.

I do have to admit that my knowledge of PCI is rather limited, so I might struggle with
answering questions.

 drivers/pci/hotplug/acpiphp_glue.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/pci/hotplug/acpiphp_glue.c b/drivers/pci/hotplug/acpiphp_glue.c
index 78e3effbb..1f55690fa 100644
--- a/drivers/pci/hotplug/acpiphp_glue.c
+++ b/drivers/pci/hotplug/acpiphp_glue.c
@@ -465,8 +465,17 @@ static void acpiphp_native_scan_bridge(struct pci_dev *bridge)
 		max = pci_scan_bridge(bus, dev, max, 1);
 		if (dev->subordinate) {
 			pcibios_resource_survey_bus(dev->subordinate);
-			pci_bus_size_bridges(dev->subordinate);
-			pci_bus_assign_resources(dev->subordinate);
+
+			/*
+			 * The non-hotplug bridge may have been empty during an
+			 * earlier scan, in which case its bridge windows are
+			 * not assigned yet (e.g. the Thunderbolt NHI appearing
+			 * after the root port was already hot-added).  Assign
+			 * resources for the bridge itself and everything below
+			 * it so the bridge windows are allocated and programmed
+			 * as well, not just the devices behind them.
+			 */
+			pci_assign_unassigned_bridge_resources(dev);
 		}
 	}
 }

base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
-- 
2.56.1

