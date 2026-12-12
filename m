Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797041740;
	b=43Ved5aJGiSf/gfYmeHRLlW4U5EvzIqKHjETsCyacgUqIMyDGhm0OHASKXTaCBz0NVD7
	 jDP4w7fPJDZ7a8EvdY6Gw/kMU89k92aroFN4HEiKzKKse0zen23WHJ9dSOFX9jSPGr9GB
	 sqewAFllDtfev6ohDSBnkynYI8I5r9Ma86I/FeuHx61Ebb9pbxtg+QS7cmkL18evaBg4n
	 fj2DVd5iu/m4BDtlRFTs/ClYjlwE6Q4G0FDbVx/PaqxGBTFKtGNV7SXhvF7I8CBcQXJk0
	 RlyM3tWC9nWSlsfsudmx/eSv1r8lsv3xwqpL8kB2LewVuD2R6tF7nxuWrQ2/fpKT7xA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797041740;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=wmcGFIXnrXJtDb2iw23dO2UYHergDHqvsz4bABhE05Q=;
	b=w1LoXdtKph0K8mIDTSg1B8VyDXJ9mvYqsq4doVP8t5/LWx9qorc69egMNmokPMaTMlqa
	 DJGeGPv0ezGLVY3JznApa/jLTD39P3dr2nfkKpzcX1Du99dxI05LjoX7pcFoiCRLxbwBE
	 aNy4KOrQ2p3QtLLBjh20P87RcRMlQNkFQHoEr1YmtN6gK/MGlkZ3vVADPVLI+D9dVBbnm
	 /mEF4AR7Ynr39tGFmBa7gG2Y17Gl/F/Vygzh4HrsHN1RqtBJYl05eXZVTyZ4Kl56j1JGT
	 nG9EilLD2wnQr2VO2qekCee/EjSP6tNLCNzP51AeMkNvdoWitZmXNTyBkjeZThwO3Ww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MyI7ouhD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C2FC606A682;
	Sat, 12 Dec 2026 02:15:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MyI7ouhD
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797041739;
	b=aBWbqHyIUV0//Gz+UJvpsTQWmrqPUebPsGfvM6TfMp24ozzYmbBlUpM7u+YB5/Xdfzhc
	 aRavj30QR/ALtVMTMew1Kkq+HJYmdATPMkZE9hEZ7iF2O1rrDSdPn2DHGtoAbyi8tE4EA
	 28WUadBmj2Cz7ooIXbdJGLtDBUDLAchNhZxaAvOsLcgmswcSo8hhaQWBM4Fi5cTCfaCph
	 z0ZE+bGDIvQmmQ8OFgq6Ppga5zIjwmyg8posrZLAQcHPSv3nzB4+HOfKJ1/3TtAq7xs8J
	 Qqin2+eWBVgqksCks/MXLMJFkMt9yjVzThupy9XWYzTw4aimbCvDgMm/4ScRaM9eDQw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797041739;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=wmcGFIXnrXJtDb2iw23dO2UYHergDHqvsz4bABhE05Q=;
	b=jHwtHIJRNZI+8MoyZUc8y5e1tWo8DAxCvCUXYsi2MabCNrWDwcn6EATh8K0Tmcb3MsKo
	 wIcIyFpDboh2BzOvQsxCK8Vwe5M1FYKHS8cFG7yR0dl1eH/Vs8NKsoMT8OnpQ3rbzLoUl
	 NuVHJ/L4U0GzrtprW+b6Us9T9ESi9Um7Fx2EU5OJzj0ISnOATc4ta8hKD7t131do0pw+5
	 afqFbfA0i50jRUE+bFU9IsegI1BHtTXypKsDC3TiCzyV1nw/Zkcvq944aBkUEOXFqEYPC
	 kSTR6Q1CTlDkgtFahkxfCvsg//rW324E9TxHbfcFtXeJF7UCEYEDN4G84ZQX7xnNwDg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5EF261F01565;
	Sat, 12 Dec 2026 02:15:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797041739;
	bh=wmcGFIXnrXJtDb2iw23dO2UYHergDHqvsz4bABhE05Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=MyI7ouhD3LAtmsCgrFpz7j7PI0oaHkXS7fmVYiMWhhKw3/W5S19KkNnsUlSb++m+b
	 jTfqUc8LYQG3rnN0lLd4WhNEwpM2+HGphUGTjWMtqXI50+ghlna2fiVrP9suxSsHgT
	 mhe7nuPEP8Zzhg0KnyhgDWp0j8YkaQ2SIwPQ5rv/h64JWSjz1t+2bOg1xR2bWSfgUx
	 Mkv9nUWnzPHZAW5Ie9EULt54kXuGqqeqYTMofKpHz2QHMGP+LHdKs5VpaI9TtU7HBf
	 NgyIkrQkOqacfdqu89ppEsBEaI6N021hr8oVE/lMKwGAqMN2Os84274MPyHJZdl/Rx
	 FvOqTXTsxEiKw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DF5F652BEC;
	Sat, 12 Dec 2026 02:15:37 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Sat, 12 Dec 2026 02:06:03 +0000
