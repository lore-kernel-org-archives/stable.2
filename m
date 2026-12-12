Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797087949;
	b=F4jByZs3WtGOjSz/bxaCVbnB3Mi81pkkO/AzHZYKqqQGyU/X49cFZaw/qASvUo18eJ2C
	 8SsIT2d6+Z1pDO3LxoXlILg1VrGfjcHoSXEfadW650dFglvUPxdW7sg9eyJHAeLgPu4eU
	 wyISzbYczMyeyy/ucnq3T1Vi07i7lN5VcpIU9UlifMwcJKXduDxLOKbWvgu0Clg7rnBQY
	 NG4KP+zJ4iQVHI4qvATmgwtK4TxOfY3JZyubybbOvnWDZ+1cQ5PeVO60uyEeSFTtqJidO
	 OiagHZMZxATid3DsYlKXBekznMzBY4YfT2BAQdx0jsmxKD+Z2bpiXmOicE6W4/pnu6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087949;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=kVSbKAGGz/o+X09gJv1W5kaYImKp/mzIMiK2Oo2KRNA=;
	b=npHduvWeHfpZmi/AAlsigxgHFddIcmbhmDWqA8OJ1I1//LnnxlkMBpJpg13oHG3NEcp5
	 oxNDMG9zoe5RqIQq58P7FLntNX3CAQZbGTJB8uzqhEEk2pI5+hp6WriBmzDdaF2Qx7GXK
	 iwD6P0/UotFgtlSLIEx99Wf/Z4JLp2B6h4lMUNLmfNxxcVsVufDV/jI9JmLdSw//wj0GG
	 XaeWzFtofV0aENiBKSNl94dZObXZ/BZN9ToK9+t2UnLCl4ozhnXKZ5A5OSyomWjTYN4Yf
	 TdgyI0/QWQ+jHzFyRTQ93Gzzi8+Xf7zp8gZremzyLq4rmmKaKtPUhdhb6k/Ue3pda3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Hii7cifX;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BE94606A33C;
	Sat, 12 Dec 2026 15:05:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BE94606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Hii7cifX
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70b06dd61;
	Sat, 12 Dec 2026 23:05:43 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Jeff Chen <jeff.chen_1@nxp.com>,
	Francesco Dolcini <francesco@dolcini.it>,
	linux-wireless@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] wifi: nxpwifi: set adapter->wiphy before wiphy_register()
Date: Sat, 12 Dec 2026 23:05:42 +0800
Message-ID: <20261212150542.3853827-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26ac9da8903a1kunm12ccbe2e1210a4
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDGU5CVkIYGR9OSR8aSB0ZHVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
	++
DKIM-Signature: a=rsa-sha256;
	b=Hii7cifXS4DApMdNOreyt3B674VxFKkl0z+IWe0qK7GYL/DphXavhRTdLG435PL9gFi6aLsNc9AkUw8GakovFpfsBAwKr2pLTCgA1WCxB+FumKJZx3b5M8/9kCIl5yDpoms01/Dq7zHFMsKvYITOBHk37aIfrYsD9s7pFTatWUM=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=kVSbKAGGz/o+X09gJv1W5kaYImKp/mzIMiK2Oo2KRNA=;
	h=date:mime-version:subject:message-id:from;

nxpwifi_register_cfg80211() calls wiphy_register() and only assigns
adapter->wiphy afterwards. wiphy_register() publishes the wiphy and drops
rtnl_lock() before it returns, so nl80211 commands can reach the driver
while adapter->wiphy is still NULL. The driver then runs four synchronous
nxpwifi_get_802_11_snmp_mib() commands that sleep waiting for the
firmware, and regulatory_hint() when a region code is set; that keeps
the window open.

On a 2x2 chip, NL80211_CMD_SET_WIPHY with antenna settings reaches
nxpwifi_cfg80211_set_antenna(), which dereferences
adapter->wiphy->bands[band] and crashes on the NULL pointer.

Assign adapter->wiphy before wiphy_register() so the cfg80211 callbacks
always see the wiphy, and clear it again in the error path of a failed
wiphy_register().

Fixes: 73b01e57ed3e3d6102c0cbcb21f62086c5429437 ("wifi: nxp: add nxpwifi driver for IW61x")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---

Tested on v7.3 (x86_64, KASAN and lockdep) with the v7.3 nxpwifi
sources built out of tree and a fake-transport stub module that runs the
firmware handshake and calls the exported nxpwifi_add_card(). The
unmodified nxpwifi.ko registers under an 8 s kretprobe window after
wiphy_register(), and a userspace NL80211_CMD_SET_WIPHY is sent from the
other CPU. Unpatched, 3/3 runs report BUG: KASAN: null-ptr-deref in
nxpwifi_cfg80211_set_antenna() (Read of size 8 at 0x1a0) followed by an
oops. With this patch applied, the same command is delivered inside the
window and completes with no report. The changed object builds with no
new warnings (default and W=1) and checkpatch --strict is clean. On
master the patch applies with offsets; it was not built there.

 drivers/net/wireless/nxp/nxpwifi/cfg80211.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/wireless/nxp/nxpwifi/cfg80211.c b/drivers/net/wireless/nxp/nxpwifi/cfg80211.c
index 473e813..c0a6d49 100644
--- a/drivers/net/wireless/nxp/nxpwifi/cfg80211.c
+++ b/drivers/net/wireless/nxp/nxpwifi/cfg80211.c
@@ -3910,6 +3910,7 @@ int nxpwifi_register_cfg80211(struct nxpwifi_adapter *adapter)
 
 	set_wiphy_dev(wiphy, priv->adapter->dev);
 
+	adapter->wiphy = wiphy;
 	ret = wiphy_register(wiphy);
 	if (ret < 0) {
 		nxpwifi_dbg(adapter, ERROR,
@@ -3947,6 +3948,7 @@ int nxpwifi_register_cfg80211(struct nxpwifi_adapter *adapter)
 	return ret;
 
 err:
+	adapter->wiphy = NULL;
 	wiphy_free(wiphy);
 	return ret;
 }
-- 
2.43.0

