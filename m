Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.235
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798857087;
	b=F2JT04GGcB+fO2omkqoIfHdMiKcEOsyny9yziRSCZ6BMxrKDyv5xlABf4qM5V+qFezSO
	 g+eH1gHCOLgJa6Gw89rU7+50ISNQvDSpDgiZu9B1LKZ/B1AsUEw/nALH1IV5OMOYKbXU5
	 X56972lExig1JWxVSaaYbnsO4vnMK7wTrFIYBUjfKQIXDgZGo3P/4Dd+js/3mHEAlzFaM
	 TSCkXAj6BiKlhtNTLeMAdusVgAkaTIA3p0amyCXBzdjsJH4hkKi71385x4tg9GcZLAnJI
	 aXuKD2hrTnhxfqo+CaUbZmOz1wCsSuz5frQiojv8/zx2VG49tOEoQC3HPCU8n7y1rjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798857087;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0xvwkReR0FKMaLoLZhn3VCHifJ/ZeoBNRbciDkcOa/Y=;
	b=fjwznCsupOJCy0ApRnfNVLcT1aDiSRblL585PfqNoMq6YI4qbHNWx9KtdwUs39YvHJnJ
	 A2F5UCfomJ0t2s9JJRFXRWSJpfHotTqa/bRywcU6Mgl4XBVc88O2C/k3xmHs7xBCbNGLP
	 Fh2OMlw23hJEGyXG14vJup6FLv7whWbzbQyy5zaHNqu+uoz/DaYGsW4ZHhJcOk2rT/9g6
	 Zb6VuRPFuUfgk2c5SmzkcSUjI5AGxqYiODm1mfFKY8nqZytPEFQUsnJZphjFHPLKr9SgL
	 jHroI0dEclSpM4SYY6inHnJ3qjpkPWicvj2JHtvssSqlSla7hDYzQVvXTZXtlkhLCjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=F+WC+X6O;
	arc=none smtp.remote-ip=203.205.221.235
Received: from out203-205-221-235.mail.qq.com (out203-205-221-235.mail.qq.com [203.205.221.235])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38A34606A31F;
	Sat,  2 Jan 2027 02:31:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38A34606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=F+WC+X6O
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798857075; bh=0xvwkReR0FKMaLoLZhn3VCHifJ/ZeoBNRbciDkcOa/Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F+WC+X6OG05LNuLuyNpKxpI+VqOIUKsucdUAXGT3jGmOh5oFD0W/ERmFjRsyzcP3W
	 xEL0SY3WLiZFCegVD//lxBSYzUA0TaZmI+BM9dLRIKst5iu22YwAllyi514/eGCQ5j
	 OgVEYYYYxlN+2Ft/y/GfKkbcoHBSSVIptSY2MDyc=
Received: from shuai-VMware-Virtual-Platform.. ([39.165.245.102])
	by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
	id 7CD8BC3A; Sat, 02 Jan 2027 10:31:13 +0800
X-QQ-mid: xmsmtpt1798857073t72qzd63n
Message-ID: <tencent_FEF23F4DEFB83662691325EE5ED20B2CCE08@qq.com>
X-QQ-XMAILINFO: MhK4DKsBP06iLD2NQfv3AGF3c0bWuR1aALM352e//4LxzQtUWugjALyHFXxLZh
	 xUU/qr0X0t8W2s8uyeqsahZGvL33al0e+pmD35AB3wDzYkd9iPA2LnOBpW9HxVpv2U7mHnec92RE
	 RTYt4cyToEZ7JrlOJK4JXNDctEcA8TyxZWGb7n67MqCa477ygZUImIotiAobyPT3i1Ni5QhOae1c
	 +v0FvwK1yFX6a7JMNWH99wWYBpGbmMiVyc3QPu41ArxKJgvZauS2AN/M8HrQtn4oRVx724fwmgIg
	 +9dgTe1M6XOTHWMtpdwPsFzAoPTlSEn+tqnTb54qKtOm38aMVSjGISywf8Bx9RrqEnXyh1e5IGgK
	 nRokrzBrUrHlLNMsxalnyhwJ90VaQlHLLX4cC/6I4q/GW45XTgiFbPpNT75QmDXB3OvjlOS2kDtH
	 +WWDrdc7ETRD+xziu+mVbi4j7PIxzensdHedhczeJRXjGW0gJB9ScTJ0Y8tq81JtrIzPuYhpv8h0
	 cR9t8sovt0+uycLyu0bIAXghICE51ij2ai9sOH288FM3snGMWURvc+PKpBc4hTguk5ECtOaHGLsv
	 M4fRsoxA5460YYjvNc7OKA93CYbEZscOuI/pwJ52nnPCwbJ+8bBvajyxlCSteifM4e53YLvvYy4s
	 F8ElnVbBSrdisKQzhNCW9zIJOAMT5kssV0hYRkwJcty4PbZF8z0E4dI7kNDvTIIR9DMhnHjf0Txy
	 NuTaMkXgHLptFdRMmHBtfeY9EaMtoZzdo22wJ/FIzIDRI+zsoyrIbD6jpqsrLaLzlDKX76+7vo74
	 EIiCKvcI2dZkeunoR3gBGQfoXcP6ttj+oZOq2naM1tL7hh2a5IIdWaSSj08sbn3qrh0gqFe0jp65
	 bsuS3O61xD7OFOJ8Eupzdb5iZQlERN25KTUISLM5gyT13UdijzYPBmgxXoxKQcgMT0c7G6gm0ahz
	 e9O+A3dYgooJ02hPx2JFhesaVX1kL77iN0OhThe0pbkkcOfU3dV/WAUsPc75XLGMPdGQQ1kLu7py
	 0TpZMPpafpSO6WKdfeo4CJj4r83XqoTW66MHICmhSbRsUECI3q
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: Shuai Liu <847807867@qq.com>
To: johannes@sipsolutions.net
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+e702b8d949d476344187@syzkaller.appspotmail.com,
	benjamin.berg@intel.com,
	stable@vger.kernel.org
