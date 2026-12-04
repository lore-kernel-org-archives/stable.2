Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796352808;
	b=37G7nZCW2u9504/vJgxp84b+PhfSDh+iKXmIldOltkBv33fxB+TBmUD3oHsLRitxOe1E
	 ereYqJzkJDQX8FuLseIukwTvlxYP6f2Ob3jNlRLqfHaLgPeuqZ+GrjyeUOod0+qWwrRgd
	 7mnGqpyXswiGV8jsIhck3IqFPgn3OJvwTK0dBTjOtmRuvhVEu0ZlZCewxK7kAqcP/eEpd
	 epolAmg0LU1C6U9760DMqm5LtrXmFhNu6bPup2pZpzp6q0IKy/z7HD6fZQFdFN9nkR9wC
	 bBqI0xur+JozKqx1uRiEFQp9xF5QgdNXtz3xeObm7Ae2TPRxjiuKXoSvuY8UBGUl51Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796352808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=j/N86LiEtK4C/IjrQtPw2DESh3nxExtxnocI3j73d3g=;
	b=Zo5/wfSBz5yLunpU6HuL9UMuQpqFD4iA3LVSe/g1AMhiVwUatKed0o87E0Jdv1UMGaCi
	 4sn/SJaz4j3OPLwAT542+BAOWF2ZUGohDYTxo9t6nVrqeCKXNFo5xCipVZhq7f45uf6RM
	 y0G0MZz7D4HAIpU/yL/FXsihVYuBJU5GixuZFx0kLyK3ai51WuPqYLu5mladLDw2M0Toz
	 T9X0a6r5uDsWe8zcO0LlnULW69IFremnJ3H1R7vE4+gky6SgYDIxb9JD80qxophXwjc1l
	 ZVHAyHmClO42bXTJhaDSL9uSn9Qtfo6ozUl8afNqPydNZejKrr5pzhGQXLDL2Yqm1WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=hmjCMFfO;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE6E1606A334
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 02:53:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE6E1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=hmjCMFfO
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8b68e59ab33so390064b3a.2
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 18:53:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796352807; x=1796957607; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j/N86LiEtK4C/IjrQtPw2DESh3nxExtxnocI3j73d3g=;
        b=hmjCMFfOzzOoq6zeL/nQykIv9ddg9GylZVzBmfZKfPx88LdjzPVl0xyBQj7Zj4ZxaA
         NVxndCRZpIKbcoln+fuz4pw4h1iwO2ESKcGkQtIewntOac7Qcuv8AX81Z4S05+8bc9i4
         PAgCEavMi8uFJCJ88/O1WZhOez0cuxSr7YheM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796352807; x=1796957607;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j/N86LiEtK4C/IjrQtPw2DESh3nxExtxnocI3j73d3g=;
        b=w/Dm75Eid3aSamrE/C9hSElGvkiaaGVzvPK/zaFwkDy0qClGeiBkr1VngmzXA2bwx8
         hs5Lzww068iy6lxc5Hb5003y02yFL9/GnQQHNPINRhAywv5J1H1vXS+Y92IHPiJgyR0h
         c7OiptR25E5H6vktGovFPtlkyLrxxWoS5KmOak0VQl2wZdrJ5kildpjfeR4Dv1k5/Lb6
         a4SWrfnqlaemTTsxJg1O/2pXM6L1ka0IqD2JP5vNl4upapsYNjZ87EJXaFNxiXai8K0T
         yU0wfAAaLQ24hirKi3sNwa5QFV0HQ4RsWmhd/K1zByH6yW0OPirJYU3QtJjtauGB27RT
         N89A==
X-Forwarded-Encrypted: i=1; AL+hErFml5QtIgFnOKWYT02m+FMYRdSKjl6ryOLS4JxH8ta7u/c5Q06YvkI9qPkj6ntbNhoIZc44FT4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+78HkMc0DDQlwdLwHdD+3Y/7lyB7tIYqZ3sFO2HjRT0uA+JsQj
	NTv1KNjnBstcNVLeoBy4nv4ay+xyL4xuwqnFGc6YGq1sO+WYsKuxubvHdpdU4iNzPQ==
