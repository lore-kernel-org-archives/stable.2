Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798519566;
	b=aFh01kE8N20G3FaWE5MluJDWP1CS4dKVSvtF0JLrnlc1QDIOhR6AsLcyzTtyUFlZC4V7
	 aYGVLy7xxGAZYIz5yCH2BzgNuYGB/xpGrcpdpQdiHaNdr88XdSnTOVDjFAdfGJ/LIotVX
	 UGMg81+kqR1kIKks90NDKdaqKF3BkVkDzkTokGAU2KJ6VrET1c9D30V/Q00FNmyqBeUTP
	 gDtLKnaVh8fjXURwmZHNvIh4HFtGDF3FF2p4COy+1QvfKQ5kxiZgRBjLi2706l51tx69G
	 DeGjOmn0HXqDvEq193N8Bi8b+2r0k4zj2HRUgUkHx5Hm6Gm8bu5xMMcJSUA3/Gkpc1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798519566;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=6BhNPkvlCnbcjoEQaWss1Gz7Fuh1ZNEk5fcMxH+OgkI=;
	b=qe2HLNs1eYR7n7mwW5zx0cgXAOXUZStA5lWEolAHAiiPkGDpgUbp2bxfFqtTlBGBcEgs
	 O8zL427pb+eYbiqqyuP+hiHDc4CnqYdYIdgH1ntSfFxCGFOPB3z2RcrcV7M1xUG7eCy7L
	 3aNLY+T6CULR3vlOUCUtrzK6hLhInKtqLzWuOO8IIWdHj4yRw4ISXza0sqEs39y0FAJX3
	 K6dyfEjhBARXNH+u2x77yhZNYt1PKZ9THylxC6NikWYTWA981WwWxKtJJKShFVnY/mV2f
	 vkIzGHhr5EUiZiiG9FRsk73Iv+MU5aHdD+6A9HzWsQDWgqD+9xkVFa8o6oMNZnmKW2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=FQd+vTgK;
	arc=none smtp.remote-ip=162.62.57.64
Received: from out162-62-57-64.mail.qq.com (out162-62-57-64.mail.qq.com [162.62.57.64])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BC2F606A330;
	Tue, 29 Dec 2026 04:46:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BC2F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=FQd+vTgK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798519560; bh=6BhNPkvlCnbcjoEQaWss1Gz7Fuh1ZNEk5fcMxH+OgkI=;
	h=From:To:Cc:Subject:Date;
	b=FQd+vTgKJfO8SYOKOky7+A7wpGdgbm+VquXKayEdGbWs6E3zpAc21kfoQ5qxAKEre
	 zmDY+zZ7IOPeJ6nOt5QSOec6QWw0Tp9codW09/dG4PgN1AwkLVibssml6kgw5ioMsD
	 w3oAIr/V/bjshsvusUpR2xURDMQ1wcoGNcClUP5Y=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id B772ECC8; Tue, 29 Dec 2026 12:45:55 +0800
