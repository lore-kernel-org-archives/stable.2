Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038236;
	b=p4R3YE+QrHwIIobiDzQHy2n1K6gdVwymAMLZoHcquGiC9iz+siSV/LxjL4zFwONDnOJ1
	 dk5VcKXGdFn/CkMtbz+gD+st0v+vz9gLhdHiZ4in4zOEIx1eqN7XkTktA+w+D7NZXYIGz
	 8dId6TexIEbIh4p05MZMvrh7M6ebRH95KvzJzby1HxHmm/a0Y4wdf6MpuNVbxhYsB7B0r
	 VkRvzQBG0T6yp3rCA7qhoerN5EAlI0PFy53HMnXrc7Te04Dg5nKrdeOYiIEmaOQnxjo8F
	 Gyo9/QivCVarKCki71Zne5P4doUxYcjYPd1Cz0qkfoe/vhrgBQx/vvKITOE25RIBpFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=y1Z93Dc4kKkw+1lth6D+etVQBqYxWWK0f2WcUFYLZ6Q=;
	b=GaW7Gxeyv+qawGOQK/K1z8EMfFEPpb1ZKEcC962sChWmTH3OJ6OC/9mGjYEk377GuUQz
	 FkvbcSk9ZK9sL80CWOC4WGlvMsMBac7eMrJGTy/13YvTc8omWkCvkWG0KRu3gCiw0fH/H
	 jpB/TxO4YhsDRWk4G4Kdlb00MmlgsQpn6w3BXYc8JLv/eFiTzLH9a8Ac9nG009WvJO4Vd
	 uVVJVpKwISrT1aZF+Z1YbseDgr4GthAL51bGqRT3hy7upzSQLfla3U9M9ru4tNYxFK5Xo
	 lpd9r+vHJLnyI5kJLIS4htCKO/256/Jfdj1FabTchs1rCTIp/IPjSFAzw1GzEPIcOZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=aakpxYUW;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E198606A32A
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 11:30:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E198606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=aakpxYUW
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8b612fd74e1so3532449b3a.0
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 03:30:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796038229; x=1796643029; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=y1Z93Dc4kKkw+1lth6D+etVQBqYxWWK0f2WcUFYLZ6Q=;
        b=aakpxYUWcWMK3ngfuu7S4jO3c2XPwlQm0NPPx4plvNdsXEq3O9b2Mjfa6IG9kaGFP0
         Y1eqsdFjlCMO0ZKkDjiOx3RTRlgYo5PBpWI/ukjytGuJh8m16VwxbZc34lCSoRHKLkEJ
         Nit2NeFU4ZJaXVWGUz+F8Et4HYMYDYJeKvA44=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796038229; x=1796643029;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y1Z93Dc4kKkw+1lth6D+etVQBqYxWWK0f2WcUFYLZ6Q=;
        b=Wy/olq0jWCIKk0rpc5f67hNw73SZDcMQXewLwF5zDtMApjc76UgmtxR/+eslil+/WN
         7M6SB0mRM3tt4TfTGtv9GDNbHpjup8GDaIRMu8ODZcFQW6I8P1+sYD/e06WWm1/XCrop
         vt5u3GHM7YdML56sOJkVGLf1Fsz10PSXVVMNvu+xJRBpkk0Q8MsdXmGFHPT0AZwf6yQf
         Vf5ZQDwat/ZOmpqR7503VhbyP7Y9UF7EqncuXAIZjDBhN3AxPAtqkIEYSgvERPUD8iWx
         XDp1ddj2iANaEbtxdlCMI9SLxUjTrSRRPGTKAW6YdeVe6xPdQ2zb8rwLH9gcBrI9bjm9
         YZRA==
X-Forwarded-Encrypted: i=1; AL+hErFhPQyBpVWw84dNCjvBAiXNhnxjZ1HofGI2B/6VZ50U7OqbAnWwhK2grqcmCV2cKFHz4xr2G4w=@vger.kernel.org
X-Gm-Message-State: APuU4Z8eIta+JWUajsJ22HroDrosnmcFykdEzzruzq9EeF9276DGmPeD
	mj8aAO21/ScUKYG4DmRlDCmoynfFmFIMid5ET9bDcuaLViusi5juR28R/bpJFMKoYw==
X-Gm-Gg: AZFdTZcvkQXduAcRd+GOI53DeVpEBhG2DqNOgJUOFvYmwQja0kD/TdEV3cyIlgCNaV1
	RcyYh39CO5+RHnO83nbGLKkj/xH7N5/0KTzCf1QQ1+dCQ6nltotH1ZAHaQWVX+GfxxgMgJqC8qM
	RSM7H8qRPUykqlWE4S9vIvE1QTnjwjf+tSuhYu6nh4dz4388ScC0Gfj8RDObciQyJG82W0Yl+fK
	hXUr1u1Ea7JK84Em+J9m21wmDYyWWWoRvLWwykkRQEwq3JIZRzk5WVxX7Vi12RpR9TQm9jZBG1g
	m26wgdMf2hLzEfKxaxWP/6I7TnV0AUVBsIgUvmSPT0zGBQwpaeuXl9Ak2MVc9LcTLFgA/SP0bby
	QhswCVeHLgCq3cJvzQbWJqiSHCk+sEhM+YSqjycEDdgtfjX4ZcTe6SLRqcjsz7O8AB3jugLKWfd
	DC3XOykGnVZ5YJlF3RjPlwPQQ0VBtrZCLhCRgYKLcm0NXdC7mRh+gwmvl7hbOH706BrMSH8pTrB
	7ydPeEfy1JJkyQdw6lUgSQzO9ZalTKeLHmsCv1s5TCe01+gYzwoocRrQYYIKPgIZXSz8zpc6Jco
	65NymZA1aJChI8Rz0tJZ7zzI+3icdP+9cnujD1GVBwzm9ZqOFQOlPBtpjl0Z
