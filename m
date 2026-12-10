Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905565;
	b=No2qQ7a1YYe3/KwoPGHTpC6ZI7rP9rsV9qOH+GbrDYGJQJxg86kWVa6imw/1QocPYrKq
	 OxLOdPiF2ZGERwCqnuH3/lh5FNWB5fi20vhclQbsbl1C8CjFiEkiHzPUpdGILmw2Ugycb
	 6nqT4aJ9+lj488CXVDQl4Y6ZN4/aJtPIEuqLthSVGOZV1Xwc3ZW3UvNlJHb/gsWSKfmgD
	 aoPi+xKbla8VdnNvTNSU1Qsk6g+V746S2ZoVW0t+/buRDULZDHJ1gth9raZ3X/dxLPJi7
	 7v8LUpRIAXKk7TKk0QiEIrUMt+bMBUb4iveBHd9GfkiLdJyKogXc1D6WjiUCpBzsHPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sfl15xG2L5heBnQDAmPqGjFHmdxa48ModnpkbJBbqgc=;
	b=Qxpxw+sGmt1jdP1+bEJt6YoHz+gLXqqKBFF6e2g5wv9dCBfDNcwS7waBrGZz8l+WH4F9
	 b2YMNIKIXTE7tDK3EDvp7lAX1jOTdqdo2/IcVlu+1u90ATBOW6UcYtsDiGeLh4lrttYe7
	 wAxOCbgLNcwQJpK7/cirMJ6rQML11fxdxUM5vY3dK2u7yZOuVN5HuaQieH7mHA41p8NdO
	 Ye8lLEsZZBdqJXiLcTjde9/w7o7BZic3FcGNkgoM0TbmYD1kyD6DRCYzIdNbdxOEPKfbc
	 av7/LSci5lnENDR1priPF6UotVMi01vwNAgYFAyhRvYwUCKmgXDjOcD3VvSSFTWwasQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yyqk2IBW;
	arc=none smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C30D606A697
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 12:26:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C30D606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yyqk2IBW
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b51871c5c4so6893437b3.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 04:26:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796905564; x=1797510364; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sfl15xG2L5heBnQDAmPqGjFHmdxa48ModnpkbJBbqgc=;
        b=Yyqk2IBWBFrYpNwvpBjBPYG53Y4DEpqOZon/lGsxxRKtTx/3Ba5CDZlCnDKH4JUxuj
         VaIC+DQjqcN8OxAKwKFse4f0ygHX1DxUXZV/Zq0QBC30bGt35Pc0kOGEYWOAcpn1XLD/
         /kmsVA+b4wK90igmKAOAIFlL3gLm8zjab8oChavYen8CX7FqqVSgenHg936O4wdk5K2j
         qCst8MiorD/A4Eojn2yrZg/4yTdApEhAMk4v9sMDsTDnK0TpWRasiJNeb/MCzZ8H/Tn2
         +4GW1cPkAbQuMf5ZWRmmlzuYTQ17HtUkVLeiZD5ZmHjMgqTQKrJbmI//Ug9sIj4WMJFl
         HURg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905564; x=1797510364;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sfl15xG2L5heBnQDAmPqGjFHmdxa48ModnpkbJBbqgc=;
        b=qER2xZl1RysATEBkXZ5i9/bQ3n75zfdtOD0z2SYlOldJCJdkiTmxuL626NFdrfodAU
         1+9p+7/s3q+OhEfobk69oGwdEwTUb4rT9SOiqyq0J1zlUGaIP0OqVB8lME3B7tEhsXXm
         O5gfYyG31nTqdRF0KhjY9MHeOKXucEcU+UiSjUv1r1aBTd+ZcthIooTjatl6Gwi7XIia
         iaL5kQUzK24fafOK87i+KqloLlUr0o+rD7lqF4u8GHoXX7y1HDlUvl6BmjHj0lFfo/zl
         ZHl2OSwf0+uYvojr/bWQmXUzG3RH/PEKt66BvnNSM7438EGvXgUxraYn7ynX99Yc9K0e
         yTpg==
X-Gm-Message-State: APuU4Z8sjpSKa1e6thpO1rozE6uh6ap9QBsQazad3NOfbzwVgLSzW0Io
	Yvh1StLWnGHzM3TCerOqd8Bijl+HV4NqS6K3YVtMqYtpCWnWOw4SKWjD6uw9koWNxiw=