X-Gm-Gg: AZFdTZcVTdhyxnT+xhNziMsP0fc/BovmA8UTr6ObgxvM+PVAiZy0hhlaqW7BWnHO/ij
	+zuB9aAgQfnIIeXPHEhe7gTgbbcYgNHx9O7zWMQkLHO6gGv+RpSAEcYR9IYAU+QEWcqNz3gb5iv
	2BAK29JG9E3UgaNPtD9yHNv5aOU/9Mt4iSUmEO9BSg87cqbPXrkcIlia2ZQ7hU1LZi/l43Yw7i2
	hpCZPkbWkV4Np1OS0kUZpTBaFm2f4gLinTL13/2MUJ7tslicho8HIl40xDtAM5OW2/8ywri6Ru3
	YfOSpOZIEs7KBTRzMqQctBFSkqpvu6rmrTBo2wHr4vITZxdZ4t2jxNnDoaEkOC4EVhgyIMTFjTt
	r32yYGsaa8dQRGw+y4coWd2MSes49NvAOdXpyE0N5IRNp2CLXrwv1MTn2hssheg6IpoeemhlVJ8
	jgM2CE8s2EemXUTX1inVCsKSxt/cF2b2HkKINnzutbMAXl3mVxftItmiGITOhzLMu5CM3McOwzC
	t7oPQ4uNqtswZWfEMjCnHcnSjSCerMc/+MbG3XPxATy/CTCt8ImReSU5taHS3oMyqvmsFOFPEC9
	3ZlvjZt79S0/GaGsL+320AlRssr32kZ9n4bv4tby54DAlTWxhfuGbVIJyuz2u6fqhTyDzIPpRVU
	RT4VU
X-Received: by 2002:a05:6a00:181b:b0:89f:d449:753c with SMTP id d2e1a72fcca58-8de2c4680c5mr796725b3a.10.1796352807023;
        Thu, 03 Dec 2026 18:53:27 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:baaf:2341:c22:c17a])
        by smtp.gmail.com with UTF8SMTPSA id d2e1a72fcca58-8de121f3f95sm539936b3a.11.2026.12.03.18.53.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 18:53:26 -0800 (PST)
From: Chen-Yu Tsai <wenst@chromium.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Chen-Yu Tsai <wenst@chromium.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org,
	Matthias Kaehlcke <mka@chromium.org>,
	Stephen Boyd <swboyd@chromium.org>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Johan Hovold <johan@kernel.org>,
	Mathias Nyman <mathias.nyman@linux.intel.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Bjorn Andersson <andersson@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH 3/4] usb: misc: onboard_usb_dev: Create pdevs for secondary root hubs
Date: Fri,  4 Dec 2026 10:52:41 +0800
Message-ID: <20261204025243.807657-4-wenst@chromium.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261204025243.807657-1-wenst@chromium.org>
References: <20261204025243.807657-1-wenst@chromium.org>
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

onboard_dev_create_pdevs() previously skipped root hubs of secondary
(USB 3.x) HCDs because both the primary and secondary root hubs share
the same HCD device tree node, and usb_of_get_device_node() did not map
root hub port numbers to raw port numbers. Scanning both root hubs
would have queried the same 1..maxchild reg values twice; on the second
pass, of_platform_device_create() would reject the already-populated
(OF_POPULATED) device node and log a "failed to create platform device"
error.

Now that usb_of_get_device_node() resolves root hub port numbers via
usb_hcd_find_raw_port_number(), primary and secondary root hubs on xHCI
controllers map to disjoint raw port ranges. Returning early for
secondary root hubs means onboard_dev_create_pdevs() now only visits
the primary (USB 2.0) root hub's ports and never creates platform
devices for standalone USB 3.x onboard devices without a peer-hub
(such as USB 3.0 Ethernet or SATA bridges) attached directly to a
secondary root hub. On SuperSpeed-first xHCI controllers where raw
port 1 belongs to the secondary root hub, this would also regress any
such device at reg = <1> that previously matched the unmapped primary
root hub index.

