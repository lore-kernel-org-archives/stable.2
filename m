Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796106584;
	b=zXHFuSH0z7puV0L30I8HQV/WPi0DWACeL+tSlzT8pcsgyd46098KI3kGmNYcCWQH0i5G
	 hOCn+wJ1EPqsFcHVroL1qbOizVmgFL+pOELURw7Hb7lUr0IFNKyq3+pi0wqkcteaKxFpE
	 VLmvLXX04leAkFikmmlPycGscL6yQwRbENnQ5H9cAjVm6P3yXuLUg4HLomvAyYl8Ex6kT
	 UpKXID0oToh84B1g+idJ29knAESJnfqT4P7fv7M/36Uw7KA91RDFk5asHZJXiKqtJ5sE2
	 2/m+G6oGwVKJq/14LpuQR0XendD1l2iddqFeISF/dwl1wkWdY1U9SwJ0wcASVOES9PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796106584;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=kQ/YXLvl7c3Al4H/ZZm9RvOhTPAQibInAir6i7h8u3s=;
	b=jAoyCyyd7w1oyZx7xFeCI2aj7CHRezCHwBNeeOUbRE41rsvFiIGh2dOHYwBIv3OvgANk
	 hDQXsdzO4DA7X5ZqGyCoFe3LmRigKNZGI3lHBE+O64O4/ol9MTYYGqxLOqrFXDTZyMYze
	 DkaffqfuoPsN8+ZZ38tE/xSxK1wl+zHOWB+Ub89Uuap2jK8X4J2guj39Ol1nQoZmDzXMp
	 1l7rFzuxk8qT+khbDQuzhDCpL09F68BQeKKuRXHOVmM3LIUMIdAV783BeEMPAmJ9UFEuh
	 KQoMYy46YY8+0aMr4s/UqFiy80XeXjKbGrge5twTNSDByp7Ulh8sMgivEy1Cdw8oEtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="jNK0kb/8";
	arc=none smtp.remote-ip=91.218.175.18
Received: from mta0.migadu.com (out-18.mta0.migadu.com [91.218.175.18])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00B71606A32F
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 06:29:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00B71606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jNK0kb/8
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=clvaed/c4hq986fjZIJB7SdOwGrW9cfAHHZtPYJFJG0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796106582; v=1; x=1796711382;
 b=jNK0kb/8qmS5sy5NDlR1Erb9wXGEAbXau2Pt4fqjoOMMr0ROhP8fyJ+XRJdr63w9iiU4fCGk
 uVLEP2r+7XtyMrDCi4mM+dDx7q4Akhgcsw8bh/46thvy5VPhjzq2W00qr/XN/ZaBPNiu0khPxNO
 l175ioYbjAlapS4fJOmhxc1E=
X-Envelope-To: stable@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id fd7cd15beb6c8228;
	Tue, 01 Dec 2026 06:29:42 +0000
X-Mizu-Trace-ID: fd7cd15beb6c8228
X-Migadu-Flow: FLOW_OUT
From: Hangbin Liu <hangbin.liu@linux.dev>
Date: Tue, 01 Dec 2026 14:29:16 +0800
Subject: [PATCH net v2 1/3] Revert "bonding: do not set usable_slaves for
 broadcast mode"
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-bond_broadcast_updelay-v2-1-969e1844f2c4@kylinos.cn>
References: <20261201-bond_broadcast_updelay-v2-0-969e1844f2c4@kylinos.cn>
In-Reply-To: <20261201-bond_broadcast_updelay-v2-0-969e1844f2c4@kylinos.cn>
To: Jay Vosburgh <jv@jvosburgh.net>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Tonghao Zhang <tonghao@bamaicloud.com>, 
 Nikolay Aleksandrov <razor@blackwall.org>, Shuah Khan <shuah@kernel.org>
Cc: "jiangjiehua (A)" <jiangjiehua1@huawei.com>, 
 Hangbin Liu <hangbin.liu@linux.dev>, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Hangbin Liu <hangbin.liu@linux.dev>, stable@vger.kernel.org
X-Mailer: b4 0.16.0

From: Hangbin Liu <liuhangbin@kylinos.cn>

This reverts commit 45fc134bcfadde456639c1b1e206e6918d69a553.

The reverted commit 45fc134bcfad ("bonding: do not set usable_slaves for
broadcast mode") assumes the bond updelay always applies. However, based
on bonding.rst section 13.1 paragraph 4 and commit f8a65ab2f3ff ("bonding:
fix link recovery in mode 2 when updelay is nonzero"), when a slave is
enslaved and there are no active slaves, the slave should become usable
immediately once its link comes up, updelay should be ignored.

Before this revert: with no active interfaces, the only slave still waited
out the 1000 ms updelay before being brought into use.

  [  154.846629] bond0: (slave veth0): link status definitely down, disabling slave
  [  154.849879] bond0: now running without any active interface!
  [  159.544736] bond0: (slave veth0): link status up, enabling it in 1000 ms
  [  160.586299] bond0: (slave veth0): link status definitely up, 10000 Mbps full duplex
  [  160.603278] bond0: active interface up!

After this revert: the first slave can be used immediately on link up.
Subsequent slave veth2 still honor the 1000 ms updelay.

  [   94.106425] bond0: (slave veth0): link status definitely down, disabling slave
  [   94.109130] bond0: now running without any active interface!
  [   98.272494] bond0: (slave veth0): link status up, enabling it in 0 ms
  [   98.273279] bond0: (slave veth0): link status definitely up, 10000 Mbps full duplex
  [   98.275056] bond0: active interface up!
  [  110.855705] bond0: (slave veth2): Enslaving as an active interface with an up link
  [  111.904688] bond0: (slave veth2): link status definitely up, 10000 Mbps full duplex
  [  114.608488] bond0: (slave veth2): link status definitely down, disabling slave
  [  117.624491] bond0: (slave veth2): link status up, enabling it in 1000 ms
  [  118.664636] bond0: (slave veth2): link status definitely up, 10000 Mbps full duplex

The stale-empty side of the problem that revert this one is addressed
by the follow-up patch in this series, "bonding: update slave array on
link change for broadcast mode", which rebuilds the array on link
transitions, together they keep ignore_updelay correct in both directions.

Cc: stable@vger.kernel.org
Signed-off-by: Hangbin Liu <liuhangbin@kylinos.cn>
---
 drivers/net/bonding/bond_main.c | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_main.c
index 042d7c75548f..d6675e87d06b 100644
--- a/drivers/net/bonding/bond_main.c
+++ b/drivers/net/bonding/bond_main.c
@@ -5140,18 +5140,13 @@ static void bond_set_slave_arr(struct bonding *bond,
 {
 	struct bond_up_slave *usable, *all;
 
-	all = rtnl_dereference(bond->all_slaves);
-	rcu_assign_pointer(bond->all_slaves, all_slaves);
-	kfree_rcu(all, rcu);
-
-	if (BOND_MODE(bond) == BOND_MODE_BROADCAST) {
-		kfree_rcu(usable_slaves, rcu);
-		return;
-	}
-
 	usable = rtnl_dereference(bond->usable_slaves);
 	rcu_assign_pointer(bond->usable_slaves, usable_slaves);
 	kfree_rcu(usable, rcu);
+
+	all = rtnl_dereference(bond->all_slaves);
+	rcu_assign_pointer(bond->all_slaves, all_slaves);
+	kfree_rcu(all, rcu);
 }
 
 static void bond_reset_slave_arr(struct bonding *bond)

-- 
2.56.0

