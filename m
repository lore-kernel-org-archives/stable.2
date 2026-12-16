Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426184;
	b=s+T3Lq2+e3KDYnERXpIVQCSxjpb9nGxpks1biwNPRRo1RBsMMjqMXNObO4JWlgvLq+Kr
	 nbU3QPeD/WiWOPm1tXC8OroEOogrPh2GT56gogpYLUMzK1wJSmn2d4XrKSyi8xuqk+EkB
	 eUSM07mOc1w+p69vUGaOeSAZ0JCsHdqJc17ZeyefMjweSIheJSi9gdQXLw9+aZhYU72Bc
	 gh0o4mbuhk4Pm8dSrlYnGwn47pxyTbEUxHBkY/t8kYhRG517ZomaDsKHS8jjAPBLQRGWj
	 xinQ8cWdEu61RLSaQR+YSN8loKuqPk8dc8B+Rv6D4sEIaaYPYtpda70U9Dca1aXHXoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426184;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=nzMK2wr/u8jeVDDgNi9oiz5/YE+03TvtLREHafKIamg=;
	b=bCk28tXlQEWAcNIKAtjXPbaEVJKEICe/L89PHsLILZCCahokRfzqPey8hnY/JABNNTHr
	 9rB+CKHdjJX2+VieJA6sAsa+jOoXvtcXz7ap0i+/qFRalpwujD0XhquJBhvYnc0ePVUy5
	 dwuCiPSgN77m0sq/RFCgcBhgPvmohhaKzs/toJvOG5b35iJ87oksEzix3XAlYERRDfY+9
	 350dSjkSkNxDu6DugHof3pUu6GHvV8Nw5LVZ3VAk992Ehyd+oH3JG8ohnsf+oFwyXFW/U
	 zMVO8TM3z2+KvEj9zevXdDc8ZPid1jU+8MUXjJq7pN2beLxXZz/vJ+nKBrxFW44152Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="bT40tm/X";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E0BD606A327
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 13:03:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bT40tm/X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF57A1F00936;
	Wed, 16 Dec 2026 13:03:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797426184;
	bh=nzMK2wr/u8jeVDDgNi9oiz5/YE+03TvtLREHafKIamg=;
	h=Subject:To:Cc:From:Date;
	b=bT40tm/XAsPdDrTUzmgdrFG4nlvtPwqXN4a2/3I5/SGbwd6Api+i8GUZpbvwR97yZ
	 dK0ZCYwLH9hc3oyHQNDRUsdDOBqt5r2dpUO1glyxaIkjinFQOnUl2cv3cysGW4Ly77
	 QvHw9m3zELuAfoQkVlVCDNW7Y4xee0M/sx7SdBvE=
Subject: FAILED: patch "[PATCH] pmdomain: rockchip: Manage the RK3576 GPU domain supply" failed to apply to 6.12-stable tree
To: leonard@lausen.nl,finley.xiao@rock-chips.com,sebastian.reichel@collabora.com,shawn.lin@rock-chips.com,ulfh@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 13:01:05 +0100
Message-ID: <2026121605-conflict-vantage-7d95@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x 8b2e3ed31c3de15e8049f533956f6588b93c6a3a
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121605-conflict-vantage-7d95@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 8b2e3ed31c3de15e8049f533956f6588b93c6a3a Mon Sep 17 00:00:00 2001
From: Leonard Lausen <leonard@lausen.nl>
Date: Mon, 19 Oct 2026 09:24:15 +0000
Subject: [PATCH] pmdomain: rockchip: Manage the RK3576 GPU domain supply

On the NanoPi M5, boot hangs during Panfrost initialization. Before this
fix, booting required blacklisting Panfrost on the kernel command line.
Loading Panfrost after boot reports a GPU power-domain acknowledgment
timeout:

  failed to get ack on domain 'gpu', val=0x113ff

Add regulator support to the RK3576 domain descriptors and mark the GPU
domain as regulator-dependent. This lets the existing Rockchip
power-domain regulator handling manage the GPU domain supply.

A corresponding domain-supply property is needed in the board DT.

The regulator-capable descriptors are based on the regulator support in
Jiaxing Hu's pending RK3576 NPU enablement series, without its NPU settle
delay changes.

