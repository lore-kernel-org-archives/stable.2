Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797906800;
	b=wS1rZS+3aMsW9KpiP+M4AvG2n7KMciH/Hy13UcCSh3zupVRx2i1ytWLezgIB5M7bzGBT
	 ne8XbX4UueE/2Vq9SAiBI5nHWUd3f+iIqLOhoqh3yhWy73Ow8GNYBaYUb/4M6MOZu+ZNW
	 b9dKjtR3tA8ssZX7x77GAwv6oEYSD5EGKRYnW/0AcJ1Wt/3Hxt3l3pah26JvHaCRnAAD+
	 6t1B+OS+LkN6LaNA8pMKZlB5qc28id1FirfTt3YVe/CltgMURceqkwN1GDOLtr31mBseL
	 DlECJDchg1LVnS9zBa/cRxh7gJF2gRUEExIiRRWefXZwWdspVuEo4tn7Q5dbAt6rFoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797906800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mGC1FntZSrLIWZ/sjUHQZsqciQZPTrK1rUHyyedRG4I=;
	b=ugINFNrO7OG/FlWsVx333F2ZV1jxPsUNwPhnQONIhkMqgX61jKTOYO64/l92mnVbR6oK
	 27nIuc/83umhfCnUsPoN123tZ9QY4fKVRJQnzPO94yAkARuq47/FqDmZJk1xFBvDZc7PR
	 +RE5bXnGcCpUY/KEd+jFx29LvxmqgjFhzqfaRnGqBtnGnIEs1awa6NqlRD22wwif7ZcqT
	 tMZdAX8Pm9LQCbwyFOmb/lYzujzITn3sGAtGZVQsur0kFNCjmkwKfM9QxVyyGLqctPXwO
	 JO+Q17EmYpX2R9XcJPzHWN045q9gupTciUjYDAjEtENCY+pAUoQpWWK/NBnWLz3dc9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IvwAsIkA;
	arc=none smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EFF9606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 02:33:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EFF9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IvwAsIkA
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-924848d319bso2298086d6.3
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 18:33:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797906798; x=1798511598; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mGC1FntZSrLIWZ/sjUHQZsqciQZPTrK1rUHyyedRG4I=;
        b=IvwAsIkALZ+Zw0sZXqqoI3CqrdGku9op+8MMQ/zKLa2uE/2cyZ8q8QQ9/ocSIWyM7x
         0lA0m9BOHX/qEPXcmXoASt3LxA/ZU0TvSDlQiUo7/AdMFZQtZ7inuXRAnMKvb7QCEwmS
         SK3sM3N0Imo2Amd+qokfpnLupdSCiTOqMsw03pcEMJC9dGuOI8MGey3Ybin8Eil9ynXB
         w80p4ZJ49Qldg7UWw5QdWoM8AYXyXNtN61K99ob2bOd8Af3eMnTByqUCHFEieCVo76vm
         QR/lcZiW3voYEdnJWdn1kYbrhH3baeMrqJle3XE/tedo4ERZ/LB7vgXDCeFfnaig25F1
         worA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797906798; x=1798511598;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mGC1FntZSrLIWZ/sjUHQZsqciQZPTrK1rUHyyedRG4I=;
        b=memymm+L0OEP1EUnjw7ivjiCRmcylccp9kQnN1r0BJi/H6fjF04wYnJiZze+C/y3td
         jTeZtEkbweg8vr3mJ0lXd6yyNRPgS9uOwwdcyNC9Rl1VCro+X0GoeGpgk8rtUF2faRs6
         e5HYWWKVBJXeaeQEAqoqgNyO3dTM3deWv+EaQ65fBYiP6Bt+RfxlsodDZfAelBrem2cH
         bJKLfQqDo1bbDzVhBne4topAlf7F0QBcrKyq0PHIxAIPRH0i3JIlAhznqV3L5QfFQEMZ
         RQHgkQhvt3xXAJR+eyFqT2QYQbqH7mAnXbBpL/iXf6gaFWXrxElPlwIawbtUAfMJM7XF
         G/iw==
X-Forwarded-Encrypted: i=1; AL+hErHJiZFO79pT8q9+VP/WKc1Hs8cWx7hyPR+8zcYke/RdNyIAh/kmPzM8rcfT5IlKYhZ1SKuOG9c=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5RyJryyqSyVrK9mmcAD+G//1lzLac88Eonkf95Hog2kXhKu9M
	RRu/3bgEJk7m0BCf+7Z2781RUjxg0SF8EICEjw1F+Z5xJle5BhhspQOv
