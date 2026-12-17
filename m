Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497541;
	b=I4d2hqMrzNNguHwEwYN2EOcnRk57LvRh0eFR7/iUlUeS4tkAlSlbkdAptwk7m3C0+dev
	 CfnPfFRmJXMF7bPZaj7RIg4c/Dze3y0PNjDIaH+vrNkvvF45syBQi4VnM8pKvyt7mcMOL
	 q1HNRJTEnzHrg4w80QTsRs4hrSC4QomB/9v41B6DfhXrRZltJKNHK/TWtyj+EPvqcN9l4
	 l3dhRyzV9U1xg0ZkcpPnR6SLYF0S3xoSAOVzVqV5aW8FJt1k6MNnd+Nd+DniVxW1qENGh
	 cI06ez9dMZ/pjGKzHeITDtj8uE0XrFPMYIau8ciPa80dT0zFPfPZe6NaLt9e8TxwlNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497541;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=qPuxgWznnRzMOe59EHeqx2VXwGpDOq+25VhvaH7eV2U=;
	b=ty71tV3dshAzOHABW1cHffpu+OjMFglHUyMGJrkYZFJPVgdd76yWCvX/ri5xUG1hS4uF
	 hQWlFxgAvp0dgQ98VSkaV8KOXtoi2d73GfTrAtI8gB7mFcoQroap/fmHwa39xnAqhlZDi
	 MVZOeQQQ7NK4Yz8T8n/i81stPhEMG/VILgxRNx2fkuaOJGtRvNHxCFygw/DznUaG6YXYQ
	 7+85PBaBQZuI+skEFdVvz80szuegc8TVlFILKP41f2exMFSttlvx9Jbphtm2TTvo/659F
	 IacDc5yg9bSM2bPz/B3T+SkNIssedZZYrT7MgGpfyWLF3tjC39w4cgWzXqIKk0PpdTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=cWVcvTse;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB952606A33C
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 08:52:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB952606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=cWVcvTse
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-48e47347279so320829f8f.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 00:52:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797497538; x=1798102338; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qPuxgWznnRzMOe59EHeqx2VXwGpDOq+25VhvaH7eV2U=;
        b=cWVcvTsecMXZ1kBU+ST9WucBfQswLI8NW99bhinq6I/4kNHkM+zAuMTsSIuOgMkD2C
         e6zud6nVd0Z+eMcr5qs0rrNQhrfWDl+fXpOVtqWZ1szkUaN+400T8JCqCz0uyeamkOtN
         P8AbiztxVcf9nXpixFlUJXHT9vnt0mtAviKtGWUKwyS5CcB/1SoDgSDhe1mkk5j7tGIA
         aN4H5mQQBxKm/+KKaQTrAH1A0fTFTS3pfTmrrZELlFlLn4GjoCjgj7TJCZdIRP3vqQSm
         yWo+gw0lE01lMjKcYQQmiV0vMTwl+hRUoozJ3IreYl91LtHU1CTh9U9y/CeD/oiQzXPq
         0bjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797497538; x=1798102338;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qPuxgWznnRzMOe59EHeqx2VXwGpDOq+25VhvaH7eV2U=;
        b=KBvqz0il3FHaYzLFefvbgDbBBmf38sNqnTjOYs2s3t25CjncJ3JTcI8/0JcsT4wbL8
         khp7lWG46ekwP0AaLpTt93QTyfHZh7xuE65HUc7jw7o8W3PjllvfMOhmFfwfDnbe4kcs
         NhRBh8mzafM/bWAX5bWHdEJdlHTwiqGXzkkVZmaqPyX/CMkcE7SKDjW0pw1ftmhhH0UK
         SPU8JsF3bcZ1mmqfcUVn0ws1NeG8iEQTuq5De2SkQ4CLGGQVhrX6MoYmciG87cA7wLpc
         fU6hvQVnlqS12Ont44Dy6pP2Chxnftg5/SWRWjxosOTT8vKO13uWckZ8bChAS4RhAS5H
         o7eA==
X-Forwarded-Encrypted: i=1; AL+hErFwZz6iB59KYtBjiyyAdX3D3iuWMir03eQJhDh5pr1hX8dDJmP0HNBeSE4/AulFDgMoYAU7jX0=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1octO9kuqh01TYhkvj8cDV4PEXaSAnlv5a7Ut/zgiaNMqLLb1
	Ir6p5W4NuvoKpM1I439G79Jz854NssEQy3ash9nstA/GoOfMkKlbEWKWVta0CAjbhcg=
