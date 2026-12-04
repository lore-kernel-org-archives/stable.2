Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796352798;
	b=nZ59jTb+e+vFrOQ9VArQZO9+dkRpH/b9PorfQqOT7fwmoDhD5nxOme1CsFdV8Hrpntws
	 B8PibXbu8wcQymLpCWObezEXPa8EIrXk08E/k4tFaRevoERfy4S3DX52oAFMoxnLUNEuu
	 fbdQ2DB0s/XGMB3dvOpZsRCwRIiAzrhyUDAKTHomPstn519iZFDcxXUpQBqml27VvuUWM
	 1l3UKJlQ9nqbmD2dzBmDuh3Jb6WzHQ6TXk0URiDaiDVMCq98byCukDY14qvqsaDJnCrHj
	 ZdKoEWXnzoumrA4U1uPbIhdrOynFOuZKVHhQnaDO50Rv8HisfxLlxS+23HIND56JQCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796352798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aXOxEtEgmOMjiQFkRBFbiWf6gGBzYO1Y+o3o35tYRfU=;
	b=tbHWSVQZd0IOcunUdabpxZSeWAAk9IfX1RYWNcvdqC/v1saxpuYn6sgYGVcS9ijRO7Yx
	 RqR8TfDBRLB0l1b0AKVa6iL1cPahhRDlT3eIxM5NDv+SkxzEnrlrWNEtM5PMglcn477Di
	 R1WF8RXRZkSy66CgsebtBVDXpuIb1oIzeDmGYlURX48Rbv+CHA9VVhmj7moWMRqvpLWmf
	 ioTr9t1PbJFlYQ8TTdaEFOkUmj1mXoMWWV2p88VMk/jXnobGUPsdZ3yTZNomedrvA/jVl
	 rBnNFYtl0JJk1HTfR+8dZv8KOtCmttkHANxpRWYCUAo8y9YEjbOY/MTMKvMhAbAAzyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=JhMWqjbU;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C678F606A330
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 02:53:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C678F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=JhMWqjbU
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8a052aff9e9so119054b3a.0
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 18:53:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796352797; x=1796957597; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aXOxEtEgmOMjiQFkRBFbiWf6gGBzYO1Y+o3o35tYRfU=;
        b=JhMWqjbUfSKPfxY6RENwpbF9FxJEDh6wvtxJ7FolLuSuJm+S4und6bZY3Ohp8GiiAa
         LINOUxRnwMgLkIQzpE/5BXh1h+cfrZZTCqr/cbBCoCnNiA8M8QZSHGNF2w2IaEAVDz5I
         YIwKOZyIutpvbui9ak4RTvbAKjAzT00xOjMN0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796352797; x=1796957597;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aXOxEtEgmOMjiQFkRBFbiWf6gGBzYO1Y+o3o35tYRfU=;
        b=imB1koKK+aRzp8Apx34QsKMousu6hjNalbF6qH6Nz5VLYbKjEsRS+b8W1MTELZSNqV
         xLqbgj1DfaKXgeZ36Ta//w9Pj4J3wQou4gFOL/R+1aO8Bs0+ERozPKbbVJFDLhOz38D2
         Mz3YHjS1WiCt9nf9ExjVwZsCWjFQTRar4bCkmKW1GEVeHiNr105hFtv5A0k9R32eqoZn
         MgH9E7TAjbAMl7Ue/gnqVUiHOaby+Z/H7DIRQq7Sb7xlE0OBugffSgvhDFdzlmwDEGeF
         /bhRuccJ2d3QduKJwMPeOnEbLyGSsLTskUfSG1I1q4PdYhWC5o9do5dIobwft+21zViM
         VEmQ==
X-Forwarded-Encrypted: i=1; AL+hErFUea64JmcGkKC1oBfstHpDJXX5joesvj7Emjxg0J3CGn+TqOCjG6U//1vYo67H7RgED8PtqMQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9jCKCxRksqVpowe4eI3hbk2LBnRpBzMrKzVnuR2Isgcaw+729J
	rk48WQIlkTxbHjX2JUvXOiLdzse6NqelI+W9RPYy3Wlv6DyV6f05CBgyaHbhRPBbFA==
