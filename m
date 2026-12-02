Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224157;
	b=ME0c8QzBLFZBNASHAynatb4q/CCyEjfEYgVJr2qDDEN5qKS08PvVxNeJvq5HenUpqGF2
	 uvN++sS9qZozt2A037Z93WOoX2vbNojshWCYL8nkVoRI4IPF/cvZempt09V2I+sP6fg3N
	 0JRI17AFFguoaclxfG8SQQsD+rq6cmatJUFH8X6gHuF72jr+LQBPqG94WC7qsLKM9KQ1x
	 DcLv6SoHjsb6Q4GwaIc4aoDLhgKJqGU10q8duah2ftMH19yqnsQmjigHzNO++eW6gqDDp
	 KOBOJLahOwUXAqzQUMHHkcravmXbFafw4e7gE9XniRvjg0X/YKtOsszuSMlLqybhSpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224157;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Subject:
	 Date:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Last-TLS-Session-Version;
	bh=9vm55VvP4o8omsbfoIDbf5Y8VjSLg92VSzv9phOTcKY=;
	b=r+YnEdl9q94O49bBXgQs5BuxB1YhjP7CPieMLnJD2v3EDTwA45WjN1dJZIkGjCqEMsHp
	 lQFjJKtfMunQ0de7701BWFDPhmE97TtL1oz14UEi6ucB1HcpM+flz+7L5uuJX9S7bPHMI
	 N58kzN8LVtucu2JGj2n2gn04m2YLmQgPPIrbgVdf4Ed+x9BJE0TZijbliXW8a3Pi13fky
	 NCPmsTdEmMHq1oSUL6D9lOgm4OuBt4WXbi9yFTgNrxvv4qvR/boSCfy4sTnHIWIfXtUw/
	 mC6eCm4r1DlqBKQthjY1/7MxwguuVzNz16pzJGlVFXrq56mbb3KB88GOha5KLwPgzrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=0HcMqiCR;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01D5F606A329
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 15:09:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01D5F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=0HcMqiCR
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 0A0A31A180F;
	Wed,  2 Dec 2026 15:09:15 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C42FD6075F;
	Wed,  2 Dec 2026 15:09:14 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9AD8D11EA1BEC;
	Wed, 02 Dec 2026 16:08:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796224148; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=9vm55VvP4o8omsbfoIDbf5Y8VjSLg92VSzv9phOTcKY=;
	b=0HcMqiCR2rGLRlbOG9A+rcw6ABZO/9hxX7UTRjyACFFaPMNwSzQbqGQe3OlTyRHICgSIuF
	ekZXsrPBZzbklGLjewR9x/dSMY25mABCYEeV/W5GIwzWSkiHoi6YQIn2AwqtjG4V45wtR9
	ccwoBef6Bmh9agQqEKdx+1EeWxSBl+AStWm1/TmHzcpIxs59DgPyD2cRPrru7VZQxzbhkQ
	y5J6jqRXMF46H3hl3aN1nkW62fduSxvSu2OHSDtloOKDfcmPLIahHz/5bbzDV7absOiJQa
	Fjg5eLM8cfkXnF58LAm0or7Utw0xusvuX6XwW1t7DIH76sQrmPaLjhT7YnwoPg==
From: Benjamin Robin <benjamin.robin@bootlin.com>
Subject: [PATCH v2 00/22] phy: cadence-torrent: rewrite Torrent PHY driver
Date: Wed, 02 Dec 2026 16:08:45 +0100
Message-Id: <20261202-phy-cadence-torrent-ng-v2-0-0b493387347b@bootlin.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/3WNwQ6CMBAFf4X07Jq2giAn/8NwoO0Ca7QlbSUSw
 r9b0KvHSd6bWVhATxhYnS3M40SBnE0gDxnTQ2t7BDKJmeTyLAQ/wTjMoFuDViNE5z3aCLaHyuS
 XUhledHnF0nn02NF7F9+aL4eXuqOOm21bDBTSf97Lk9h2v4jk/yKTAA6mlUaVQhbalFflXHyQP
 Wr3ZM26rh+Deorn0AAAAA==
