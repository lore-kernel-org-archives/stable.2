Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797734272;
	b=4+dXFSTYWDSPB/Z1quFL6K4CRBBTi0RXyV6vjWYfe6xq5iwVk+toX21OwnzBrBUSewcL
	 7YMoBdk6IDuMzh9EeVdHAsx6ZbWOkvKtgAeU1kwF1iKII3BsizGxkbk3avKue6vdMt4/e
	 74OG9GYX149dNEyLorGupUseNfGR/2HPpYBFmeQlQ0Q3EUfbmN8UOwIEH8BCnFSO7A5wJ
	 WtRZNaJ4+JlW0F6mK9a/lD79k0qoy2+mW2jSwJy5mk7UL7i+Ida3XzfzSWNHNihllKWWv
	 ZU50untLnGfvwO2Ga+ryx4DwPrwIKMPpcdxm8iupR2y2UsjFmOwudvz6+PCzYCB+38w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797734272;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Mxa+iT9fQ9uoeUJOx/HPxjSTAdDHrAOVDF8LSEyjVsg=;
	b=BWcC+OC5A5L7PFaHdaQzF1vwelpOvB08WHLQ3P08fOuZfGztMTNZV/w+L9+8/yx5Tuo7
	 CfozfryPBx/xQ+omFs8VPBCovIUFkpjKqwwZSG/uVIJoZ7b3O90C/6TEM8NCqeIVjKjbv
	 xKC5acuV/0IEbfaQcTOQBT2p/fHoc23MEUsqjuLLRF2p6IdLlCoh0u2LTHlwF4g1ItDOI
	 wWjYLFC4d3HqaFIprMAfa5h3svBCwD4EUxhliDeoiNM1qtUzznSY8c1YRhJhIQHyvQO08
	 ask3p0ygKbdOMHpoXoPtRR7CVbzbpiEVdqQUjwW+ibqrrbCnXNgz93n+yoa+hLGlayw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aJ5USbi+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75436606A31A;
	Sun, 20 Dec 2026 02:37:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aJ5USbi+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797734272;
	b=PWsaAZ1b54OIGn+1JT0CcYOwipXb3EtuMLjgudM4BHDcMbjMNDfAkTQVmcajAfp4VlEB
	 6W9xzPsG16iOftkg5JJN+TlBzx5Z9azV+zyu2RHA09UDa8PbskUZA70AQ4OQTEVHaGu0K
	 t3cVgknEXA8UTKGuZrYxKHwJYQXbWfVIQJVXIiXtkGPXEVl7I0+z9y1SormuDLJYf4gjP
	 oIyUUxfXrmRxn4ek/13R3OeZ4HCUluoFa39GA6lHaV2JvhpQLg0gfkMwrOrL6XqG+1Vz9
	 QtykxhflQcLComzdLr14+llNg8zYTo7uD3BKF91/Inpe4RdbsPYRgEafXoRqR6W8c6Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797734272;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Mxa+iT9fQ9uoeUJOx/HPxjSTAdDHrAOVDF8LSEyjVsg=;
	b=pSGGTwhKQ+cjDx83r0AZ6TjYOljzbA4DFVjH+EvRnEb+W0DSkbVyLEeiQI6LEMhh1nEl
	 Z1qJPg/R/h028sTget3lYbvv38LcTjTbVw/5MTTiGDLA7V52eBZkNElELPb6xesIQstJ5
	 al++UW+HUheQBW01/B+jFJ/r1izCihwrIqW0tSBjNQm+AUxpi/tXUEBJTDJmEH5FhXbRO
	 dVmORZ6tmAqImY3akcob9BNQKruDHydFckhVu3r2VDoQgO4NvvLuZFGZKZH+PoGPdpdYI
	 M5nGXOqEZEGuPmEm5N5HKsyz++vDlSkHHWro3DR7uUeHyFrrsQPtTRYUm0837d0xabw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3CA961F000D9;
	Sun, 20 Dec 2026 02:37:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797734272;
	bh=Mxa+iT9fQ9uoeUJOx/HPxjSTAdDHrAOVDF8LSEyjVsg=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=aJ5USbi+fBdXvIcRN2EqjI+1yKrtsiY7+fW2TqYvCvVQ/1dJgP+lO0TfZpAo5H5YG
	 4fYdAFZiooGimfN6+yIdViSXOhmgdMfPVfqXXTMVjiTfT0GPWp5+ZpTFAq5VOzidEv
	 n5zD8CvBGUGyejjA7CXK/WXKUQiE9CJg+1V+37Zt0z6DAytNgfFdN1NhQu8+IklT5U
	 WqiKp15HKlmDrSnp7F0JFxp+7Fz9CriZlGQ7+17bwwuOYd1Hp0eBrpNlZhLhneIr8O
	 HQUf/V3gfhidOrnD3jf8Ra9j7301LflgRRfqaRQp75Z0lOjITSrpSvZKkEtxYB9WMT
	 JKDfHgxrtB/dQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 92F4E55AAD;
	Sun, 20 Dec 2026 02:37:50 +0000 (UTC)
