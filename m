Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729116;
	b=W34u43tcNX4/Q9lkhgIWxIfTeXbnSjdNeFHI1GU7Pg+fSgYM12UMNxL/bc6bHsQ9K0c6
	 P0WXLJUpMmqbfiY8F6WsG6x0UtZcmXtDLnF7Kh4YqBmlm31WRozd0rn4EU8w2xlcZfD1p
	 lhUnkUvanbU033XWLOZPU4oMk2fIJ2Ck5kX3r+UlhC7HG1nno/jug5Tzeh/Q7Vhon4a1c
	 TJ+zS/uqYZAeBbLe0phlKfrFZtNp7nlovHmJu6V/rdsRWQzXYoieQLEFjfol9yJPUXcz+
	 liZCnEN6w6Odb+LQf9aGgOicxIMAD3BuXnjaE9Ap3DKN9+dCSISfQQnCdnxTzNUlKug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Lh9zEa5J7F2oU+Lh5n7UXOah/3SPq9PTsWb2RfIKxck=;
	b=lowRr73H21euEjOUGRNfxReiWUNjNXEAWiRX1DIVWS/xMPtISSXhEHA+aNKqsqJRdOco
	 mt87w9pn8JCJ4IjqTMGzRfTq/ryBdHwWOLpNbunq6whqQwYCohddaA5CW7KrRO/GnnDXq
	 kyKSo3tAAMWxQ1N365k8eBPMulThlU/vE6Q4GRwghcuDa9d+u4fjoZNvDsiX/RCsPJdWw
	 yDHfA2zs/nVIjX4wnfsjF6EZB0Xk9t7OwuUHOem26Hyvg/lMy/iRu/Vk2kF3UhVew/Yu9
	 IkM9HbtC15StNdHX23Y9qoSU7KvyUMEUY0TYGoJGJ36VSmxeclO5856tuSKEWzEoaVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=Px3hZho2;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C962F606A32F
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 11:25:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C962F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=Px3hZho2
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e44359a6c7so155537b3a.0
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 03:25:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796729115; x=1797333915; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lh9zEa5J7F2oU+Lh5n7UXOah/3SPq9PTsWb2RfIKxck=;
        b=Px3hZho24fGQoElxgBU9IqU17s5lsRx2de2CxvZ15EZaecoaodtK2k24Gn9zBxo3Lt
         NPnpqzvYOoDMweuNrmtl3F375G2seeLnGuMGylv4bC7P1ijPQZLOUUEpgFXxqDX7Wrkl
         S9FMvIZr4sUmtcCh/+DAO2RjHFNNIguyBlPlo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796729115; x=1797333915;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lh9zEa5J7F2oU+Lh5n7UXOah/3SPq9PTsWb2RfIKxck=;
        b=G8dxgsvR53T1hN0Z05U+xDs7M7eNaCxJtlbE3llQ1jZwMqyLps+Us+DuFmBPKUFqd4
         VCs18UIXEhmwlPCkeasQT2VihnqaH+RBJmVVbYxSEQuPpI49EiNqQ9xLv8KjunoIbk39
         jxoSyQhGtjcTf5badnOes6jbL2Glj97U95FU1ctrgZZOD6lwzoa1OmYr5gLcsrbaXm3B
         QkFz0B6pzhfNu5Kg3xepLuvBqI9lxr8tse0w5w8Lxe/1l9FyiEEwvke4D+digKnJ5PB3
         UjvBJr6eRDCxy9l1L/Ip7nLvbwVBn8Sr5pR1c6Zh9F50CcKTotVRQkUunfLva6DeNQco
         6e/w==
X-Forwarded-Encrypted: i=1; AL+hErHWd2U625ko3ykKGqjPTQvuZOKo6DoobWXgA37gBhWFSeQkddcqAJLnaaGx/L61TUOgZoUaMlc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFoSi6+xqkbFWlwWicLNWCktKmm0pF9PNGXn2kc+WFKnKZh/9og
	kmrauqZfXPd/Zj2+KrY2J6866fsC0w841YstHHKm2CMGvpy57Dicw1VYhZ4neUa/y9E=
X-Gm-Gg: AZFdTZeuTsagMuMsGjxad5pRddj3LGyiL3ymocyo9cJd1RzK9+OhJY/eVYJJftpS+6e
	csksgKh7uNwkbAAmJ4wH/Iu0/dB0L8cyhAsqPUSJ01imyGcC5Eo9rgDg8alJP2CIez37va45wSa
	FC3GPn4G3hM7RSoUe3XpHPRHkp79gK0Q1rcrTfSaQ7qBXruCgD4IU9O9+VkiC+YYag4eHAe4AoW
	5/zH1nkHQ/XOu/s3jNLtwfNnwcYd4HnjdZwzzu/tHPOc01ztOEvacwHO5p6NHZ5bRelz9k3GbcN
	XQJGoxl0C4MhdrRGKq8lgsrFE/EzTUhVqPcvZUUndbib0dpmS4cGKdlpfh4+pWdlAeoC7RfgvJX
	0pe/GeO/3tiHLbxF6EEU85Eh1XPwVqAQ9uleiPVMe+jpOyBGB/QVUSzFja5HNHadXaRV085zRtY
	lCd69YdUYZQ96TaFrq4jJfKinhqmW4Oy+s8h9KmiarecnX1yl6JXEmM4NI6mF8Guk0mePSdaKJL
	xgHZalEbpoKWDuAmmyn6wSPVy5NjoI1vqi8N1c7RpoJaPT8FmoH4jOtMUNuZUglQJswTEEWkCVE
	j/tNa+OmtBTxthHFMT4VwBiUAeKihb8jMygZKAMripuVmvzb8lFue6mGANKU3I8NtCF+6CtY+Va
	8zS+0bb5jdooF7qm/dH/Xf/raXwoZvHHF1kItqsB53rqWrwoCW1qNfUganpli2KU/QnrAJhEeU4
	4PSsw32yPBfA==
