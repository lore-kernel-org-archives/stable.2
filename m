Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797641894;
	b=PnQSEmrnA5dShVRW2VbSEjojoXOP4j2OU0CIOLMNAlmdmjvOXxOrn/mEmR40WdaRUNqp
	 eL5jm4oP9xEhLfocXp3uuhvCgDII+RHFoPwLcIkO46xM5xWLq8jjgxGbRa7J+f2Is1e5o
	 b6ZmYoxr4CxAR5ZKt18O40ODvppviG66gt34oDr73LOvcy+Y5MYuLTT2N/uOW+JoGx5CJ
	 sl4C7P3p8mBXBM2sYPc5lifakSzOixJlG9QkIxNoAOMTLOiSmdh6hHiLcGo7KXhxH2Byt
	 84odg9y3KTw3CwUOm+eCa5ElCuJ+NgS2GST17JcSmRUhHqQutlbf2IY+OfFB5mzWqsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797641894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=drQDFlwuF43A1HnS+wILTATCs1t8H3V+DTs/gbgdLNo=;
	b=1D0d+rwbWSRpMhLSbNiO0kktCRJtPn8nlA5ohp5oau89cMsDcuWv4HYpMD5oxKCNETxB
	 PC1rUGL1aXSpZkRewGlMBE3RKA/L2HO7lAAKttfLKsLjzm0AXLmFUbDhnAxTQeyaDCwbW
	 mhme2KIgi1oRg+4Rjc+jH6NgxAVtzFPCDvUaxS6corka1h3m9tO04iKsVd0dTUVRvz+Xc
	 7TRkZ2d41OqimBgLrpjEj7NXAQN5/1x9KT3u7xvRJmm+FCnZIFsCJDRAEhDNlkl24adSe
	 SdBVJI1v0hMNr/QSSdL5ebnDFYiRFHCFfVsmLODzShjMFkRSLqUNZkKC0DNmFnHliNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=whoG4glR;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0393606A32E
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 00:58:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0393606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=whoG4glR
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-94f7bb4890dso266659885a.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 16:58:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797641892; x=1798246692; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=drQDFlwuF43A1HnS+wILTATCs1t8H3V+DTs/gbgdLNo=;
        b=whoG4glRT0tOtqvghC+L502stcB3kP24h8ZlAkfRAmFB/86ZKkxsiE5f0Jq/2gvF9w
         YDrB4Zi0Tyx0h4AH+DolwzTDWymOJqPWIJjKLCo20EVS3kM+moZmMmBQa7XJi4Mm+7uY
         6LOsULiFTav19DamCKDUHVxZk4ndsSQ8HOYyLyl2oioh5ULEte5MD/kvQeZG8UKCcxyY
         i/St7DQ6Nz0ROfYiWeaIQW70ZSy71YizciDbjNP6ZJstT65seLRYsP1ZY3k7KUgL7+Mp
         Xbvp7FA2J/JL9IpJ96+rv/JwsxD4KRQNG1Vzk2nc5A62LrNn9JYIlr00ldN32fK1SQcf
         2w5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797641893; x=1798246693;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=drQDFlwuF43A1HnS+wILTATCs1t8H3V+DTs/gbgdLNo=;
        b=Ymn7DWaM3/QJjfKAhYWD0AN/55OrU0EUTXWT2BTIJPufTkuJQKa3frHdHZttHbHno6
         +IBNsMlDKTgvc09f2mFFk6UbWiL0zTpMfoeIvweoRETyGoMJDzyEUJkCEW8XhFsW44qg
         a4/TaMLmfxK4G7WQRdHuI7CCl43AeoHD6/m82amt58l+d7APuxOoBY5W+nSpRby3FwPg
         lto5tmn9fvnwhUccgTVOPX2095UJ1frb12y7Wp1ZFNTMdgzDmwuJu1zYXYy/kn2xP+vo
         ewQHswuYaWh1Ra+ZsjQ41oslmgjgqb99VBhmhsOx0eh2uef4qMeYRnaGCB7vdc3lEDVW
         6k1g==
X-Forwarded-Encrypted: i=1; AL+hErEH/5T/fEv0srugb8k4T4r0aUwlGgBT98b2M0T1P+f5pPdVRanbzzj9VIznX+uVPxPcpRd6LkM=@vger.kernel.org
X-Gm-Message-State: AB4q+uETWd1lK74QKCUc0MtvED7yldxZg6u6tQ3lHoCcyerqxpufmcnV
	cirZvqvdFkRxvm7Pg+ftBTc8iNA9arShAiFuMq9M0pxP5rOqcPJIgta6nrZxk+h7
