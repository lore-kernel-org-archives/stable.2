Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016881;
	b=r25a8DgAXEplIwL7LcH8BUzlVnTtFwHfn79JLA1ekj1jeScdYrqRffru0iZBi1je7F0t
	 4FyIfQZjG1pE8lxKwYBbdDhNHvh06EQGoRrXu/ktfhZl7zGPRHXp+Xi35jMv+i9d9PUqd
	 BAeRu5unAkvrevk0Ui0d44xCeTDdxYaPt6xtWr+7bOkVE384O8Mh/73tRWbNknmEfnYAT
	 Z30uApdt7LEOk8UfQAdZmdxEkJ/F266VMiuBegYq+O1yybQCtoGFZ1YR+qWO0oaI+Fhqj
	 erF7JQwyCSmsKRNBCO6JQwcQjPV1BpGXwJk3F/UTVCJ4406SJHy9c7fLzeTWlOebW4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016881;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=dNBTFByB+UFzJldfeuxo8ldpuc07U1Fs8fNz/gOeNxo=;
	b=uG+5FE6tCfh1eepCx1vZ4fQRbAeJrqAwpg0kcDILW9jSVNbASRMrRUoAN4BRQ0b5UyAy
	 0A6DxoStopZ8egKsAhHK9fod9fFDbheInfkI+DlkrEKNsMfy5qF4Sq+VmiZ/7AKFZZUaP
	 Tk/ler9n82I6i8NXTxnTV8+GBXPTmFWIFmJ1FP/ktG3MHx1BY171WMS1422tvn8nMCTDB
	 Fub1OqQW8untpiK0t736sM1v7vz9WHA/IrwB3fabP7bwklEgsYJ6jyj5uYpBE8/XNNu8x
	 7gFlI9V7Wr9Zu/wqOO0px0ycCARKyhukVJ5vF2Pau1Xjb3BXsCl45ACxoRroVdj68Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=gvbfCaGa;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 203EE606A31A;
	Fri, 11 Dec 2026 19:21:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 203EE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=gvbfCaGa
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70a2c3473;
	Sat, 12 Dec 2026 03:21:16 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Brian Norris <briannorris@chromium.org>,
	Francesco Dolcini <francesco@dolcini.it>,
	linux-wireless@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH] wifi: mwifiex: init channel stats before wiphy_register
Date: Sat, 12 Dec 2026 03:21:14 +0800
Message-ID: <20261211192116.2237520-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa2668d778103a1kunmde7e0b96ec7a7
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDGUlNVk1OHk9ITEoZSkhKTlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=gvbfCaGadMN8UjNGv3M8kcQFPy7CARoQa3OdvLcjxHWpJCru7fdaP01y15ey2agPiHzl1OBMVj+82XMkEsHyXng3ntjD+JhX11vQSOttBp7lmnYJ4Eka0aOIWCn/BH7mGWSppFmwTm/wOv1u9YLBu8i5z+56mUyfJITFMa6rOz0=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=dNBTFByB+UFzJldfeuxo8ldpuc07U1Fs8fNz/gOeNxo=;
	h=date:mime-version:subject:message-id:from;

_mwifiex_fw_dpc() calls mwifiex_register_cfg80211(), which calls
wiphy_register(), and only afterwards calls
mwifiex_init_channel_scan_gap().  wiphy_register() returns with the
wiphy already linked into cfg80211_rdev_list and registered set
(net/wireless/core.c:1237, :1258), and with RTNL and the wiphy lock
released before it returns, so from that point a user can create an
interface on the new wiphy and issue NL80211_CMD_GET_SURVEY.  Line
numbers below are from current master.

mwifiex_init_channel_scan_gap() stores num_in_chan_stats first and
allocates chan_stats afterwards (cfg80211.c:4700-4701).  Until the store,
dump_survey() answers -ENOENT because the count is still zero.  From the
store until the allocation completes, num_in_chan_stats is non-zero while
chan_stats is NULL; the allocation is a kzalloc_objs() that may sleep, and
if it fails the state lasts until the wiphy is unregistered.
mwifiex_cfg80211_dump_survey() only compares the index against
num_in_chan_stats and then reads pchan_stats[idx].cca_scan_dur
(cfg80211.c:1632-1635), so the read dereferences the NULL pointer at
offset 6.  mwifiex_update_chan_statistics() has the same hole in its
memcpy() target (scan.c:2515-2537).

