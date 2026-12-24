Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.232.182.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798145572;
	b=2ArVJN03GhSb0YePyL4/+hdQBj+stvo/GHzYncagnfjo4bZ0S7m7XTcYNWkSNrxSHXmX
	 6IiTS33LrX6vB/uIJMxS/JkkNR0RuiFD0pQhLg/RnE6xIV2ifuUpxao+3iNNHU9IonRKp
	 ASeYm3iqSjZh0b6J3QIHJYkzNEB80VwWphePnJsSF5eIfSgUliunprv9thbCJ1Z8q7fSA
	 buNuTP79QscjB/AS0lghZEIYVqxYCg4fw/TAOCiAflwZNN1Jf1bXZch/4ZHFwgi8ijfBk
	 ITNYNUxSsypO4voVMgpkaoPd97dlxrr/uS/fX63xWDrr2EkUuLduszz3N3iKubKfwjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798145572;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Get-Message-Sender-Via:
	 X-Authenticated-Sender:X-Originating-IP:X-Spampanel-Domain:
	 X-Spampanel-Username:X-Spampanel-Outgoing-Class:
	 X-Spampanel-Outgoing-Evidence:X-Recommended-Action:X-Filter-ID:
	 X-Report-Abuse-To:X-Complaints-To;
	bh=00YnVW7Slt+gXj2TI+8fwIY2qvXf976VFVsYez1Limg=;
	b=i+hDmJZDOrPQZcBh5sKnfK8D/ZutGkGLGMk/UTy/wXi/MKyKVpytWcL3TgfF1oqFLNCt
	 M12cyHkKnHEJ5IqR9mEa+ALhjufJeeuS4SNHfT+Q5xJeSd/IXCHmhWQVoMQlF1ysUbV0S
	 usFDt3cbXBJolKU3oVdUwmcGmvX58jbqkWdaY0I+Sc7N5AtSErWGuZwolxOxy3ja9nWer
	 5KSGaZRp3bxskUhot9EZFM7qFBZMlJgU/GjXQywO2BQkFVmKwUZOI+p+9ylVJQC9LPzh1
	 fYPiWxETlPYek2kvYEJ38sBxI4HLvEt839zguUkS8rZ+N7P8UNo3iyrTlQj9LJXLgLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kognetwork.ch;
	spf=pass smtp.mailfrom=kognetwork.ch;
	dkim=pass header.d=kognetwork.ch header.i=@kognetwork.ch header.a=rsa-sha256 header.s=default header.b=i0MU2M4M;
	arc=none smtp.remote-ip=46.232.182.218
Received: from out9.tophost.ch (out9.tophost.ch [46.232.182.218])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0828D606A320;
	Thu, 24 Dec 2026 20:52:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0828D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kognetwork.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kognetwork.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kognetwork.ch header.i=@kognetwork.ch header.a=rsa-sha256 header.s=default header.b=i0MU2M4M
Received: from srv21.tophost.ch ([193.33.128.221])
	by filter2.tophost.ch with esmtps  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.94.2)
	(envelope-from <benjamin.aregger@kognetwork.ch>)
	id 1xgpnh-00HIrR-Te; Thu, 24 Dec 2026 21:52:40 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kognetwork.ch; s=default; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=00YnVW7Slt+gXj2TI+8fwIY2qvXf976VFVsYez1Limg=; b=i0MU2M4MY571
	TQZMbh4l8aiYAp3mj/6gB0fPCkwcDv4Vz9jSrJ6LrbmCEX7fnyI5DO+ckT5grgf6cgvVdGqqRi5Jo
	AWgNiIhopAtZ5XCoY0q6nFt+qQrJ8pMmtuBMcyz6ndxrgGJiMHMHETvmC/7MHcSXLWZRBQ9cik2Dv
	zXa7I4La+8Df20G3Yq/ytzpcK9ZHoDZwlT4zD9H5gyI4KTQLsG/7BvXnuVInagMQ/CRqF9Cyd5VrG
	22EJl0Si7uY/WTo2Y14UohxeGeHt18aP8lbBstgKIJBUFQF+YeQUdavThHTxvEP7sLJa45vAbMdTv
	qYZkUJW4G8OHPITyPJ2VIQ==;
Received: from 31-45-239-77.dyn.cable.qlnet.ch ([77.239.45.31]:33632 helo=kognetwork.ch)
	by srv21.tophost.ch with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <benjamin.aregger@kognetwork.ch>)
	id 1xgpni-0000000Cgyb-42Ry;
	Thu, 24 Dec 2026 21:52:38 +0100
From: "Benjamin Aregger (HESS AG)" <benjamin.aregger@kognetwork.ch>
To: Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Oliver Hartkopp <socketcan@hartkopp.net>
Cc: "Benjamin Aregger (HESS AG)" <benjamin.aregger@kognetwork.ch>,
	Shuah Khan <shuah@kernel.org>,
	Luca Niederhauser <luca.niederhauser@joluna.ch>,
	linux-kernel@vger.kernel.org,
	linux-can@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH can v2 1/2] can: vxcan: set can_iif and reset the hop counter only across namespaces