X-Change-ID: 20261103-phy-cadence-torrent-ng-8d497bd05f48
To: Nishanth Menon <nm@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Siddharth Vadapalli <s-vadapalli@ti.com>, Andrew Davis <afd@ti.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
 Swapnil Jakhade <sjakhade@cadence.com>, Yuti Amonkar <yamonkar@cadence.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: thomas.petazzoni@bootlin.com, Chintan Vankar <c-vankar@ti.com>, 
 Abhash Kumar Jha <a-kumar2@ti.com>, 
 Thomas Richard <thomas.richard@bootlin.com>, 
 Gregory CLEMENT <gregory.clement@bootlin.com>, 
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>, 
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-phy@lists.infradead.org, Benjamin Robin <benjamin.robin@bootlin.com>, 
 Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>, stable@vger.kernel.org, 
 Dmitry Guzman <Dmitry.Guzman@mobileye.com>
X-Mailer: b4 0.17-dev
X-Last-TLS-Session-Version: TLSv1.3

This series rewrites the driver for the Cadence Torrent multi-protocol
PHY (sd0801).

Motivation
----------
The existing phy-cadence-torrent driver hard-codes, for each supported
configuration, the register values to program. The configuration space
is large: protocol and associated PLL frequency, DisplayPort bit rate,
reference clock frequency, spread-spectrum clocking (SSC), number of
lanes, PHY revision and technology. As a result, every new board or
standard combination requires a full extra table of opaque register
values, which is inflexible and hard to maintain.

The rewrite aims to:

  - simplify the addition of support for a new board;
  - support every reference clock frequencies supported by the Cadence
    Torrent PHY;
  - support multiple links per standard without restriction (the previous
    driver, for instance, was limited to two PCIe links);
  - allow, in the future, the dynamic reconfiguration of the SerDes link
    rate (for example, to switch between SGMII and 2500BASE-X).

Because this is a complete rewrite, the diff is large and not well suited
to a line-by-line review. The rewritten driver can be fetched from the
`phy-cadence-torrent` branch at https://github.com/benjarobin/linux

Design
------
The new driver computes the register values instead of hard-coding them:

  - registers that depend on the reference clock frequency or on a PLL
    frequency are computed at run time, from the reference clock
    obtained through the clock framework and from the PLL frequency
    derived from the selected standard;
  - the remaining registers, which only depend on the standard type, the
    PHY revision and the technology, are written through one function per
    register, with an internal table selected by a
    standard/revision/technology key.

The PHY revision and technology are detected from the PHY identification
registers, and the DisplayPort link initialization and rate-change
sequence were rewritten.

Validation
----------
Because the rewritten driver computes register values instead of
hard-coding them, its output was validated against two independent
references:

  - The Cadence "Torrent Programmers Guide" spreadsheet, for the
    registers that depend on the reference clock and on the PLL
    frequencies. The spreadsheet generates (as a CSV) the expected value
    of every register to write; the values computed by the driver were
    compared with these expected values over a large number of
    combinations of reference clock, PLL frequency.
    To make this comparison feasible, the reference-clock and PLL
    computation code was extracted into small userspace harnesses,
    so that many combinations can be swept without booting the hardware,
    and the results are fed to a comparison tool that checks them against
    the spreadsheet CSV.

  - The existing driver, for the complete set of programmed registers.
    Every supported configuration of the old driver was extracted as a
    test case. Two userspace harnesses were generated:
     - tp-full-old, mirroring the old cdns_torrent_phy_init() /
       cdns_torrent_phy_configure_multilink() path;
     - tp-full-new, mirroring the new tp_configure_links() path.
    These 2 userspace harnesses run the same test cases (single
    standards, standard pairs, PCIe-Multilink and internal-SSC variants)
    and then compare, register by register, the writes performed by each
    driver for the same configuration. The registers written by both
    drivers match, with a small number of remaining differences that are
    all explained (for example, values that were fixed in a later
    revision of the spreadsheet, or obsolete/unused registers);

