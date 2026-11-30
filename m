Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796056420;
	b=QlUpTNZnu+a2yrWu7C3rG9czrEGTkma9Dd405z/Ix7ojl8UkM6hRefQ9LdtViEG8TIEj
	 yEnL2xcoCoBYUrdIwy5k00748Tqa/9MVy1ovpP0TgXKRHK8EJhaWlsLUxQwWC8uiguBv5
	 OVCux3NwHwLT6qIFGWRrKoShSTP/y1byhiZkcYolyeA65gQjxjhGvJv/WC1fGQYAmgACh
	 XcZ0gnQyFQQqgNdDgyWwQiQ7LTYMSFIIua3NvojCGl280FmVwTyqpu6N4RKvjbRXJWy72
	 nH9rwXUKGShrbiKB/1xOn76ZnsiTzSuZ1OtVu33u7lSiqKW8Y8RRL9We61E/QzRQmEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GGfO0ZA8rL4h6k1idTbB3N6xt1dPa1dwOyHqV6jefKA=;
	b=OhyRzuNcIo9pWtQ7MfKHNHdJRxDYk5/M1RFoLq/Psor+MbVRhu303JgYysb2lAoT6sUG
	 P0xuRXQeIeexbkplImszM6FfNeM02Qeo0wEp82wt042AnIysVQLhQ3f+vXFS4O9octVxc
	 jGEKeDrxG6qpPHOQeTZRgDV9EUUkDeUTIrimFr6mQSNM18TEusLimJFYCHlz7b7H0J/o/
	 RMa6G9pCV7Vdw7WYsseGi//GP8Y4CYj0/QCBdo4veGFx2HwK56r7Hlb2BZkaxvCWNBuec
	 S7jmF783QI9ekswWz06CP2eXNbe4dPmQxaJAMrip017MQlSTzwMf3uh381jRfKpenVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OAeKoA9C;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F7A1606A334
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 16:33:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F7A1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OAeKoA9C
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8a0880a46e7so6337176b3a.1
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 08:33:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796056418; x=1796661218; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GGfO0ZA8rL4h6k1idTbB3N6xt1dPa1dwOyHqV6jefKA=;
        b=OAeKoA9CZqxGDEbmwIyMRzARH0biY/4ljk+WNO2jBIVJl4OQRU1W4nQ48HP9qCy0mu
         8ClkPZ9OoFG5dmqbASbi7u0J0+RNwQiURLOuU4vLECANy12OueLxtSk1JAHosZvqSPqc
         L1YX+ql/U0yu6T4nYMryk/drqnn+yfv4rEQ4BmEJXzDBLGnFhr3KgknX9sNIPnrAP79I
         mwj6A84OM5AKmh2F+yjvU+Jxd1DGNN1anoXdgrK1KiDgyM++pE5NCbH8Ufb8czkhTJUY
         jo4yoi98dDdaFxY+vXcioWrc8k0KixLGrQINa4i4SPPElhRSBIDWSKw3Uyst4+Fg+kqy
         auvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056418; x=1796661218;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GGfO0ZA8rL4h6k1idTbB3N6xt1dPa1dwOyHqV6jefKA=;
        b=sIVu4yd5E4VmAcJNy8z9XTYmkVgo/0HvYwU7sNT3bW5C4VIIPIHxMVP15t/iWViYOL
         cOAzh0vXzkSc6cyBXudCBCmd9Q45/3E3U9jt/OPOUzcvmxBEGkySsxcnmEOoKSg1+oXp
         IXceGzj7LOG/aVEvgRkc8QB8YuZcK79RGfm9vST2OWIfftgWFiFFXqN/nZ+Vrgrk/fc/
         gO0dktsB98d6eRiMSM6ukxjyRbtHOkW6KlEnNRbpsNsgZqJ/7l4MY6HT/5t7WGkjJ7Ly
         rPSXhQ3vN3sWHdJYfCdE6+QVFoNi6giX++Utw/P3r5XQuwtw2vdXn+pAXkv5EfTSiVWx
         f9Ow==
X-Forwarded-Encrypted: i=1; AL+hErFl2x/1JchVFRGvc3456furfv9J+Zk+OWIRwnQURMIGibkwRSbyyHWWZyS5vJcdwCasmDNi/mk=@vger.kernel.org
X-Gm-Message-State: APuU4Z95DCNOEd6ocdHArGZrS9eAUjPQu8r/eiEerZcx1UTSRCd2P3CE
	Lb7lUtTNvgUNr0U2Oafa9kDEPiHCgGsRytrhw+NAHATe4+NxF+06oDOYCkn85SoH