X-Gm-Gg: AZFdTZdrVQ1+rmKF4QXNgQo+VJKp9lsKHeP85VYlsgPLZIXCHsz7x47AxrLjo0TOFR0
	5CsttfBEoRGozSMpKvgnXjThVpWuRCiZR/827A6Jh+unOzlWghvikz5RpSiUeNHjTA9pzjzw84V
	vUieKfENTJvNLOukiozyH7kdUteN7xYj/Dm8XzVPrgsNWpbNGCzzhhE3s4Q9tjEgQ5EaGW4Gr3x
	43aFVEZ7XCD7eWuKzK4iiWmYkkrr4W7GkJuDCDqFq17b32a6Si9EIHTyAPFTwBpeAa/6auXUqoG
	55sjidECzwzInIVWl8zrHQ5KxvJEB3uWOpSBveRHCfKY4wdGvMKdf94+HCBq/iurZriayeFAOIw
	MhJBujKJ8MhZ3JBuWFi4y6uTujPNVweUNX1stcR4w7zhEy+kRNQjSBmmYvF1hZyiiIx43fqJyA5
	Bymgf5TqbTzErXb1bK1GY2bNnfy9TMA4LpM+Ofcjd9Ymz1eDuJ58Wv+uuhKsClWBwrhUncQpR9A
	tXwyZXz3sR0jKEF4nsIz1STvHbjlneGxstBYVWzfXqtH8fXMKemPPdNtzSOGeZkZ1wI0tkAu0oZ
	kc2Dv+p//yDX3wovkVZ2jhZ+nyPL9aRDs89Agr/0LJJgPePJfbglnl8RKufqlhE8ApCiKwXg5sn
	WxY/HOKodeGf9CKv9T7GHVLTOeiEzwQWTwRzno3/ajOM1h32fdDskb5utS5OvfSMRjdieCbjzBQ
	McKKU=
X-Received: by 2002:ad4:4ea5:0:b0:924:8be6:449c with SMTP id 6a1803df08f44-9249fb79747mr18274106d6.2.1797906798494;
        Mon, 21 Dec 2026 18:33:18 -0800 (PST)
Received: from localhost.localdomain ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9247821802fsm62944686d6.9.2026.12.21.18.33.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 18:33:18 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>
Cc: Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Mahesh Bandewar <maheshb@google.com>,
	Krister Johansen <kjlx@templeofstupid.com>,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH net] ipvlan: use the local IPv4 address, not the peer address
Date: Mon, 21 Dec 2026 18:33:12 -0800
Message-Id: <20261222023312.49633-1-evanfengff@gmail.com>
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

ipvlan keeps the IPv4 addresses of its interfaces in a table and looks
up there which interface a packet is for. The table is filled from
ifa_address, which is the peer's address when an address has one.
After

  ip addr add 10.4.0.11 peer 10.3.0.254 dev ipvl0

the table has 10.3.0.254 for ipvl0. Packets for 10.4.0.11 are not
delivered to ipvl0. A second interface with the same peer is refused
with "Address already assigned to an ipvlan device". In the l3 and l3s
modes, packets that the other ipvlan interfaces send to 10.3.0.254 are
delivered to ipvl0.

Use ifa_local in the address notifier, and pass it to the inetaddr
validators.

An interface can have one local address in several entries, such as
10.4.0.31/24 and 10.4.0.31 peer 10.3.0.254. Accept an address that the
interface already has, and keep it in the table until the last entry
with it is removed. When the whole in_device is destroyed, every
address is removed and the other entries are not looked at.

Fixes: 2ad7bf363841 ("ipvlan: Initial check-in of the IPVLAN driver.")
Fixes: 3ad7d2468f79 ("Ipvlan should return an error when an address is already in use.")
Cc: stable@vger.kernel.org
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
On net (f998ab28f0c6). Tested in QEMU (arm64): two ipvlan interfaces on
one veth in two network namespaces, a third namespace as the other
host, in the modes l2, l3 and l3s. 39 steps per mode add, delete and
change IPv4 addresses (with and without a peer, the same peer on both
interfaces, one local address in two entries, secondaries with and
without promotion, the address ioctls, a lifetime that runs out, link
down, a move to another namespace, the interface removed) and check
with ping which interface has an address and whether the other one may
take it. Of the 117 steps the base is right in 57 and this patch in
117; no step that is right on the base is wrong with it. KASAN,
lockdep and kmemleak: no report.
The 117 steps were also run on x86-64 (KVM) with linux-next 20261218:
the same results; KASAN, lockdep and UBSAN: no report.
With 20000 addresses on one interface, adding them takes 16.7 s on the
base and 15.6 s with the patch, and the move to another namespace,
which removes them all, 0.4 s on both. Deleting a primary address
that takes 20000 secondaries with it takes 3.2 s on the base and 4.7 s
with the patch: every removed secondary walks the address list once
more, as fib_del_ifaddr() and ipvlan_del_addr() already do.
What changes besides the example above:
- ivi_addr is the local address for every validator. Besides ipvlan
  only prestera reads it: it refuses a multicast address as the first
  address of a device. That test now sees the local address and no
  longer the peer. I have no such hardware.
