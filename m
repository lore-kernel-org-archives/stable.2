Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797487987;
	b=Lws30fpNL6OJ548m8m6S7rmKF9rni9ENF5OZU/pVDoIP1CjypURoghYhaCA6mSCcUdtr
	 E/5FfqaTxrB8kGlhdZNlXgNtYWXMURWKLDqiizcFtOfcym5vle2f2BNR0KgjNJCjZcIFO
	 tek14ufxYaSaOO+AgAmv55U1PbrqnCnckgF54Uuk7XBdKbLXsiLwI0gA8rIWcnnPISVKe
	 ecNsd0epZlT7ht1FpNPsw8st6+84EyAFiCNYrC28qJdHcSFAFh7vWqhoY/cfvjhz+qtIh
	 adKH3yb8TpggNW7+h3lQwZwg0BiVOpSRXzB9FDNgY0PsQ2RJ9Wcf5UOsTK63vUun1dw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797487987;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yqkaMxNEbcxP7+VKcM1Nz5RD9d676SsFdqaoCnaSzhE=;
	b=SKYZML8UVITMxf32RpQcyBNujjxql14ikdHDB/eM41XVrWPFeCJYtpqhcrq+UDZvO60h
	 N0M+z6+/NkrV1bQOfWtm/xVRTGFe+kWGb6Oq/TIC3Vu7I0yfrnqQsp0ey8GO9/Z31zRF9
	 wD95zUnzJgy6Sj2cRToapEc8Og59DaKTXS2BHe3qXjml1iXaoDFhZdHm9rOvu2z6ftHNc
	 CeV5psOobkpNx9vfOKAN7NV7pPQU29cCcHnoTjMQwWw5UXvyP+Z2AX+RK0drZdRN8ag2Q
	 deKLq9RBh8V8DCuV+8uRiZvX4OBARZTcl4eJwGSiTQviWEXfpZRVXFCSn6VwwxvXf7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Jiym3w6/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A038606A31D;
	Thu, 17 Dec 2026 06:13:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jiym3w6/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797487986;
	b=J/9dDa8buI9mbr7k4RxmZ6+vF2YyIAwLI3acbdGuoF03w8Hjkjy5cxo3sn/p/Fdbl+in
	 iOLG6Yp1Xnf4aWLBV3f2Z6emvHgWao+u9enq0E9fefyy1EVnGOkdu8lM5GyQJmRK660EC
	 lHBDwdSUq6Q8FLAvFOmEA5Bfhn+lEZt7IZBWload2jZUgjbEDiTT688254eQYE0EmGI6m
	 OV9TFSk98zxr6R0thGTlog6YKjn/4AMCmw2e8bBlnALV7/38wVZijB4pcR8U+gihO4R19
	 23m6n+tMt7aG903BxIH0j6iKAXTy/U9DRrhn8zt4g3sL9Td8CmFyMVfdiKDAkRkNGpQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797487986;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yqkaMxNEbcxP7+VKcM1Nz5RD9d676SsFdqaoCnaSzhE=;
	b=h72+bp2Xr6ZFYOCNlpqfZrj/LynNzsdVK3Dd2Z4/j4JkkrKjx6Z7coofQPWQe3GuxPZo
	 aGAMX5LUbS7qFXulWN7B4g11a/lh8NJoKAPI7aJFBt4wF2bTJbIVdJ4iyaTjw8Bt0tnv+
	 tXwUyFVVfYkngT0bZL9Uao4Pkro/DElY5zzdJykDX4c5xm7kwtP3rwnFM8jDuU2Tq+XMx
	 aC+PyT10NBaiHh9U+rkGEceuP5HI7o3depVh9bDIzI6Iz42efXKA0tTNrqFphV+94h42F
	 PWw9cVuChfqQG0U+YrpyfausIlojzC5sE8YrJ5W2r491eLq9OqDMpCAYqs7GbedaPSA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B7D861F00936;
	Thu, 17 Dec 2026 06:13:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797487986;
	bh=yqkaMxNEbcxP7+VKcM1Nz5RD9d676SsFdqaoCnaSzhE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Jiym3w6/CZj9WCC2XZqk8h36+jxFSxSNuzr3zAV7rAWcQf6Bdx9sZ2KhQ+MNH8E8/
	 FIvBCPntpEm/2jRNaOONpvz1jwwtMYyOarJ+MVlsBnM110bRW51DLGEd2JZkYf64B0
	 N5c+5DD6DFEEwEeCHyZXdCona0LTY9liZ0RfgfrTJej86smkzMWSaKkRc6+EksMCeW
	 TX7zTekUg4tike2UY1K0m2w+1gQxRldpJe6adVrIhWf2hnzIEWyUjDcfP6i1SSBZHg
	 OONVx2Y+JPtYgBjdo4e1NL91+3IXsw9fkZHS6db5w8Xc9gE6XrId0EY7hOrqbo0a9J
	 cj3r8AlMYTg6Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1CFA454ABE;
	Thu, 17 Dec 2026 06:13:05 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Thu, 17 Dec 2026 06:13:01 +0000