X-Gm-Gg: AZFdTZd9w5VG/uL5m1iSAyDKXeS3yvFJNv1ZgU2fsm4kZ6jwIlCly3H8WiNF7LaCEQN
	hlMh+LLHB0JMtMLvuEQfJyIPSQEwyhu2+KSDu6Q1pEPWnRYh0ID2zblkU13C4Dpk2j5jS+9hUr2
	4+6Zcr40H0xhEodyWsOMvYq+Vv6iyDeeWu7vh+MKxoJS11U9WtZRWqhzRfALT5NJNP2M3IWInC/
	68uF1w7TtkL+MWNVHWtLsjeSdQj4w9356VR8PRZ1rBoGle9Eev/gv3D1pkLDitUxKyhPiRcKbWL
	0+/bmH7isFEqe1CI0xm91f4JdYSvPFbYAVEWdmPY+NkoZN9rUIRo2uPrT58Fe2sUPxPJVBCqWCS
	sC1W68T6cqVktyEFlcEzehq4k7c3lc+UTRTVDPfR2tLh0yFQN+EmhIcxjMe85KPWBg1dSEB7cNB
	D87iEIuApcluGCjKIBeM1eejV7u2Ly68NAMxRTSkeWV5puChAyuSMlzUFD+tbwDFDjbvuyZCwy4
	XypiQIAoRW05YgI/tZvixaVpl9Fe/fNUT93pjYElH5vcKk4R0gS/lirLLXt9vRbh9flkRx87bsb
	xw4Lywq6OnvEhrav3/ufYZh+1VzhCC+ahE7CwjYaNwkhZtt808acOx4=
X-Received: by 2002:a05:6a00:13a2:b0:8b6:ac2e:a340 with SMTP id d2e1a72fcca58-8c7dd306849mr25018737b3a.16.1796056418058;
        Mon, 30 Nov 2026 08:33:38 -0800 (PST)
Received: from dl380p.taila420a2.ts.net ([240b:10:ff26:df00:7436:b499:3aa7:ccac])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45756sm18201395b3a.27.2026.11.30.08.33.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:33:37 -0800 (PST)
From: Yasuaki Torimaru <yasuakitorimaru@gmail.com>
To: steffen.klassert@secunet.com,
	herbert@gondor.apana.org.au
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH ipsec] xfrm: account each XFRMA_MIGRATE attribute in xfrm_migrate_msgsize()
Date: Tue,  1 Dec 2026 01:33:21 +0900
Message-ID: <20261130163321.2863669-1-yasuakitorimaru@gmail.com>
X-Mailer: git-send-email 2.54.0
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

xfrm_migrate_msgsize() sizes the migrate entries as a single
XFRMA_MIGRATE attribute holding num_migrate structures, but
build_migrate() emits one XFRMA_MIGRATE attribute per entry through
copy_to_user_migrate().  The estimate is short by one attribute header
for every entry after the first: 4 * (num_migrate - 1) bytes, up to 20
bytes for XFRM_MAX_DEPTH entries.

The slack in the skb head usually hides this.  When the skb gets less
than 4 * (num_migrate - 1) bytes of tailroom beyond the requested size,
the last nla_put() in build_migrate() fails with -EMSGSIZE and
xfrm_send_migrate() hits BUG_ON(err < 0).