- An ipvlan interface accepts an address that it already has:
  10.4.0.41/16 beside 10.4.0.41/24 was refused with EADDRINUSE. Without
  this part, 10.4.0.31 peer 10.3.0.254 beside 10.4.0.31/24, which is
  accepted today, would be refused (4 of the 117 steps).
- A local address that another ipvlan interface has is refused also
  when the peers differ. It was accepted and did not work.
Found and written with the help of an AI coding assistant.

 drivers/net/ipvlan/ipvlan_main.c | 22 ++++++++++++++++------
 net/ipv4/devinet.c               |  2 +-
 2 files changed, 17 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ipvlan/ipvlan_main.c b/drivers/net/ipvlan/ipvlan_main.c
index 5732b167c5b3..1532e23ddb4d 100644
--- a/drivers/net/ipvlan/ipvlan_main.c
+++ b/drivers/net/ipvlan/ipvlan_main.c
@@ -1046,12 +1046,14 @@ static int ipvlan_add_addr4(struct ipvl_dev *ipvlan, struct in_addr *ip4_addr)
 	int ret = -EINVAL;
 
 	spin_lock_bh(&ipvlan->port->addrs_lock);
-	if (ipvlan_addr_busy(ipvlan->port, ip4_addr, false))
+	if (!ipvlan_addr_busy(ipvlan->port, ip4_addr, false))
+		ret = ipvlan_add_addr(ipvlan, ip4_addr, false);
+	else if (ipvlan_find_addr(ipvlan, ip4_addr, false))
+		ret = 0;
+	else
 		netif_err(ipvlan, ifup, ipvlan->dev,
 			  "Failed to add IPv4=%pI4 on %s intf.\n",
 			  ip4_addr, ipvlan->dev->name);
-	else
-		ret = ipvlan_add_addr(ipvlan, ip4_addr, false);
 	spin_unlock_bh(&ipvlan->port->addrs_lock);
 	return ret;
 }
@@ -1067,6 +1069,7 @@ static int ipvlan_addr4_event(struct notifier_block *unused,
 	struct in_ifaddr *if4 = (struct in_ifaddr *)ptr;
 	struct net_device *dev = (struct net_device *)if4->ifa_dev->dev;
 	struct ipvl_dev *ipvlan = netdev_priv(dev);
+	struct in_ifaddr *other;
 	struct in_addr ip4_addr;
 
 	if (!ipvlan_is_valid_dev(dev))
@@ -1074,13 +1077,19 @@ static int ipvlan_addr4_event(struct notifier_block *unused,
 
 	switch (event) {
 	case NETDEV_UP:
-		ip4_addr.s_addr = if4->ifa_address;
+		ip4_addr.s_addr = if4->ifa_local;
 		if (ipvlan_add_addr4(ipvlan, &ip4_addr))
 			return NOTIFY_BAD;
 		break;
 
 	case NETDEV_DOWN:
-		ip4_addr.s_addr = if4->ifa_address;
+		if (!if4->ifa_dev->dead) {
+			in_dev_for_each_ifa_rtnl(other, if4->ifa_dev) {
+				if (other->ifa_local == if4->ifa_local)
+					return NOTIFY_OK;
+			}
+		}
+		ip4_addr.s_addr = if4->ifa_local;
 		ipvlan_del_addr4(ipvlan, &ip4_addr);
 		break;
 	}
@@ -1102,7 +1111,8 @@ static int ipvlan_addr4_validator_event(struct notifier_block *unused,
 	switch (event) {
 	case NETDEV_UP:
 		spin_lock_bh(&ipvlan->port->addrs_lock);
-		if (ipvlan_addr_busy(ipvlan->port, &ivi->ivi_addr, false)) {
+		if (ipvlan_addr_busy(ipvlan->port, &ivi->ivi_addr, false) &&
+		    !ipvlan_find_addr(ipvlan, &ivi->ivi_addr, false)) {
 			NL_SET_ERR_MSG(ivi->extack,
 				       "Address already assigned to an ipvlan device");
 			ret = notifier_from_errno(-EADDRINUSE);
diff --git a/net/ipv4/devinet.c b/net/ipv4/devinet.c
index 1e9d988849c9..6a95d36f6660 100644
--- a/net/ipv4/devinet.c
+++ b/net/ipv4/devinet.c
@@ -527,7 +527,7 @@ static int __inet_insert_ifa(struct in_ifaddr *ifa, struct nlmsghdr *nlh,
 	 * the assumption that validators are checking the address itself, and
 	 * not the flags.
 	 */
-	ivi.ivi_addr = ifa->ifa_address;
+	ivi.ivi_addr = ifa->ifa_local;
 	ivi.ivi_dev = ifa->ifa_dev;
 	ivi.extack = extack;
 	ret = blocking_notifier_call_chain(&inetaddr_validator_chain,

base-commit: f998ab28f0c6bbb102422bdec090ed008ddc5103
-- 
2.39.3 (Apple Git-146)