No in-tree boards are broken by this change: all properly described
in-tree USB 3.x onboard devices attached directly to xHCI root hubs are
dual-speed hubs with a "peer-hub" property (whose platform device is
created via the USB 2.0 peer on the primary root hub), and the
USB 3.0-only non-hub devices supported by this driver have no in-tree
device tree users yet. The one outlier, meson-libretech-cottonwood.dtsi,
describes a GL3510 hub with only its USB 3.0 compatible ("usb5e3,626")
and no "peer-hub" property at reg = <1> (a USB 2.0 port on the Amlogic
G12B/SM1 DWC3 controller), so its platform device is still created via
the primary root hub.

Stop skipping secondary root hubs in onboard_dev_create_pdevs() and
update its kernel-doc comment to match. Dual-speed onboard hubs with a
"peer-hub" property are already deduplicated by the
!usb_hcd_is_primary_hcd(hcd) check inside the loop, and each root hub
tracks and destroys its own platform devices in its hub->onboard_devs
list.

This issue was flagged during a review by an AI coding agent
(Antigravity). The code change and commit message were drafted by the
agent and reviewed by me. Runtime-tested on MT8195 Cherry Dojo with a
dual-speed onboard hub (verifying no duplicate platform device is
created on the secondary root hub); the standalone USB 3.x device
(without peer-hub) path is compile-tested only.

Fixes: 8bc063641ceb ("usb: misc: Add onboard_usb_hub driver")
Cc: <stable@vger.kernel.org>
Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
---
 drivers/usb/misc/onboard_usb_dev_pdevs.c | 26 ++++++++----------------
 1 file changed, 9 insertions(+), 17 deletions(-)

diff --git a/drivers/usb/misc/onboard_usb_dev_pdevs.c b/drivers/usb/misc/onboard_usb_dev_pdevs.c
index cdb6949e18ec..5cbc8b632097 100644
--- a/drivers/usb/misc/onboard_usb_dev_pdevs.c
+++ b/drivers/usb/misc/onboard_usb_dev_pdevs.c
@@ -48,21 +48,16 @@ static bool of_is_onboard_usb_dev(struct device_node *np)
  *
  * Root hubs don't have dedicated device tree nodes, but use the node of their
  * HCD. The primary and secondary HCD are usually represented by a single DT
- * node. That means the root hubs of the primary and secondary HCD share the
- * same device tree node (the HCD node). As a result this function can be called
- * twice with the same DT node for root hubs. We only want to create a single
- * platform device for each physical onboard device, hence for root hubs the
- * loop is only executed for the root hub of the primary HCD. Since the function
- * scans through all child nodes it still creates pdevs for onboard devices
- * connected to the root hub of the secondary HCD if needed.
+ * node, so their root hubs share the same device tree node (the HCD node).
+ * Because usb_of_get_device_node() maps root hub port numbers to raw port
+ * numbers, each root hub only visits the child nodes connected to its own
+ * ports and creates platform devices for onboard devices attached to them.
  *
- * Further there must be only one platform device for onboard hubs with a peer
- * hub (the hub is a single physical device). To achieve this two measures are
- * taken: pdevs for onboard hubs with a peer are only created when the function
- * is called on behalf of the parent hub that is connected to the primary HCD
- * (directly or through other hubs). For onboard hubs connected to root hubs
- * the function processes the nodes of both peers. A platform device is only
- * created if the peer hub doesn't have one already.
+ * Further, there must be only one platform device for onboard hubs with a peer
+ * hub (the hub is a single physical device). To achieve this, pdevs for onboard
+ * hubs with a peer are only created when the function is called on behalf of a
+ * parent hub that is connected to the primary HCD (directly or through other
+ * hubs), and only if the peer hub doesn't have one already.
  */
 void onboard_dev_create_pdevs(struct usb_device *parent_hub, struct list_head *pdev_list)
 {
@@ -75,9 +70,6 @@ void onboard_dev_create_pdevs(struct usb_device *parent_hub, struct list_head *p
 	if (!parent_hub->dev.of_node)
 		return;
 
-	if (!parent_hub->parent && !usb_hcd_is_primary_hcd(hcd))
-		return;
-
 	for (i = 1; i <= parent_hub->maxchild; i++) {
 		np = usb_of_get_device_node(parent_hub, i);
 		if (!np)
-- 
2.56.1.915.g69d5ec7298-goog