X-Gm-Gg: AZFdTZfnVHTq3js6+rCZ/D9jxfijs2N/xEHwgH+Tafi7dJS8wi3HCZ1VM//F0LWXC4Y
	5pUsVFi10pbrxz9WiuVJGg/FZv2w/yxZ2DWlsl+QDnEP3T+aFDgH/cIOAg7Oj0phTZwO5GnFHB8
	m9H23VaL81y9QY5ujkDseMXRntw9d2DZLMy7DusGM3miaxbD5dndfbsWdRn4TJDoRiIYW3smxw7
	y1GCqjMejRcuN/iXHv0r7fikr4C7ZuGWf4BE+1iH+l+lROyWOL1sXKK7ZdiXZ6/3woeUtSL9ybz
	6YBAVgH5JsPM4wXci95996eZwkGGCbkQJ5AonLso0Urubb58zlYR+A6AN1mtfcPy6B5uK+w1K98
	3W7x+ZS4h0uFQ+LYOZKyF4hxJ7jY99nPmx9bW9Gu0vT5RoqrYWZYN8h2UDFeUTCHU4TXVTJ8pHc
	y1GjkXdoSieP3oMzH0H/qEX6FKrJeOKAlFHtv3f0t+u1+/uPEAFuqgj94EyJV9UUod3D7t3S6FE
	4Yl3i902ltkt1yCd6lj2Qzxt2TD1259ZNxba2BHv934ZTncX5O9WeRXf/cejq9B2sgFi8UFvhyl
	hD+7znBpdbD7blxlyS/T8kxn6OviN0VpdsgwGjcM8s7muQMtexirYg0yvNRsi/Kkz9B581Tcf1U
	XoWbbGZESe7aWJtBCuleD6nrxfES2eQHCONwZrVtrjXFyP1Z/Ypc9l+5EHlAn6BiVORMJ0HWkdj
	A3moD9GIM2KLEleKvnxJY=
X-Received: by 2002:a05:690c:7107:b0:8b4:cbe3:292 with SMTP id 00721157ae682-8b748566063mr13434457b3.4.1796905564485;
        Thu, 10 Dec 2026 04:26:04 -0800 (PST)
Received: from mando.xantu-atlas.ts.net ([2600:1006:b06e:3429:3008:2ff2:3872:bb61])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366ceb7esm23312857b3.33.2026.12.10.04.26.02
        for <stable@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 04:26:03 -0800 (PST)
From: Jorge Barnaby <jorge.barnaby@gmail.com>
To: 
Cc: stable@vger.kernel.org
Subject: [PATCH 1/1] PCI/ASPM: Release a bridge's link state when the bridge is removed
Date: Wed,  9 Dec 2026 23:31:10 -0500
Message-ID: <20261210122521.17130-2-jorge.barnaby@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210122521.17130-1-jorge.barnaby@gmail.com>
References: <20261210122521.17130-1-jorge.barnaby@gmail.com>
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

A pcie_link_state describes the link between a bridge and the bus below
it.  It is released when the pci_dev of function 0 on that bus is
removed: pcie_aspm_exit_link_state() matches the device against
link->downstream.  If that never happens, the link state outlives the bus
it describes.  It stays on the global link_list while the bridge is
destroyed, and a later pcie_update_aspm_capable() walks it and
dereferences link->pdev->subordinate after pci_remove_bus_device() has
cleared the pointer.  That walk runs for every removal under the same
root, so one leftover link state is enough to take the machine down.

Reap the bridge's own link state in pci_remove_bus_device(), after its
children are gone and before its bus is released.  At that point the
bridge is still valid, so the link state cannot outlive its pdev however
it was left behind; log it, because reaching the hook means the normal
function-0 path missed it.

Observed on a MacPro6,1 with an Apple Thunderbolt Display.  Hibernate
(S4) is the only sleep state there; pciehp tears the display's bridge
tree down after a resume and the box oopses in the pciehp IRQ thread:

  BUG: kernel NULL pointer dereference, address: 0000000000000028
  #PF: supervisor read access in kernel mode
  CPU: 0 PID: 132 Comm: irq/46-pciehp
  RIP: 0010:pcie_update_aspm_capable+0xae/0x120
  Call Trace:
   pcie_aspm_exit_link_state+0xfd/0x150
   pci_remove_bus_device+0x112/0x170
   pciehp_unconfigure_device+0x1a7/0x210
   pciehp_disable_slot+0x66/0x100
   pciehp_handle_presence_or_link_change+0x73/0x380
   pciehp_ist+0x1bd/0x1d0
  note: irq/46-pciehp[132] exited with irqs disabled
  Fixing recursive fault but reboot is needed!