From: Matt Place via B4 Relay <devnull+matt.d.place.gmail.com@kernel.org>
Date: Sat, 19 Dec 2026 21:37:02 -0500
Subject: [PATCH net] net: dsa: qca: ar9331: write MDIO_CTRL lower half
 first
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
Message-Id: <20261219-ar9331-mdio-ctrl-v1-1-e0de10fdace7@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MWwrCMBAF0K0M97sDTlIkzVbEjz4mOqCpTIoIp
 XsveBZwdjR104ZMO1y/1mytyCQdYX6O9aFsCzIhXMJVggw8+hCj8HuxlefNX5xKTKmX0utU0BE
 +rsV+//KGqhvux3ECX7E6umcAAAA=
X-Change-ID: 20261219-ar9331-mdio-ctrl-8f38841f4ebf
To: Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 netdev@vger.kernel.org
Cc: Oleksij Rempel <o.rempel@pengutronix.de>, 
 Florian Fainelli <f.fainelli@gmail.com>, stable@vger.kernel.org, 
 Matt Place <matt.d.place@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797734270; l=6793;
 i=matt.d.place@gmail.com; s=20261219; h=from:subject:message-id;
 bh=t6iCQbq0xPi+CoN55zk//V2ttqw3UBO5b6+E3wzKxGc=;
 b=cigfQG0eo5nFFNiK5Xk1uCL7PtnevjQZK8Tmn7o897FjlDKSnyv+2FXDmdKADEekmzfidUFZr
 cZ3+4qD7v2zDqwU7n8sZuTrB9n2Vn3lgaPZdIv53FnfCjezx8uQfwjm
X-Developer-Key: i=matt.d.place@gmail.com; a=ed25519;
 pk=bTvDh5s6bkrWEIucLVVoXdrR7cFHVKF9WTnYkD1x5LU=
X-Endpoint-Received: by B4 Relay for matt.d.place@gmail.com/20261219 with
 auth_id=1935
X-Original-From: Matt Place <matt.d.place@gmail.com>
Reply-To: matt.d.place@gmail.com
Content-Transfer-Encoding: 7bit

From: Matt Place <matt.d.place@gmail.com>