The last patch of the series adds a debug trace on every register read
or write, so the same comparison can also be performed on real hardware
by capturing the driver logs.

The tooling used for the validation described above is available at:
https://github.com/benjarobin/cadence-torrent-phy-tooling

Status / testing
----------------
The driver has so far been validated on two TI boards:

  - J784S4XEVM: two PCIe links (x2, x4), one DisplayPort link (display
    output working) and one USB-C port (configured as host);
  - J721EXCPXEVM: two PCIe links (x2, x1) and a J721EXENETXPANEVM
    daughter card exposing four Ethernet ports over a single QSGMII
    link (~1 Gbps per port).

Comments on the overall approach are welcome, as is testing on additional
hardware, for which Tested-by tags would be appreciated.

Dependency
----------
This series should be applied on top of v7.4-rc3. This was done this way
since the commit "treewide: Convert devm_kmalloc() family to the
devm_kmalloc_obj() family" introduced conflicts.

To be able to test this driver, it depends on the following series:

  - [1]: needed since the driver requires the consumers to call
    phy_power_on() and phy_power_off();
  - [2]: needed otherwise the QSGMII SerDes link is never powered ON.

Both series [1] and [2] are included in this one.

[1] https://lore.kernel.org/all/20261124101747.2432344-1-a-kumar2@ti.com/
[2] https://lore.kernel.org/all/20260326134929.1696750-1-c-vankar@ti.com/

Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
---
Changes in v2:
- Split the series into a series of "smaller" patches
- Addressed the sashiko comments
- Link to v1: https://patch.msgid.link/20261120-phy-cadence-torrent-ng-v1-0-da2db7125cd7@bootlin.com

---
Abhash Kumar Jha (1):
      drm/bridge: cdns-mhdp8546: Power on/off the PHY in probe/remove

Benjamin Robin (19):
      dt-bindings: phy: cadence-torrent: make cdns,num-lanes optional again
      dt-bindings: phy: cadence-torrent: add phy-mode constants
      phy: cadence-torrent: make cdns,num-lanes optional again
      phy: cadence-torrent: rename symbols to prepare for rewrite
      phy: cadence-torrent: replace regmap with readw/writew
      phy: cadence-torrent: move refclk clk_init_data to the stack
      phy: cadence-torrent: drop diag_tx_drv from DP voltage coeff
      phy: cadence-torrent: use link lane count and mlane for DP config
      phy: cadence-torrent: use devm_of_clk_add_hw_provider()
      phy: cadence-torrent: rework subnode parsing and lane validation
      phy: cadence-torrent: rework ref clock init and probe cleanup
      phy: cadence-torrent: factor out DP PLL frequency update
      phy: cadence-torrent: store clock and reset handles only on success
      phy: cadence-torrent: unify link configuration in the probe
      phy: cadence-torrent: allow config on an already-configured DP link
      phy: cadence-torrent: track current DP link bit rate
      phy: cadence-torrent: rework suspend/resume to restore link config
      phy: cadence-torrent: rewrite Torrent PHY driver
      phy: cadence-torrent: support 8 lanes on the sd0801 PHY

Chintan Vankar (1):
      arm64: dts: ti: k3-j7200: Fix QSGMII overlay by adding SERDES PHY

Dmitry Guzman (1):
      phy: torrent: fix `RX_DIAG_NQST_CTRL` register address

 .../bindings/phy/phy-cadence-torrent.yaml          |    9 +-
 .../dts/ti/k3-j7200-evm-quad-port-eth-exp.dtso     |    3 +-
 .../gpu/drm/bridge/cadence/cdns-mhdp8546-core.c    |   11 +-
 drivers/phy/cadence/phy-cadence-torrent.c          | 9411 +++++++++-----------
 include/dt-bindings/phy/phy-cadence.h              |    7 +
 5 files changed, 4438 insertions(+), 5003 deletions(-)
---
base-commit: 6515d69692fb374d01e3dc95eef53047ca8f947c
change-id: 20261103-phy-cadence-torrent-ng-8d497bd05f48

Best regards,
--  
Benjamin Robin <benjamin.robin@bootlin.com>

