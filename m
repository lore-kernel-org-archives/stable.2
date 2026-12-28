Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.232.182.234
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798459618;
	b=fy1/2mkloemaQ1WZraQAyl0ZDG7nFeMvS2f9EcZ0U44cGu6K4vnzr79PebSO0T3IovjP
	 8XxanuXCB2oICPJVF6A3TYmFf9uMxSi5VRbhPYJTCW+/bLYCD0AQex5yZtfS8T59g/597
	 M8vYC39eRtFP3Q0eCexZuhczM+9lSw7D8vGotjGrBEJGzs3HaYs60EwpgmlFNqV6AuRqh
	 5iEN2tEwO8y/TXne9Nz5DuVqZ06FZUjuXRWlw7XumCcxyXZoErvIZIZ/8Z9DHiT8u74Az
	 wgPhmK1puyt865kwZ4eWKzoPWRSsgLV4qqB6G301CfojhPPyyfqFUzbRaZvjHO24OlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459618;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Get-Message-Sender-Via:
	 X-Authenticated-Sender:X-Originating-IP:X-Spampanel-Domain:
	 X-Spampanel-Username:X-Spampanel-Outgoing-Class:
	 X-Spampanel-Outgoing-Evidence:X-Recommended-Action:X-Filter-ID:
	 X-Report-Abuse-To:X-Complaints-To;
	bh=M8eAwGkV1zHqM3KfN4bMIX3d1XmjtiW+54V9HV3uypQ=;
	b=YOOhCU66idR56dNwLT0RjoGOMNA3z2Vtovu4YWa20qTMongTmgEzT0Om7OK3xs0wwZHr
	 LpYmP37XXxDjLiCBa+X9xnIgctC6MHiULfqXVcUmbbloSSP+y2MqVl2+ichYm6JcRADlA
	 BuuvD9ZQ0qey0W9xj/UJoePtZPy+QCodqY6BgCAqliydL89RVj3EPZbuMbF7u4dGaJELL
	 zdLOeUFaaq3KgAya0/vmZfUKfNVUd6v1+zWrqoxsbM/JI4qVz4Y+eljNkkf5x2cbURsEa
	 FIwbbF3kcaSe3r1BPUQ6klfQd03vjMXpvk9u8a4rZrdox6GVWBPrgVDgKz8nrNLBAiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kognetwork.ch;
	spf=pass smtp.mailfrom=kognetwork.ch;
	dkim=pass header.d=kognetwork.ch header.i=@kognetwork.ch header.a=rsa-sha256 header.s=default header.b=cQdGM615;
	arc=none smtp.remote-ip=46.232.182.234
Received: from out25.tophost.ch (out25.tophost.ch [46.232.182.234])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1473606A692;
	Mon, 28 Dec 2026 12:06:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1473606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kognetwork.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kognetwork.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kognetwork.ch header.i=@kognetwork.ch header.a=rsa-sha256 header.s=default header.b=cQdGM615
Received: from srv21.tophost.ch ([193.33.128.221])
	by filter4.tophost.ch with esmtps  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.94.2)
	(envelope-from <benjamin.aregger@kognetwork.ch>)
	id 1xi9Ur-007DPF-ER; Mon, 28 Dec 2026 13:06:40 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kognetwork.ch; s=default; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=M8eAwGkV1zHqM3KfN4bMIX3d1XmjtiW+54V9HV3uypQ=; b=cQdGM615ErSH
	9QSWo5s41FI9hQRFniq6dv2KolBpnozOF5UZsrFF9hRp6Ecc+zB+1oTCIG6jydxt1oDV9OS3ukTte
	rZ5gSGgYjHiDwMFtM8QnNFQjHdfJlW8ywe25DuIsOtixJzf7iqg4dw6v8QyeFHqwcjvzlNSL/O6FG
	Ic0XIXMqGDrBvOq80DBiWJKYJtrwurMc12/wYeFbFj8g9it89aYx2hegY8DKTtqONnjA2t7v51SAH
	UgXVp9dDjOwBLnv+ads9Qw/NZH4FXtBy6AHP+S1mEgmhvxvSZ9YLBlEwn83SSQZwgOndjwqt9QnIj
	g//tgWkbCO5rUeQ+JgoiJw==;
