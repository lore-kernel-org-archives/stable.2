Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655844;
	b=ijKae1nFPBkqR1mH24u9nXH39vxXlLP318tIKeLPoM+8eRHEKUN909rQD+e9R0bvA+Td
	 WYCcKu1NCN0++JhE6aWGzuck35AUNID0vS+dtZf5Y2szgtaUzvOw+74l1LwuiIiAMXw4H
	 OQFq158mMJNVroNPMIbQBxQMk0UXxWZdhnGNzeDfO/2qVRhG1kQg0KIqZCmSMJ8tBnUoI
	 urdMXrkuUSOIXo1ka2vX/+rkavCgSS+ssXMf0mayhbMYAfDm5juU1puU/WBKTC3Uf/lKf
	 ux+SPOUQGDgRL5EIgGfiO9Y9TyTSgI0as8u0O95fjHeVzgCbMOwzTPRXRXzXGvIyAMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655844;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T0Xg7CCxuqBJ41d4Zu05cJxoIOFq3R98TxIB2wpHwWw=;
	b=1+J3AWSKu4b1nixxuLJ2XmtHloRU9Fn34TxcQtLs5UEsJrdX/flIFdsfhn3WR+rFmmT5
	 WCQxMMjIrctRu73dlRP3NY9jEub+NqhL7cx+JMrsTVW76F+KeMWksqTXXg5ter2GuyPLX
	 j+pcIkLZ3AJnwjHhahIWN937UdAXKsQN1CYdJrB72Vnr0VA0OoxlWo4+wRnPtc//NGh4T
	 9Cc86X1sMM2JcLaznLpMck0wSbyOvBG5rhqhbRl+jzNoJXkBDYDGETM/OgHBHZuVkZYyJ
	 IL6IFGjlHV4QYaM4UTgGvs7FMLCSQCoCGANakLl63lKz77b/jToeZIgbV1AWr9qowxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Hn4mIl+/";
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AE4A606A68A
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 18:37:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AE4A606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hn4mIl+/
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so59806395e9.3
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 10:37:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798655842; x=1799260642; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T0Xg7CCxuqBJ41d4Zu05cJxoIOFq3R98TxIB2wpHwWw=;
        b=Hn4mIl+/pjjl4aVbLchSAuWzOV3i9CR3/9cAjxZcAfO0XyCL1cgt+ZEvfq2mM/wqHf
         DID7J7jX98/g+U9fdzIJhpbLZJAzyqCq1ZqbR0tctHobtcDtMRDBjWw4hk17aZIX+vos
         rrv1RKRrFs14wKrUMcbBdiSOKwPaGiGHYKdZqi01O+C7OypihDN48vute5THvlH8NAoI
         TAkyE4TKlZndNj+2zGsYKE45A+v8LwGJtWPKDHlugF1dLNY6WiP6lPAQZ+5o0xYsrr8E
         ftz4uh/3hOJwK9lJCqqlntc6vCDuerCC2Lu6Oun2Ql7x1LvtIUKEyootEjYtn8m/jNhP
         5Mbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798655842; x=1799260642;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T0Xg7CCxuqBJ41d4Zu05cJxoIOFq3R98TxIB2wpHwWw=;
        b=0uZ8dlnHhPar4XNjUap5zclccaHty3Uz8U0UNPEmWKUSV/4L4eEkrf0wfU5CPITe0G
         Y9BZDmyneRnYuxHarpmSxKGCpxL4FJMQiGfuDIiMACjMkWrpIU/DEg+0+C4k0XOSJEn5
         3nzoGUJyVa0nsMrzct2Yko8j2/NP2kC9DJ4m54LSrUNpOVU8THrjLUrP5JHRoCLSz2wO
         uh4B0xtH10Ay+rfh8oi/GJ4gPx0ywgjbDMtDsPavrpBkVFEkk9OGU6maJl9KCfFdNU+z
         teBh+yOA/c4vFj4fIkE5Ke6DjmFnFQ3q/qWWJaVXdsSbcZhKk0vp/xI3IAZgcNrbV2Sv
         FADw==
X-Forwarded-Encrypted: i=1; AL+hErEfvBKHYPA3WBmi3ziAy2zw1pFTOX8mPOoiq4NEvXW71jzI1zGrnwrWRpjMFnGID4OZBwCnjq4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5Ad100NsPsvvH5Eh+yY0mP2E2oc7n0hNGAhZYJqOIm2lWOjUZ
	2HxKl4OHGye10C4uTSDWl8MOvXgooQ20C7sheOy5TEaQoh4ZuEXi5X6D