Commit d1a58c013a58 ("net: dsa: qca: ar9331: reorder MDIO write
sequence") made ar9331_mdio_write() write the upper 16 bits of every
32-bit register before the lower 16 bits. That is right for registers
with the trigger bit in the lower half, such as the forwarding database
ones it was written for.

AR9331_SW_REG_MDIO_CTRL is the opposite: its trigger,
AR9331_SW_MDIO_CTRL_BUSY (bit 31), is in the upper half and the PHY
data is in the lower half. Writing the upper half first starts the PHY
access before the lower half is written. When a PHY read completes
before the lower half arrives, that write (zeros, for a read)
overwrites the result. MDIO_CTRL then reads back with BUSY clear, the
address fields intact and the data field 0, and no error is reported.
For BMSR, ar9331_sw_mbus_read() returns 0x10000 (the data mask also
covers the low bit of the register number), genphy_update_link() sees
no link, and phylib logs "Link is Down", then "Link is Up" on the next
poll about one second later.

By inspection, a PHY write has the same window, as the access can
start before its data is written. That has not been observed.

Write the lower half of MDIO_CTRL first, as before d1a58c013a58, and
keep the order of all other registers. ar9331_mdio_write() only sees
the offset in the regmap page window, and offset 0x98 is MDIO_CTRL
only in page 0; in pages 0x100 to 0x102 it is a MIB counter. The
driver only reads those counters, so the page check is defensive, but
it limits the exception to the one register. Track the page last
written for it.

The issue was observed on a device in real use: a Logitech Harmony
Pro 2400 hub (AR9331 SoC, ag71xx, built-in switch PHYs polled by the
Generic PHY driver) running 6.18.65 with out-of-tree board support
(none of it touching ar9331.c) lost the link of its only connected
port for about one second at irregular intervals. The cause was then
found by code inspection with an AI assistant (see below).

It was validated on that device in three ways:

- Unmodified kernel: 3 link drops in 24 minutes.
- With an out-of-tree test PHY driver that counts and repeats BMSR
  reads that have no capability bit set: 46 such reads in 82 minutes,
  logged as 0x10000, and no link drop.
- With a modified ar9331.c in which the write order and a udelay()
  between the two half-writes can be set at runtime. The delay was
  applied to reads of PHYs 1-4 (no link) and not to PHY 0, which has
  the link and makes about 1 in 9 of the BMSR reads. BMSR reads, and
  those with a data field of 0:

    order        delay     reads  empty
    upper first  none       1062      3
    upper first  5 us        531      1
    upper first  20 us       525    466
    upper first  200 us     1053    937
    lower first  none       1584      0
    lower first  200 us     1053      0
    lower first  2000 us     531      0

  From 20 us up, the number of non-empty reads matches the number of
  PHY 0 reads, so every delayed read was empty. A raw MDIO_CTRL value
  of an empty read: 0x48410000.

Testing on the same device: on 6.18.65 with this patch and the
Generic PHY driver, no link drop in 90 minutes. ar9331.c in 6.18.65
differs from mainline in one unrelated line.

On net (7.4.0-rc7, booted from RAM with a minimal initramfs, all
switch drivers built in): this patch alone ran 85 minutes with no link
drop. The delay build, ported to net (four PHYs polled there, delay on
PHYs 1-3, PHY 0 making 1 in 7 of the BMSR reads), behaved the same
way: with the upper half first, 174 of 203 reads were empty at 20 us
and 264 of 308 at 200 us, the rest matching the number of PHY 0 reads;
with the lower half first, no empty read with no delay or with 200 us
or 2000 us. Without a delay no empty read occurred on net in a 2 minute
run (0 of 819), so the failure on an unmodified kernel was only
observed on 6.18.65. No selftests were run.

An AI coding assistant (Claude Code with Claude Opus 5.5) was used for
this work: it found the cause from the symptom and the code, wrote the
change, the test code and the first version of this changelog, and
ran the tests on my device over SSH. I reported the symptom, ruled
out the cabling and network hardware, and reviewed the change, the
results and this text.

Fixes: d1a58c013a58 ("net: dsa: qca: ar9331: reorder MDIO write sequence")
Cc: stable@vger.kernel.org
Signed-off-by: Matt Place <matt.d.place@gmail.com>
---
A revert of d1a58c013a58 would also fix this, since no register the
driver writes today has its trigger in the lower half. This patch
keeps the order that commit introduced for the registers it was meant
for.

The patch builds without new warnings with W=1 (gcc, clang), sparse
and kernel-doc on x86_64, i386 and MIPS.

The delay build and the test PHY driver are test code only:
https://gist.github.com/SlyBlueFox/6f4b7ce8aed91a9ae89cf63baae2857f
With the delay build, "echo 0 > exp_lower_first; echo 200 >
exp_read_delay_us" under /sys/module/ar9331/parameters/ makes every
delayed read (all PHYs but PHY 0) return 0 in the data field.

AR9331_SW_MDIO_CTRL_DATA_M being one bit too wide is not part of the
bug; a cleanup for net-next will follow separately.
---
 drivers/net/dsa/qca/ar9331.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/drivers/net/dsa/qca/ar9331.c b/drivers/net/dsa/qca/ar9331.c
index 0222cba5b..ddaef3b77 100644
--- a/drivers/net/dsa/qca/ar9331.c
+++ b/drivers/net/dsa/qca/ar9331.c
@@ -236,6 +236,8 @@ struct ar9331_sw_port {
 };
 
 struct ar9331_sw_priv {
+	/* last value written to AR9331_SW_REG_PAGE, under sbus->mdio_lock */
+	u32 page;
 	struct device *dev;
 	struct dsa_switch ds;
 	struct dsa_switch_ops ops;
@@ -908,6 +910,28 @@ static int ar9331_mdio_write(void *ctx, u32 reg, u32 val)
 		if (ret < 0)
 			goto error;
 
+		priv->page = val;
+		mutex_unlock(&sbus->mdio_lock);
+
+		return 0;
+	}
+
+	/* Unlike the registers described below, MDIO_CTRL (offset 0x98 of
+	 * page 0) has its trigger bit, BUSY, in the upper half. Write its
+	 * lower half first, or the PHY access starts before the lower half is
+	 * written and a read result is overwritten by it.
+	 */
+	if (priv->page == 0 && reg == AR9331_SW_REG_MDIO_CTRL) {
+		ret = __ar9331_mdio_write(sbus, AR9331_SW_MDIO_PHY_MODE_REG,
+					  reg, val);
+		if (ret < 0)
+			goto error;
+
+		ret = __ar9331_mdio_write(sbus, AR9331_SW_MDIO_PHY_MODE_REG,
+					  reg + 2, val >> 16);
+		if (ret < 0)
+			goto error;
+
 		mutex_unlock(&sbus->mdio_lock);
 
 		return 0;

---
base-commit: f9586e5537ad77b981cc3d4647fe3de68c49c69c
change-id: 20261219-ar9331-mdio-ctrl-8f38841f4ebf

Best regards,
-- 
Matt Place <matt.d.place@gmail.com>