Received: from 31-45-239-77.dyn.cable.qlnet.ch ([77.239.45.31]:58224 helo=kognetwork.ch)
	by srv21.tophost.ch with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <benjamin.aregger@kognetwork.ch>)
	id 1xi9Uq-000000045UL-2Afk;
	Mon, 28 Dec 2026 13:06:36 +0100
From: "Benjamin Aregger (HESS AG)" <benjamin.aregger@kognetwork.ch>
To: Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Oliver Hartkopp <socketcan@hartkopp.net>
Cc: "Benjamin Aregger (HESS AG)" <benjamin.aregger@kognetwork.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Luca Niederhauser <luca.niederhauser@joluna.ch>,
	linux-kernel@vger.kernel.org,
	linux-can@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH can v5 1/3] can: vxcan: set can_iif and reset the hop counter only across namespaces
Date: Mon, 28 Dec 2026 13:06:27 +0100
Message-ID: <20261228120629.2800847-2-benjamin.aregger@kognetwork.ch>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228120629.2800847-1-benjamin.aregger@kognetwork.ch>
References: <20261228120629.2800847-1-benjamin.aregger@kognetwork.ch>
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
X-Get-Message-Sender-Via: srv21.tophost.ch: authenticated_id: benjamin.aregger@kognetwork.ch
X-Authenticated-Sender: srv21.tophost.ch: benjamin.aregger@kognetwork.ch
X-Spampanel-Domain: smtpout.tophost.ch
X-Spampanel-Username: 193.33.128.221
Authentication-Results: tophost.ch; auth=pass smtp.auth=193.33.128.221@smtpout.tophost.ch
X-Spampanel-Outgoing-Class: ham
X-Spampanel-Outgoing-Evidence: SB/global_tokens (0.00260141452896)
X-Recommended-Action: accept
X-Filter-ID: 9kzQTOBWQUFZTohSKvQbgI7ZDo5ubYELi59AwcWUnuXqBYMdOMyBwhJFKMeLoNygPnHU6wA05JJ8
 +++QNLggGCu2SmbhJN1U9FKs8X3+Nt2aQQDG4BVFQIZ+h3dYT7MVweOcyCSJZDKiCsPrV9jkop2/
 +AJSVqYhC5zCcEuiAMW4TH/apqjfFKkzF60JtLm7BMmyNbDn7R5kilAhwr3KtFb3AgNUGvQRnUF+
 Lycvfx+SVUSshQka8VpEeqGYZUq9IuPUuyX6wbufSMbHCR2n0YhSnw9YyoGHx/ukuag1WKDMhj1H
 nM8x8t5/j4Ow4ZuDx+HXNdUmkiGmW/r5/KmoLL0ZFs7AIGlqJcSMQo9hh7ZMxlWmNvECMW5x4ZlZ
 lIP/Qe+bc+r9MxWEuItVKVsOcgaWZebLForKfrUVUaaaBLpr/xSif3CfLfscPZHu3S83Prrgu04P
 VFZHtUBmGzDRzG4qUbap909k6dNRcnDwstDD277fVWfJx4jr/kBOV0D3vmHac32RMftuxlmX6fDa
 uFCc4sSlvPQ5LwtENdhrUPLnxrvPUkgNaZLoRcUUNTPJ2+43UPhLGxdAKd464DpGffl34gnRzxxb
 VS051MT1UQy/9HEbj+cOrUcvX+HSofXSb0GmX1T8DCt5ILGmJK5KIu/s+CDIxrylwfCYUsu6qQ+2
 hVebeELFtoafeYOCK1D/Xm8Yo5ypGxms8UaNVJ160hT4RrcEJ78Or/OpjI/0raYw09hGF65vJrEe
 72cYi7ay2V1zxrL+SzjLB3TMlTslTE9We6AoBNBClM4AvOMnhxzGQdeBNIkLb6r47afaw/CH+sjU
 Kbr6fz8W7NLjcOM6d81ut2Ge9V+ZtTMBKLU8EVJ7GoRPh8Cl+/2u45mzdYTZ23wuiSl6aMoQLe6C
 J3eN6jGqyCHwWoFdnJdRPVjv7gy3wL2Y4F0412ezGCyTUPan7ZV6FeDGLKEQ1965qzY7xfOfPSz/
 BCMB3HuvA4W4yAEFjO5xJREAfwokNVTSHvYbmGRK+Msakl/uV/NMq+v3+qw9vNClYbbyE5tRsRRN
 r29ocet31KkgQlKZh9NdH2SP5BD/izhqe4KWa1eowZgRyoyG7D2L6EBcWNHWBaRqbciEjUs3hXqa
 hnZsZ6ZpNmpth4oSwT/S6Uh1LPVvcyE38HzpXVLrd12wpDpRTbLvVeVy+9+OvPZzwIWAPwi/p3hY
 Mx9citRzfZCvWaAEOZLKbpSXzvnDO1lrbYHoyng3cz7chaESW8dxzGa/JFwoJdxjyxUmSbo6amc5
 uL9r+mZ0hAcJ9//kaTvat0uVxFmhuT0+DCxsv/y8osCBiZZieBjjXl6VmN0FLaYiiH/cdeWQqaWe
 9stm8/PPiZvwgp1yaGBRXxKF5tPxTxfD0dMN+t5ZyPyLfxRa2twg+4eJU6HdxhrsdJ1VS/Ngq2Ca
 lCDXue6X/pmlymfAPNk7PjftDBTCvx4BCSSWhwHA7rkZuZ2LovoIq+yLH6iV1ht5ApQOjNVMSDJN
 Akh4b1yfxJtAubjIvGhaNc8u3Q/5JPMGnRMFIzfnQAuSR9d2PX3LYzLAd2jMUCFKCFPbS689FjBn
 Y0BZ