X-Gm-Gg: AZFdTZd5l/tb2L06QMe+/B7dfumUK6pQwN/rEFBEunx2DfD7wogdxDRB+ZaHiGtxneV
	eXVq4o4lcyVp4lO40xhChrsLgMsPnOs1zAaIjHD1VULNZMYfZG4AOxA17ALbu5ebWGpqpVLnUn0
	nGu2ALcfPVniZbi+i9+WywanrasUKDeGyVMxYPhlzzn7TEYOzFuJKXyaFDikbTEytnepr/m9hJZ
	f0xyKob8LBJGZMl/E2fTPGw1dVj2uGm1qJMW4pCki2d3DGR9Tbstl7nw6cSn2z8D5tEo8SVaTqB
	p1QiF8/mC4ErfzUSvekqoXMlDRbH6j2TrexHWpufe1rj4NzmhEfN51Oh15N2kCi/FjqsA2VmNdY
	+C5bwaFXHw1vKC8DaXrBXFWlQvOSiCiLOjOdSutKT3Xy43ibr/HT0378Qc3NLfy9CkWnvjfnQeg
	W1Yy6hbNWoRUw7btAZ6m8HR0Qbc1H8TPU8qVkkNq+it+M5mtjIBD2DqwbMP6N00eEgsV0/lWt0g
	3nWFbLUDBAP7DYlmQpdExsZYpGkp067768UUfxh2CZSqkmfWQacEzo8U8qtcjk1jT67c7QD5zkK
	5BCCgXmnMty4rig0ReXRw5ohjNB2zMnokOae2+dE41BTGwLeSbdbLktY5VQcrPgrG3930Q==
X-Received: by 2002:a05:6000:40cc:b0:4a6:4687:2cec with SMTP id ffacd0b85a97d-4ec1a883baemr2157057f8f.5.1797497537741;
        Thu, 17 Dec 2026 00:52:17 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm11103458f8f.58.2026.12.17.00.52.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:52:17 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>, Neil Armstrong
 <neil.armstrong@linaro.org>, Stephen Boyd <sboyd@kernel.org>, Brian Masney
 <bmasney+clk@redhat.com>, Kevin Hilman <khilman@baylibre.com>, Martin
 Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, Igor Velkov <iav@iav.lv>
Subject: Re: [PATCH] clk: meson: g12a: restore the CPU clocks after a
 firmware suspend
In-Reply-To: <20261217-b4-g12a-cpu-clk-resume-v1-1-6a48319e3514@iav.lv>
References: <20261217-b4-g12a-cpu-clk-resume-v1-1-6a48319e3514@iav.lv>
Date: Thu, 17 Dec 2026 09:52:16 +0100
Message-ID: <1jtskc2ssf.fsf@starbuckisacylon.baylibre.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On jeu. 17 d=C3=A9c. 2026 at 06:13, Igor Velkov via B4 Relay <devnull+iav.i=
av.lv@kernel.org> wrote:

