Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796947211;
	b=BNvlfKS6r5hhsLO4hRYKLl++76Vm5G6oZf0228kPAq2CjVP2opmA53/8Bmg8I0OsLQTA
	 aKttU4jnOFiSGF2I9NmdpzwjJmdZ0Q+NOBT+qJ5MUX4HUShyISyCBYF1GRCrxna2SverM
	 n3IIMnK1xSUw9Cg7NKvXrC6FfjpwOu24vURbeMzsrLZ/7pXzq3x9tlHZc5UUQutLfgP3C
	 bqhzrNVldYxrZ93Fg5iRnErUnF/fK2CRKu2wTbv8WPEVehOssZX4ptklU7idZthAIdMHD
	 zJGdcQ3QDfWD1dxSO6N1rFzmuzQkvdj8i90W5u2/5UbKM4ljj0GS66iX32OVFkw6eWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796947211;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hnm9Lt9PB36BF17JDGwq27PLY/EgnfI7p/nhd/AaPfY=;
	b=LPARIHXyDXzm7C8sT37gZJyfW6ukhYHGeAvJoOQnPadDRdFEcH8PSiS6zXIn4crFVwwr
	 tJQH3Hfa2ZPVpMTFWb3fDiejV3paN/5LX400gi6TZSCrdzZMrAhfgwXx7hS1RpH70W8nk
	 mbmVK8Ipz4TqixaaVbLNskADEyyvHVPTe/SCfEfAyQcytvwwsomwh2kIUFCQGlHnJXXPX
	 B0NqNPBL8ZwWtFcdh1CBxJ7zCy78sAAqzaVRIApEb/fdIzu2d7Zm/6DCIdZrXe6Mid3HE
	 Z83ZQ13EvdT2M3lq3NYKpToCfk0UvopYD0xxv5uaT+NnVz+nphhirEHV2cmjaIHDmBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=boYzStMH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 501B6606A329;
	Fri, 11 Dec 2026 00:00:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=boYzStMH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796947210;
	b=cdUyFiEAD6YjNU09t8rZHqAfDcqryaxurwYwmaVlMUkT0G7VKKslo3f6f4KTREcMy9ML
	 1IsYnPT8lFdxcU6uYKGUXO6fQnlzpbc2fQCc82ePOuAxn8lPi223laDOHiIqHogR4k7xf
	 8a9nN86L6U1i8PLyZDhdFFnHHfYwuB3ybQ+6RSh9o/DmV/jmF05ma/1Ubs6WGXhCfmaVI
	 YNkGaNtNXDhQ5OM7lb9W4kxBW7bT3onIHvLUziXrsjkN/DPJGLjz/mZG6hzqHKahdQcx2
	 VBuT0Uu/dPw8l5r/hfK6JznRX30O3kH0Frn3Dc//BdLWpHOb4BDvExbXvhensAUXnXA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796947210;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=hnm9Lt9PB36BF17JDGwq27PLY/EgnfI7p/nhd/AaPfY=;
	b=AUMDlBdXoQq5ahzFb9AEkHiRhGPjH4vj7Mo4Kt1RK+HbtR9KMlk77wrj2wE2g7Fw6gx4
	 NMEzlue8qlkSNIcK3KOQ+FLU+qNqrhjuXbBfayIDtcIBMu1BKoK9jc4MIKF3Q6sArz7q2
	 tHfcBGB/8RAlySE9zQMvdJNpDKzrpBdYEHdZx4Hzrv20ANJcwS/sNWOvvDP0XC3H3SUMG
	 EROKGpZ10B/ZlFGqh7ACh8KlMySbasnhOTlJtF+qKiFfXSYCUY1hNgfDoB+ocw1lS9wLB
	 oSK2147B8EKvHTHIhrZEMMyz6JEa0uFk2NmWNaHEVTOeEt6bKv3JTERgwPT+HzTVlNA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 34BDC1F0092B;
	Fri, 11 Dec 2026 00:00:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796947210;
	bh=hnm9Lt9PB36BF17JDGwq27PLY/EgnfI7p/nhd/AaPfY=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=boYzStMHppqk3VRqDfvJfwqmYKKXuuUFagFSv0BNZK9Cs0MatHR2b+RbUn+/gelUx
	 b7m8/+IMeCxtcMHIwq7h34rNz0heSV2OnhKPNfGgBY7s/EfMMD5BO/WzLiBxRgGD2v
	 wBNElQvqooQmPFM8kWSxRYrIq5GNX1pSVmzScaqt1KvX3d9qYAMx+/JPt7nYFu50Eh
	 /PspTM2yXLMjLimN2I0qazeaWmEhakfG8huEZhoLvnbw2UfgeZZ4c2qnxTFxLMKKG/
	 leVU7t2AHvjysH7dhr9cjOz/rJeQ7O5f9oh7Eu5Z8iGTS2JL56EvO1LRpkHXBdPy6p
	 bXqviFLE+rwJQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9EF4652363;
	Fri, 11 Dec 2026 00:00:09 +0000 (UTC)
From: Alexis Bouzigues via B4 Relay <devnull+BouziguesAlexis.JohnDeere.com@kernel.org>
Date: Thu, 10 Dec 2026 18:00:10 -0600
Subject: [PATCH] gpio: tegra186: Disable unhandled interrupts instead of
 warning forever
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
Message-Id: <20261210-tegra186-gpio-unhandled-irq-v1-1-7447c3c964d5@JohnDeere.com>
X-B4-Tracking: v=1; b=H4sIAAk9G2sC/x3MQQqDMBBG4avIrDvgBA22VyldqPkbByTaSSuCe
 HdDlx883kEZpsj0qA4ybJp1SQVyq2ic+hTBGorJ1c6Lk5q/iNZL5zmuuvAvlSjMCKz2YRn8gHZ
 s0N0bKofV8Nb9f3++zvMC8iJWX20AAAA=