X-Received: by 2002:a17:90b:4990:b0:3b3:a1fc:136e with SMTP id 98e67ed59e1d1-3b5e06ecf3emr11111812a91.58.1796729115111;
        Tue, 08 Dec 2026 03:25:15 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd2066asm3967827a91.7.2026.12.08.03.25.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:25:14 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Johannes Berg <johannes@sipsolutions.net>,
	linux-wireless@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>,
	netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH wireless v3] wifi: mac80211: mesh: avoid duplicating RSN IE
Date: Tue,  8 Dec 2026 16:55:10 +0530
Message-Id: <20261208112510.4039322-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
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

ieee80211_mesh_build_beacon() reserves ifmsh->ie_len bytes for the mesh
setup IEs once, but two helpers copy from them: mesh_add_rsn_ie() copies
the RSN IE and mesh_add_vendor_ies() copies everything from the first
vendor IE onward.  If the RSN IE comes after a vendor IE, both copy it.

The RSN IE is also copied twice when NL80211_MESH_SETUP_IE is longer
than 255 bytes, because ifmsh->ie_len is a u8.  If the truncated length
ends inside an element, ieee80211_ie_split_vendor() returns a position
past it, the u8 offset in mesh_add_vendor_ies() wraps (256 becomes 0)
and the whole blob is copied again.  With a 511-byte blob that starts
with the RSN IE:

  BUG: KASAN: slab-out-of-bounds in ieee80211_mesh_build_beacon
  Write of size 479 at addr ffff8880203ac07b by task poc/9462
   __asan_memcpy (mm/kasan/shadow.c:106)
   ieee80211_mesh_build_beacon (net/mac80211/mesh.c:1110)
   ieee80211_start_mesh (net/mac80211/mesh.c:1187)
   ieee80211_join_mesh (net/mac80211/cfg.c:3636)
   __cfg80211_join_mesh (net/wireless/mesh.c:214)
   nl80211_join_mesh (net/wireless/nl80211.c:15923)

Store the length and the offsets derived from it as size_t, as struct
mesh_setup does, and only look for the RSN IE before the first vendor
IE.  Peering frames are built by the same two helpers and get the same
fix.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: 2b5e19677592 ("mac80211: cache mesh beacon")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
v3: fold in "wifi: mac80211: store the mesh IE blob's length without
truncating it", so this no longer depends on it, and drop the clamp
(Sashiko review).  New subject.
v2: https://lore.kernel.org/r/20261125043805.883952-1-piyus@iiitd.ac.in/
Tested with KASAN on d70570cf8003 (mac80211 as in mainline c3500c5ef648):
two 511-byte layouts and one with the RSN IE after a vendor IE wrote past
the beacon in 9 of 9 runs before, v2 in 6 of 6 of the 511-byte ones, this
patch in 0 of 9; a control ran clean on all three.

 net/mac80211/ieee80211_i.h |  2 +-
 net/mac80211/mesh.c        | 12 ++++++++----
 2 files changed, 9 insertions(+), 5 deletions(-)

diff --git a/net/mac80211/ieee80211_i.h b/net/mac80211/ieee80211_i.h
index 7a64aef6890d..e0f1bc0a618f 100644
--- a/net/mac80211/ieee80211_i.h
+++ b/net/mac80211/ieee80211_i.h
@@ -826,7 +826,7 @@ struct ieee80211_if_mesh {
 	int num_gates;
 	struct beacon_data __rcu *beacon;
 	const u8 *ie;
-	u8 ie_len;
+	size_t ie_len;
 	enum {
 		IEEE80211_MESH_SEC_NONE = 0x0,
 		IEEE80211_MESH_SEC_AUTHED = 0x1,
diff --git a/net/mac80211/mesh.c b/net/mac80211/mesh.c
index 8f8814125375..5259c27567a9 100644
--- a/net/mac80211/mesh.c
+++ b/net/mac80211/mesh.c
@@ -354,7 +354,7 @@ int mesh_add_vendor_ies(struct ieee80211_sub_if_data *sdata,
 			struct sk_buff *skb)
 {
 	struct ieee80211_if_mesh *ifmsh = &sdata->u.mesh;
-	u8 offset, len;
+	size_t offset, len;
 	const u8 *data;
 
 	if (!ifmsh->ie || !ifmsh->ie_len)
@@ -377,14 +377,18 @@ int mesh_add_vendor_ies(struct ieee80211_sub_if_data *sdata,
 int mesh_add_rsn_ie(struct ieee80211_sub_if_data *sdata, struct sk_buff *skb)
 {
 	struct ieee80211_if_mesh *ifmsh = &sdata->u.mesh;
-	u8 len = 0;
+	size_t prefix, len;
 	const u8 *data;
 
 	if (!ifmsh->ie || !ifmsh->ie_len)
 		return 0;
 
-	/* find RSN IE */
-	data = cfg80211_find_ie(WLAN_EID_RSN, ifmsh->ie, ifmsh->ie_len);
+	/*
+	 * Only search before the first vendor IE: mesh_add_vendor_ies()
+	 * copies everything from that point onward.
+	 */
+	prefix = ieee80211_ie_split_vendor(ifmsh->ie, ifmsh->ie_len, 0);
+	data = cfg80211_find_ie(WLAN_EID_RSN, ifmsh->ie, prefix);
 	if (!data)
 		return 0;
 
-- 
2.34.1