On the reinit path the exposure is wider than the allocation itself:
mwifiex_uninit_sw() frees chan_stats without clearing the pointer or
num_in_chan_stats (main.c:1493), and mwifiex_reinit_sw() runs
_mwifiex_fw_dpc() again.  From the moment the new wiphy is registered
until the reallocation finishes, every GET_SURVEY sees the old positive
count and the dangling pointer.

Initialize the channel statistics before registering the wiphy, so a
registered wiphy always has chan_stats allocated.  Prepare the failure
paths for the new order: a failure in the initialization now jumps to
err_init_fw, because the wiphy is not registered yet and
wiphy_unregister() must not be called on it (it is NULL on the reinit
path); and a failure in mwifiex_register_cfg80211() frees the channel
statistics, which are already allocated at that point in the new order.

Fixes: bf35443314acb43fa8a3f9f8046e14cbe178762b ("mwifiex: channel statistics support for mwifiex")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/net/wireless/marvell/mwifiex/main.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

Tested in a QEMU guest on a v7.3 kernel (c03c1a14507d) with KASAN and
lockdep, with the shipped unmodified mwifiex module loaded in
manufacturing mode and a test module calling mwifiex_add_card().  A
kretprobe on wiphy_register() and a kprobe after the num_in_chan_stats
store in mwifiex_init_channel_scan_gap() widened the two windows; a
generic netlink program on the other CPU created an interface and issued
NL80211_CMD_GET_SURVEY.  On the unmodified module the GET_SURVEY calls in
the post-registration window returned -ENOENT safely, and the report came
from the later window after the count store:
"BUG: KASAN: null-ptr-deref in mwifiex_cfg80211_dump_survey+0xd9" (read
of size 2 at address 0x6, offsetof(cca_scan_dur)) in 3 of 3 runs.  With
this patch applied initialization completes before registration, so the
same program walked GET_SURVEY through the post-registration window and
got the allocated array, with no report in 2 of 2 runs.  The module
builds with W=1 and by default with no new warnings, and checkpatch
--strict is clean.  The order is the same on master b3b75d4f18c4, where
the patch applies with git am.

A reproducer is available privately on request.


diff --git a/drivers/net/wireless/marvell/mwifiex/main.c b/drivers/net/wireless/marvell/mwifiex/main.c
index c8df3edff675..b533f97361e1 100644
--- a/drivers/net/wireless/marvell/mwifiex/main.c
+++ b/drivers/net/wireless/marvell/mwifiex/main.c
@@ -583,20 +583,21 @@ static int _mwifiex_fw_dpc(const struct firmware *firmware, void *context)
 
 	maybe_quirk_fw_disable_ds(adapter);
 
+	if (mwifiex_init_channel_scan_gap(adapter)) {
+		mwifiex_dbg(adapter, ERROR,
+			    "could not init channel stats table\n");
+		goto err_init_fw;
+	}
+
 	if (!adapter->wiphy) {
 		if (mwifiex_register_cfg80211(adapter)) {
 			mwifiex_dbg(adapter, ERROR,
 				    "cannot register with cfg80211\n");
+			kfree(adapter->chan_stats);
 			goto err_init_fw;
 		}
 	}
 
-	if (mwifiex_init_channel_scan_gap(adapter)) {
-		mwifiex_dbg(adapter, ERROR,
-			    "could not init channel stats table\n");
-		goto err_init_chan_scan;
-	}
-
 	if (driver_mode) {
 		driver_mode &= MWIFIEX_DRIVER_MODE_BITMASK;
 		driver_mode |= MWIFIEX_DRIVER_MODE_STA;
@@ -648,7 +649,6 @@ static int _mwifiex_fw_dpc(const struct firmware *firmware, void *context)
 
 err_add_intf:
 	kfree(adapter->chan_stats);
-err_init_chan_scan:
 	wiphy_unregister(adapter->wiphy);
 	wiphy_free(adapter->wiphy);
 err_init_fw:
-- 
2.43.0