Date: Thu, 24 Dec 2026 21:52:30 +0100
Message-ID: <20261224205231.1118914-2-benjamin.aregger@kognetwork.ch>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224205231.1118914-1-benjamin.aregger@kognetwork.ch>
References: <20261224205231.1118914-1-benjamin.aregger@kognetwork.ch>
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
X-Spampanel-Outgoing-Evidence: SB/global_tokens (0.00135417130126)
X-Recommended-Action: accept
X-Filter-ID: 9kzQTOBWQUFZTohSKvQbgI7ZDo5ubYELi59AwcWUnuX9W+SX7v5LZpm5SS+jPs0HY2NHFPS6P4F1
 FVtG1T5rACu2SmbhJN1U9FKs8X3+Nt2aQQDG4BVFQIZ+h3dYT7MVweOcyCSJZDKiCsPrV9jkop2/
 +AJSVqYhC5zCcEuiAMVedWYZ/q3qdStMgb/rbhnfBMmyNbDn7R5kilAhwr3KtFb3AgNUGvQRnUF+
 Lycvfx+SVUSshQka8VpEeqGYZUq9IuPUuyX6wbufSMbHCR2n0YhSnw9YyoGHx/ukuag1WKBgVwOH
 o1Q5P5UfOQIL6Ibpx+HXNdUmkiGmW/r5/KmoLL0ZFs7AIGlqJcSMQo9hh7ZMxlWmNvECMW5x4ZlZ
 lIP/Qe+bc+r9MxWEuItVKVsOcgaWZebLForKfrUVUaaaBLpr/xSif3CfLfscPZHu3S83Prrgu04P
 VFZHtUBmGzDRzG4qUbap909k6dNRcnDwstDD277fVWfJx4jr/kBOV0D3vmHac32RMftuxlmX6fDa
 uFCc4sSlvPQ5LwtENdhrUPJEpXWvVR/rXZRYqyWt/10IZmTcERkvAJIjPDLKud1Qwdldc8ay/ks4
 ywd0zJU7JUw3em611Wkx+Ed7DR5A3FV/xkHXgTSJC2+q+O2n2sPwh7KdhyhusC7O3XHcETWbARDN
 brdhnvVfmbUzASi1PBFScTMHLCIw3lQN9T/h4bFafu7zgItqaztHDCaQ+AD2M0DBN6D7mt8kQZPj
 1gwNoy9rt8C9mOBdONdnsxgsk1D2p9paXYpEBFOE6rZN9NW1IK3PxXycaCrkAQpLxWQidBje5YE5
 enyccp7RH4WQio3uGalF8r220eQ0cFeSlxpGWQr0XZJLUf2LbpSD3ODDWTXI5Bfv+9CJNW93qdWZ
 qvKozE1AYEFflco4HywSIup45F3onV+E7OMXRvgtdyMlnmWiyuRTlu0KdnmXfusjG2RKZjsp9WhW
 aD2QySJ7R2Yq2hIkzp+a2RXu8g0AzILLfi2CaidqZDA3idfjWLDZrU443Y88Xq+LWDvKiI+ZDL+t
 97KG4/tU/LsH254yW3t2imKaFIyBxdTPvVkB58nI0otDzr4aPTC8KX/zysNv1dsRx9IGxymg+puP
 kQiLEZ0oclilfjKJ7qQEb1/KXsV59+ta9BxwEiTVJqDh0qKoKsXx5lnLmdtVjvznnc8sAk0qxCEh
 ph+eKkeagN3xqe3GRpIrQlujqjc33ArxQnVBvxjEIIq+Gj0wvCl/88rDb9XbEcfSr8GBrafJTM/+
 5zmE2tctm2gnWooiAwUd2q12nmn1EY+WlaNnMfZty4XcKMLGh5z9tjA4KGXjIKe5DEQHdf5F9Kdd
 sQBWFRW2UAND5DttPfk=
X-Report-Abuse-To: spam@filter1.tophost.ch
X-Complaints-To: abuse@filter1.tophost.ch

A CAN frame carries the index of the interface it first appeared on
(can_iif in the CAN skb extension) and the number of can-gw jobs that have
routed it (can_gw_hops). vxcan_xmit() hands the frame to the peer, which
usually lives in another network namespace. It starts the hop counter and
the skb UID afresh on every crossing, and it leaves can_iif as it is.

can_can_gw_rcv() in the peer's namespace compares that index with the
index of a job's destination device:

	/* is sending the skb back to the incoming interface not allowed? */
	if (!(gwj->flags & CGW_FLAGS_CAN_IIF_TX_OK) &&
	    csx->can_iif == gwj->dst.dev->ifindex)
		return;

