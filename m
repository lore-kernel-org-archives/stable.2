Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795923085;
	b=Mgbv5MfdfBIB44JFXfpTHSlTLFTCJylRqUruvX/jL02tcdsHTXehQ6FRRvPbsBHt2F+X
	 y3J/Zr1JsCbNgUEppNLaiYM+pKNjPycrqf+SKt8E6VOmzDmcLUqTOUQq447BZlglONn9u
	 8DrLBEspvSDJsxVyLf0XvGMloqLnGksfawoE73bYjyXJZ/HvJkGmTXgJWlbpjP8B/BXu7
	 1AW8feU5N1xytUTlaLZk4XmGdz46yhWF2nK+8cOW6VJfDkwFOMp5H7WZHnPjv6Vd6DbA2
	 dVhJpwtcy52mwAzxHLHzr+PXs4puY29gWneemp41ITlOZ4K7dsX0uFUspji3PM7NYgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795923085;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Yft0TECMaK2/eZQ16pkQDwUA7tQ48zezN0rn78WW+LE=;
	b=DVP9erD+cc3chLM/+ic7PrsYZoupI8IK2kWJcMYcUvgvtu4YLDXfhDgAIGbHQ5RZr/R9
	 ggkfmt192VcPrFBl1B7az5AZ3dpv47V5zlF04LQTIsNvyC2ySPJOqy2kRhe/rQncGC+HQ
	 2cuuFPgmug4sQZ/01qSoY2Q3HZch4rP+pbNQDE84CcQCG5l/WQHIEo+LC+Sd2UJCmrJuu
	 dqZbfT4+OoWUE3JSfmYpo6/Q64/qUIt8oLBYbdRC9ojKotshFchsYIHSBsk+f3ErU7arP
	 AVkalXVsZCl6/wNDFI4I0crczb6WJNNZe5+Kv67NBTVoF3eDRu7Pdm9WBR2tgeyVbcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=tEin8VoZ;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 796DE606A323
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 03:31:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 796DE606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=tEin8VoZ
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso1012438eec.0
        for <stable@vger.kernel.org>; Sat, 28 Nov 2026 19:31:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1795923083; x=1796527883; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Yft0TECMaK2/eZQ16pkQDwUA7tQ48zezN0rn78WW+LE=;
        b=tEin8VoZEMXuWZWaph94e8YAJ9R+c3pTNYSejmgWtmQQTzTOYLrhEt/KdNHYYxsqQh
         sHhGI0c1ZA9SWnJlvlNwMxVfvWL3dh6k2LvIDFNHARhZ7qjmevy3GHfI8miA1jkVMEv9
         WteOWFkJyy5ykUT0Jpa06XuQV6tPFoJJs4ewZBJVBkG2PyR3jt7IL66Sa3Mq56/rjOZM
         ZzaFSBtKPiKFqhAnkTKc8vfScg6fptSjMlffV2x/isHt65ofN8MRq+q/j86YUbPn4zTN
         cC0upuqLJzVbL9wz6FhQ9T5Z+vegDiOLn7GzDfc4E8qPlz3ZtibojBBn3d3EZeNxNeKs
         H12Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795923083; x=1796527883;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yft0TECMaK2/eZQ16pkQDwUA7tQ48zezN0rn78WW+LE=;
        b=rxKlmrGY6M+18mN2hqthVkMwVqLv9RhbB2WEH1zxmiueO2NnBhSw965W5jjQY+ytzZ
         sB6B5CrquMQP9cFplkw0Zax1ikdzyXdby6icH0UJwsE4JJD0PvxktH5I9ER3YOMMfjlp
         Dw3OzI+IQ8pFTxwLkGV5ErbTrXzdNI9sbaK4z1gQTSgIdeR5DejvMmRlKtQtgvCwMWSN
         uYftCfoRbCqe4YzFp6BjXcjz85QXBa63Ge9LZkMfzpWLriSqM2ab0TROpRnBfTCqVk9Y
         NNvys9Y+0wT/UDWyVoCuQ8rG+wAx2xLANN44NKCFN29xKXdO7/UcW6XhCasK8p+DZexq
         FVLQ==