X-QQ-mid: xmsmtpt1798519555t95k12urm
Message-ID: <tencent_DB4E17ABA2494814FE1B4DA565EDF4C5BD05@qq.com>
X-QQ-XMAILINFO: Mpk1SqVBRfAQWKdqFF6yk/XEsJgoBQjsFGM+eHWgNxp5s1YGhms9mhBTj13xaF
	 nqPmbiW1JohfJ5pJVazVZZWGiPEkELVKYa1Z/o92VLNsPEuTYvhGrA1LP9max5OW3MziJF5ydtiA
	 f3C8vBbqW6nMuHjpjaZacJl0j4t9V+ZkuCMUZZtXOJRIHxVmVQ9dfW2Td1BNJfX/BXN8Z7eLfLce
	 l+9TYxGdV+sde7RwQ7FwybmoForHinOeByNz7u827xoyTc03XO8dkSIkzquWLlAjThi0rIdVMymp
	 AKWUiql2l3jadcCF334ACqgf6oFMZaWO8Gppj1wRuP9w6P9ZzPrB1hvO6SQiygZDxiSCJK0owilx
	 C0HXDyZ5/Snvb4Znss/lTsH1vsk5Sdi+Ngbr/vQOH3XVlpX8NmLQeb1CuHTSVJlZflR0hC3mPtXb
	 Z/bM9wzjkFAyGb1zwhpwaCXzA9MR0xFnipKx/fNuZppuqqbCT4KIHMj425YDHUC4OBWhKL1dprsn
	 7QS4UHZEZd6ZDWMPlYgy1YvAH5d3RJTRTQRFwwU33jbCWXp2KSDhL1eSob5jdZ5ZI+yJxB2Tm5l1
	 NuhtaKLfhh0qj6xLe0wH4EW4twUui01HgqQe/T08FdZ46jC1DOVjeQl0CR/DZFUkda1f0x6fyfud
	 34S/4W0YVaCWPo0u/DeC7LS52mf9+mT/Jak3QOcCENDG7hSUQeUlrxw3Ae8zM9H1adEYhsNDYO1Z
	 gxOGiD46ddbQBUrgmxbj6xwSKTw0n6wCeEmKRtWC3zDp/ugLvZ0CHFfB8BY+/EB/JEZgMUkaOfFl
	 YOJTdsZ2S7ZDmaw6elix8d7KbjKv+NQxeGVh6b6wmN2v4zAxum0WVAs83zviF44JctvvG4VngQ1V
	 PPC490UezRkNgSjqQT0UBUY9nUP/vuzRMbyFmYwPBmFEK3B4Rd0bV0+ThxdFcKYLZRsuofOLLTq5
	 vstl3G2n3ISjPlmOH/ZNfxNrDHpNjWGZGRBNSBUpZtDbtSxik92OkeQCjZXLy7NFsdvCMEfnreHn
	 GYp0BupEJVLJLsVukjPbMScjQSMZvAzYcySsbb3iC+sXh82/NskecwOKkdP/Vx8FTt27AdHw==
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
From: Jingyi Sun <1045704958@qq.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>
Cc: Richard Cochran <richardcochran@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Jingyi Sun <1045704958@qq.com>
Subject: [PATCH iwl-net] igb: use div64_u64_rem() in 82580/i350/i354 PEROUT handling
Date: Tue, 29 Dec 2026 12:45:47 +0800
X-OQ-MSGID: <20261229044547.23932-1-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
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

In igb_ptp_feature_enable_82580() and igb_perout(), the periodic output
half-period `ns` (s64) is derived from user-supplied rq->perout.period
with only a lower-bound check (`ns < 8LL`). Both functions then pass `ns`
and `ns << 1` as the 32-bit u32 divisor argument of div_u64_rem():

	div_u64_rem(now, ns, &rem);
	...
	div_u64_rem(now, ns << 1, &rem);

Because div_u64_rem() truncates the divisor to u32, any period >= 2^32 ns
(~4.295 s) silently truncates `ns << 1`, and any period >= 2^33 ns
(~8.59 s) silently truncates `ns` as well. In particular:
- A period of 2^32 ns (4 s + 294967296 ns) sets `ns = 2^31`, truncating
  `ns << 1` to (u32)0 and triggering a divide-by-zero exception inside
  spin_lock_irqsave(&igb->tmreg_lock, flags).
- A period of 2^33 ns (8 s + 589934592 ns) sets `ns = 2^32`, truncating
  `ns` to (u32)0 and triggering a divide-by-zero exception on the first
  div_u64_rem() call.
- Common multi-second periods (e.g. 5 s or 10 s, well within the 40-bit
  ~18.3-minute SYSTIM range) compute incorrect remainders and break
  rising/falling edge synchronization.

Switch `rem` to u64 and use div64_u64_rem() with `(u64)ns << 1` in both
functions, matching drivers/net/ethernet/intel/ice/ice_ptp.c.

Discovered by a deterministic static analysis scan for 64-bit divisors
passed to div_u64()/div_u64_rem(), validated by code inspection and
compile-tested on x86_64, arm64, and 32-bit ARM. Not dynamically tested
on live 82580/i350/i354 hardware.