X-Gm-Gg: AZFdTZdRbWO95Z17lr+324wXGkUA0nXnmeOSfiIUYSZIW1JDtfamN50c88IVWF1q2BL
	eqjHNbUaBK2Nx+FMTFOnjv1/Eim75j1/tzwmnJnxONCVu93BW3zoBiLxPylFz8U7FFlaWtuC6mH
	TwOuNWggBQQjZMK4DVqB9UqezVstCnltyY2BKxycbkCnIH0wa8YInV+970Yox73El7JzSX6BkTD
	qWqFIANNlRNKmA5SCxiCEpozGTVL+d47YsF5YczHNQ+NQKKNU/Btxkl/mAcPKbMYM7P0emOQQoR
	QdgSUlsSg/hNdY3yLJyVIY6hCKjXLy2xUFoMAykZkX8xipK2PF9R/GlSAyOyKOcLYhxHBlfpwGO
	bDJiCALXhWES/KisMqFEmOONweZHaGw6gBzWEaYlN66LR+i1t/t5nZNiEKG1svg71PwxNQpfreL
	Mq7BBr+2qXAl9IMbn2fOu75WvTcx5u8f6eu5ErJeW0YEprMi6bBcNQim9ArFbET4JFraZtOeUAa
	cqCTpTklWoo218XcqWIJ4rFOx45og0zGWhoXcstT53bGdymAMHLRCrMQqPOi6K3F6mG8JQqYFGF
	1/yEnIx6IfmVRjotd8Se4bm3NqEksl5YueN+pINjysL9hLmnyKjnJ2OaeWSaub4GVwLy8xoH2VD
	MxKmb3Rhm4JlkCrpGDFzBYkcWwbQMHaamq7uUxmXEee9RNOild+n6MA7A
X-Received: by 2002:ac8:570f:0:b0:560:2dfc:148d with SMTP id d75a77b69052e-5606a50c8d2mr5693161cf.20.1797641892652;
        Fri, 18 Dec 2026 16:58:12 -0800 (PST)
Received: from localhost.localdomain ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a68193fsm2276331cf.24.2026.12.18.16.58.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 16:58:12 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>
Cc: Phil Sutter <phil@nwl.cc>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	stable@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH nf] netfilter: nf_nat_masquerade: use ifa_local when an address is removed
Date: Fri, 18 Dec 2026 16:58:07 -0800
Message-Id: <20261219005807.91220-1-evanfengff@gmail.com>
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

masq_inet_event() drops the conntrack entries that were masqueraded to
an IPv4 address when that address is removed from the interface.  It
takes the address from ifa_address.  For an address with a peer,
ifa_address is the peer and ifa_local is the address of the interface,
which is what inet_select_addr() gave to MASQUERADE:

  # ip addr add 10.2.0.1 peer 10.2.0.2 dev eth0
  (a flow is masqueraded to 10.2.0.1)
  # ip addr del 10.2.0.1 peer 10.2.0.2 dev eth0
  # ip addr add 10.2.0.9 peer 10.2.0.2 dev eth0

The entry is not dropped and the flow keeps leaving with the source
address 10.2.0.1.

Use ifa_local.  Without a peer the two fields are equal.

Several addresses of an interface can have the same local address:
10.2.0.1/24 and 10.2.0.1/16, or 10.2.0.1/24 and 10.2.0.1 peer
10.2.0.7.  Removing one of them leaves the address on the interface,
so keep the entries until the last of them is removed.

Fixes: 097f95d319f8 ("netfilter: masquerade: don't flush all conntracks if only one address deleted on device")
Cc: stable@vger.kernel.org
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
On nf (6902a2bb708c). Tested in QEMU (arm64): a router that masquerades
with nftables between two network namespaces, one UDP flow per case.
27 steps remove and add addresses on the outgoing interface (with and
without a peer, the same local address in two entries, a secondary,
link down, a new address set with SIOCSIFADDR) and check which
conntrack entries are left and which source address the next datagram
has: the base is right in 19, this patch in 27, and no step that is
right on the base is wrong with it. KASAN, lockdep and kmemleak: no
report.
One thing changes besides the fix: SIOCSIFDSTADDR, SIOCSIFNETMASK and
SIOCSIFBRDADDR remove the entry and add it again. For an address with a
peer they now drop the entries of the local address, as the last two
already do for an address without a peer.
With a masquerade rule loaded, deleting a primary address that takes
40000 secondaries with it takes 13.7 s on the base and 22.7 s with this
patch (QEMU without KVM): every removed secondary walks the address
list once more, as fib_del_ifaddr() already does.
Found and written with the help of an AI coding assistant.

 net/netfilter/nf_nat_masquerade.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/net/netfilter/nf_nat_masquerade.c b/net/netfilter/nf_nat_masquerade.c
index c2a85bd84af1..dfa0e09f7930 100644
--- a/net/netfilter/nf_nat_masquerade.c
+++ b/net/netfilter/nf_nat_masquerade.c
@@ -183,6 +183,7 @@ static int masq_inet_event(struct notifier_block *this,
 			   void *ptr)
 {
 	const struct in_ifaddr *ifa = ptr;
+	const struct in_ifaddr *other;
 	const struct in_device *idev;
 	const struct net_device *dev;
 	union nf_inet_addr addr;
@@ -199,9 +200,14 @@ static int masq_inet_event(struct notifier_block *this,
 	if (idev->dead)
 		return NOTIFY_DONE;
 
+	in_dev_for_each_ifa_rtnl(other, idev) {
+		if (other->ifa_local == ifa->ifa_local)
+			return NOTIFY_DONE;
+	}
+
 	memset(&addr, 0, sizeof(addr));
 
-	addr.ip = ifa->ifa_address;
+	addr.ip = ifa->ifa_local;
 
 	dev = idev->dev;
 	nf_nat_masq_schedule(dev_net(idev->dev), &addr, dev->ifindex,

base-commit: 6902a2bb708c4075d3de6ec18ab6a5864c4c1aa2
-- 
2.39.3 (Apple Git-146)