X-Forwarded-Encrypted: i=1; AL+hErG59Aq/u9bEHPa0BXYFegy1PB4MfhwwQQCkhZqBbcbL6LefCfkewYouCFqHkpVTeAK1UEGQfPY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/N1f1LBUbRDW5KKCMxQ2qt7P0MYfMaYmGN6eICOOko6No+GS0j
	r1GYiYGowkIZSi285KIB94TCAGgSrM6AB8CnMeEn/rsULPRqfYMJhD6T+ZWb5xXSVQ==
X-Gm-Gg: AZFdTZeU0Z4zsJ3ZYu74VvpfpW9esCINd6M3FyyonIMnkQ0qiaBIgv9loSjuIfRrHTM
	O5hSXlnmoo4kVj2JRbDekCAhcf77fAvAVXWWgiU/+B8j+Ad5k67GEO+otkTyEUBpLLzso0d9GEy
	CpAGEdwEOf+n9nBJKelNOKExK5k8koxtpEiHAP6sCjArqLXwIFRoFIzTVI2zHIvzcSkDJ84vCtN
	8rTdQVhW6GlAdhqApyBez061IhO+d8X0pcOr+bXb7f1o1oM6RE0yjaNxuU6MvVqzwfK3o//qhkx
	TDu0wE9h/dvnGsZE9fw7t8vgeXAvrJ7jH9Z7i9AF28MJOJeSYRCs/MHQfUdN+n9dqxi0NoHQUZz
	z8EBAkdvGQ3PQI3Cau6Sh7u+iwYLe2W2rWUnTOCVvaf4qNLQ0fNN5dmheEvsYApnmaZ3sc2r/MQ
	xaQ/ZXdiBbtAhtaAcBDED8BQD4OnKiOipmchky6ySDaveuPWWs2+uZZJ2ECdqmfRA6+Pc5e+HEF
	u5mY2LIjp78FvO9p/a69x9PSoGzuwBIGYaW7nWCJN5nbUFfpPBv9+S7Gd8k4vpaMms2XIVLTYPo
	X8IBiNUmNFxt9MxGaL7Put186+EruBo4zmXWDJV/6B9BsL7btCNUs/2eoslMNRQTU/yy
X-Received: by 2002:a05:7300:f68e:b0:369:f291:49da with SMTP id 5a478bee46e88-38571814b1dmr28797829eec.40.1795923083442;
        Sat, 28 Nov 2026 19:31:23 -0800 (PST)