Subject: [PATCH 6.12.y 2/3] wifi: cfg80211: undo netns switch if renaming
 the wiphy fails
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
Message-Id: <20261212-wifi-612-v1-2-25650eef67bf@certik.com>
References: <20261212-wifi-612-v1-0-25650eef67bf@certik.com>
In-Reply-To: <20261212-wifi-612-v1-0-25650eef67bf@certik.com>
To: stable@vger.kernel.org
Cc: Johannes Berg <johannes.berg@intel.com>, 
 Yuchao Zhang <ndaugoing@gmail.com>, linux-wireless@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797041161; l=5242;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=lWnfsFKekCzSPmzEfaKYk6/HvnRReMGfQ047I3U0iG0=;
 b=3kE/xJRdCrUSclw3MIGwbSwAcrofvFtVTDkMKF7lEx7l3+F/t97+a+6IypNNtUAUlLoB5xQ9E
 garDQejmxppAHoUJ1fvcvA9tLIPoEaalrr7rs0PgvBKMb5Mi+UROTxz
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

From: Johannes Berg <johannes.berg@intel.com>

commit a41bd1938a9bfe226d444172a7e20e4bd5097960 upstream.

Once all the interfaces have been moved, cfg80211_switch_netns()
moves the wiphy itself by setting its network namespace and then
renaming it, which makes sysfs move it. The rename can fail (but
only on allocation failures), leaving things mixed up and hitting
the warning there.

Ignoring it isn't great, undo the move and let the change fail
in this case. If undo fails then WARN, then things would again
be stuck in two different network namespaces.

