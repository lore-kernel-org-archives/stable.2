Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798827865;
	b=IPxtAd9yWObfUua3r2wpkEAj2c1zAZJvzM66WtmFMMrkQ3NFjC3oLrgLh56wlBMjW25N
	 xkAZXQO6CY8+VQXQ8C7EgpDZtEd4tYIYJi0RTt4MAqMGO1XFbJxcq0Mz/LiOmdjnSkMLM
	 vJIEQ5pcUSJDojaxLXXgvnQuqD/LwEfujv9QfuQJGoLnguo/pwp1vssofTyEdsElKVt1e
	 b13+S9El5E9p4+bWYYNcfGRyXW6mxqpynmzOm1sIItFy5Sv6/cXMs6YK4qc7NrERAH+fG
	 VvKB2F+eArFro+gIzrpUJbJIz3MOncYIQ7FnTcyALe7NujPg1tNHp0pYep3gbVqNSWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N/xdV1NkwTE1AhzFx7TUiGQO3VIUtjdW4JhmA8tK4+U=;
	b=pWxD8Mm4SBRNKqN7casQSEATk8ctpKM8xCmOcq1/oM2r4vTSUH+j6ue7lvn9Vafe2A0+
	 mDGJ3aY/CWCagJZRnQ1ZgNQiw6hwFb/1+eO5Q82D3e0yT/awk0FwPx2s0AawD7y6UiJik
	 F9rc7TBQcbvXy4HFxH1SkJnYBZtIEMRWoMf0zK4SGEdQbcItWONBILhmSC7TlMIfitzte
	 H+p2u2kRaM6yIK8UrfTwe68kWDBov0OhlkrnAJH7JBOsHsKTRjIhEDOTYSzUOdgXBgu23
	 9/AEeYyHR033Z2n0GvShmrWsV+sMsaH4xMbwjlECpGSeVFfD9QJCrSK2GHOWZ7abWZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bmGPOetH;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1CE1606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 18:24:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1CE1606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bmGPOetH
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3bd0f5f2336so630678a91.0
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 10:24:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798827864; x=1799432664; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=N/xdV1NkwTE1AhzFx7TUiGQO3VIUtjdW4JhmA8tK4+U=;
        b=bmGPOetHkaRf+H9RM0G7PmfcKz9Gwx6SRY4wwDmjC6gH0DfBwP8X4SfgiGXzFwxWsr
         LfXC3uSGQnTKlaBRlOt2qPS7M9o6z/OAXnLQc14bm4Ahx6qLTEHwymXK1vbcY2Zl27Wd
         JChFTTiaXY27RSZJ7pzB0YsotV48rkyS/W/xE62JY6h8yp+IudRcEWbcXWpPEnNaRhc/
         rFWSy7CAH/CmgULBmvg3hVU2miMxCc7oU6UIM0G6epZjLj3q2az2l7skcvr0lqeHWTht
         9ezluWrH9Dc+BAHdsykdOL5/s4sC2nuDbuHHHVfBb2BYOK0L8Gfvb0+PxwBzVFZ6Kw3Z
         WDgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798827864; x=1799432664;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N/xdV1NkwTE1AhzFx7TUiGQO3VIUtjdW4JhmA8tK4+U=;
        b=uZrQp4TBZQWYwCMEk4D0RGoBnIeM1lSuVyyL/fzpNoigx6pIQ+u412jjP2AJclMs/c
         ATzXSxXBPTny7CIe/0PkF9WrcGDTwA+ekhp/NkmffrRrgANUFqoYD0UrS0ZRevfY5dI0
         6Zwvtqm4osxlC1YRVPeGHiUEDgYPY+vbvbVia5equ2HYU9NhG7UIY5zchXcotJKQ4V84
         ZlxvPDS2uToKHpNuUyO8kz8HDKUIwtF14XOKBN2qh6I2Xdc48aFg9yPOvuNXvnzkezai
         vnOGob6U5BzdQ6epccPbKP4Xe3c9Z8tsfAV5LT6DXosyQeU7AGmvKPzHOCs1u7tH64qd
         G+cw==
X-Forwarded-Encrypted: i=1; AL+hErFcJOl6aCRReQR4C6D1plUUSPh8y0FTuE7JLXbxaGQdCL/S72lxudRId+J46tltTMwrwGryXKI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJmh+dEAa5RhOe7Lmt24KH2saWNvnTbcdXpKGpbtmGt9RggppO
	GBVbE6zkAwtVRPO8msEeToyYyvh38Hf0oaselCgFcnN/Wjr37/CDwkuu
X-Gm-Gg: AZFdTZdRn+l51LI92mEhm+TqsexuXjEh587lMPO0fN0M8wVyI06rgyCTVUricE+cgzi
	mmkakCEEnY6KwEGAOtF8T7GdQB6wHZbEobozt6Nu87w6bt8qk+FaG6Y/O29OnLxICW9Zd8l2UPo
	o9Lvu6aOYIqFS/6WrRXsRWA3sme5avMacqKeaek55KDE8gHc5FBVClhYOf4Ll59RENssaTrr56c
	GAwLmGuAh+b3G8X+1t3YBL5/pmnJM9cixGQklGy7l9Isv6qLp/d3t4coEatdLvf+NI0Ey06u4wA
	3mHfoGz8Kf9FK1rhG3gDKvMQWzgpZB/bJ5ac8qKo8EReu0snL18o7vfxycOkbAF4LmI7ANeTuK3
	cO2C2J7Wxs4Kv4EfxRl7YoLDmSDUF7Bw/YutydAJ/ViGcio5RhZAqFb914eeNKEtQk5AmWPJ4Ix
	WvJqQ8F4vHhwL4sqO35nczZl5BIUVXvx9cPobcE7bRg7dIH9mYPFKN7MDEj8hcY6qqWG1pSF/Fn
	o3PPl2XjqWAxeG1E29kNwtpH4jWMGlhqBtGOmWV79pgwSv2Y3C3lZ28/0bQWzB/34+3p1FK/bMP
	/mEMG1Jj2F8hZq6NkzhHMGlFGcU86YgFIZCWNKoRoYDLz+tK0CvT6cBdpwXm