The two numbers belong to two namespaces, so the check goes wrong both
ways:

 - If the index of the interface the frame was sent on equals the index
   of the job's destination device, every frame is dropped. The job
   stays at "0 handled 0 dropped 0 deleted" and no message says why.
   With containers this is easy to hit: a new namespace hands out the
   indexes 2, 3, 4, ... and the first interfaces of a host have such
   indexes too.

 - A job from a bus back to the vxcan pair does not recognise the frames
   that came from that pair. With echo enabled on the job towards the bus
   (cangw -e) and can-gw loaded with max_hops of 2 or more, every sender
   receives its own frames back. With the default of one hop the frame is
   deleted by the hop limit instead.

Set can_iif to the peer's index when the frame enters another namespace.
In that namespace the peer is the interface the frame first appeared on.
That also holds for a frame that comes back into a namespace it has left:
it enters as a new frame. Jobs that route a frame in a circle through two
namespaces are not stopped by max_hops, as the hop counter starts afresh
in each namespace. Until now the stale index stopped such a circle when a
job was about to send the frame to the interface it was first sent on.
With this patch it no longer does.

Leave can_iif alone when both ends are in one namespace. The index is
valid there, and the check stops a frame that a socket sent on one end
from being routed back to that end by a job from the other one.

Also reset the hop counter only when the frame enters another namespace.
The reset gives the frame a clean start in each namespace. With both ends
in one namespace it defeats max_hops instead: with one job from a bus to
one end of the pair and one job from the other end back to the first end,
a single frame circulates until an end of the pair goes down. The hops
are now counted across such a pair, so the jobs on both sides of it share
one hop limit, and a frame that is routed on both sides needs max_hops of
at least 2. A private hop limit (cangw -l) of the second job no longer
applies to such a frame, as can-gw only looks at it on the first hop of a
frame. The skb UID still starts afresh on every crossing: it is not part
of the loop protection.

Reproducer (root, iproute2 and can-utils):

	modprobe can-gw
	ip netns add gw; ip netns add box
	ip -n gw link add dev bus0 type vcan
	ip -n gw link set bus0 up
	ip -n gw link add dev pair0 type vxcan peer name can0 netns box
	ip -n gw link set pair0 up
	ip -n box link set can0 up
	ip netns exec gw cangw -A -s pair0 -d bus0
	ip netns exec box cansend can0 123#00
	ip netns exec gw cangw -L

bus0 in "gw" and can0 in "box" both get index 2, and the job shows
"0 handled 0 dropped 0 deleted". With one more interface created in "box"
before the pair, the frame is forwarded.

The dropped frames were seen in real use, in a setup that bridges the CAN
interfaces of a host into containers with vxcan pairs and cangw jobs: the
frames of one container never reached the bus while those of the others
did. The commands above reproduce it on an unmodified kernel. The
returned frames and the loop in one namespace turned up while this was
analysed and the fix tested. The fix was tested with these commands and
with the net/can selftests, including the one added by the next patch,
which covers all three.

Kernels up to 6.19 keep the index in the skb headroom
(can_skb_prv(skb)->ifindex), which clones share, and the gateway hands
one frame to several jobs. There the frame has to be copied with
skb_copy() in place of skb_clone() before the index is set, and the hop
counter is skb->csum_start.

The AI coding assistant Claude Code (models Claude Fable 5.2 and Claude
Opus 5.6) was used to locate the cause and to write the first version of
this fix and this description. The code of this version is the one Oliver
Hartkopp proposed in the review, which also moves the reset of the hop
counter.

Fixes: a8f820a380a2 ("can: add Virtual CAN Tunnel driver (vxcan)")
Reported-by: Luca Niederhauser <luca.niederhauser@joluna.ch>
Suggested-by: Oliver Hartkopp <socketcan@hartkopp.net>
Link: https://lore.kernel.org/linux-can/c589afaf-7ace-4055-b2c8-2dac4bc6bae7@hartkopp.net/
Cc: <stable@vger.kernel.org> # see patch description, needs adjustments for <= 6.19
Signed-off-by: Benjamin Aregger (HESS AG) <benjamin.aregger@kognetwork.ch>
---

Notes:
    Changes in v2:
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
    
    v1: https://lore.kernel.org/linux-can/20261223182614.3041744-2-benjamin.aregger@kognetwork.ch/
    
    Tested in QEMU/KVM on x86-64 with vcan and vxcan, without CAN hardware:
    on kernels built from the net tree, and with only vxcan.ko rebuilt on
    the mainline builds from kernel.ubuntu.com of 7.4 and 7.3.11 (this
    patch) and of 6.18.70, 6.12.123, 6.6.166 and 6.1.196 (the variant for
    <= 6.19). The problem was first seen on a distribution kernel based on
    6.12. The numbers are in the cover letter.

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