Received: from p1.. (209-147-138-4.nat.asu.edu. [209.147.138.4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385d2b93dd9sm97503694eec.24.2026.11.28.19.31.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 19:31:23 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	co+d6d1a359db0eecaf@bugs.sh,
	Xiang Mei <xmei5@asu.edu>
Subject: [PATCH wireless] wifi: mac80211: keep AP_VLAN link state consistent on set_links failure
Date: Sat, 28 Nov 2026 20:31:16 -0700
Message-ID: <20261129033116.3361033-1-xmei5@asu.edu>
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

An AP_VLAN's links are tracked in both wdev.valid_links (cfg80211) and
vif.valid_links (mac80211). ieee80211_apvlan_link_setup() and
ieee80211_update_apvlan_links() update the cfg80211 view first, as
ieee80211_link_init() requires, and then ignore the error from
ieee80211_vif_set_links(). If the link allocation fails, the two views
disagree. On open, the VLAN then has no mac80211 links, falls back to
deflink, and ieee80211_link_vlan_copy_chanctx() dereferences the NULL
ap->vif.link_conf[0]:

  Oops: general protection fault, probably for non-canonical address 0xdffffc0000000091: 0000 [#1] SMP KASAN NOPTI
  KASAN: null-ptr-deref in range [0x0000000000000488-0x000000000000048f]
  RIP: 0010:ieee80211_link_vlan_copy_chanctx (net/mac80211/chan.c:2548)
  Call Trace:
   ieee80211_do_open (net/mac80211/iface.c:1507)
   ieee80211_open (net/mac80211/iface.c:476)
   __dev_open (net/core/dev.c:1762)
   __dev_change_flags (net/core/dev.c:10026)
   netif_change_flags (net/core/dev.c:10091)
   dev_change_flags (net/core/dev_api.c:68)
   devinet_ioctl (net/ipv4/devinet.c:1189)
   inet_ioctl (net/ipv4/af_inet.c:1009)
   sock_do_ioctl (net/socket.c:1328)
   sock_ioctl (net/socket.c:1449)
   __x64_sys_ioctl (fs/ioctl.c:598)
   do_syscall_64 (arch/x86/entry/syscall_64.c:89)
   entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
  Kernel panic - not syncing: Fatal exception

Make ieee80211_apvlan_link_setup() take the link set and use it for
both updates. It saves wdev.valid_links and restores it if
ieee80211_vif_set_links() fails, as nl80211_add_link() and
ieee80211_set_sta_4addr() already do. Fail ieee80211_do_open() on
error; on update, the VLAN keeps its current links.

Cc: stable@vger.kernel.org
Fixes: 90233b0ad215 ("wifi: mac80211: Create separate links for VLAN interfaces")
Reported-by: co+d6d1a359db0eecaf@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
 net/mac80211/ieee80211_i.h |  2 +-
 net/mac80211/iface.c       |  6 ++--
 net/mac80211/link.c        | 56 +++++++++++++++++---------------------
 3 files changed, 30 insertions(+), 34 deletions(-)

diff --git a/net/mac80211/ieee80211_i.h b/net/mac80211/ieee80211_i.h
index 7a64aef6890d..ed05927f195f 100644
--- a/net/mac80211/ieee80211_i.h
+++ b/net/mac80211/ieee80211_i.h
@@ -2260,7 +2260,7 @@ static inline void ieee80211_vif_clear_links(struct ieee80211_sub_if_data *sdata
 	ieee80211_vif_set_links(sdata, 0, 0);
 }
 
-void ieee80211_apvlan_link_setup(struct ieee80211_sub_if_data *sdata);
+int ieee80211_apvlan_link_setup(struct ieee80211_sub_if_data *vlan, u16 links);
 void ieee80211_apvlan_link_clear(struct ieee80211_sub_if_data *sdata);
 
 /* tx handling */
diff --git a/net/mac80211/iface.c b/net/mac80211/iface.c
index 63a371c79183..b0af77e3c178 100644
--- a/net/mac80211/iface.c
+++ b/net/mac80211/iface.c
@@ -1432,11 +1432,13 @@ int ieee80211_do_open(struct wireless_dev *wdev, bool coming_up)
 		       sizeof(sdata->vif.hw_queue));
 		sdata->vif.bss_conf.chanreq = master->vif.bss_conf.chanreq;
 
+		res = ieee80211_apvlan_link_setup(sdata, master->vif.valid_links);
+		if (res)
+			goto err_stop;
+
 		sdata->crypto_tx_tailroom_needed_cnt +=
 			master->crypto_tx_tailroom_needed_cnt;
 
-		ieee80211_apvlan_link_setup(sdata);
-
 		break;
 		}
 	case NL80211_IFTYPE_AP:
diff --git a/net/mac80211/link.c b/net/mac80211/link.c
index f43c0dec8cc9..b79ae41e2f39 100644
--- a/net/mac80211/link.c
+++ b/net/mac80211/link.c
@@ -14,8 +14,6 @@
 
 static void ieee80211_update_apvlan_links(struct ieee80211_sub_if_data *sdata)
 {
-	unsigned long rem = ~sdata->vif.valid_links &
-				    GENMASK(IEEE80211_MLD_MAX_NUM_LINKS - 1, 0);
 	struct ieee80211_local *local = sdata->local;
 	unsigned long add = sdata->vif.valid_links;
 	struct wiphy *wiphy = local->hw.wiphy;
@@ -24,6 +22,7 @@ static void ieee80211_update_apvlan_links(struct ieee80211_sub_if_data *sdata)
 	struct sta_info *sta;
 
 	list_for_each_entry(vlan, &sdata->u.ap.vlans, u.vlan.list) {
+		unsigned long links;
 		int link_id;
 
 		if (vlan->wdev.use_4addr) {
@@ -36,45 +35,40 @@ static void ieee80211_update_apvlan_links(struct ieee80211_sub_if_data *sdata)
 		if (add == vlan->vif.valid_links)
 			continue;
 
-		for_each_set_bit(link_id, &add, IEEE80211_MLD_MAX_NUM_LINKS) {
-			vlan->wdev.valid_links |= BIT(link_id);
-			ether_addr_copy(vlan->wdev.links[link_id].addr,
-					sdata->wdev.links[link_id].addr);
-		}
+		ieee80211_apvlan_link_setup(vlan, add);
 
-		for_each_set_bit(link_id, &rem, IEEE80211_MLD_MAX_NUM_LINKS) {
-			vlan->wdev.valid_links &= ~BIT(link_id);
-			eth_zero_addr(vlan->wdev.links[link_id].addr);
-		}
-
-		ieee80211_vif_set_links(vlan, add, 0);
-
-		for_each_set_bit(link_id, &add, IEEE80211_MLD_MAX_NUM_LINKS) {
+		links = vlan->vif.valid_links;
+		for_each_set_bit(link_id, &links, IEEE80211_MLD_MAX_NUM_LINKS) {
 			link = sdata_dereference(vlan->link[link_id], vlan);
 			ieee80211_link_vlan_copy_chanctx(link);
 		}
 	}
 }
 
-void ieee80211_apvlan_link_setup(struct ieee80211_sub_if_data *sdata)
+int ieee80211_apvlan_link_setup(struct ieee80211_sub_if_data *vlan, u16 links)
 {
-	struct ieee80211_sub_if_data *ap_bss = container_of(sdata->bss,
-					    struct ieee80211_sub_if_data, u.ap);
-	u16 new_links = ap_bss->vif.valid_links;
-	unsigned long add;
-	int link_id;
-
-	if (!ap_bss->vif.valid_links)
-		return;
-
-	add = new_links;
-	for_each_set_bit(link_id, &add, IEEE80211_MLD_MAX_NUM_LINKS) {
-		sdata->wdev.valid_links |= BIT(link_id);
-		ether_addr_copy(sdata->wdev.links[link_id].addr,
-				ap_bss->wdev.links[link_id].addr);
+	struct ieee80211_sub_if_data *ap = container_of(vlan->bss,
+					struct ieee80211_sub_if_data, u.ap);
+	u16 orig_links = vlan->wdev.valid_links;
+	unsigned long add = links & ~orig_links;
+	unsigned long rem = orig_links & ~links;
+	int link_id, ret;
+
+	vlan->wdev.valid_links = links;
+	for_each_set_bit(link_id, &add, IEEE80211_MLD_MAX_NUM_LINKS)
+		ether_addr_copy(vlan->wdev.links[link_id].addr,
+				ap->wdev.links[link_id].addr);
+
+	ret = ieee80211_vif_set_links(vlan, links, 0);
+	if (ret) {
+		vlan->wdev.valid_links = orig_links;
+		return ret;
 	}
 
-	ieee80211_vif_set_links(sdata, new_links, 0);
+	for_each_set_bit(link_id, &rem, IEEE80211_MLD_MAX_NUM_LINKS)
+		eth_zero_addr(vlan->wdev.links[link_id].addr);
+
+	return 0;
 }
 
 void ieee80211_apvlan_link_clear(struct ieee80211_sub_if_data *sdata)
-- 
2.43.0