On v7.4-rc4 with x86_64_defconfig plus CONFIG_XFRM_MIGRATE=y (and
CONFIG_XFRM_SUB_POLICY not set), an XFRM_MSG_MIGRATE request with three
entries, XFRMA_KMADDRESS and XFRMA_ENCAP asks for 384 bytes, gets 384
bytes of tailroom and writes 392:

  kernel BUG at net/xfrm/xfrm_user.c:3670!
  Oops: invalid opcode: 0000 [#1] SMP PTI
  CPU: 0 UID: 1000 PID: 71 Comm: migrate_poc Not tainted 7.4.0-rc4 #4 PREEMPT(lazy)
  RIP: 0010:xfrm_send_migrate+0x382/0x3b0
  Call Trace:
   <TASK>
   km_migrate+0x90/0xe0
   xfrm_migrate+0x472/0x790
   xfrm_do_migrate+0x29b/0x380
   xfrm_user_rcv_msg+0x19d/0x3d0
   netlink_rcv_skb+0x57/0x110
   xfrm_netlink_rcv+0x2c/0x40
   netlink_unicast+0x278/0x3a0
   netlink_sendmsg+0x21d/0x460

The request needs CAP_NET_ADMIN over the network namespace only; the
trace above is from uid 1000 after unshare(CLONE_NEWUSER | CLONE_NEWNET).
The caller first adds a policy with one transport mode ESP template; no
state is required.  SADB_X_MIGRATE on PF_KEY ends up in the same
xfrm_send_migrate() through km_migrate(), without an encap template.

Whether the BUG_ON() is reached depends on the tailroom that
nlmsg_new() actually gets, which follows the cache line size,
NET_SKB_PAD, sizeof(struct skb_shared_info) and MAX_HEADER
(CONFIG_WLAN, CONFIG_MAC80211_MESH, CONFIG_HYPERV_NET=y and the IP
tunnel options), and on CONFIG_XFRM_SUB_POLICY, which adds
XFRMA_POLICY_TYPE.  On x86_64 the BUG triggers with three entries,
XFRMA_KMADDRESS and XFRMA_ENCAP when MAX_HEADER is 144 and
CONFIG_XFRM_SUB_POLICY is not set, and with two entries,
XFRMA_KMADDRESS and XFRMA_ENCAP when MAX_HEADER is 80 and
CONFIG_XFRM_SUB_POLICY=y; the x86_64 distribution kernels tried do not
hit it.  The unmodified distribution kernels Fedora 45
7.3.6-300.fc45.ppc64le, Fedora 45 7.3.6-300.fc45.s390x and AlmaLinux 9
5.14.0-741.27.1.el9_9.ppc64le hit it from an unprivileged user
namespace, with five entries and XFRMA_ENCAP (Fedora ppc64le, s390x)
or six entries, XFRMA_KMADDRESS and XFRMA_ENCAP (Fedora and AlmaLinux
ppc64le).  AlmaLinux 9 sets CONFIG_PANIC_ON_OOPS=y and panics.

Count each entry as its own attribute.

This was found by an AI code review agent (Claude Code,
claude-mythos-5-2) while reviewing the BUG_ON(err < 0) sites in
xfrm_user.c.  It was not hit on a production
system, and there is no syzbot report.  It was confirmed in QEMU with a
userspace reproducer that adds the policy and sends XFRM_MSG_MIGRATE;
reproducing it needs no kernel modification or error injection.  With
the fix applied on x86_64, all 24 combinations of 1..6 entries with and
without XFRMA_KMADDRESS and XFRMA_ENCAP succeed with and without
CONFIG_XFRM_SUB_POLICY.

Fixes: 5c79de6e79cd ("[XFRM]: User interface for handling XFRM_MSG_MIGRATE")
Cc: stable@vger.kernel.org
Signed-off-by: Yasuaki Torimaru <yasuakitorimaru@gmail.com>
---
Testing, all in QEMU (the reproducer is available on request):

- v7.4-rc4 (4f069ab1ec24), x86_64_defconfig + XFRM_MIGRATE, without the
  patch: BUG as above, as root and as uid 1000 in a new user namespace.
  The same boot runs a one-entry request first, which succeeds.
- Same kernel with the patch: all 24 combinations succeed as root, and
  the three-entry case succeeds from the user namespace.
- Same kernel with XFRM_SUB_POLICY=y: all 24 combinations succeed.  A
  debug printk showed 384 bytes of tailroom for requests up to 384
  bytes and 704 above that.
- XFRM_SUB_POLICY=y with CONFIG_WLAN not set: BUG with two entries,
  XFRMA_KMADDRESS and XFRMA_ENCAP, as root and as uid 1000; with the
  patch, all 24 combinations and the uid 1000 cases succeed.
- Unmodified distribution kernels with their own xfrm_user, 24
  combinations each: Fedora 45 7.3.6-300.fc45.ppc64le hits the BUG with
  (5 entries, ENCAP) and (6 entries, KMADDRESS, ENCAP); Fedora 45
  7.3.6-300.fc45.s390x with (5 entries, ENCAP); AlmaLinux 9
  5.14.0-741.27.1.el9_9.ppc64le with (6 entries, KMADDRESS, ENCAP),
  followed by a panic.  Each also from uid 1000 in a new user namespace.
  The x86_64 kernels Debian 7.3.6+deb14, Arch 7.3.6-arch1-1, openSUSE
  Tumbleweed 7.3.5-2-default, Fedora 7.3.6-300.fc45, AlmaLinux
  5.14.0-741.27.1.el9_9 and 6.12.0-264.21.1.el10_3 did not hit it.
  Ubuntu 7.0.0-44 and 6.8.0-151 have XFRM_MIGRATE disabled.
- PF_KEY SADB_X_MIGRATE on the Fedora ppc64le kernel: 12 combinations
  without BUG, each delivering an XFRM_MSG_MIGRATE without encap.

Not tested: the patch on ppc64le and s390x, stable trees, and the
ppc64el and s390x kernels of Debian, openSUSE and Ubuntu.

checkpatch.pl is clean.

Tool use: Claude Code with claude-mythos-5-2 found the problem and wrote
the reproducer, the test scripts, this change and the first draft of
this changelog; claude-opus-5-5 revised the changelog after review.  I
reviewed the change and the results.

 net/xfrm/xfrm_user.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/xfrm/xfrm_user.c b/net/xfrm/xfrm_user.c
index 217f65faa2bd3..8e8c162c94858 100644
--- a/net/xfrm/xfrm_user.c
+++ b/net/xfrm/xfrm_user.c
@@ -3603,7 +3603,7 @@ static inline unsigned int xfrm_migrate_msgsize(int num_migrate, int with_kma,
 	return NLMSG_ALIGN(sizeof(struct xfrm_userpolicy_id))
 	      + (with_kma ? nla_total_size(sizeof(struct xfrm_kmaddress)) : 0)
 	      + (with_encp ? nla_total_size(sizeof(struct xfrm_encap_tmpl)) : 0)
-	      + nla_total_size(sizeof(struct xfrm_user_migrate) * num_migrate)
+	      + nla_total_size(sizeof(struct xfrm_user_migrate)) * num_migrate
 	      + userpolicy_type_attrsize();
 }
 

base-commit: 1213df0bc5993e479706c5eba5830243d778f164
-- 
2.54.0