X-Gm-Gg: AZFdTZf7lgMtcd8JQqD3N1lRPeQUCCsjIVbH9ydJddDJbejU4pNcl5PA7iEFHG0oIas
	Cm8e+QChl8gVvvjgMxkQ3q9OPMV2QuPJ0ODpXvhCZG6Xum6/WMYd+hOJyqxSkxnpI9tE9ItnoQ/
	9OOzBwn0ECDEruFkuRATlNYTpvBOi8eFj/gEuw0g5PTFzz3h12lpN8OdT7ARJMCaO7W4TMBkpXd
	bzgd+PMAgyYIFIdWicglVrDkathCeUnArnshKbQPymerEJ8tbU+opZbdIBEBNxn0IzWNpd64Y5c
	R0xYaGhsq4j2c6LOEhOouJ9XkHXF/WNFaEbo4753HJMLcJyfvlxXHqHbBtJ5PqJYVyP+60sf8gH
	a7kpkWJTq9h7HuXXJvVVpJOtFliAprht3bB4NpV7Yj7wqzdouGTlfMB0EcvbspQY5Xy54KMvPCV
	Ppzw4Z5wi1lCaqeMIn+LMhD+f6r4p9JetyfCxv0DRgIkSrgZrWpXdJL6MGPQCjYgttu2/0RQTbJ
	tuOcdbOoBF5udsz8S7dQmim8bVbuY/vL9NcVCGzG32Y+wXy+z6um8CZVxB3xfZqbW6gHGTIamlK
	ilvdNbASC+rrK/dFlKslpLkhZOBts2jaEsoAaPUfp1mA1m+usFfxftvOt0IzggnLVJVy5BBO7qf
	JHRVlN6cD7dyuRmyS4l6MN5EZqpMAZAco8X+djqFVSswrsZygRxcIra8SwI6lptkdWg0EkUim5Y
	/8rZYizrSonaOuWpYaQ1iQ4pQpPLnFgiGv1XQ=
X-Received: by 2002:a05:600c:a00e:b0:4bd:8449:7903 with SMTP id 5b1f17b1804b1-4bdcf8be546mr433998105e9.28.1798655841969;
        Wed, 30 Dec 2026 10:37:21 -0800 (PST)
Received: from fedora.tail98ccd.ts.net (p200300e12739940006e5a3585e9de5de.dip0.t-ipconnect.de. [2003:e1:2739:9400:6e5:a358:5e9d:e5de])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcebd9c2csm550995455e9.2.2026.12.30.10.37.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:37:21 -0800 (PST)
From: Christoph Loy <loy.christoph@gmail.com>
To: bhelgaas@google.com
Cc: linux-pci@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rathodpriyank@google.com,
	Christoph Loy <loy.christoph@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/4] PCI: hotplug: Assign bridge windows when rescanning non-hotplug bridges
Date: Wed, 30 Dec 2026 19:37:02 +0100
Message-ID: <20261230183704.20702-3-loy.christoph@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230183704.20702-1-loy.christoph@gmail.com>
References: <20261222111803.35010-1-loy.christoph@gmail.com>
 <20261230183704.20702-1-loy.christoph@gmail.com>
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

acpiphp_sanitize_bus() only walked &bus->devices.  Since enable_slot()
now also assigns resources below bridges on that bus via
acpiphp_native_scan_bridge(), a child below such a bridge whose
assignment failed would never be checked, and the recursive
pci_bus_add_devices(bus) would add it anyway despite its required
resources not having been assigned.  Recurse into dev->subordinate in
acpiphp_sanitize_bus() so such devices are removed before they are
added, matching the existing cleanup for devices directly on the bus.

Fixes: 77adf9355304 ("ACPI / hotplug / PCI: Allocate resources directly under the non-hotplug bridge")
Cc: stable@vger.kernel.org
Signed-off-by: Christoph Loy <loy.christoph@gmail.com>
---
 drivers/pci/hotplug/acpiphp_glue.c | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/hotplug/acpiphp_glue.c b/drivers/pci/hotplug/acpiphp_glue.c
index fc95d5814ec..3d9af2dc6a8 100644
--- a/drivers/pci/hotplug/acpiphp_glue.c
+++ b/drivers/pci/hotplug/acpiphp_glue.c
@@ -465,7 +465,14 @@ static void acpiphp_native_scan_bridge(struct pci_dev *bridge)
 		max = pci_scan_bridge(bus, dev, max, 1);
 		if (dev->subordinate) {
 			pcibios_resource_survey_bus(dev->subordinate);
-			pci_bus_size_and_assign_resources(dev->subordinate);
+			/*
+			 * The bridge may have been empty during an earlier
+			 * scan, leaving its windows unassigned (e.g. the
+			 * Thunderbolt NHI appearing after the root port was
+			 * hot-added).  Assign the bridge itself as well,
+			 * not just the devices below it.
+			 */
+			pci_assign_unassigned_bridge_resources(dev);
 		}
 	}
 }
@@ -736,6 +743,15 @@ static void acpiphp_sanitize_bus(struct pci_bus *bus)
 	unsigned long type_mask = IORESOURCE_IO | IORESOURCE_MEM;
 
 	list_for_each_entry_safe_reverse(dev, tmp, &bus->devices, bus_list) {
+		/*
+		 * Assignment in enable_slot() also covers devices below
+		 * bridges on this bus, so sanitize those hierarchies too;
+		 * otherwise pci_bus_add_devices() would add a device
+		 * whose required resources were never assigned.
+		 */
+		if (dev->subordinate)
+			acpiphp_sanitize_bus(dev->subordinate);
+
 		for (i = 0; i < PCI_BRIDGE_RESOURCES; i++) {
 			struct resource *res = &dev->resource[i];
 			if ((res->flags & type_mask) && !res->start &&
-- 
2.56.1