Subject: [PATCH] clk: meson: g12a: restore the CPU clocks after a firmware
 suspend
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
Message-Id: <20261217-b4-g12a-cpu-clk-resume-v1-1-6a48319e3514@iav.lv>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MTQqDMBBA4avIrDvgDCaCVyldpOM0HfypJEQK4
 t0NLr/FewdkTaYZhuaApLtl+60V9GhAvmGNijZWA7fsicnhu8NIHFC2gjJPmDSXRVHGTpzzFJh
 7qPGW9GP/e/x8necFuF7EbGgAAAA=
X-Change-ID: 20261215-b4-g12a-cpu-clk-resume-cd4c5561a227
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=11792; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=nEBJMxVOvU4gymRCz7kEtGcO2gOqy5FsOAEB0yfZ0jM=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNnKtQXv/6e1d5k+zRW5IaqSrLJ7QqrQ5E2L857r8/lof
 cw648LcUcrCIMbFICumyDLhkMatjCVX//p7mD+AmcPKBDKEgYtTACai9Y7hn8mCqRdZo4TuZYql
 FB/fbvLbuiTeYtEy5mNeIWoZh09X7GT4K7K3cFHd7sNWfRvyd9XofKthXGhw+6/67VM3D8S7pcd
 lMwIA
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
Reply-To: iav@iav.lv
Content-Transfer-Encoding: 7bit

From: Igor Velkov <iav@iav.lv>

After PSCI SYSTEM_SUSPEND the firmware leaves the CPU clocks in a state
CCF does not know about. On SM1 (ODROID-HC4) cpu_clk_dyn0_sel ends up
on the xtal (HHI_SYS_CPU_CLK_CNTL0 0x80000801 -> 0x80000800 across a
suspend entered at 2.1 GHz), and after a suspend entered at 1 GHz
sys_pll is disabled and in reset (HHI_SYS_PLL_CNTL0 0xd80104af ->
0x280104af). The 1 GHz OPP then runs from the 24 MHz xtal (a 3.46 s
busy loop takes 163.9 s), and the first switch above 1 GHz moves the
CPU to the stopped PLL and hangs: sys_pll_dco is CLK_IS_CRITICAL, so
CCF never calls its enable op again, and meson_clk_pll_set_rate() does
not start a disabled PLL.

Save the CPU clock and PLL control registers on suspend and restore
them after a firmware resume: both dyn channels and the dyn mux when
any of them differs, each channel while it is not selected; then, if
needed, the PLL with the CPU on the dyn path; then the final mux,
unless the PLL failed to lock. Before the first write and after each
mux write, the hook polls the read-only state bits (31, 30, 28 per the
S905X3 and S922X datasheets) for up to 1 ms; on timeout it warns and
waits 100 us more.

The cluster with the boot CPU is handled in syscore hooks, before the
secondary CPUs come up. The G12B A73 cluster is handled in the noirq
callbacks of the clock controller: its HHI_SYS_CPUB_CLK_CNTL reads 0
once its CPUs are offline, and after a firmware suspend the CPU_ON that
brings them back during resume sets 50 MHz and disables sys_pll, both
outside the syscore window. If the A73 cluster is offline at suspend,
0 is saved and still read at resume, so only its sys_pll is restored.

The hooks do nothing after a hibernation restore, which is not a
firmware resume. struct syscore is not available in 6.18 and older.

Fixes: ffae8475b90c ("clk: meson: g12a: add notifiers to handle cpu clock change")
Cc: stable@vger.kernel.org # 6.19.x
Signed-off-by: Igor Velkov <iav@iav.lv>
---
Tested on Armbian's 7.4-rc6 meson64 kernel; its patches do not touch
drivers/clk/meson, but add the 2016 and 2100 MHz OPPs on SM1.
 - HC4 (SM1): 20 suspend-to-RAM cycles, two entered at each OPP from
   1 to 2.1 GHz, each followed by an OPP switch.
 - N2 (G12B): 25 at 1 GHz followed by a switch to the top OPP; 16, two
   entered at each OPP, each followed by an OPP switch; 4 with the A73
   cluster offline, 3 of them followed by bringing it back and raising
   it to the top OPP.
