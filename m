Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.232.182.230
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798050405;
	b=M5JmDVk5U1Ew5Pu7WJSwzQ5sVsYxnolIu2I3rs/PSp+k4eka35abq9KxeN+O87jUHwQ/
	 6LerQLjmwHheXNZFy0DzmkXuGqiCMYAjLZzUguLuPMPxdmLsCO3z78zbFeF8+OTnMQH64
	 Unf2dMLR5Aiyt52qDBer+AydarEV0b5Z21qOOI434OvIRinyKzp27gaZ881iH2pyhgvyb
	 HRxAxDffR7M20ScpoZU7P+xM2F3D+1hZwwlyzqYgoB48YRxo8fspxMmVBS6PRM/s34ou1
	 l2C3HpxMlwbr35cuYJZuvn1kfPxIbCV31AIGIhvWIXetdtbvJ8e/hphI0RUFjHEgDqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798050405;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Get-Message-Sender-Via:
	 X-Authenticated-Sender:X-Originating-IP:X-Spampanel-Domain:
	 X-Spampanel-Username:X-Spampanel-Outgoing-Class:
	 X-Spampanel-Outgoing-Evidence:X-Recommended-Action:X-Filter-ID:
	 X-Report-Abuse-To:X-Complaints-To;
	bh=m3ooIuRagjqp/zWRCw5d+ig6RPBxlxGQdyIITOTShMg=;
	b=Z74uZdbbDvZNOlj1etIHEOIlf6BepUuxYKAIAbiB/JgB76JVAXI1ekYeaG5KFcOMU6IV
	 p1hinX5auPIDh5qwwiZ/Qo152IaLVOLeVbDfnkPs5Wt2/WoB+kQe6x4xnuK7aSYMUiEWc
	 0JE9gxj+G2YZcu7dPz9694DUK55CjgpS9Xry4q5KD1XIbAEOnCvFw8dPPficbE30MmO3F
	 /XVCOOt8Vmj7+ghRHSM13PfTDoO81kBlI0KNoejv7qTnm9Je4BkRAzm/ltFgG8wtar7hr
	 NmNVoxSO79H5s8uDi9pVsEVLq9uzHts+AAz+AAl872FwI94uGQGlzBmMmmewfPgyCcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kognetwork.ch;
	spf=pass smtp.mailfrom=kognetwork.ch;
	dkim=pass header.d=kognetwork.ch header.i=@kognetwork.ch header.a=rsa-sha256 header.s=default header.b=YjSxyoxn;
	arc=none smtp.remote-ip=46.232.182.230
Received: from out21.tophost.ch (out21.tophost.ch [46.232.182.230])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB529606A31A;
	Wed, 23 Dec 2026 18:26:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB529606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kognetwork.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kognetwork.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kognetwork.ch header.i=@kognetwork.ch header.a=rsa-sha256 header.s=default header.b=YjSxyoxn
Received: from srv21.tophost.ch ([193.33.128.221])
	by filter1.tophost.ch with esmtps  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.94.2)
	(envelope-from <benjamin.aregger@kognetwork.ch>)
	id 1xgR3F-003xHu-II; Wed, 23 Dec 2026 19:26:34 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kognetwork.ch; s=default; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=m3ooIuRagjqp/zWRCw5d+ig6RPBxlxGQdyIITOTShMg=; b=YjSxyoxnrtX/
	sFoNO21Q7ljF/y/lL6mxvi9ka6XcgacFiUggIyAjFkrXp54db5M3RapbVAMVMnfxQv9J1X8AsD4Hr
	zEDPjvoN6e8E+stN34kGSbLIIDWbV303VPM+t+y2G8MIUiD9hBK546gseVNUBJrhfc4HS7sRmX/bu
	nJGjavN8pVnruRB5ylZkUK1egRzI9zAVpHJDtkX7dqp74EfB62HAmvXHbz6u97GmB5r7ozUxjjm1H
	KqdWney/1iKfrCsJiiFZEm/kPxt3LRa7B0MythR1p98w94YFWzMvkS1voDks2spcgDlQpvQtKZnXM
	UDifetogHYtBC8H3BMl0Fw==;