Link: https://lore.kernel.org/all/20260924102135.92217-10-gahing@gahingwoo.com/
Fixes: cfee1b507758 ("pmdomain: rockchip: Add support for RK3576 SoC")
Cc: stable@vger.kernel.org # v6.15+
Signed-off-by: Leonard Lausen <leonard@lausen.nl>
Reviewed-by: Shawn Lin <shawn.lin@rock-chips.com>
Reviewed-by: Finley Xiao <finley.xiao@rock-chips.com>
Reviewed-by: Sebastian Reichel <sebastian.reichel@collabora.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>

diff --git a/drivers/pmdomain/rockchip/pm-domains.c b/drivers/pmdomain/rockchip/pm-domains.c
index 6eca21e0bb12..a8b993f37003 100644
--- a/drivers/pmdomain/rockchip/pm-domains.c
+++ b/drivers/pmdomain/rockchip/pm-domains.c
@@ -185,7 +185,7 @@ struct rockchip_pmu {
 	.need_regulator = regulator,			\
 }
 
-#define DOMAIN_M_O_R_G(_name, p_offset, pwr, status, m_offset, m_status, r_status, r_offset, req, idle, ack, g_mask, wakeup)	\
+#define DOMAIN_M_O_R_G(_name, p_offset, pwr, status, m_offset, m_status, r_status, r_offset, req, idle, ack, g_mask, wakeup, regulator)	\
 {							\
 	.name = _name,					\
 	.pwr_offset = p_offset,				\
@@ -202,6 +202,7 @@ struct rockchip_pmu {
 	.clk_ungate_mask = (g_mask),			\
 	.ack_mask = (ack),				\
 	.active_wakeup = wakeup,			\
+	.need_regulator = regulator,			\
 }
 
 #define DOMAIN_M_R(_name, pwr, status, req, idle, ack, wakeup, regulator)	\
@@ -259,7 +260,10 @@ struct rockchip_pmu {
 	DOMAIN_M_R(name, pwr, pwr, req, req, req, wakeup, regulator)
 
 #define DOMAIN_RK3576(name, p_offset, pwr, status, r_status, r_offset, req, idle, g_mask, wakeup)	\
-	DOMAIN_M_O_R_G(name, p_offset, pwr, status, 0, r_status, r_status, r_offset, req, idle, idle, g_mask, wakeup)
+	DOMAIN_M_O_R_G(name, p_offset, pwr, status, 0, r_status, r_status, r_offset, req, idle, idle, g_mask, wakeup, false)
+
+#define DOMAIN_RK3576_R(name, p_offset, pwr, status, r_status, r_offset, req, idle, g_mask, wakeup)	\
+	DOMAIN_M_O_R_G(name, p_offset, pwr, status, 0, r_status, r_status, r_offset, req, idle, idle, g_mask, wakeup, true)
 
 /*
  * Dynamic Memory Controller may need to coordinate with us -- see
@@ -1326,7 +1330,7 @@ static const struct rockchip_domain_info rk3576_pm_domains[] = {
 	[RK3576_PD_NPUTOP]	= DOMAIN_RK3576("nputop", 0x4, BIT(6),  0,      BIT(22), 0x0, 0x18,    0x18,    0x18,    false),
 	[RK3576_PD_NPU0]	= DOMAIN_RK3576("npu0",   0x4, BIT(7),  0,      BIT(23), 0x0, BIT(1),  BIT(1),  0x1a,    false),
 	[RK3576_PD_NPU1]	= DOMAIN_RK3576("npu1",   0x4, BIT(8),  0,      BIT(24), 0x0, BIT(2),  BIT(2),  0x1c,    false),
-	[RK3576_PD_GPU]		= DOMAIN_RK3576("gpu",    0x4, BIT(9),  0,      BIT(25), 0x0, BIT(0),  BIT(0),  BIT(0),  false),
+	[RK3576_PD_GPU]		= DOMAIN_RK3576_R("gpu",  0x4, BIT(9),  0,      BIT(25), 0x0, BIT(0),  BIT(0),  BIT(0),  false),
 };
 
 static const struct rockchip_domain_info rk3588_pm_domains[] = {

