Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798759579;
	b=wghIRMHL80gteWY+LCd5l7J6q5UzaEcK7FDfr+++R4Mv7WG4ckgCrzXgXA6lHpo+f5p4
	 BpESuSzdnBzFPy1oKhGGuPdSxgmRNpT7Ef2Xf5usch8PYXs6ZY5eL4mLT2gd/0yEVndrT
	 bPAB6MlFssoUUgXlNHo+PCO4fH8uCWOotWagf3Pn8+ehKZHa4WGW6GsrTSdbF1C7nut1h
	 V+mI4zOM5C/D8YvH4/n/53+UuRUgjZ/r3G6Z/LVI1wEODwNlwPej2DMN98qj+ImvHe934
	 03UlmKJIweImPZmMvHGqDz2h1Y0qq/P3+1lYvbeGxZu0y+e6ifvj51fRlfIDHnowOaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798759579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=w4wisNu3hwjblU71dyYZf226SxZPJoY8tjRAMeBKtO0=;
	b=sZ2qW1GYynUueCXY+WenPGmegG73cfumV3mnh9QH/Ym8m5AGnz122tOqoDlWYwUz2HCC
	 PbpQKDdW1PdRJstRwrOgs+nbjE6HwYF9I8usn6dCilTzy0mJML7tNABoCM9zUk+EGRasR
	 2pSVObuTvHqept3Ner4jpGQX761Sy9htXJz1TPnugd6KR3aLBjvMJLSWgyqF4AR2YZG8C
	 iyG/ksw6P3brZ7kYkgKokWVE7iEap+RHei0n5gTRhmJO8FG85cEuRBE3yNXm9kR0e08tK
	 JMiVDV1bPDONcly8UBiiZGPZOLgogkfl501CaBARMYbzCR3sRp4mFBAwH94uhi2FNJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sartura.hr;
	spf=pass smtp.mailfrom=sartura.hr;
	dkim=pass header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=U7vGk7rm;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16D50606A683
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 23:26:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16D50606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sartura.hr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sartura.hr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=U7vGk7rm
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bf4602d727so12394475e9.0
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 15:26:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sartura.hr; s=sartura; t=1798759577; x=1799364377; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w4wisNu3hwjblU71dyYZf226SxZPJoY8tjRAMeBKtO0=;
        b=U7vGk7rmx6DAzitYqlK6XAvkGpeJzU4wD0LNS2tsErIGIJCzhHZF+IZF+OCdZN2iGj
         nOSz28u7wmsEXPcV0/0ruR94aUazlzd+8tsvSZK3N8tN12+RguN1LOFgPxWGM7Kg2DMu
         Sybmujoudh3h5316eO4BMkDHqcZYoBUP9J0L9ND/h0ilxosv6JHY5KEnRbtP9iI1r7n8
         +Z7vlIyOkcfFImENlqJgdljzz3N3uz7JgUxmAXP4GUylAIeh7MpZyv0tTSWYG3Nr7qMC
         2kFPuJlA5DevkvDAlSocOK/UXJXe4XFQvSCZ3fj/uNG0j8P588+WxW1go/LsKNF183Pg
         gFfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798759577; x=1799364377;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w4wisNu3hwjblU71dyYZf226SxZPJoY8tjRAMeBKtO0=;
        b=XySjCmN2DSQ058Otpv6+CkD3hYSxLQ17PqX3hx/+IGyalnPeCzugyS+nY9PPurVXcS
         LfemSeEN6iWczf/IM3ug4om03FlGM/3scdMMETpowg7LW6mdL2h0eMFMB7c/rK6vHpZI
         BZxwxGc22DtuiG0K1oOuCEbRFLWx5FybicN0G+KTUyPITmoMaqEEC7Li10+cd/emnXSv
         mqooR1sz0LzBkINmy1WRs1KMyVda9bWrSXTtRtkrlYAWPyS/wwkOjC93g8qbo1oM5YLE
         udJ6IEQgawif57YAptDvepRRLukLxAd0ofMqVE63LNKAifKBtbQEsS4Mu5BzyCGZNVM7
         OiYA==