Fixes: 1819fc753aca ("igb: support PEROUT on 82580/i354/i350")
Cc: stable@vger.kernel.org
Signed-off-by: Jingyi Sun <1045704958@qq.com>
---
 drivers/net/ethernet/intel/igb/igb_main.c | 9 +++++----
 drivers/net/ethernet/intel/igb/igb_ptp.c  | 9 +++++----
 2 files changed, 10 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
index b2efa0a..667b8a6 100644
--- a/drivers/net/ethernet/intel/igb/igb_main.c
+++ b/drivers/net/ethernet/intel/igb/igb_main.c
@@ -37,6 +37,7 @@
 #include <linux/dca.h>
 #endif
 #include <linux/i2c.h>
+#include <linux/math64.h>
 #include "igb.h"
 
 enum queue_mode {
@@ -6954,8 +6955,8 @@ static void igb_perout(struct igb_adapter *adapter, int tsintr_tt)
 	    hw->mac.type == e1000_i354 ||
 	    hw->mac.type == e1000_i350) {
 		s64 ns = timespec64_to_ns(&adapter->perout[tsintr_tt].period);
-		u32 systiml, systimh, level_mask, level, rem;
-		u64 systim, now;
+		u32 systiml, systimh, level_mask, level;
+		u64 systim, now, rem;
 
 		/* read systim registers in sequence */
 		rd32(E1000_SYSTIMR);
@@ -6972,11 +6973,11 @@ static void igb_perout(struct igb_adapter *adapter, int tsintr_tt)
 			level = (rd32(E1000_CTRL_EXT) & level_mask) ? 1 : 0;
 		}
 
-		div_u64_rem(now, ns, &rem);
+		div64_u64_rem(now, ns, &rem);
 		systim = systim + (ns - rem);
 
 		/* synchronize pin level with rising/falling edges */
-		div_u64_rem(now, ns << 1, &rem);
+		div64_u64_rem(now, (u64)ns << 1, &rem);
 		if (rem < ns) {
 			/* first half of period */
 			if (level == 0) {
diff --git a/drivers/net/ethernet/intel/igb/igb_ptp.c b/drivers/net/ethernet/intel/igb/igb_ptp.c
index 638d824..ef499a3 100644
--- a/drivers/net/ethernet/intel/igb/igb_ptp.c
+++ b/drivers/net/ethernet/intel/igb/igb_ptp.c
@@ -3,6 +3,7 @@
 
 #include <linux/module.h>
 #include <linux/device.h>
+#include <linux/math64.h>
 #include <linux/pci.h>
 #include <linux/ptp_classify.h>
 
@@ -492,11 +493,11 @@ static int igb_ptp_feature_enable_82580(struct ptp_clock_info *ptp,
 	struct igb_adapter *igb =
 		container_of(ptp, struct igb_adapter, ptp_caps);
 	u32 tsauxc, tsim, tsauxc_mask, tsim_mask, trgttiml, trgttimh, systiml,
-		systimh, level_mask, level, rem;
+		systimh, level_mask, level;
 	struct e1000_hw *hw = &igb->hw;
 	struct timespec64 ts, start;
+	u64 systim, now, rem;
 	unsigned long flags;
-	u64 systim, now;
 	int pin = -1;
 	s64 ns;
 
@@ -594,11 +595,11 @@ static int igb_ptp_feature_enable_82580(struct ptp_clock_info *ptp,
 				level = (rd32(E1000_CTRL_EXT) & level_mask) ? 1 : 0;
 			}
 
-			div_u64_rem(now, ns, &rem);
+			div64_u64_rem(now, ns, &rem);
 			systim = systim + (ns - rem);
 
 			/* synchronize pin level with rising/falling edges */
-			div_u64_rem(now, ns << 1, &rem);
+			div64_u64_rem(now, (u64)ns << 1, &rem);
 			if (rem < ns) {
 				/* first half of period */
 				if (level == 0) {
-- 
2.43.0