> From: Igor Velkov <iav@iav.lv>
>
> After PSCI SYSTEM_SUSPEND the firmware leaves the CPU clocks in a state
> CCF does not know about. On SM1 (ODROID-HC4) cpu_clk_dyn0_sel ends up
> on the xtal (HHI_SYS_CPU_CLK_CNTL0 0x80000801 -> 0x80000800 across a
> suspend entered at 2.1 GHz), and after a suspend entered at 1 GHz
> sys_pll is disabled and in reset (HHI_SYS_PLL_CNTL0 0xd80104af ->
> 0x280104af). The 1 GHz OPP then runs from the 24 MHz xtal (a 3.46 s
> busy loop takes 163.9 s), and the first switch above 1 GHz moves the
> CPU to the stopped PLL and hangs: sys_pll_dco is CLK_IS_CRITICAL, so
> CCF never calls its enable op again, and meson_clk_pll_set_rate() does
> not start a disabled PLL.
>
> Save the CPU clock and PLL control registers on suspend and restore
> them after a firmware resume: both dyn channels and the dyn mux when
> any of them differs, each channel while it is not selected; then, if
> needed, the PLL with the CPU on the dyn path; then the final mux,
> unless the PLL failed to lock. Before the first write and after each
> mux write, the hook polls the read-only state bits (31, 30, 28 per the
> S905X3 and S922X datasheets) for up to 1 ms; on timeout it warns and
> waits 100 us more.
>
> The cluster with the boot CPU is handled in syscore hooks, before the
> secondary CPUs come up. The G12B A73 cluster is handled in the noirq
> callbacks of the clock controller: its HHI_SYS_CPUB_CLK_CNTL reads 0
> once its CPUs are offline, and after a firmware suspend the CPU_ON that
> brings them back during resume sets 50 MHz and disables sys_pll, both
> outside the syscore window. If the A73 cluster is offline at suspend,
> 0 is saved and still read at resume, so only its sys_pll is restored.
>
> The hooks do nothing after a hibernation restore, which is not a
> firmware resume. struct syscore is not available in 6.18 and older.
>
> Fixes: ffae8475b90c ("clk: meson: g12a: add notifiers to handle cpu clock=
 change")
> Cc: stable@vger.kernel.org # 6.19.x
> Signed-off-by: Igor Velkov <iav@iav.lv>

Hi Igor,

Notifiers handling cpufreq sequences, or other form of DVFS, is causing
problems CCF and it is someting we'd like get rid off, not extend so
I'm not keen on taking a change like this one.

As I've explained here [1], I think best would be to use cpufreq-dt
instanciated through an aux device. That would maintain DT stability
while removing the needs for notifiers.

I'll eventually get around to do it unless someone else beats me to it.
Let me know if you'd like work on this.

Once it is done, we'll see what is the best way to handle the FW changes.
Having both the SCP and Linux poking the same registers is certainly
not ideal.

> ---
> Tested on Armbian's 7.4-rc6 meson64 kernel; its patches do not touch
> drivers/clk/meson, but add the 2016 and 2100 MHz OPPs on SM1.
>  - HC4 (SM1): 20 suspend-to-RAM cycles, two entered at each OPP from
>    1 to 2.1 GHz, each followed by an OPP switch.
>  - N2 (G12B): 25 at 1 GHz followed by a switch to the top OPP; 16, two
>    entered at each OPP, each followed by an OPP switch; 4 with the A73
>    cluster offline, 3 of them followed by bringing it back and raising
>    it to the top OPP.
> After every resume the PLLs were locked and a busy loop ran at the
> speed of the selected OPP. G12A is not tested.
> ---
>  drivers/clk/meson/g12a.c | 199 +++++++++++++++++++++++++++++++++++++++++=
+++++-
>  1 file changed, 197 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/clk/meson/g12a.c b/drivers/clk/meson/g12a.c
> index beed610e4a82..0e3c01e96cec 100644
> --- a/drivers/clk/meson/g12a.c
> +++ b/drivers/clk/meson/g12a.c
> @@ -12,10 +12,13 @@
>=20=20
>  #include <linux/clk-provider.h>
>  #include <linux/init.h>
> +#include <linux/iopoll.h>
>  #include <linux/of.h>
>  #include <linux/platform_device.h>
>  #include <linux/clk.h>
>  #include <linux/module.h>
> +#include <linux/suspend.h>
> +#include <linux/syscore_ops.h>
>=20=20
>  #include "clk-mpll.h"
>  #include "clk-pll.h"
> @@ -1755,9 +1758,13 @@ static struct g12a_cpu_clk_dyn_nb_data g12b_cpub_c=
lk_dyn0_nb_data =3D {
>=20=20
>  struct g12a_sys_pll_nb_data {
>  	struct notifier_block nb;
> +	struct syscore syscore;
>  	struct clk_hw *sys_pll;
> +	struct clk_hw *sys_pll_dco;
>  	struct clk_hw *cpu_clk;
>  	struct clk_hw *cpu_clk_dyn;
> +	u32 saved_cpu_cntl;
> +	u32 saved_pll_cntl;
>  };
>=20=20
>  static int g12a_sys_pll_notifier_cb(struct notifier_block *nb,
> @@ -1820,8 +1827,187 @@ static int g12a_sys_pll_notifier_cb(struct notifi=
er_block *nb,
>  	}
>  }
>=20=20
> +/* Fields of the CPU clock control register, the same for both clusters =
*/
> +#define G12A_CPU_CLK_DYN0_EN	BIT(26)
> +#define G12A_CPU_CLK_DYN0	(BIT(26) | GENMASK(9, 4) | GENMASK(2, 0))
> +#define G12A_CPU_CLK_DYN1	(GENMASK(25, 20) | GENMASK(18, 16))
> +#define G12A_CPU_CLK_DYN_SEL	BIT(10)
> +#define G12A_CPU_CLK_SEL	BIT(11)
> +#define G12A_CPU_CLK_MUXES	(G12A_CPU_CLK_SEL | G12A_CPU_CLK_DYN_SEL)
> +/* Read-only: bits 31:30 report the inputs in use, bit 28 a switch in pr=
ogress */
> +#define G12A_CPU_CLK_STATE_SHIFT	20
> +#define G12A_CPU_CLK_SWITCHING	BIT(28)
> +
> +static bool g12a_cpu_clk_switched(u32 val)
> +{
> +	return !(val & G12A_CPU_CLK_SWITCHING) &&
> +	       (val >> G12A_CPU_CLK_STATE_SHIFT & G12A_CPU_CLK_MUXES) =3D=3D
> +	       (val & G12A_CPU_CLK_MUXES);
> +}
> +
> +/* Count the timeout in delays: syscore order does not guarantee timekee=
ping */
> +static void g12a_cpu_clk_wait(struct regmap *map, unsigned int reg)
> +{
> +	unsigned int val =3D 0;
> +	int ret, err;
> +
> +	ret =3D read_poll_timeout_atomic(regmap_read, err,
> +				       err || g12a_cpu_clk_switched(val),
> +				       1, 1000, false, map, reg, &val);
> +	if (ret || err) {
> +		pr_warn("cpu clock muxes report no switch: reg %#x =3D %#x\n", reg, va=
l);
> +		udelay(100);
> +	}
> +}
> +
> +static int g12a_cpu_clk_suspend(void *data)
> +{
> +	struct g12a_sys_pll_nb_data *nb_data =3D data;
> +	struct clk_regmap *cpu =3D to_clk_regmap(nb_data->cpu_clk);
> +	struct clk_regmap *pll =3D to_clk_regmap(nb_data->sys_pll);
> +	int ret;
> +
> +	ret =3D regmap_read(cpu->map, clk_get_regmap_mux_data(cpu)->offset,
> +			  &nb_data->saved_cpu_cntl);
> +	if (ret)
> +		return ret;
> +
> +	return regmap_read(pll->map, clk_get_regmap_div_data(pll)->offset,
> +			   &nb_data->saved_pll_cntl);
> +}
> +
> +static void g12a_cpu_clk_dyn_restore(struct regmap *map, unsigned int re=
g,
> +				     u32 mask, u32 val)
> +{
> +	/* Set the dyn enable bit first, as meson_clk_cpu_dyndiv_ops does */
> +	regmap_set_bits(map, reg, mask & G12A_CPU_CLK_DYN0_EN);
> +	regmap_update_bits(map, reg, mask, val);
> +}
> +
> +static void g12a_cpu_clk_resume(void *data)
> +{
> +	struct g12a_sys_pll_nb_data *nb_data =3D data;
> +	struct clk_regmap *cpu =3D to_clk_regmap(nb_data->cpu_clk);
> +	struct clk_regmap *dco =3D to_clk_regmap(nb_data->sys_pll_dco);
> +	struct clk_regmap_div_data *od =3D
> +		clk_get_regmap_div_data(to_clk_regmap(nb_data->sys_pll));
> +	struct meson_clk_pll_data *pll =3D dco->data;
> +	unsigned int reg =3D clk_get_regmap_mux_data(cpu)->offset;
> +	u32 pll_mask =3D SETPMASK(pll->m.width, pll->m.shift) |
> +		       SETPMASK(pll->n.width, pll->n.shift) |
> +		       clk_div_mask(od->width) << od->shift;
> +	u32 saved =3D nb_data->saved_cpu_cntl;
> +	u32 idle =3D G12A_CPU_CLK_DYN1, busy =3D G12A_CPU_CLK_DYN0;
> +	unsigned int val;
> +
> +	/* Only the suspend firmware reprograms the CPU clocks */
> +	if (!pm_resume_via_firmware())
> +		return;
> +
> +	g12a_cpu_clk_wait(cpu->map, reg);
> +	regmap_read(cpu->map, reg, &val);
> +	if (val & G12A_CPU_CLK_DYN_SEL)
> +		swap(idle, busy);
> +
> +	/* Reprogram a dyn channel only while cpu_clk_dyn does not select it */
> +	if ((val ^ saved) & (idle | busy | G12A_CPU_CLK_DYN_SEL)) {
> +		g12a_cpu_clk_dyn_restore(cpu->map, reg, idle, saved);
> +		regmap_update_bits(cpu->map, reg, G12A_CPU_CLK_DYN_SEL, ~val);
> +		g12a_cpu_clk_wait(cpu->map, reg);
> +
> +		g12a_cpu_clk_dyn_restore(cpu->map, reg, busy, saved);
> +		regmap_update_bits(cpu->map, reg, G12A_CPU_CLK_DYN_SEL, saved);
> +		g12a_cpu_clk_wait(cpu->map, reg);
> +	}
> +
> +	regmap_read(dco->map, od->offset, &val);
> +	if ((val ^ nb_data->saved_pll_cntl) & pll_mask ||
> +	    !clk_hw_is_enabled(&dco->hw)) {
> +		/* The CPU runs from the dyn path until the PLL locks */
> +		regmap_clear_bits(cpu->map, reg, G12A_CPU_CLK_SEL);
> +		g12a_cpu_clk_wait(cpu->map, reg);
> +
> +		meson_clk_pll_ops.disable(&dco->hw);
> +		regmap_update_bits(dco->map, od->offset, pll_mask,
> +				   nb_data->saved_pll_cntl);
> +		if (meson_clk_pll_ops.enable(&dco->hw)) {
> +			pr_err("%s: no lock after resume, CPU left on %s\n",
> +			       clk_hw_get_name(&dco->hw),
> +			       clk_hw_get_name(nb_data->cpu_clk_dyn));
> +			return;
> +		}
> +	}
> +
> +	regmap_update_bits(cpu->map, reg, G12A_CPU_CLK_SEL, saved);
> +	g12a_cpu_clk_wait(cpu->map, reg);
> +}
> +
> +static const struct syscore_ops g12a_cpu_clk_syscore_ops =3D {
> +	.suspend =3D g12a_cpu_clk_suspend,
> +	.resume =3D g12a_cpu_clk_resume,
> +};
> +
> +static void g12a_cpu_clk_unregister_syscore(void *data)
> +{
> +	unregister_syscore(data);
> +}
> +
> +static int g12a_cpu_clk_register_syscore(struct device *dev,
> +					 struct g12a_sys_pll_nb_data *nb_data)
> +{
> +	nb_data->syscore.ops =3D &g12a_cpu_clk_syscore_ops;
> +	nb_data->syscore.data =3D nb_data;
> +	register_syscore(&nb_data->syscore);
> +
> +	return devm_add_action_or_reset(dev, g12a_cpu_clk_unregister_syscore,
> +					&nb_data->syscore);
> +}
> +
> +/*
> + * The firmware stops the clock of a cluster without the boot CPU when i=
ts
> + * CPUs go offline, before the syscore hooks run, and programs its own o=
ne
> + * when they come back, after them. Handle that cluster while its CPUs r=
un.
> + */
> +static struct g12a_sys_pll_nb_data *g12a_cpu_clk_noirq_nb_data;
> +
> +static int g12a_clkc_suspend_noirq(struct device *dev)
> +{
> +	if (!g12a_cpu_clk_noirq_nb_data)
> +		return 0;
> +
> +	return g12a_cpu_clk_suspend(g12a_cpu_clk_noirq_nb_data);
> +}
> +
> +static int g12a_clkc_resume_noirq(struct device *dev)
> +{
> +	if (g12a_cpu_clk_noirq_nb_data)
> +		g12a_cpu_clk_resume(g12a_cpu_clk_noirq_nb_data);
> +
> +	return 0;
> +}
> +
> +static const struct dev_pm_ops g12a_clkc_pm_ops =3D {
> +	.suspend_noirq =3D g12a_clkc_suspend_noirq,
> +	.resume_noirq =3D g12a_clkc_resume_noirq,
> +};
> +
> +static void g12a_cpu_clk_unregister_noirq(void *data)
> +{
> +	g12a_cpu_clk_noirq_nb_data =3D NULL;
> +}
> +
> +static int g12a_cpu_clk_register_noirq(struct device *dev,
> +				       struct g12a_sys_pll_nb_data *nb_data)
> +{
> +	g12a_cpu_clk_noirq_nb_data =3D nb_data;
> +
> +	return devm_add_action_or_reset(dev, g12a_cpu_clk_unregister_noirq,
> +					NULL);
> +}
> +
>  static struct g12a_sys_pll_nb_data g12a_sys_pll_nb_data =3D {
>  	.sys_pll =3D &g12a_sys_pll.hw,
> +	.sys_pll_dco =3D &g12a_sys_pll_dco.hw,
>  	.cpu_clk =3D &g12a_cpu_clk.hw,
>  	.cpu_clk_dyn =3D &g12a_cpu_clk_dyn.hw,
>  	.nb.notifier_call =3D g12a_sys_pll_notifier_cb,
> @@ -1830,6 +2016,7 @@ static struct g12a_sys_pll_nb_data g12a_sys_pll_nb_=
data =3D {
>  /* G12B first CPU cluster uses sys1_pll */
>  static struct g12a_sys_pll_nb_data g12b_cpu_clk_sys1_pll_nb_data =3D {
>  	.sys_pll =3D &g12b_sys1_pll.hw,
> +	.sys_pll_dco =3D &g12b_sys1_pll_dco.hw,
>  	.cpu_clk =3D &g12b_cpu_clk.hw,
>  	.cpu_clk_dyn =3D &g12a_cpu_clk_dyn.hw,
>  	.nb.notifier_call =3D g12a_sys_pll_notifier_cb,
> @@ -1838,6 +2025,7 @@ static struct g12a_sys_pll_nb_data g12b_cpu_clk_sys=
1_pll_nb_data =3D {
>  /* G12B second CPU cluster uses sys_pll */
>  static struct g12a_sys_pll_nb_data g12b_cpub_clk_sys_pll_nb_data =3D {
>  	.sys_pll =3D &g12a_sys_pll.hw,
> +	.sys_pll_dco =3D &g12a_sys_pll_dco.hw,
>  	.cpu_clk =3D &g12b_cpub_clk.hw,
>  	.cpu_clk_dyn =3D &g12b_cpub_clk_dyn.hw,
>  	.nb.notifier_call =3D g12a_sys_pll_notifier_cb,
> @@ -5348,7 +5536,13 @@ static int g12b_dvfs_setup(struct platform_device =
*pdev)
>  		return ret;
>  	}
>=20=20
> -	return 0;
> +	ret =3D g12a_cpu_clk_register_syscore(dev,
> +					    &g12b_cpu_clk_sys1_pll_nb_data);
> +	if (ret)
> +		return ret;
> +
> +	return g12a_cpu_clk_register_noirq(dev,
> +					   &g12b_cpub_clk_sys_pll_nb_data);
>  }
>=20=20
>  static int g12a_dvfs_setup(struct platform_device *pdev)
> @@ -5380,7 +5574,7 @@ static int g12a_dvfs_setup(struct platform_device *=
pdev)
>  		return ret;
>  	}
>=20=20
> -	return 0;
> +	return g12a_cpu_clk_register_syscore(dev, &g12a_sys_pll_nb_data);
>  }
>=20=20
>  struct g12a_clkc_data {
> @@ -5465,6 +5659,7 @@ static struct platform_driver g12a_clkc_driver =3D {
>  	.driver		=3D {
>  		.name	=3D "g12a-clkc",
>  		.of_match_table =3D g12a_clkc_match_table,
> +		.pm	=3D pm_sleep_ptr(&g12a_clkc_pm_ops),
>  	},
>  };
>  module_platform_driver(g12a_clkc_driver);
>
> ---
> base-commit: a4b9f7723cd96be08908ebf3928efe5c3a835884
> change-id: 20261215-b4-g12a-cpu-clk-resume-cd4c5561a227
>
> Best regards,
> --=20
> Igor Velkov <iav@iav.lv>
>
>

--=20
Jerome