The faulting instruction is the second loop of
pcie_update_aspm_capable():

  mov 0x0(%rbp),%rax     ; link
  mov 0x18(%rax),%r13    ; link->pdev->subordinate == NULL
  mov 0x28(%r13),%rbx    ; &subordinate->devices  -> CR2 = 0x28

Cc: <stable@vger.kernel.org>
Signed-off-by: Jorge Barnaby <jorge.barnaby@gmail.com>
---
 drivers/pci/pci.h       |  2 ++
 drivers/pci/pcie/aspm.c | 44 +++++++++++++++++++++++++++++++++++++++++
 drivers/pci/remove.c    |  1 +
 3 files changed, 47 insertions(+)

diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index 77efa4c5c..8ab417249 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -1145,6 +1145,7 @@ void pci_restore_aspm_l1ss_state(struct pci_dev *dev);
 void pcie_aspm_remove_cap(struct pci_dev *pdev, u32 lnkcap);
 void pcie_aspm_init_link_state(struct pci_dev *pdev);
 void pcie_aspm_exit_link_state(struct pci_dev *pdev);
+void pcie_aspm_remove_bridge(struct pci_dev *bridge);
 void pcie_aspm_pm_state_change(struct pci_dev *pdev, bool locked);
 void pcie_aspm_powersave_config_link(struct pci_dev *pdev);
 void pci_configure_ltr(struct pci_dev *pdev);
@@ -1154,6 +1155,7 @@ void pcie_encode_t_power_on(u32 t_power_on_us, u8 *scale, u8 *value);
 static inline void pcie_aspm_remove_cap(struct pci_dev *pdev, u32 lnkcap) { }
 static inline void pcie_aspm_init_link_state(struct pci_dev *pdev) { }
 static inline void pcie_aspm_exit_link_state(struct pci_dev *pdev) { }
+static inline void pcie_aspm_remove_bridge(struct pci_dev *bridge) { }
 static inline void pcie_aspm_pm_state_change(struct pci_dev *pdev, bool locked) { }
 static inline void pcie_aspm_powersave_config_link(struct pci_dev *pdev) { }
 static inline void pci_configure_ltr(struct pci_dev *pdev) { }
diff --git a/drivers/pci/pcie/aspm.c b/drivers/pci/pcie/aspm.c
index b039b57f8..d86dc1eb1 100644
--- a/drivers/pci/pcie/aspm.c
+++ b/drivers/pci/pcie/aspm.c
@@ -1375,6 +1375,50 @@ static void pcie_update_aspm_capable(struct pcie_link_state *root)
 	}
 }
 
+/**
+ * pcie_aspm_remove_bridge - drop a bridge's link state before its bus goes
+ * @bridge: bridge whose subordinate bus is about to be released
+ *
+ * A link state normally goes away when the pci_dev of function 0 on the
+ * bus below @bridge is removed.  If that did not happen, the link state
+ * would outlive the bus it describes: it stays on the global link_list
+ * while @bridge is destroyed, and later walks of link_list dereference
+ * link->pdev->subordinate after pci_remove_bus_device() cleared it.
+ *
+ * Reap it here, while @bridge is still valid, so that no link state
+ * outlives the bridge that owns it.
+ */
+void pcie_aspm_remove_bridge(struct pci_dev *bridge)
+{
+	struct pcie_link_state *link, *root, *parent_link;
+
+	link = bridge->link_state;
+	if (!link)
+		return;
+
+	down_read(&pci_bus_sem);
+	mutex_lock(&aspm_lock);
+
+	link = bridge->link_state;
+	if (link) {
+		root = link->root;
+		parent_link = link->parent;
+
+		pci_info(bridge, "ASPM: freeing leftover link state\n");
+
+		list_del(&link->sibling);
+		free_link_state(link);
+
+		if (parent_link) {
+			pcie_update_aspm_capable(root);
+			pcie_config_aspm_path(parent_link);
+		}
+	}
+
+	mutex_unlock(&aspm_lock);
+	up_read(&pci_bus_sem);
+}
+
 /* @pdev: the endpoint device */
 void pcie_aspm_exit_link_state(struct pci_dev *pdev)
 {
diff --git a/drivers/pci/remove.c b/drivers/pci/remove.c
index e711ac1d4..fc5724a4d 100644
--- a/drivers/pci/remove.c
+++ b/drivers/pci/remove.c
@@ -104,6 +104,7 @@ static void pci_remove_bus_device(struct pci_dev *dev)
 					 &bus->devices, bus_list)
 			pci_remove_bus_device(child);
 
+		pcie_aspm_remove_bridge(dev);
 		pci_remove_bus(bus);
 		dev->subordinate = NULL;
 	}
-- 
2.56.1

