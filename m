Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797911800;
	b=qSmbtSSo60ZaLbR7uy6CHbVNMp/hjr8Jd1CY7EVfVxeLw2ZBeXf62Z+fAy2V/LM0vrR5
	 LzJGO5ydjxn7Dq4XxJjitIkdzJilWfCXhew2wHfcEJZJQCCdb6ArB4MUHzsMarRSnmrHH
	 TuU+dL7mmZ/FD99qIonmiuoXgMPWPjP/gZQN29ufSMZESY4VSUsy863YPfla3vE+lkpTu
	 x8WQ72OC6uNUIsJevsIm/2XmiBaa9Gsy+huORstfu4FE4ooOTCulZWfhx4eU7LU5IYGzW
	 wkt7xrgvaF9LZLFEyfGMw3vRHr4mCS0xRsce053pkenYY+KNM6KeoYbi434AAWnpecQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797911800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aJvChSmjzSRrpZisEr29+A2U3JNVO96YI7EzBQ6AFzo=;
	b=w3x7Khjz6kEuFDnOqy3IzVhl9dS8586bbaTtDy/sb62KQNfxnn6ezhyarEzJAspJdtdl
	 OUv3YMYiZjjHwtUaWL81oeEVjmlCGwJs6ScVv/anssWWfa6+FYxgi8ujOSNurmTY+66mo
	 NfO8wVQVP91jYZ8WIifawKhwkF3czvOzIXwKF2BOcTnOdmDA3oug9lS63vs/U55SRvVTz
	 zdIhXklwTBrMc1+oHizINEIYa1HUJ3+EP9mT+jmOUmmYwsRu8P7zaaDrXjVym+Z+ZHdBS
	 uet0cK+LoMSGho/ElejjKO7AfkV4bKyOCQjilYQByq9nCrBKEmoCKaPoc+GqqIhqfHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZiVrmA8s;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51277606A336
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 03:56:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51277606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZiVrmA8s
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-94c9138f7edso34374685a.1
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 19:56:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797911798; x=1798516598; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aJvChSmjzSRrpZisEr29+A2U3JNVO96YI7EzBQ6AFzo=;
        b=ZiVrmA8sHZjtU6BYGM9vbvfCE68r+0AHKGSdVMWCfpgw7lytWJPZKGjRYeo0rABN+I
         EPKPJbMHA+p5PKc7IqpQoqUyLi75yMbG+0aNcFuos91xoI/nPyh2XqDlxYE9hbhMIvn4
         0vUEUuhp8lI0ZwvJftgIJQWVLOTQi02UDpi7IcEuWxVURCNa+cOdckuG3SIPtf2r0o8K
         l8BmAkko5uiGuKhoDzwwvriJvUmBEup1oy7hGNuk8gnVOs72HDmSiJxVFWCs0+jfq/QP
         g6xFy2ENXuqFrnaRt1rVJrC19Np+kIlb0NH/ADJk3pJuX5NEemyFhVxk+2wyiFToZDtI
         GmWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797911798; x=1798516598;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aJvChSmjzSRrpZisEr29+A2U3JNVO96YI7EzBQ6AFzo=;
        b=PkIMMcqUaHSfwgEiKlRke7iXt2ZABlp7H2PZu0Pm+VOyoOA60jNN1Dp3s8hwC8m4/P
         XLSdbk/6IvlEFtaCDjw91zz4G9RxS61v6ot/LDjp4GnEtBc7JCVoep+oziVLlt6BHdhs
         dOWasrg7iywNqbN8FkPB4m8VrbEnsGhpkxyVKOjAt7cIP4t49yHmWUT8OjcDuCO+v4xW
         VMMqtXejVEjQ4zYVDS++VqY8LuZsrbZykixZC7m6UMEMkF1ji1lXxucwrV3bsXCD32MW
         gKdbBt1wovmG+Pp+d41BJF8/u4Mvs1zCtGRLpkDmdiXCKR/0LsoW89/a/Goczd0zXFE/
         Hh7Q==