Subject: [PATCH wireless v1] wifi: mac80211: clear stale station debugfs pointers when removing netdev
Date: Sat,  2 Jan 2027 10:31:13 +0800
X-OQ-MSGID: <20270102023113.1882143-1-847807867@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <6b348702.be6d0952.1f44bd.0027.GAE@google.com>
References: <6b348702.be6d0952.1f44bd.0027.GAE@google.com>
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

ieee80211_debugfs_remove_netdev() calls debugfs_remove_recursive() on
sdata->vif.debugfs_dir, which also frees the per-station directories
below netdev:<name>/stations/, but the sta->debugfs_dir and
link_sta->debugfs_dir pointers of stations that outlive the call are
left dangling.

Since commit 0a3d898ee9a8 ("wifi: mac80211: add/remove driver debugfs
entries as appropriate"), drv_remove_interface() recreates the netdev
debugfs tree.  __ieee80211_suspend() calls drv_remove_interface() for
every interface in the driver without destroying its stations (an AP
interface keeps all its stations; only AP_VLAN is skipped entirely),
so writing to the "reset" debugfs file leaves all stations alive with
stale pointers.  When such a station is later destroyed,
ieee80211_sta_debugfs_remove() passes the already-freed dentry to
debugfs_remove_recursive() again and __simple_recursive_removal()
dereferences the stale dentry:

  BUG: KASAN: slab-use-after-free in __simple_recursive_removal+0x42/0x5c0 fs/libfs.c:576
  Call Trace:
   dget include/linux/dcache.h:549
   __simple_recursive_removal+0x42/0x5c0 fs/libfs.c:576
   debugfs_remove+0x5d/0x80 fs/debugfs/inode.c:792
   ieee80211_sta_debugfs_remove+0x38/0x80 net/mac80211/debugfs_sta.c:1316
   __sta_info_destroy_part1+0x679/0x1920 net/mac80211/sta_info.c:1501
   __sta_info_flush+0x3af/0x720 net/mac80211/sta_info.c:1919
   ieee80211_del_station+0x98/0xc0 net/mac80211/cfg.c:3011
   nl80211_del_station+0x595/0x930 net/wireless/nl80211.c:10294

Clear sta->debugfs_dir and every link_sta->debugfs_dir pointer of
stations belonging to the sdata right after the recursive removal.
debugfs_remove_recursive(NULL) is a no-op and all other users of these
pointers already check for NULL, so this is safe whether or not the
netdev directory is recreated afterwards.

Reported-by: syzbot+e702b8d949d476344187@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=e702b8d949d476344187
Fixes: 0a3d898ee9a8 ("wifi: mac80211: add/remove driver debugfs entries as appropriate")
Cc: stable@vger.kernel.org
Signed-off-by: Shuai Liu <847807867@qq.com>
---
 net/mac80211/debugfs_netdev.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/net/mac80211/debugfs_netdev.c b/net/mac80211/debugfs_netdev.c
index 81d18ab83543..95a92041e1e2 100644
--- a/net/mac80211/debugfs_netdev.c
+++ b/net/mac80211/debugfs_netdev.c
@@ -1023,12 +1023,37 @@ static void ieee80211_debugfs_add_netdev(struct ieee80211_sub_if_data *sdata,
 
 void ieee80211_debugfs_remove_netdev(struct ieee80211_sub_if_data *sdata)
 {
+	struct ieee80211_local *local = sdata->local;
+	struct sta_info *sta;
+	int i;
+
+	lockdep_assert_wiphy(local->hw.wiphy);
+
 	if (!sdata->vif.debugfs_dir)
 		return;
 
 	debugfs_remove_recursive(sdata->vif.debugfs_dir);
 	sdata->vif.debugfs_dir = NULL;
 	sdata->debugfs.subdir_stations = NULL;
+
+	/* the recursive removal also freed each station's debugfs directory */
+	list_for_each_entry(sta, &local->sta_list, list) {
+		if (sta->sdata != sdata)
+			continue;
+
+		sta->debugfs_dir = NULL;
+		for (i = 0; i < ARRAY_SIZE(sta->link); i++) {
+			struct link_sta_info *link_sta;
+
+			if (!(sta->sta.valid_links & BIT(i)))
+				continue;
+
+			link_sta = wiphy_dereference(local->hw.wiphy,
+						     sta->link[i]);
+			if (link_sta)
+				link_sta->debugfs_dir = NULL;
+		}
+	}
 }
 
 void ieee80211_debugfs_rename_netdev(struct ieee80211_sub_if_data *sdata)
-- 
2.43.0