To: Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>
Cc: Prathamesh Shete <pshete@nvidia.com>, linux-gpio@vger.kernel.org, 
 linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Alexis Bouzigues <BouziguesAlexis@JohnDeere.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796947209; l=3056;
 i=BouziguesAlexis@JohnDeere.com; s=20260527; h=from:subject:message-id;
 bh=n3GICX9B/PhBxhYIQo9FiJVkO5DS5yZelSVI/9DC8zU=;
 b=HALTVeWo4FeXjdAAvIx+DPd/dxrm+SiuxbdPK+Og2IEYjx4l1JVI0tuIk70NHFhrwHVPYlzl9
 JOMHnc/axqGDziKwHfV8nwnYmIPYj9Pu5IgMceWnc1yAW0WN4hKOMsT
X-Developer-Key: i=BouziguesAlexis@JohnDeere.com; a=ed25519;
 pk=5KJ7ArL00x5flpPhi9zRLC2p88V1rZXDQ5SXhpRvTDk=
X-Endpoint-Received: by B4 Relay for BouziguesAlexis@JohnDeere.com/20260527
 with auth_id=797
X-Original-From: Alexis Bouzigues <BouziguesAlexis@JohnDeere.com>
Reply-To: BouziguesAlexis@JohnDeere.com
Content-Transfer-Encoding: 7bit

From: Alexis Bouzigues <BouziguesAlexis@JohnDeere.com>

If a level interrupt's status is set but linux has not mapped it,
tegra186_gpio_irq currently prints warnings indefinitely and stalls the
core in hardirq context. This was encountered on an Orin, where
a ethernet phy interrupt left pending by the crashed kernel led to the
kdump kernel's makedumpfile userspace making almost no progress to collect
the dump.

Disable and clear such a pin from the handler, similar to what
pinctrl-amd does since commit 0cf9e48ff22e ("pinctrl: amd: Detect and mask
spurious interrupts"). The alternate option to mask all pins at probe is
more intrusive to pins not owned by linux. pinctrl-amd reverted that
approach in commit 65f6c7c91cb2 ("pinctrl: amd: Revert "pinctrl: amd:
disable and mask interrupts on probe"").

If a driver requests the interrupt later, it is enabled back.

Fixes: 5b2b135a87fc ("gpio: Add Tegra186 support")
Cc: stable@vger.kernel.org
Signed-off-by: Alexis Bouzigues <BouziguesAlexis@JohnDeere.com>
---
- Tested on Orin (6.12.y kernel) by crashing with the phy
  interrupt pending. Loading the ethernet driver afterwards worked,
  with the link up interrupt delivered.
- Compile tested on HEAD.
- Clearing all interrupt enables at probe was considered, but this
  is more intrusive in principle (see pinctrl-amd revert).
---
 drivers/gpio/gpio-tegra186.c | 23 +++++++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/drivers/gpio/gpio-tegra186.c b/drivers/gpio/gpio-tegra186.c
index 6ee18b150b5c..3e9e90881974 100644
--- a/drivers/gpio/gpio-tegra186.c
+++ b/drivers/gpio/gpio-tegra186.c
@@ -658,6 +658,25 @@ static const struct irq_chip tegra186_gpio_irq_chip = {
 	GPIOCHIP_IRQ_RESOURCE_HELPERS,
 };
 
+static void tegra186_gpio_disable_unhandled_irq(struct tegra_gpio *gpio,
+						unsigned int hwirq)
+{
+	void __iomem *base;
+	u32 value;
+
+	base = tegra186_gpio_get_base(gpio, hwirq);
+	if (WARN_ON(base == NULL))
+		return;
+
+	value = readl(base + TEGRA186_GPIO_ENABLE_CONFIG);
+	value &= ~TEGRA186_GPIO_ENABLE_CONFIG_INTERRUPT;
+	writel(value, base + TEGRA186_GPIO_ENABLE_CONFIG);
+	writel(1, base + TEGRA186_GPIO_INTERRUPT_CLEAR);
+
+	dev_warn_ratelimited(gpio->gpio.parent,
+			     "disabled unhandled interrupt, hwirq = %u\n", hwirq);
+}
+
 static void tegra186_gpio_irq(struct irq_desc *desc)
 {
 	struct tegra_gpio *gpio = irq_desc_get_handler_data(desc);
@@ -688,8 +707,8 @@ static void tegra186_gpio_irq(struct irq_desc *desc)
 		value = readl(base + TEGRA186_GPIO_INTERRUPT_STATUS(1));
 
 		for_each_set_bit(pin, &value, port->pins) {
-			int ret = generic_handle_domain_irq(domain, offset + pin);
-			WARN_RATELIMIT(ret, "hwirq = %d", offset + pin);
+			if (generic_handle_domain_irq(domain, offset + pin))
+				tegra186_gpio_disable_unhandled_irq(gpio, offset + pin);
 		}
 
 skip:

---
base-commit: 17e6e84b2d0a9fe8d44fb3bf491cfea0729ebc19
change-id: 20261210-tegra186-gpio-unhandled-irq-1b6be5c4e894

Best regards,
-- 
Alexis Bouzigues <BouziguesAlexis@JohnDeere.com>