After every resume the PLLs were locked and a busy loop ran at the
speed of the selected OPP. G12A is not tested.
---
 drivers/clk/meson/g12a.c | 199 ++++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 197 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/meson/g12a.c b/drivers/clk/meson/g12a.c
index beed610e4a82..0e3c01e96cec 100644
--- a/drivers/clk/meson/g12a.c
+++ b/drivers/clk/meson/g12a.c
@@ -12,10 +12,13 @@
 
 #include <linux/clk-provider.h>
 #include <linux/init.h>
+#include <linux/iopoll.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/clk.h>
 #include <linux/module.h>
+#include <linux/suspend.h>
+#include <linux/syscore_ops.h>
 
 #include "clk-mpll.h"
 #include "clk-pll.h"
@@ -1755,9 +1758,13 @@ static struct g12a_cpu_clk_dyn_nb_data g12b_cpub_clk_dyn0_nb_data = {
 
 struct g12a_sys_pll_nb_data {
 	struct notifier_block nb;
+	struct syscore syscore;
 	struct clk_hw *sys_pll;
+	struct clk_hw *sys_pll_dco;
 	struct clk_hw *cpu_clk;
 	struct clk_hw *cpu_clk_dyn;
+	u32 saved_cpu_cntl;
+	u32 saved_pll_cntl;
 };
 
 static int g12a_sys_pll_notifier_cb(struct notifier_block *nb,
@@ -1820,8 +1827,187 @@ static int g12a_sys_pll_notifier_cb(struct notifier_block *nb,
 	}
 }
 
+/* Fields of the CPU clock control register, the same for both clusters */
+#define G12A_CPU_CLK_DYN0_EN	BIT(26)
+#define G12A_CPU_CLK_DYN0	(BIT(26) | GENMASK(9, 4) | GENMASK(2, 0))
+#define G12A_CPU_CLK_DYN1	(GENMASK(25, 20) | GENMASK(18, 16))
+#define G12A_CPU_CLK_DYN_SEL	BIT(10)
+#define G12A_CPU_CLK_SEL	BIT(11)
+#define G12A_CPU_CLK_MUXES	(G12A_CPU_CLK_SEL | G12A_CPU_CLK_DYN_SEL)
+/* Read-only: bits 31:30 report the inputs in use, bit 28 a switch in progress */
+#define G12A_CPU_CLK_STATE_SHIFT	20
+#define G12A_CPU_CLK_SWITCHING	BIT(28)
+
+static bool g12a_cpu_clk_switched(u32 val)
+{
+	return !(val & G12A_CPU_CLK_SWITCHING) &&
+	       (val >> G12A_CPU_CLK_STATE_SHIFT & G12A_CPU_CLK_MUXES) ==
+	       (val & G12A_CPU_CLK_MUXES);
+}
+
+/* Count the timeout in delays: syscore order does not guarantee timekeeping */
+static void g12a_cpu_clk_wait(struct regmap *map, unsigned int reg)
+{
+	unsigned int val = 0;
+	int ret, err;
+
+	ret = read_poll_timeout_atomic(regmap_read, err,
+				       err || g12a_cpu_clk_switched(val),
+				       1, 1000, false, map, reg, &val);
+	if (ret || err) {
+		pr_warn("cpu clock muxes report no switch: reg %#x = %#x\n", reg, val);
+		udelay(100);
+	}
+}
+
+static int g12a_cpu_clk_suspend(void *data)
+{
+	struct g12a_sys_pll_nb_data *nb_data = data;
+	struct clk_regmap *cpu = to_clk_regmap(nb_data->cpu_clk);
+	struct clk_regmap *pll = to_clk_regmap(nb_data->sys_pll);
+	int ret;
+
+	ret = regmap_read(cpu->map, clk_get_regmap_mux_data(cpu)->offset,
+			  &nb_data->saved_cpu_cntl);
+	if (ret)
+		return ret;
+
+	return regmap_read(pll->map, clk_get_regmap_div_data(pll)->offset,
+			   &nb_data->saved_pll_cntl);
+}
+
+static void g12a_cpu_clk_dyn_restore(struct regmap *map, unsigned int reg,
+				     u32 mask, u32 val)
+{
+	/* Set the dyn enable bit first, as meson_clk_cpu_dyndiv_ops does */
+	regmap_set_bits(map, reg, mask & G12A_CPU_CLK_DYN0_EN);
+	regmap_update_bits(map, reg, mask, val);
+}
+
+static void g12a_cpu_clk_resume(void *data)
+{
+	struct g12a_sys_pll_nb_data *nb_data = data;
+	struct clk_regmap *cpu = to_clk_regmap(nb_data->cpu_clk);
+	struct clk_regmap *dco = to_clk_regmap(nb_data->sys_pll_dco);
+	struct clk_regmap_div_data *od =
+		clk_get_regmap_div_data(to_clk_regmap(nb_data->sys_pll));
+	struct meson_clk_pll_data *pll = dco->data;
+	unsigned int reg = clk_get_regmap_mux_data(cpu)->offset;
+	u32 pll_mask = SETPMASK(pll->m.width, pll->m.shift) |
+		       SETPMASK(pll->n.width, pll->n.shift) |
+		       clk_div_mask(od->width) << od->shift;
+	u32 saved = nb_data->saved_cpu_cntl;
+	u32 idle = G12A_CPU_CLK_DYN1, busy = G12A_CPU_CLK_DYN0;
+	unsigned int val;
+
+	/* Only the suspend firmware reprograms the CPU clocks */
+	if (!pm_resume_via_firmware())
+		return;
+
+	g12a_cpu_clk_wait(cpu->map, reg);
+	regmap_read(cpu->map, reg, &val);
+	if (val & G12A_CPU_CLK_DYN_SEL)
+		swap(idle, busy);
+
+	/* Reprogram a dyn channel only while cpu_clk_dyn does not select it */
+	if ((val ^ saved) & (idle | busy | G12A_CPU_CLK_DYN_SEL)) {
+		g12a_cpu_clk_dyn_restore(cpu->map, reg, idle, saved);
+		regmap_update_bits(cpu->map, reg, G12A_CPU_CLK_DYN_SEL, ~val);
+		g12a_cpu_clk_wait(cpu->map, reg);
+
+		g12a_cpu_clk_dyn_restore(cpu->map, reg, busy, saved);
+		regmap_update_bits(cpu->map, reg, G12A_CPU_CLK_DYN_SEL, saved);
+		g12a_cpu_clk_wait(cpu->map, reg);
+	}
+
+	regmap_read(dco->map, od->offset, &val);
+	if ((val ^ nb_data->saved_pll_cntl) & pll_mask ||
+	    !clk_hw_is_enabled(&dco->hw)) {
+		/* The CPU runs from the dyn path until the PLL locks */
+		regmap_clear_bits(cpu->map, reg, G12A_CPU_CLK_SEL);
+		g12a_cpu_clk_wait(cpu->map, reg);
+
+		meson_clk_pll_ops.disable(&dco->hw);
+		regmap_update_bits(dco->map, od->offset, pll_mask,
+				   nb_data->saved_pll_cntl);
+		if (meson_clk_pll_ops.enable(&dco->hw)) {
+			pr_err("%s: no lock after resume, CPU left on %s\n",
+			       clk_hw_get_name(&dco->hw),
+			       clk_hw_get_name(nb_data->cpu_clk_dyn));
+			return;
+		}
+	}
+
+	regmap_update_bits(cpu->map, reg, G12A_CPU_CLK_SEL, saved);
+	g12a_cpu_clk_wait(cpu->map, reg);
+}
+
+static const struct syscore_ops g12a_cpu_clk_syscore_ops = {
+	.suspend = g12a_cpu_clk_suspend,
+	.resume = g12a_cpu_clk_resume,
+};
+
+static void g12a_cpu_clk_unregister_syscore(void *data)
+{
+	unregister_syscore(data);
+}
+
+static int g12a_cpu_clk_register_syscore(struct device *dev,
+					 struct g12a_sys_pll_nb_data *nb_data)
+{
+	nb_data->syscore.ops = &g12a_cpu_clk_syscore_ops;
+	nb_data->syscore.data = nb_data;
+	register_syscore(&nb_data->syscore);
+
+	return devm_add_action_or_reset(dev, g12a_cpu_clk_unregister_syscore,
+					&nb_data->syscore);
+}
+
+/*
+ * The firmware stops the clock of a cluster without the boot CPU when its
+ * CPUs go offline, before the syscore hooks run, and programs its own one
+ * when they come back, after them. Handle that cluster while its CPUs run.
+ */
+static struct g12a_sys_pll_nb_data *g12a_cpu_clk_noirq_nb_data;
+
+static int g12a_clkc_suspend_noirq(struct device *dev)
+{
+	if (!g12a_cpu_clk_noirq_nb_data)
+		return 0;
+
+	return g12a_cpu_clk_suspend(g12a_cpu_clk_noirq_nb_data);
+}
+
+static int g12a_clkc_resume_noirq(struct device *dev)
+{
+	if (g12a_cpu_clk_noirq_nb_data)
+		g12a_cpu_clk_resume(g12a_cpu_clk_noirq_nb_data);
+
+	return 0;
+}
+
+static const struct dev_pm_ops g12a_clkc_pm_ops = {
+	.suspend_noirq = g12a_clkc_suspend_noirq,
+	.resume_noirq = g12a_clkc_resume_noirq,
+};
+
+static void g12a_cpu_clk_unregister_noirq(void *data)
+{
+	g12a_cpu_clk_noirq_nb_data = NULL;
+}
+
+static int g12a_cpu_clk_register_noirq(struct device *dev,
+				       struct g12a_sys_pll_nb_data *nb_data)
+{
+	g12a_cpu_clk_noirq_nb_data = nb_data;
+
+	return devm_add_action_or_reset(dev, g12a_cpu_clk_unregister_noirq,
+					NULL);
+}
+
 static struct g12a_sys_pll_nb_data g12a_sys_pll_nb_data = {
 	.sys_pll = &g12a_sys_pll.hw,
+	.sys_pll_dco = &g12a_sys_pll_dco.hw,
 	.cpu_clk = &g12a_cpu_clk.hw,
 	.cpu_clk_dyn = &g12a_cpu_clk_dyn.hw,
 	.nb.notifier_call = g12a_sys_pll_notifier_cb,
@@ -1830,6 +2016,7 @@ static struct g12a_sys_pll_nb_data g12a_sys_pll_nb_data = {
 /* G12B first CPU cluster uses sys1_pll */
 static struct g12a_sys_pll_nb_data g12b_cpu_clk_sys1_pll_nb_data = {
 	.sys_pll = &g12b_sys1_pll.hw,
+	.sys_pll_dco = &g12b_sys1_pll_dco.hw,
 	.cpu_clk = &g12b_cpu_clk.hw,
 	.cpu_clk_dyn = &g12a_cpu_clk_dyn.hw,
 	.nb.notifier_call = g12a_sys_pll_notifier_cb,
@@ -1838,6 +2025,7 @@ static struct g12a_sys_pll_nb_data g12b_cpu_clk_sys1_pll_nb_data = {
 /* G12B second CPU cluster uses sys_pll */
 static struct g12a_sys_pll_nb_data g12b_cpub_clk_sys_pll_nb_data = {
 	.sys_pll = &g12a_sys_pll.hw,
+	.sys_pll_dco = &g12a_sys_pll_dco.hw,
 	.cpu_clk = &g12b_cpub_clk.hw,
 	.cpu_clk_dyn = &g12b_cpub_clk_dyn.hw,
 	.nb.notifier_call = g12a_sys_pll_notifier_cb,
@@ -5348,7 +5536,13 @@ static int g12b_dvfs_setup(struct platform_device *pdev)
 		return ret;
 	}
 
-	return 0;
+	ret = g12a_cpu_clk_register_syscore(dev,
+					    &g12b_cpu_clk_sys1_pll_nb_data);
+	if (ret)
+		return ret;
+
+	return g12a_cpu_clk_register_noirq(dev,
+					   &g12b_cpub_clk_sys_pll_nb_data);
 }
 
 static int g12a_dvfs_setup(struct platform_device *pdev)
@@ -5380,7 +5574,7 @@ static int g12a_dvfs_setup(struct platform_device *pdev)
 		return ret;
 	}
 
-	return 0;
+	return g12a_cpu_clk_register_syscore(dev, &g12a_sys_pll_nb_data);
 }
 
 struct g12a_clkc_data {
@@ -5465,6 +5659,7 @@ static struct platform_driver g12a_clkc_driver = {
 	.driver		= {
 		.name	= "g12a-clkc",
 		.of_match_table = g12a_clkc_match_table,
+		.pm	= pm_sleep_ptr(&g12a_clkc_pm_ops),
 	},
 };
 module_platform_driver(g12a_clkc_driver);

---
base-commit: a4b9f7723cd96be08908ebf3928efe5c3a835884
change-id: 20261215-b4-g12a-cpu-clk-resume-cd4c5561a227

Best regards,
-- 
Igor Velkov <iav@iav.lv>