X-Forwarded-Encrypted: i=1; AL+hErGOa1hzmbI5h3YKO9M0kJAKsba3ra75Ffo1cUqsWTCzAjgGyRFrIn3wK6LxMIPvyBr+Y8sxXzI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgxMT/ByZJMaf8EpIEEQ2FrHpLQ94M1T7bXJJzAGEeC7VBnGdH
	+xF0yCYgMkr2s2ZgHX1p9oTZL4ZICQGH53n+bPygw1be8HlmD33L3E8X0930cftR
X-Gm-Gg: AZFdTZezKAEBI+q9gJHKXTHv46AR4++IRAYVpQJS720i42LlKnsNiZJ3E0eqeGjjE3i
	4oSDn6L/CM23ReJl6RyUJtcAzB5/ao0Ow397Sk1ZhXXxoD/ymYE869oaLNr6WtxUR00FIpTBDrB
	XtCiPKKV2g+SBLZ64eY32Y9ah8lphVUNg+rs4SKx2B70fzKQGNsc3kgFo18bavFfP1IpWNVM9a0
	sLeOeUKO/Tf1oOy5f69pyushRgCHuzkg3a93xBV5nw+3WCD432OLvX0f5D4hhGYWEbVsSABzMX9
	GNyjtFsu8yMjaFO592xSoW0OL5Nh5W+/cA2/0mTaI/NF9AJCUd2MXu4UQijEsaqHw0uMsxJPV9W
	dxWLXyDvW4PGHXFi61u+vDbcsJ2A0q5Z6raVcV8SD+0npNQZ7cKJY6yz/dEcs+41xYOC2xwqGNj
	vj1rKdmJlGUCYIiUMD5CSdkwv+tswQQE6RI0HY7oQPXY8J9fVCZPzEhUNmEm8dBuDFXGyeucGb0
	+tNi4RYxeFbqgLsa9a0F5N8X/pHxw1n9YvFCoF+Kon+zLFYyMsw5z0rnm4jsgplbKZm7tj1cD6L
	c51PDi/VPrRUsmkv0CrrrtK6cRDW8b4tTGrOtglontyS7o12z7DPd9yIOLpFSMMAlu+YbcTeX37
	5u6k8bHAsd+uNBZIFBJyB6Vx8u07Y/SI8B+z85WlOn5abUJH1SPvbOb0/ODXCnjLtIQvfFGrbF+
	xJuFUgTyPEmT8YyRV6Fw==
X-Received: by 2002:a05:620a:40cf:b0:952:7539:e425 with SMTP id af79cd13be357-9562b2686ccmr125312885a.28.1797911798182;
        Mon, 21 Dec 2026 19:56:38 -0800 (PST)
Received: from localhost.localdomain (c-107-3-155-154.hsd1.ca.comcast.net. [107.3.155.154])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df42d568sm705280985a.23.2026.12.21.19.56.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 19:56:37 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH rdma-next v3] RDMA/core: Use the local IPv4 address for RoCE GIDs
Date: Mon, 21 Dec 2026 19:56:33 -0800
Message-Id: <20261222035633.12707-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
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

roce_gid_mgmt takes the IPv4 address of a GID from ifa_address.  For
an address with a peer address, ifa_address is the peer and ifa_local
is the address of the interface:

  # ip addr add 10.9.0.1 peer 10.9.0.2 dev veth0
  # cat /sys/class/infiniband/rxe0/ports/1/gids/1
  0000:0000:0000:0000:0000:ffff:0a09:0002

The GID table then holds the address of the other host and not the
local one.  rdma_bind_addr() to the local address fails with -ENODEV
and rdma_resolve_addr() ends in RDMA_CM_EVENT_ADDR_ERROR.

Use ifa_local, both when the addresses of a net device are listed and
when an address is added or removed.  Without a peer address the two
fields are equal.

Several addresses of a net device can have the same local address:
10.9.0.1/24 and 10.9.0.1/16, and now also 10.9.0.1/24 and 10.9.0.1
peer 10.9.0.2.  They share one GID, and removing one of them deleted
it.  Keep the GID until the last of them is removed.  The other
addresses are looked at only on Ethernet devices, the only ones that
get these GIDs, and not while the whole in_device is destroyed, when
every address is removed.