X-Received: by 2002:a05:6a00:198d:b0:8b6:400d:7cc8 with SMTP id d2e1a72fcca58-8c87c672510mr30230458b3a.30.1796038229479;
        Mon, 30 Nov 2026 03:30:29 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:b6f5:1495:6b7b:77a6])
        by smtp.gmail.com with UTF8SMTPSA id d2e1a72fcca58-8c87285c05fsm17649630b3a.17.2026.11.30.03.30.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 03:30:29 -0800 (PST)
From: Chen-Yu Tsai <wenst@chromium.org>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>
Cc: Chen-Yu Tsai <wenst@chromium.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	linux-usb@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] arm64: dts: qcom: qcs6490-rb3gen2: Fix GL3590 USB hub port numbers
Date: Mon, 30 Nov 2026 19:30:20 +0800
Message-ID: <20261130113021.611298-1-wenst@chromium.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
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

Per the USB device DT binding (usb-device.yaml), the reg property of a
child node under a USB host controller specifies the host-controller
port number to which the device is attached. On an xHCI controller,
ports are numbered 1..MaxPorts across both USB 3.0 and USB 2.0
protocols.

According to the Renesas uPD720201 User's Manual (Hardware, Rev. 2.00,
sections 3.4.8, 3.7.2, and 5.2), the controller exposes 8 root hub
ports with USB 3.0 SuperSpeed on ports 1-4 (USB3 Compatible Port
Offset = 1, Count = 4) and USB 2.0 on ports 5-8 (USB2 Compatible Port
Offset = 5, Count = 4), paired across connectors C1-C4 as (1, 5),
(2, 6), (3, 7), and (4, 8).

On RB3 Gen 2, the Genesys Logic GL3590 hub enumerates on port 1 of both
root hubs (connector C1), so its SuperSpeed half (usb5e3,625) is on
port 1 and its High-Speed half (usb5e3,610) is on port 5, rather than
ports 2 and 1. With the current values, usb_alloc_dev() (which resolves
root-hub ports via usb_hcd_find_raw_port_number()) associates the
SuperSpeed hub with gl3590_2_0 (hub@1), leaves the High-Speed hub
(port 5) without an of_node, and leaves gl3590_3_0 (hub@2) pointing at
unused SuperSpeed port 2.

Update the unit addresses and reg properties of gl3590_3_0 and
gl3590_2_0 to hub@1 and hub@5, sorted by unit address. Also copy
reset-gpios, pinctrl-0, and pinctrl-names to gl3590_3_0 so both peer
nodes describe the shared hub reset resources (matching the example in
genesys,gl850g.yaml). This also keeps the board working on kernels
where usb_of_get_device_node() does not yet resolve raw root-hub port
numbers and onboard_dev_create_pdevs() scans unmapped ports 1..4 on the
primary root hub (matching hub@1).

This issue was flagged during a review of USB OF raw-port fixes by an
AI coding agent (Antigravity), and verified against the uPD720201
Hardware User's Manual. The patch and commit message were drafted by
the agent and reviewed by me. DTB build- and dt-validate-tested only;
not tested on actual hardware.

Fixes: cde64269eeb8 ("arm64: dts: qcom: qcs6490-rb3gen2: Enable uPD720201 and GL3590")
Cc: <stable@vger.kernel.org>
Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
---
USB OF raw-port fixes have not been posted yet. I'm still working
through corner cases and possible affected platforms / devices.

To test, boot the DTB and verify that both USB 2.0 and 3.0 hubs have
the matching of_node associated with them: hub@5 (usb5e3,610) for the
USB 2.0 hub and hub@1 (usb5e3,625) for the USB 3.0 hub. Onboard USB
device power sequencing should still work as described above, so the
hub should come up correctly. Note that on current kernels without the
USB OF raw-port fix, onboard-usb-dev will probe from hub@1 (usb5e3,625)
and log a harmless dummy-regulator message for vdd12 in addition to vdd.
---
 arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts b/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
index 682bcbc0b466..ad7df957b28f 100644
--- a/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
+++ b/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
@@ -925,22 +925,26 @@ usb-controller@0,0 {
 				#size-cells = <0>;
 
 				/* Genesys Logic GL3590 USB Hub Controller */
-				gl3590_2_0: hub@1 {
-					compatible = "usb5e3,610";
+				gl3590_3_0: hub@1 {
+					compatible = "usb5e3,625";
 					reg = <1>;
 					reset-gpios = <&tlmm 162 GPIO_ACTIVE_HIGH>;
 
 					pinctrl-0 = <&usb_hub_reset_state>;
 					pinctrl-names = "default";
 
-					peer-hub = <&gl3590_3_0>;
+					peer-hub = <&gl3590_2_0>;
 				};
 
-				gl3590_3_0: hub@2 {
-					compatible = "usb5e3,625";
-					reg = <2>;
+				gl3590_2_0: hub@5 {
+					compatible = "usb5e3,610";
+					reg = <5>;
+					reset-gpios = <&tlmm 162 GPIO_ACTIVE_HIGH>;
 
-					peer-hub = <&gl3590_2_0>;
+					pinctrl-0 = <&usb_hub_reset_state>;
+					pinctrl-names = "default";
+
+					peer-hub = <&gl3590_3_0>;
 				};
 			};
 		};
-- 
2.56.1.839.g22a8290db9-goog