Received: from 31-45-239-77.dyn.cable.qlnet.ch ([77.239.45.31]:37590 helo=kognetwork.ch)
	by srv21.tophost.ch with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <benjamin.aregger@kognetwork.ch>)
	id 1xgR2k-00000004aYm-38qU;
	Wed, 23 Dec 2026 19:26:30 +0100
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
Subject: [PATCH can 1/2] can: vxcan: vxcan_xmit(): set the incoming interface to the peer
Date: Wed, 23 Dec 2026 19:26:13 +0100
Message-ID: <20261223182614.3041744-2-benjamin.aregger@kognetwork.ch>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223182614.3041744-1-benjamin.aregger@kognetwork.ch>
References: <20261223182614.3041744-1-benjamin.aregger@kognetwork.ch>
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
X-Spampanel-Outgoing-Evidence: SB/global_tokens (0.00122274608904)
X-Recommended-Action: accept
X-Filter-ID: 9kzQTOBWQUFZTohSKvQbgI7ZDo5ubYELi59AwcWUnuV4rYDvrCrRyb5QwtB3TVtO4IcyZKIbflnd
 GHLaqLdUqSu2SmbhJN1U9FKs8X3+Nt2aQQDG4BVFQIZ+h3dYT7MVweOcyCSJZDKiCsPrV9jkop2/
 +AJSVqYhC5zCcEuiAMVx71XGUK8i1s4SvUn3oMZuBMmyNbDn7R5kilAhwr3KtFb3AgNUGvQRnUF+
 Lycvfx+SVUSshQka8VpEeqGYZUq9IuPUuyX6wbufSMbHCR2n0YhSnw9YyoGHx/ukuag1WKCCRzxM
 qBPch4y1a9An1moNx+HXNdUmkiGmW/r5/KmoLL0ZFs7AIGlqJcSMQo9hh7ZMxlWmNvECMW5x4ZlZ
 lIP/Qe+bc+r9MxWEuItVKVsOcgaWZebLForKfrUVUaaaBLpr/xSif3CfLfscPZHu3S83Prrgu04P
 VFZHtUBmGzDRzG4qUbap909k6dNRcnDwstDD277fVWfJx4jr/kBOV0D3vmHac32RMftuxlmX6fDa
 uFCc4sSlvPQ5LwtENdhrUPJEpXWvVR/rXZRYqyWt/10IZmTcERkvAJIjPDLKud1Qwdldc8ay/ks4
 ywd0zJU7JUw3em611Wkx+Ed7DR5A3FV/xkHXgTSJC2+q+O2n2sPwh7KdhyhusC7O3XHcETWbARDN
 brdhnvVfmbUzASi1PBFScTMHLCIw3lQN9T/h4bFafu7zgItqaztHDCaQ+AD2M0DBN6D7mt8kQZPj
 1gwNoy9rt8C9mOBdONdnsxgsk1D2p9paXYpEBFOE6rZN9NW1IK3PxXycaCrkAQpLxWQidBje5YE5
 enyccp7RH4WQio3uGalF8r220eQ0cFeSlxpGWQr0XZJLUf2LbpSD3ODDWTXI5Bfv+9CJNW93qdWZ
 qvKozE1AYEFflco4HywSIup45F3onV+E7OMXRvgtdyMlnmWiyuRTlu0KdnmXfusjG2RKZpJ/sOv2
 Pyr27cl2pu2VOUWEyceSyc8nJY1bp7VunkvaaidqZDA3idfjWLDZrU443Y88Xq+LWDvKiI+ZDL+t
 97KG4/tU/LsH254yW3t2imKaFIyBxdTPvVkB58nI0otDzr4aPTC8KX/zysNv1dsRx9IGxymg+puP
 kQiLEZ0oclilPsxlsyE68f1mFqe0Fe/khRxwEiTVJqDh0qKoKsXx5lnLmdtVjvznnc8sAk0qxCEh
 ph+eKkeagN3xqe3GRpIrQlujqjc33ArxQnVBvxjEIIq+Gj0wvCl/88rDb9XbEcfSr8GBrafJTM/+
 5zmE2tctm2gnWooiAwUd2q12nmn1EY+WlaNnMfZty4XcKMLGh5z9tjA4KGXjIKe5DEQHdf5F9Kdd
 sQBWFRW2UAND5DttPfk=
