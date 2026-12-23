Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798066617;
	b=31NYffU7PJYOmk/LBu9f8E1c/Zo4IqcHXikql1SLxST0tpphPX6cfKnyS36gREoxRWeo
	 ghDmKr/PCK7QeiJQ/KDEf1Vap13oSTDlfEpXFTwgGry47HROERVw3M2ztYOkVfCsPMQo1
	 Hx7TryDHT3srGDcNCqNOEZlKYoaG7EjKfV/CMsnqQ2bCxmfVksjs43gbl/zu47oZetHy0
	 7o0WfPV2N8yAk4WWeTM3WRB9iBO8TpyIHAy7bjQ2UDaocLmpKXe+KD5aHBjxBSLTF+9bn
	 qjRomifGs/qhr34lW3NfXQwUtEPTwYudAmEK0nzf6cN82+y2c4iwbJG6gv72NEVfj4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798066617;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=rL6IIsBIq48ogI9cUx9uQ51c3e1flv/tIA/aMwqVhA0=;
	b=1gnEJ775yTdhEjXt3/GgQ5Ofh33XBgdy6rwXBWfRpVpV4lFXDUaIqGtDPFsM9zuve4V0
	 AClhtcJ3HrZsDxnudnxa0+zJQz2DjOjSiFIu/9TDZRgI/H9syp2VJHwgyC6y+PpxMbqop
	 mPGMGFw10M+281i3b3XQo2nwgNbrTU88tKU67G0ZggCWZFY5IFI/UMhbDVQOwhBzmKp6R
	 9nU2UuTEzZkZ8UfBPHul0FMOTgGG9p+pxSGvE/U2YwdiP38Y1B2KoLLwBZVhfzMnFH8YX
	 D0wmokKKAmGj6Ug771vu1Kf/71tqfN/jsyu2VVKVi9U1+cSIxwBVGhUYnT98R9Ravog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ikuyo.dev;
	spf=pass smtp.mailfrom=ikuyo.dev;
	dkim=pass header.d=ikuyo.dev header.i=@ikuyo.dev header.a=rsa-sha256 header.s=s1 header.b=ga9BhjYJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com [165.173.180.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD344606A31A;
	Wed, 23 Dec 2026 22:56:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD344606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ikuyo.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikuyo.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ikuyo.dev header.i=@ikuyo.dev header.a=rsa-sha256 header.s=s1 header.b=ga9BhjYJ
ARC-Seal: i=1; a=rsa-sha256; t=1798066600; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=ECmbWYJWwxpl+wtljZl1L3mIb+1rISdbiHoWdgfCmuyDclGMXDkeDX6XLSXXhuGR9RcHr40aUFRTWJdfeKQQNYwNGU6JNAtkBpdzJmyHNB17YDxwscU91dXCLLV0NENT6UQMUc7Ldt1goF2M0rSkJHQ67kvQHrJCiX6x5soyPrg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798066600; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=rL6IIsBIq48ogI9cUx9uQ51c3e1flv/tIA/aMwqVhA0=; 
	b=coslFh5DfKHYKWPQ35W43wnuX01Qzp45i5Y+VV7ZgsefpmY0RZDTLrXIRLZWm2cxVuQ8K4ddMpyvtg3Is///GKnwAVQqQaJreOArwUxdNEMUGA5f0UFssmYZ3Nw+2pIMEthGTUAtTLwQer9XqYZa9PQEHVKKqDMNE4jQRGmoMzE=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=ikuyo.dev;
	spf=pass  smtp.mailfrom=eritque-arcus@ikuyo.dev;
	dmarc=pass header.from=<eritque-arcus@ikuyo.dev>
DKIM-Signature: a=rsa-sha256; b=ga9BhjYJkE8BJTyJl4V+x0QHQafgzHkwlExA3GfoQXNoaxBocL0qYcsvzzjhP3bbbuTBwPy5k7YJAYanPIK9pW1mGuF9+z/OfxO20hI2BNe3mr0slNmCFgmrsJ9yB2vZ6a+sR6VrK83fI3FiZA0QFy1Avnr4SyzKQ7fQfuGGVhmaPhlrzvuqXdr3F0btktRJDaphtWt5kbvoiU+03OCgXs6QMGfJKgHFIo1P/NesrC3pSZLWN7VLKoOK28N0A9T7alSB28dm3iGUXhMOEIT2oSh82NLa0nwY471JwNZz7SBNuLg1JTszViO8r4KAcuzxZycnnDpDtcJydUYbj1Qqpw==; c=relaxed/relaxed; s=s1; d=ikuyo.dev; v=1; bh=rL6IIsBIq48ogI9cUx9uQ51c3e1flv/tIA/aMwqVhA0=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798066598522650.6782502589618;
	Wed, 23 Dec 2026 14:56:38 -0800 (PST)
From: Cygnus Qiu <eritque-arcus@ikuyo.dev>
To: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	dsahern@kernel.org,
	idosch@nvidia.com,
	andrea.mayer@uniroma2.it
Cc: willemb@google.com,
	horms@kernel.org,
	david.lebrun@uclouvain.be,
	carges@cloudflare.com,
	netdev@vger.kernel.org,
	Cygnus Qiu <eritque-arcus@ikuyo.dev>,
	stable@vger.kernel.org
Subject: [PATCH net] net: lwtunnel: bound the headroom on input
Date: Wed, 23 Dec 2026 17:56:13 -0500
Message-ID: <20261223225613.1998114-1-eritque-arcus@ikuyo.dev>
X-Mailer: git-send-email 2.56.1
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

lwtunnel_input() can run many times on one packet: SRv6 behaviors strip
headers and pass the packet to dst_input(), and its route can lead to
the next behavior. Nothing bounds how much they strip in total, but the
skb header offsets are 16 bits wide. The recursion limit does not bound
it either: one pass can strip 24 KiB.

When an offset wraps, later code computes a negative header offset or
length, uses it as u32 and moves skb->data out of the buffer, where the
kernel reads or writes. An unprivileged user can trigger this in a user
and network namespace, and a remote host can on some SRv6 routers.

Commit b10c986f1769 ("net: prevent receive header offset overflow during
decapsulation") added a limit to the receive path, which these packets
do not pass again. Apply the same limit and drop reason on entry to
lwtunnel_input(). Since commit 3744b0964d52 ("ipv6: Implement limits on
extension header parsing") one pass of a built-in behavior strips less
than 25 KiB, so its offsets stay below 64 KiB; trees without that commit
need it too. The check belongs here and not in one behavior: several of
them strip headers, and the packet decides how many passes it takes.

Found with afb-afl, an LLM-driven kernel audit/repro pipeline; the fix
and this changelog were drafted with LLM assistance. Tested in QEMU on
7.4.0-gc4a6ad67fcaf, 6.18.71-rc1, 6.12.124-rc1, 6.6.166, and 6.1.196
plus the extension header limit: the packets that panic unmodified KASAN
builds are dropped in 3 of 3 runs each. Mainline without KASAN drops
them too. Normal nested packets are delivered. On mainline the srv6
selftests give the same result with and without the patch: all pass (8
flavors checks and csum_complete skipped), except 24 of 66 checks of
srv6_encap_lookup_l3vpn. lwt_dst_cache_ref_loop passes without a
kmemleak report. A reproducer is available on request.

Fixes: 140f04c33bbc ("ipv6: sr: implement several seg6local actions")
Cc: stable@vger.kernel.org # see patch description for 6.1.y
Signed-off-by: Cygnus Qiu <eritque-arcus@ikuyo.dev>
---
 net/core/lwtunnel.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/net/core/lwtunnel.c b/net/core/lwtunnel.c
index f2f4d1ace0e9..7936167282dc 100644
--- a/net/core/lwtunnel.c
+++ b/net/core/lwtunnel.c
@@ -445,6 +445,11 @@ int lwtunnel_input(struct sk_buff *skb)
 		goto drop;
 	}
 
+	if (unlikely(skb_headroom(skb) > SKB_MAX_RX_HEADROOM)) {
+		kfree_skb_reason(skb, SKB_DROP_REASON_SKB_RX_HEADROOM);
+		return -EINVAL;
+	}
+
 	dst = skb_dst(skb);
 	if (!dst) {
 		ret = -EINVAL;
-- 
2.56.1