X-Gm-Gg: AZFdTZfD2yB7aSTZkNFxfSJ/DZzV502Aa6ztA+PT6Wbz5HGBBQWRgruBHkY+oHqbabB
	bu1B6hYXh9lNtkpKNxfp874EZo2izMIoEjvjdiCk1kti6BNLm1Vif263MZp5f4yDWbHYngdF/UJ
	iZT+K6OAo1Ttk7nerzyyM0cwNeUrWTRQ5Owlfq6QjJDnBodwszTbyL5LEGMYSeXPAFEo+2RjWh7
	HSg7DcaHFRzzU8N+yBve0cf7ZWeZxluBUWgS/PzAAOlSx6ZOezjrd+qnebg2NjWs7/FoLuZJ/lY
	FvEKa2MLyuFn8EZSrTUM2f11BEtWVRtKFzOO01DZD4Ts1do1a2t1IR0hNmX2SI/DRGRkPK0NYyz
	QQVoMXP46FzXXtORV7RkIwn0RPQjT2KF0LguAglOflsEdkYYqrMiU2b5IDEI3my7Dl8CMSn9T7O
	8ceFnNZR/36dlpMOHur/7IqYRwgKQ6HyNMMBqwz0dvl3/kDYejtcl1OlOCBx7izVGL8gExztMzv
	5TiiF1fHd/1cmv2ZlkwhhVFRRrD3dhv6zxjKvrhdRfX9Gzhxd/IC+DSRSb7bI7WKmg3ZTKuWrFS
	XLp+orcoaeXG/VPngJrtfIXdShbWVLljLZqTswSxIasnmAGC0kwEaFF1lrs=
X-Received: by 2002:a17:90b:4a49:b0:3ab:1e1c:837f with SMTP id 98e67ed59e1d1-3b5e06859eamr522596a91.47.1796352796967;
        Thu, 03 Dec 2026 18:53:16 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:baaf:2341:c22:c17a])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b5c7d7a6b5sm6777669a91.14.2026.12.03.18.53.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 18:53:16 -0800 (PST)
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
Subject: [PATCH 1/4] usb: of: Ignore 0-based or unnumbered OF graphs in usb_of_get_connect_type()
Date: Fri,  4 Dec 2026 10:52:39 +0800
Message-ID: <20261204025243.807657-2-wenst@chromium.org>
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

USB downstream port numbering in both the USB specifications and the USB
device tree bindings (usb-device.yaml, usb-hub.yaml) starts at 1; valid
USB port graphs never define port@0 or an unnumbered "port" node.
usb-hcd.yaml will also gain a "ports" child node following this 1-based
numbering for attaching USB connectors to downstream ports via OF graphs.

However, existing dual-role USB controller bindings (as well as the
legacy unnumbered "port" in mediatek,mtk-xhci.yaml) use OF graph
connections that do not follow 1-based USB port numbering:

- An unnumbered "port" child node for usb-role-switch (e.g. dwc2,
  chipidea, cdns3, and single-port snps,dwc3) or a Type-C SuperSpeed
  endpoint (mediatek,mtk-xhci).
- 0-based port@0 (HS) and port@1 (SS) numbering (existing snps,dwc3
  bindings).

Currently usb_of_get_connect_type() checks of_graph_is_present() without
verifying that the graph uses 1-based numbering. As a result:

- Controllers with an unnumbered "port" node never match a 1-based port
  number and return USB_PORT_NOT_USED, causing external hot-plug devices
  to be marked DEVICE_FIXED.
- Controllers with 0-based port@0/port@1 nodes match the wrong port on
  port 1, and once root-hub raw port lookup is used, SuperSpeed port 2
  finds no port@2 and returns USB_PORT_NOT_USED (DEVICE_FIXED).

Since port@0 indicates a 0-based scheme where port@1 is also shifted,
ignore the entire OF graph whenever port 0 is present (via
of_graph_get_port_by_id(np, 0), which treats a missing "reg" property on
an unnumbered "port" node as 0 as well). Such controllers fall back to
USB_PORT_CONNECT_TYPE_UNKNOWN unless hard-wired child USB device nodes
(which already use 1-based port numbers, e.g. onboard hubs under
snps,dwc3) are present.

Note two behavioral details on existing 0-based snps,dwc3 device trees:

- On controllers with port@0/port@1 nodes (around 174 in-tree nodes,
  such as Qualcomm sc8280xp and Apple t600x boards), the sysfs
  "removable" attribute changes from "removable" (previously matched
  by accident via 0-based port@1 on logical port 1) to "unknown".
- A 0-based snps,dwc3 node defining only port@1 without port@0
  (currently only rk3576-lckfb-tspi-3m.dts, which has hub@1 plus
  ports/port@1 for its SuperSpeed Type-A port) cannot be distinguished
  from a 1-based graph here; once raw-port graph lookup is used, its
  SuperSpeed port's connect_type changes from "hardwired" to "not used"
  (while "removable" remains "fixed").