X-Report-Abuse-To: spam@filter1.tophost.ch
X-Complaints-To: abuse@filter1.tophost.ch

can-gw does not send a frame back to its incoming interface (can_iif) and
limits the number of hops (can_gw_hops). vxcan_xmit() handles both values
wrongly:

- can_iif is kept when the frame enters another network namespace, where
  this ifindex has no meaning. If it matches the ifindex of the
  destination device by chance, can-gw silently drops the frame. And
  frames can be routed back to the vxcan interface they came from (with
  echo on the job towards the bus and max_hops >= 2).

- can_gw_hops is always reset, even if both ends are in the same
  namespace. This defeats max_hops, so a frame can loop forever.

Only when the frame enters another namespace, set can_iif to the ifindex
of the peer and reset the hop counter. Within one namespace the hops are
now counted across a vxcan pair, so routing on both sides of it needs
max_hops >= 2, and a private hop limit (cangw -l) of the second job no
longer applies. A setup that routes on both sides with the default of one
hop stops forwarding. Loops across namespaces are not detected, as each
namespace starts with a new incoming interface and hop counter. Until now
the stale index stopped some of them; it no longer does.

The dropped frames were observed in real use with containers connected via
vxcan and can-gw. The other problems were found while analysing this. The
fix was tested with the net/can selftests, including test_vxcan_gw.sh from
the next patch, which reproduces all three problems on an unmodified
kernel.

Kernels <= 6.19 store the ifindex in the skb headroom shared by clones and
need skb_copy() instead of skb_clone(). The hop counter is skb->csum_start.

Claude Code (Claude Fable 5.2 and Claude Opus 5.6) was used to locate the
cause and to write the first version of the fix and the description. The
code is the one Oliver Hartkopp proposed in the review.