X-Forwarded-Encrypted: i=1; AL+hErGfmAkJ6YvXIj5Wt/6jIp+SsAFR1zVRP+QzMSUR5hYhe+i3gR7ESPCrnXdvg2ais2x8E6c/fhc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFz0xMIzk7dN5ltmOBtr2S5YuYcXYYVdFrmGEw+yqaUsgryYKRm
	5vbJkFgklE8uU5YpCez7Jjf5ciCyWtO+P6q2k2N1i3zOfpmDx+SP3J0XsKBieaGz4fA=
X-Gm-Gg: AZFdTZeCXiUKu5d2p4EZsUbTpdS241Ag8qrcQskFuYA7XBHzZ4uu1fmR7uCPqS0v+b3
	rc97JPCyJALZM+GXlyEqYPFER51Yhwvho0VZwFTL/Jl1kFbHuBzxCNzLqJWocgTv6kJpViVnWAv
	sfRAADqYZmyDaWPsD/BqmK+UM/ZDZ+YpluNS6viQ5W1sHDALrr3ZjA0kWZhLHGZE21ahUoMDn8z
	TtwjnDsZ1tnjvXXOkGRJMawrX4szWgzXVz3TRjxnCJVtbCkY3aRENm2bxeVk282Phk9eRfQabs3
	qTQWkdOmTOxQhCn6j1Y1rRE1mVqaNtxPA2fC292w8iXj2Mq7tsp5abu1VSML+7TqCk4Jbzs/Po8
	py0U6nZXQx9O34cWgvxmk//BG9YgIMVOij3k6cCgYDBmWf4YEnDaCdnZ5xv+8o7h94r13LwM3PZ
	5P/eIp89Fq7xrt00duQAbUf9i49jvUOkHqcIXGFDr3s/TAWovnleELiQw1a+QfqV+8atuzTeg2d
	+JRSz9ljwf3Gv9oVgemlx4owdi3IHz2ekEwOn0/Y5LMx70QakHWBjPi6+lmpaMR2HMFi6ccFRXH
	kkpZpQ7TxTopatYHuv9IiY7R25bzs1jD1kzmCX3DhGSnJHGoG7/tZ5JgdXap3WsWnXaj94jvKU8
	sV2Rliql6o+nQc4p9fsf5SiMDcibO+9aiSj/s1bnNFaw+v/3XEq1m4X1sY2zTi6n51H36+zDX0I
	B9uju2mtEAjnlozMno0WLYJJlVuNuLR+AEVr2WJ87JC3lj
X-Received: by 2002:a05:600c:354c:b0:4bb:60b1:4409 with SMTP id 5b1f17b1804b1-4bdcf8cf479mr539251485e9.19.1798759577386;
        Thu, 31 Dec 2026 15:26:17 -0800 (PST)
Received: from threadripper-fedora-workstation (d-zg2-125.globalnet.hr. [213.149.37.125])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f96d9sm1248171745e9.8.2026.12.31.15.26.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 15:26:17 -0800 (PST)
From: Robert Marko <robert.marko@sartura.hr>
To: daniel.machon@microchip.com,
	UNGLinuxDriver@microchip.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	Steen.Hegelund@microchip.com,
	jensemil.schulzostergaard@microchip.com,
	lars.povlsen@microchip.com,
	netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: luka.perkov@sartura.hr,
	Robert Marko <robert.marko@sartura.hr>,
	stable@vger.kernel.org
Subject: [PATCH net] net: sparx5: trap STP BPDUs and LLDP frames to the CPU
Date: Fri,  1 Jan 2027 00:23:47 +0100
Message-ID: <20261231232607.2686523-1-robert.marko@sartura.hr>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sparx5 only programs the PAUSE discard action in the BPDU capture
register. The switch can flood STP BPDUs and LLDP frames to other
ports instead of delivering them to the CPU, leaving the Linux bridge
unable to see a superior root bridge.

Redirect the STP and LLDP destination addresses to the CPU and keep
discarding PAUSE frames. Leave the redirected frames unmarked in all
three RX paths so the bridge can forward BPDUs when STP is disabled
and LLDP when requested by the group forwarding mask. Other link-local
frames can still be forwarded in hardware and must retain their mark.

This follows the approach taken by Jens Emil Schulz Østergaard in the
Microchip BSP[1], but limits the exception to the two trapped addresses.