This issue was flagged during a review by an AI coding agent
(Antigravity). The code change and commit message were drafted by the
agent and reviewed by me. The port0 != NULL ignore path is
compile-tested only (not exercised on MT8195 Cherry Dojo).

Fixes: 82e82130a78b ("usb: core: Set connect_type of ports based on DT node")
Cc: <stable@vger.kernel.org>
Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
---
 drivers/usb/core/of.c | 49 ++++++++++++++++++++++++++++++-------------
 1 file changed, 34 insertions(+), 15 deletions(-)

diff --git a/drivers/usb/core/of.c b/drivers/usb/core/of.c
index a6ee20d8774e..a040fae5710b 100644
--- a/drivers/usb/core/of.c
+++ b/drivers/usb/core/of.c
@@ -76,13 +76,8 @@ bool usb_of_has_combined_node(struct usb_device *udev)
 }
 EXPORT_SYMBOL_GPL(usb_of_has_combined_node);
 
-static bool usb_of_has_devices_or_graph(const struct usb_device *hub)
+static bool usb_of_has_devices(const struct device_node *np)
 {
-	const struct device_node *np = hub->dev.of_node;
-
-	if (of_graph_is_present(np))
-		return true;
-
 	for_each_child_of_node_scoped(np, child)
 		if (of_property_present(child, "reg"))
 			return true;
@@ -90,38 +85,62 @@ static bool usb_of_has_devices_or_graph(const struct usb_device *hub)
 	return false;
 }
 
+/*
+ * USB downstream port numbering starts at 1. An OF graph containing port@0
+ * or an unnumbered "port" node (such as legacy usb-role-switch or 0-based
+ * snps,dwc3 bindings) does not follow the USB port numbering scheme.
+ */
+static bool usb_of_has_graph(struct device_node *np)
+{
+	struct device_node *port0;
+
+	if (!of_graph_is_present(np))
+		return false;
+
+	port0 = of_graph_get_port_by_id(np, 0);
+	if (port0) {
+		of_node_put(port0);
+		return false;
+	}
+
+	return true;
+}
+
 /**
  * usb_of_get_connect_type() - get a USB hub's port connect_type
  * @hub: hub to which port is for @port1
  * @port1: one-based index of port
  *
  * Get the connect_type of @port1 based on the device node for @hub. If the
- * port is described in the OF graph, the connect_type is "hotplug". If the
- * @hub has a child device has with a 'reg' property equal to @port1 the
- * connect_type is "hard-wired". If there isn't an OF graph or child node at
- * all then the connect_type is "unknown". Otherwise, the port is considered
- * "unused" because it isn't described at all.
+ * port is described in a valid 1-based OF graph, the connect_type is
+ * "hotplug". OF graphs containing port@0 or an unnumbered "port" node are
+ * ignored. If the @hub has a child device with a 'reg' property equal to
+ * @port1 the connect_type is "hard-wired". If there isn't a valid 1-based OF
+ * graph or any child node with a 'reg' property then the connect_type is
+ * "unknown". Otherwise, the port is considered "unused" because it isn't
+ * described at all.
  *
  * Return: A connect_type for @port1 based on the device node for @hub.
  */
 enum usb_port_connect_type usb_of_get_connect_type(struct usb_device *hub, int port1)
 {
-	struct device_node *np, *child, *ep, *remote_np;
+	struct device_node *np = hub->dev.of_node;
+	struct device_node *child, *ep, *remote_np;
 	enum usb_port_connect_type connect_type;
+	bool has_graph = usb_of_has_graph(np);
 
 	/* Only set connect_type if binding has ports/hardwired devices. */
-	if (!usb_of_has_devices_or_graph(hub))
+	if (!has_graph && !usb_of_has_devices(np))
 		return USB_PORT_CONNECT_TYPE_UNKNOWN;
 
 	/* Assume port is unused if there's a graph or a child node. */
 	connect_type = USB_PORT_NOT_USED;
 
-	np = hub->dev.of_node;
 	/*
 	 * Hotplug ports are connected to an available remote node, e.g.
 	 * usb-a-connector compatible node, in the OF graph.
 	 */
-	if (of_graph_is_present(np)) {
+	if (has_graph) {
 		ep = of_graph_get_endpoint_by_regs(np, port1, -1);
 		if (ep) {
 			remote_np = of_graph_get_remote_port_parent(ep);
-- 
2.56.1.915.g69d5ec7298-goog

