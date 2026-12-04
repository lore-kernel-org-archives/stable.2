Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343414;
	b=qGKx6O1pkLpdeEERgPUiP7gVauVi9yBP6NBvXss1W4jZjG9zENK8Y+28ILsp/IpD0VEh
	 fZOdoMcQfx320sJQLmBG6UsGQORaJ155G4Dfu9nkhp0xB642q95gNtwnHwURd+sjj3KPf
	 ObAQjHKnGwsKYP1DDO+iVOkP0wscK+sCt9/sDmmF7NlrPsjvWRpl15xqhPeNkR/IxPQhk
	 itecMwqAS3zil6uLKHSi6kuTLRnH6RxBbg1fJi81T3onH+lgYgKPXSbITH2QJyrJCtpQP
	 QxBaeiHSTtwky+Y/VoFQiFjWn1CuXB3izPumvMsiGR2iYN5rbojHl+e+Ig0bqYiI4wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343414;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:X-Change-ID:To:Cc:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Date:Message-Id;
	bh=ZKI0cCAwNBqrdWWpslAUx6h1xoStbAH6Oi572djOACQ=;
	b=w6RC4vbKWW+KA48c+/SGxLuY+Y0Kil2X8jB+TTrjs4RmWccTG942LHYKDvnr/h3jx7iK
	 W4KuuQhkCtYeaj6pKAf3pvLe3aimGpCePLXsv4gDbwDyl7b/BukY9aVoSAO0A76V0HexC
	 Yx+yFShRSlfD7DAqfQgf+4A8gZttV3cQ2LStaZoLHdRa75RR3QH0Uxv3AkVMJeFRsqwGA
	 RNHkQouIN3WALW8KMyV4bT+CSPCnLcCIhFg+2gQHMVra08N1guBNdStUApMJ9HJ3dGUga
	 Wv84k2VnVhwaxpxEyYv89lxXpJnx7IO9VF1JENZUEHtiJuwCci5gKoTh1TDWPBtM9ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cressey.dev;
	spf=pass smtp.mailfrom=cressey.dev;
	dkim=pass header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=iRHV5LRT;
	arc=none smtp.remote-ip=91.218.175.175
Received: from mta0.migadu.com (out-175.mta0.migadu.com [91.218.175.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA4FC606A330
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 00:16:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA4FC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cressey.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cressey.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=iRHV5LRT
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=gVHTuLfgoFmhXozEK79udTl5a49FGpx00ZidggXDYSw=;
 c=simple/simple; d=cressey.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796343411; v=1; x=1796948211;
 b=iRHV5LRT8Gfr2z7Du3PPOqB12WGrMFHXErmbVN39w95ZR2Bw5h8GVHRgBkyz2MX57w7IPXvF
 EwZ3wj5gIF/AND9BHEiZZ32mZIoCASFVx1kSI/ZigvhKI0TlfeUTx0q9zJIram2rhKCzTLG8S2G
 yGsWkqF0uCbXW0yBvXf+8wZrm6wRsidkX59SpngcTlrwYHbXWDQva4y+ilZUMckMCxMsmpPw5Fk
 HyBvMXierK4LK+Dmhsl/6ezA2cJTlqRIeYutNMFKibTAigky5LywmRPAwA+YaZ9Tl4plljTZTB0
 SO9h3XAZ/8VhqYD39c+Eps19g+NydXyG5hXbOOput7Ibw==
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 083ba1c7ab71828d;
	Fri, 04 Dec 2026 00:16:51 +0000
X-Mizu-Trace-ID: 083ba1c7ab71828d
X-Migadu-Flow: FLOW_OUT
From: Ben Cressey <ben@cressey.dev>
Subject: [PATCH 00/11] clk: Set __counted_by counts before filling the
 arrays
X-Change-ID: 20261203-clk-onecell-count-order-90a91cb82afb
To: Junhui Liu <junhui.liu@pigmoral.tech>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>, 
 Michal Simek <michal.simek@amd.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Paul Walmsley <pjw@kernel.org>, 
 Samuel Holland <samuel.holland@sifive.com>, 
 Emil Renner Berthing <kernel@esmil.dk>, 
 Hal Feng <hal.feng@starfivetech.com>, Nathan Chancellor <nathan@kernel.org>, 
 Kees Cook <kees@kernel.org>
Cc: Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org, 
 linux-riscv@lists.infradead.org, llvm@lists.linux.dev, 
 linux-hardening@vger.kernel.org, Harry Austen <hpausten@protonmail.com>, 
 Changhuang Liang <changhuang.liang@starfivetech.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2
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
Date: Thu, 03 Dec 2026 16:15:38 -0800
Message-Id: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>

Ten clk drivers access an array annotated with __counted_by while its
count is still zero. CONFIG_UBSAN_BOUNDS reports those accesses, and
CONFIG_UBSAN_TRAP can stop the boot or the probe on them. In v7.4-rc5,
this affects Clang 20 and 21, where CONFIG_CC_HAS_BROKEN_COUNTED_BY_REF
keeps the flex allocators from setting the count. Nine of the drivers
are also affected in older releases.

The bm1880 driver needs two patches, because its array is also one
element short. Patch 9 fixes the size, and patch 10 sets the count
earlier.

The Cadence Sierra PHY driver has the same late count, and its fix goes
to linux-phy. On next-20261202, patch 3 needs a three-way merge.

Functional tests ran under QEMU TCG on arm64, with RAM-backed registers
and with stubs for the lmk04832 SPI bus and the zynqmp firmware.
Mainline with Clang 20 and 21 drew reports before the series and none
after it. So did backports to v7.3 (GCC 15, Clang 22) and 6.18.y (GCC
15). The clps711x, mmp, sifive and jh7100 drivers ran outside their
platforms, and were also built for their own architectures. The sifive
driver also ran on QEMU's sifive_u. Not tested on hardware.

Code and text developed with LLM assistance.

---
Ben Cressey (11):
      clk: anlogic: Assign .num before accessing .hws
      clk: lmk04832: Assign .num before accessing .hws
      clk: mmp: audio: Assign .num before accessing .hws
      clk: sifive: prci: Assign .num before accessing .hws
      clk: visconti: Assign .num before accessing .hws
      clk: clocking-wizard: Assign .num before accessing .hws
      clk: clps711x: Assign .num before accessing .hws
      clk: starfive: jh7100: Assign .num_reg before accessing .reg
      clk: bm1880: Size .hws by the highest clock id
      clk: bm1880: Assign .num before accessing .hws
      clk: zynqmp: Assign .num before accessing .hws

 drivers/clk/anlogic/cru_dr1.c              |  4 ++--
 drivers/clk/clk-bm1880.c                   | 11 ++++-------
 drivers/clk/clk-clps711x.c                 |  2 +-
 drivers/clk/clk-lmk04832.c                 |  3 ++-
 drivers/clk/mmp/clk-audio.c                |  2 +-
 drivers/clk/sifive/sifive-prci.c           |  4 ++--
 drivers/clk/starfive/clk-starfive-jh7100.c |  1 +
 drivers/clk/visconti/clkc.c                |  2 +-
 drivers/clk/xilinx/clk-xlnx-clock-wizard.c |  2 +-
 drivers/clk/zynqmp/clkc.c                  |  2 +-
 10 files changed, 16 insertions(+), 17 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261203-clk-onecell-count-order-90a91cb82afb