Fixes: a8f820a380a2 ("can: add Virtual CAN Tunnel driver (vxcan)")
Reported-by: Luca Niederhauser <luca.niederhauser@joluna.ch>
Suggested-by: Oliver Hartkopp <socketcan@hartkopp.net>
Link: https://lore.kernel.org/linux-can/c589afaf-7ace-4055-b2c8-2dac4bc6bae7@hartkopp.net/
Cc: <stable@vger.kernel.org> # see patch description, needs adjustments for <= 6.19
Acked-by: Oliver Hartkopp <socketcan@hartkopp.net>
Tested-by: Oliver Hartkopp <socketcan@hartkopp.net>
Signed-off-by: Benjamin Aregger (HESS AG) <benjamin.aregger@kognetwork.ch>
---

Notes:
    v4 => v5:
     - Acked-by and Tested-by from Oliver. No other change.
    
    v3 => v4:
     - Shorter AI note, as Oliver asked. No change in the code.
    
    v2 => v3:
     - Shorter description, as Oliver asked: the problem and how it is fixed.
       The reproducer is gone, as the selftest of patch 2 reproduces all
       three problems. No change in the code.
     - It says that a setup which routes on both sides of a pair in one
       namespace with the default of one hop stops forwarding (netdev-bot
       on v2).
    
    v1 => v2:
     - The code is Oliver Hartkopp's version from the review of v1: the hop
       counter is reset only when the namespace changes, in the block that
       sets can_iif, and the peer's namespace and index are read with
       dev_net_rcu() and READ_ONCE(), which also answers the data race
       Sashiko reported.
     - No IFF_UP check for the race Sashiko describes: the peer is closed
       and synchronize_net() has run before its namespace and index change,
       and netif_rx() drops frames for a device that is not running.
     - The description covers the hop counter in one namespace and the
       frames that come back into a namespace. The test setup and the
       tested versions moved here. New subject.
    
    v4: https://lore.kernel.org/linux-can/20261226213526.238269-2-benjamin.aregger@kognetwork.ch/
    v3: https://lore.kernel.org/linux-can/20261225212533.1586186-2-benjamin.aregger@kognetwork.ch/
    v2: https://lore.kernel.org/linux-can/20261224205231.1118914-2-benjamin.aregger@kognetwork.ch/
    v1: https://lore.kernel.org/linux-can/20261223182614.3041744-2-benjamin.aregger@kognetwork.ch/
    
    Tested in QEMU/KVM on x86-64 with vcan and vxcan, without CAN hardware:
    on kernels built from the net tree, and with only vxcan.ko rebuilt on
    the mainline builds from kernel.ubuntu.com of 7.4 and 7.3.11 (this
    patch) and of 6.18.70, 6.12.123, 6.6.166 and 6.1.196 (the variant for
    <= 6.19). The problem was first seen on a distribution kernel based on
    6.12. The results are in the cover letter.

 drivers/net/can/vxcan.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/net/can/vxcan.c b/drivers/net/can/vxcan.c
index 51148a81d..8475e2830 100644
--- a/drivers/net/can/vxcan.c
+++ b/drivers/net/can/vxcan.c
@@ -77,11 +77,17 @@ static netdev_tx_t vxcan_xmit(struct sk_buff *oskb, struct net_device *dev)
 		goto out_unlock;
 	}
 
-	/* reset CAN GW hop counter */
-	csx->can_gw_hops = 0;
-	/* start with new CAN skb UID in the other namespace */
+	/* start with a new CAN skb UID for the peer */
 	csx->can_skb_uid = 0;
 
+	/* reset the hop counter and update the incoming interface only
+	 * when crossing network namespace boundaries
+	 */
+	if (!net_eq(dev_net_rcu(dev), dev_net_rcu(peer))) {
+		csx->can_gw_hops = 0;
+		csx->can_iif = READ_ONCE(peer->ifindex);
+	}
+
 	skb->pkt_type   = PACKET_BROADCAST;
 	skb->dev        = peer;
 	skb->ip_summed  = CHECKSUM_UNNECESSARY;
-- 
2.53.0