Fixes: 03db3a2d81e6 ("IB/core: Add RoCE GID table management")
Cc: stable@vger.kernel.org
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
v3: walk the address list only for Ethernet devices and not while the
whole in_device is being destroyed (in_dev->dead). inetdev_destroy()
removes all addresses under one RTNL hold, and the walk of v2 made
that quadratic (found by the Sashiko review of v2). Deleting a dummy
device with 40000 addresses takes 0.6 s on the base and with v3, and
4.0 s with v2 (x86-64, KVM).
v2: keep the GID while another address of the net device has the same
local address. Rebased on for-next (00beefb7c437).
v2: https://lore.kernel.org/r/20261216205405.60391-1-evanfengff@gmail.com
v1: https://lore.kernel.org/r/20261216035309.96056-1-evanfengff@gmail.com

Tested as v2 was, with the same results: in QEMU (arm64, and x86-64
with KVM) with rxe on a veth pair, 57 steps add and delete addresses
and compare the IPv4 GIDs with the local addresses. The base is right
in 19 and v3 in 57, and no step that is right on the base is wrong
with v3. New: 53 steps with devices that go away (deleted, moved to
another namespace, an MTU below 68), the address ioctls, addresses
that expire, a bridge and a bond; v3 is right in all. rping over a
peer address fails on the base and works with v3. KASAN, lockdep,
UBSAN and kmemleak: no report.
The wrong GID and the -ENODEV of rdma_bind_addr() also show on a
ConnectX-6 Dx (mlx5) with a 5.15 kernel and the mlnx-ofed-kernel 25.10
modules, which have the same two lines. The patch was not run there.
The walk remains when a primary address is deleted and takes its
secondaries with it. fib_del_ifaddr() walks the same list for each of
them: with 40000 secondaries on a dummy device that takes 4.6 s on
the base and 7.5 s with v3 (x86-64, KVM), on the loopback device 4.1 s
and 4.0 s. If that is too much, the check can move into the work item,
which runs without RTNL.
On a TUN device, which rxe accepts, the table is filled when the RDMA
device is registered and address events are ignored, before and after
this patch: not touched.
irdma, cxgb4 and usnic read ifa_address in their own code: not touched,
no hardware here.
Found and written with the help of an AI coding assistant.

 drivers/infiniband/core/roce_gid_mgmt.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/infiniband/core/roce_gid_mgmt.c b/drivers/infiniband/core/roce_gid_mgmt.c
index 59a504b648d5..dae13f48ebec 100644
--- a/drivers/infiniband/core/roce_gid_mgmt.c
+++ b/drivers/infiniband/core/roce_gid_mgmt.c
@@ -398,7 +398,7 @@ static void enum_netdev_ipv4_ips(struct ib_device *ib_dev,
 			continue;
 
 		entry->ip.sin_family = AF_INET;
-		entry->ip.sin_addr.s_addr = ifa->ifa_address;
+		entry->ip.sin_addr.s_addr = ifa->ifa_local;
 		list_add_tail(&entry->list, &sin_list);
 	}
 
@@ -921,9 +921,18 @@ static int inetaddr_event(struct notifier_block *this, unsigned long event,
 	struct sockaddr_in	in;
 	struct net_device	*ndev;
 	struct in_ifaddr	*ifa = ptr;
+	struct in_ifaddr	*other;
+
+	if (event == NETDEV_DOWN && !ifa->ifa_dev->dead &&
+	    ifa->ifa_dev->dev->type == ARPHRD_ETHER) {
+		in_dev_for_each_ifa_rtnl(other, ifa->ifa_dev) {
+			if (other->ifa_local == ifa->ifa_local)
+				return NOTIFY_DONE;
+		}
+	}
 
 	in.sin_family = AF_INET;
-	in.sin_addr.s_addr = ifa->ifa_address;
+	in.sin_addr.s_addr = ifa->ifa_local;
 	ndev = ifa->ifa_dev->dev;
 
 	return addr_event(this, event, (struct sockaddr *)&in, ndev);

base-commit: 00beefb7c43778cdada3dd1162fa31d86263ade0
-- 
2.39.3 (Apple Git-146)