Assisted-by: LLM
Reported-by: syzbot+3515319a302224e081b4@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=3515319a302224e081b4
Fixes: 463d018323851 ("cfg80211: make aware of net namespaces")
Link: https://patch.msgid.link/20260904170220.7966cc705e33.Ib398351113bbd3cab85302467060cab378564421@changeid
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
[ adapted to 6.12.y: context in the interface move loop ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
Only the context in the interface move loop differs.

Tested on v6.12.121: W=1 build, QEMU/KVM boot and cfg80211 KUnit
suites. The rename failure path was not triggered.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.

 net/wireless/core.c | 88 ++++++++++++++++++++++++++++++-----------------------
 1 file changed, 50 insertions(+), 38 deletions(-)

diff --git a/net/wireless/core.c b/net/wireless/core.c
index a0c0de4948428..de6c3ef4d2e76 100644
--- a/net/wireless/core.c
+++ b/net/wireless/core.c
@@ -153,9 +153,25 @@ int cfg80211_dev_rename(struct cfg80211_registered_device *rdev,
 	return 0;
 }
 
+static int cfg80211_switch_wdev_netns(struct wireless_dev *wdev,
+				      struct net *net)
+{
+	int err;
+
+	if (!wdev->netdev)
+		return 0;
+
+	wdev->netdev->netns_immutable = false;
+	err = dev_change_net_namespace(wdev->netdev, net, "wlan%d");
+	wdev->netdev->netns_immutable = true;
+
+	return err;
+}
+
 int cfg80211_switch_netns(struct cfg80211_registered_device *rdev,
 			  struct net *net)
 {
+	struct net *old_net = wiphy_net(&rdev->wiphy);
 	struct wireless_dev *wdev;
 	int err = 0;
 
@@ -163,58 +179,54 @@ int cfg80211_switch_netns(struct cfg80211_registered_device *rdev,
 		return -EOPNOTSUPP;
 
 	list_for_each_entry(wdev, &rdev->wiphy.wdev_list, list) {
-		if (!wdev->netdev)
-			continue;
-		wdev->netdev->netns_immutable = false;
-		err = dev_change_net_namespace(wdev->netdev, net, "wlan%d");
+		err = cfg80211_switch_wdev_netns(wdev, net);
 		if (err)
-			break;
-		wdev->netdev->netns_immutable = true;
+			goto undo;
 	}
 
-	if (err) {
-		/* failed -- clean up to old netns */
-		net = wiphy_net(&rdev->wiphy);
-
-		list_for_each_entry_continue_reverse(wdev,
-						     &rdev->wiphy.wdev_list,
-						     list) {
+	scoped_guard(wiphy, &rdev->wiphy) {
+		list_for_each_entry(wdev, &rdev->wiphy.wdev_list, list) {
 			if (!wdev->netdev)
 				continue;
-			wdev->netdev->netns_immutable = false;
-			err = dev_change_net_namespace(wdev->netdev, net,
-							"wlan%d");
-			WARN_ON(err);
-			wdev->netdev->netns_immutable = true;
+			nl80211_notify_iface(rdev, wdev,
+					     NL80211_CMD_DEL_INTERFACE);
 		}
 
-		return err;
-	}
+		nl80211_notify_wiphy(rdev, NL80211_CMD_DEL_WIPHY);
 
-	guard(wiphy)(&rdev->wiphy);
+		wiphy_net_set(&rdev->wiphy, net);
 
-	list_for_each_entry(wdev, &rdev->wiphy.wdev_list, list) {
-		if (!wdev->netdev)
-			continue;
-		nl80211_notify_iface(rdev, wdev, NL80211_CMD_DEL_INTERFACE);
-	}
-
-	nl80211_notify_wiphy(rdev, NL80211_CMD_DEL_WIPHY);
+		/* this only fails on allocation failure */
+		err = device_rename(&rdev->wiphy.dev,
+				    dev_name(&rdev->wiphy.dev));
+		if (err)
+			wiphy_net_set(&rdev->wiphy, old_net);
 
-	wiphy_net_set(&rdev->wiphy, net);
+		nl80211_notify_wiphy(rdev, NL80211_CMD_NEW_WIPHY);
 
-	err = device_rename(&rdev->wiphy.dev, dev_name(&rdev->wiphy.dev));
-	WARN_ON(err);
+		list_for_each_entry(wdev, &rdev->wiphy.wdev_list, list) {
+			if (!wdev->netdev)
+				continue;
+			nl80211_notify_iface(rdev, wdev,
+					     NL80211_CMD_NEW_INTERFACE);
+		}
+	}
 
-	nl80211_notify_wiphy(rdev, NL80211_CMD_NEW_WIPHY);
+	if (!err)
+		return 0;
 
-	list_for_each_entry(wdev, &rdev->wiphy.wdev_list, list) {
-		if (!wdev->netdev)
-			continue;
-		nl80211_notify_iface(rdev, wdev, NL80211_CMD_NEW_INTERFACE);
-	}
+	/* set to the last one to undo all of them */
+	wdev = list_entry(&rdev->wiphy.wdev_list, typeof(*wdev), list);
+undo:
+	/*
+	 * Move back everything, if this fails again (allocation failures)
+	 * then things get stuck in different network namespaces.
+	 */
+	list_for_each_entry_continue_reverse(wdev, &rdev->wiphy.wdev_list,
+					     list)
+		WARN_ON(cfg80211_switch_wdev_netns(wdev, old_net));
 
-	return 0;
+	return err;
 }
 
 static void cfg80211_rfkill_poll(struct rfkill *rfkill, void *data)

-- 
2.43.0