On a LAN9696 Tactical 1000, the bridge elected itself root instead of
the MikroTik CSS610. With the fix, it elected the CSS610 and forwarded
peer BPDUs only with STP disabled. LLDP crossed the bridge only with
bit 14 of group_fwd_mask set. Networking selftests were not run.

[1] Link: https://github.com/microchip-ung/linux/commit/c25834542b70c9951533

Fixes: d6fce5141929 ("net: sparx5: add switching support")
Cc: stable@vger.kernel.org
Signed-off-by: Robert Marko <robert.marko@sartura.hr>
---
 .../microchip/sparx5/lan969x/lan969x_fdma.c   |  4 +---
 .../ethernet/microchip/sparx5/sparx5_fdma.c   |  6 +-----
 .../ethernet/microchip/sparx5/sparx5_main.h   | 19 +++++++++++++++++++
 .../ethernet/microchip/sparx5/sparx5_packet.c |  7 +------
 .../ethernet/microchip/sparx5/sparx5_port.c   | 12 +++++++++---
 5 files changed, 31 insertions(+), 17 deletions(-)

diff --git a/drivers/net/ethernet/microchip/sparx5/lan969x/lan969x_fdma.c b/drivers/net/ethernet/microchip/sparx5/lan969x/lan969x_fdma.c
index 4123455e9bfa7..181978a469a4b 100644
--- a/drivers/net/ethernet/microchip/sparx5/lan969x/lan969x_fdma.c
+++ b/drivers/net/ethernet/microchip/sparx5/lan969x/lan969x_fdma.c
@@ -149,9 +149,7 @@ static struct sk_buff *lan969x_fdma_rx_get_frame(struct sparx5 *sparx5,
 
 	sparx5_ptp_rxtstamp(sparx5, skb, fi.timestamp);
 	skb->protocol = eth_type_trans(skb, skb->dev);
-
-	if (test_bit(port->portno, sparx5->bridge_mask))
-		skb->offload_fwd_mark = 1;
+	skb->offload_fwd_mark = sparx5_skb_offloaded(port, skb);
 
 	skb->dev->stats.rx_bytes += skb->len;
 	skb->dev->stats.rx_packets++;
diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_fdma.c b/drivers/net/ethernet/microchip/sparx5/sparx5_fdma.c
index 6c6387cb8a505..86e3c8a44c7ab 100644
--- a/drivers/net/ethernet/microchip/sparx5/sparx5_fdma.c
+++ b/drivers/net/ethernet/microchip/sparx5/sparx5_fdma.c
@@ -181,11 +181,7 @@ static bool sparx5_fdma_rx_get_frame(struct sparx5 *sparx5, struct sparx5_rx *rx
 
 	sparx5_ptp_rxtstamp(sparx5, skb, fi.timestamp);
 	skb->protocol = eth_type_trans(skb, skb->dev);
-	/* Everything we see on an interface that is in the HW bridge
-	 * has already been forwarded
-	 */
-	if (test_bit(port->portno, sparx5->bridge_mask))
-		skb->offload_fwd_mark = 1;
+	skb->offload_fwd_mark = sparx5_skb_offloaded(port, skb);
 	skb->dev->stats.rx_bytes += skb->len;
 	skb->dev->stats.rx_packets++;
 	rx->packets++;
diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_main.h b/drivers/net/ethernet/microchip/sparx5/sparx5_main.h
index a5bcbfc67ecf2..44347f426a254 100644
--- a/drivers/net/ethernet/microchip/sparx5/sparx5_main.h
+++ b/drivers/net/ethernet/microchip/sparx5/sparx5_main.h
@@ -10,6 +10,7 @@
 #include <linux/types.h>
 #include <linux/phy/phy.h>
 #include <linux/netdevice.h>
+#include <linux/etherdevice.h>
 #include <linux/phy.h>
 #include <linux/if_vlan.h>
 #include <linux/bitmap.h>
@@ -116,6 +117,11 @@ enum sparx5_feature {
 #define XTR_QUEUE     0
 #define INJ_QUEUE     0
 
+/* Last octet of the reserved 01:80:c2:00:00:0x destination address. */
+#define SPX5_BPDU_STP		0x00
+#define SPX5_BPDU_PAUSE		0x01
+#define SPX5_BPDU_LLDP		0x0e
+
 #define FDMA_XTR_CHANNEL		6
 #define FDMA_INJ_CHANNEL		0
 #define FDMA_DCB_MAX			64
@@ -843,6 +849,19 @@ void sparx5_mirror_del(struct sparx5_mall_entry *entry);
 void sparx5_mirror_stats(struct sparx5_mall_entry *entry,
 			 struct flow_stats *fstats);
 
+static inline bool sparx5_skb_offloaded(const struct sparx5_port *port,
+					const struct sk_buff *skb)
+{
+	const u8 *dest = eth_hdr(skb)->h_dest;
+
+	/* The switch redirects these frames instead of forwarding them. */
+	if (unlikely(is_link_local_ether_addr(dest)) &&
+	    (dest[5] == SPX5_BPDU_STP || dest[5] == SPX5_BPDU_LLDP))
+		return false;
+
+	return test_bit(port->portno, port->sparx5->bridge_mask);
+}
+
 /* Clock period in picoseconds */
 static inline u32 sparx5_clk_period(enum sparx5_core_clockfreq cclock)
 {
diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_packet.c b/drivers/net/ethernet/microchip/sparx5/sparx5_packet.c
index 14c9ae673e354..9bc0222a91c42 100644
--- a/drivers/net/ethernet/microchip/sparx5/sparx5_packet.c
+++ b/drivers/net/ethernet/microchip/sparx5/sparx5_packet.c
@@ -148,17 +148,12 @@ static void sparx5_xtr_grp(struct sparx5 *sparx5, u8 grp, bool byte_swap)
 		return;
 	}
 
-	/* Everything we see on an interface that is in the HW bridge
-	 * has already been forwarded
-	 */
-	if (test_bit(port->portno, sparx5->bridge_mask))
-		skb->offload_fwd_mark = 1;
-
 	/* Finish up skb */
 	skb_put(skb, byte_cnt - ETH_FCS_LEN);
 	eth_skb_pad(skb);
 	sparx5_ptp_rxtstamp(sparx5, skb, fi.timestamp);
 	skb->protocol = eth_type_trans(skb, netdev);
+	skb->offload_fwd_mark = sparx5_skb_offloaded(port, skb);
 	netdev->stats.rx_bytes += skb->len;
 	netdev->stats.rx_packets++;
 	netif_rx(skb);
diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_port.c b/drivers/net/ethernet/microchip/sparx5/sparx5_port.c
index 87aa0b7841359..9ece8a0ac5883 100644
--- a/drivers/net/ethernet/microchip/sparx5/sparx5_port.c
+++ b/drivers/net/ethernet/microchip/sparx5/sparx5_port.c
@@ -24,7 +24,10 @@ enum port_error {
 	SPX5_PERR_IFTYPE,
 };
 
-#define PAUSE_DISCARD        0xC
+/* ANA_CL_CAPTURE_BPDU_CFG has a two-bit action per address. */
+#define SPX5_BPDU_REDIR(slot)	BIT(2 * (slot))
+#define SPX5_BPDU_DISCARD(slot)	(3U << (2 * (slot)))
+
 #define ETH_MAXLEN           (ETH_DATA_LEN + ETH_HLEN + ETH_FCS_LEN)
 
 static void decode_sgmii_word(u16 lp_abil, struct sparx5_port_status *status)
@@ -1156,8 +1159,11 @@ int sparx5_port_init(struct sparx5 *sparx5,
 		 sparx5,
 		 QSYS_PAUSE_CFG(port->portno));
 
-	/* Discard pause frame 01-80-C2-00-00-01 */
-	spx5_wr(PAUSE_DISCARD, sparx5, ANA_CL_CAPTURE_BPDU_CFG(port->portno));
+	/* Redirect STP BPDUs and LLDP to the CPU and discard PAUSE frames. */
+	spx5_wr(SPX5_BPDU_REDIR(SPX5_BPDU_STP) |
+		SPX5_BPDU_DISCARD(SPX5_BPDU_PAUSE) |
+		SPX5_BPDU_REDIR(SPX5_BPDU_LLDP),
+		sparx5, ANA_CL_CAPTURE_BPDU_CFG(port->portno));
 
 	/* Discard SMAC multicast */
 	spx5_rmw(ANA_CL_FILTER_CTRL_FILTER_SMAC_MC_DIS_SET(0),
-- 
2.98.0