X-Received: by 2002:a17:90b:1c11:b0:3bc:188f:d86f with SMTP id 98e67ed59e1d1-3bc188fdbfcmr20675762a91.9.1798827864235;
        Fri, 01 Jan 2027 10:24:24 -0800 (PST)
Received: from vineet-kernel.. ([27.7.107.200])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbe762eb75sm24015402a91.3.2027.01.01.10.24.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 10:24:23 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: jv@jvosburgh.net
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: [PATCH net] bonding: fix use-after-free of current_arp_slave on release race
Date: Fri,  1 Jan 2027 18:23:59 +0000
Message-ID: <20270101182359.1848683-1-vineet789thakran@gmail.com>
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

In active-backup mode with arp_interval set, bond_ab_arp_probe() reads
bond->current_arp_slave under rcu_read_lock() only and, when it picks a
new candidate slave, stores that slave into bond->current_arp_slave with
rcu_assign_pointer().

__bond_release_one() clears bond->current_arp_slave before unlinking and
freeing the slave, then calls synchronize_rcu() and proceeds to free it.
If bond_ab_arp_probe() picks the slave being released and stores it into
current_arp_slave after the NULL store but before the RCU grace period
elapses, the grace period does not wait for that later store, and the
pointer is left dangling once the slave is freed. bond_ab_arp_commit()
and bond_arp_rcv() later dereference bond->current_arp_slave and can
read or write through the freed slave.

Fixing the ordering alone is not enough: an RCU reader can still load the
stale value during the grace period already in __bond_release_one()
before the store lands. Clear bond->current_arp_slave again, with
cmpxchg() to only clear it if it still points at the slave being
released, and take a second grace period when that happens, so any
racing store is either prevented or its effect is undone and waited out
before the slave is freed.

Found by reading the code. Reproduced with a kernel built with a delay
inserted between bond_ab_arp_probe()'s rcu_assign_pointer() and
__bond_release_one()'s unlink, under KASAN in a QEMU guest: the unpatched
kernel hits a slab-use-after-free read in bond_arp_monitor() reliably (5/5
forced iterations); the same build with this fix applied ran 19/20 forced
iterations through the identical window with no report. 400 iterations
of ordinary enslave/release with no inserted delay did not reproduce it
on the unpatched kernel either, which is expected given how narrow the
race window is. Selftests were not run.

Fixes: b0929915e035 ("bonding: Fix RTNL: assertion failed at net/core/rtnetlink.c for ab arp monitor")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Setup: net a3aa9c4fb370, arm64 QEMU, KASAN, BONDING built in. bt0 in
    active-backup mode, arp_interval set, two veth slaves s1/s2. A test-only
    build added a delay between bond_ab_arp_probe()'s store into
    current_arp_slave and __bond_release_one()'s unlink of s1, to force the
    race deterministically; this delay is not part of the patch.
    
    1) Bug exists (unpatched, forced race, 5/5 iterations):
        BUG: KASAN: slab-use-after-free in bond_arp_monitor+0x41a8/0x4478
        Read of size 8 at addr fff00000073a9808 by task kworker/u8:0/12
        Allocated by task 67: ... bond_enslave+0x3ec/0x4ca8
        Freed by task 70:
         kfree+0x2ac/0x4b0
         slave_kobj_release+0x4c/0x70
         __bond_release_one+0x8a8/0x1370
         bond_release+0x1c/0x30
        Kernel panic - not syncing: Oops: Fatal exception
    
    2) Root cause: bond_ab_arp_probe() stores the slave being released into
    bond->current_arp_slave after __bond_release_one() already cleared it
    and entered synchronize_rcu(); the grace period does not cover the later
    store, and bond_arp_monitor() (inlining bond_ab_arp_commit()) reads the
    freed slave on the next tick.
    
    3) Bug fixed (same forced-race build, this patch applied, 19/20 forced
    iterations through the identical window): no KASAN report, no oops.
    
    Also run: 400 enslave/release iterations of the unmodified bonding code
    (no inserted delay, no test build) produced no KASAN report either,
    consistent with a window this narrow needing the forced delay to hit
    reliably.
    
    Not covered: other bonding modes (the same pointer is touched only in
    active-backup ARP monitor code), selftests, a transmit-hash issue seen in
    the same file that is a separate, lower-impact bug and is not part of
    this patch.

 drivers/net/bonding/bond_main.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_main.c
index 6692583044c9..6ec1bb4366ab 100644
--- a/drivers/net/bonding/bond_main.c
+++ b/drivers/net/bonding/bond_main.c
@@ -2615,6 +2615,11 @@ static int __bond_release_one(struct net_device *bond_dev,
 
 	unblock_netpoll_tx();
 	synchronize_rcu();
+
+	if (unrcu_pointer(cmpxchg(&bond->current_arp_slave,
+				  RCU_INITIALIZER(slave), NULL)) == slave)
+		synchronize_rcu();
+
 	WRITE_ONCE(bond->slave_cnt, bond->slave_cnt - 1);
 
 	if (!bond_has_slaves(bond)) {
-- 
2.43.0