X-Report-Abuse-To: spam@filter1.tophost.ch
X-Complaints-To: abuse@filter1.tophost.ch

A CAN frame carries the index of the interface it first appeared on
(can_iif in the CAN skb extension). vxcan_xmit() hands the frame to the
peer, which usually lives in another network namespace. It already starts
the hop counter and the skb UID afresh for that namespace, but it leaves
can_iif as it is.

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
   stays at "0 handled 0 dropped 0 deleted" and nothing else shows it.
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

Leave it alone when both ends are in one namespace. The index is valid
there, and the check stops a frame that a socket sent on one end from
being routed back to that end by a job from the other one. As every
crossing resets the hop counter, that frame would circulate forever.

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

The problem was found in a setup that bridges the CAN interfaces of a
host into containers with vxcan pairs and cangw jobs, on a distribution
kernel based on 6.12: the frames of one container never reached the bus
while those of the others did. The commands above reproduce it on
unmodified builds of v7.4, 7.3.11, 6.18.70, 6.12.123, 6.6.166 and
6.1.196.

All tests ran in QEMU/KVM on x86-64 with vcan and vxcan, without CAN
hardware. On a kernel built from the net tree, the selftest added by the
next patch fails without this change and passes with it, and the other
net/can selftests pass in both cases.

Kernels up to 6.19 keep the index in the skb headroom
(can_skb_prv(skb)->ifindex), which clones share, and the gateway hands
one frame to several jobs. There the frame has to be copied with
skb_copy() in place of skb_clone() before the index is set. That variant
was tested in the same way on 6.18.70, 6.12.123, 6.6.166 and 6.1.196.

The cause was located and the fix written with the AI coding assistant
Claude Code (models Claude Fable 5.2 and Claude Opus 5.6).

Fixes: a8f820a380a2 ("can: add Virtual CAN Tunnel driver (vxcan)")
Reported-by: Luca Niederhauser <luca.niederhauser@joluna.ch>
Cc: <stable@vger.kernel.org> # see patch description, needs adjustments for <= 6.19
Signed-off-by: Benjamin Aregger (HESS AG) <benjamin.aregger@kognetwork.ch>
---
 drivers/net/can/vxcan.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/can/vxcan.c b/drivers/net/can/vxcan.c
index 51148a81d..7235586c8 100644
--- a/drivers/net/can/vxcan.c
+++ b/drivers/net/can/vxcan.c
@@ -82,6 +82,12 @@ static netdev_tx_t vxcan_xmit(struct sk_buff *oskb, struct net_device *dev)
 	/* start with new CAN skb UID in the other namespace */
 	csx->can_skb_uid = 0;
 
+	/* an ifindex is only valid in its own namespace: in another
+	 * namespace the peer becomes the incoming interface
+	 */
+	if (!net_eq(dev_net(dev), dev_net(peer)))
+		csx->can_iif = peer->ifindex;
+
 	skb->pkt_type   = PACKET_BROADCAST;
 	skb->dev        = peer;
 	skb->ip_summed  = CHECKSUM_UNNECESSARY;

base-commit: c7e9456f54e0ca943a63b627386add955565b9fb
-- 
2.53.0

