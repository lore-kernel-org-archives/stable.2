Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797041739;
	b=p5pA8b0mHeZHVV0VWa82/8zWaotWJ9LroMugTrXUYaYY0Nen1UDX8mNuh+L3oO8Fome6
	 h+eqtfPBE84eXC1z6cmDoJfHtV9H+ZvRCb3Dsag/RJ8smCaeYISmLpw/W7CEmYBofnbRj
	 wfgf3wHcF/9x56D8pZnrQax88ybY6p9C+OkOn0+uagQxm9pWzVth1lrcXx1lw+qkCCsgT
	 3svs2UfrXdd8JHn2pJOvtDCNoBuYx81w9NIHKgklOb4/2eXXfRYol9eyRqndDsdAz0g4g
	 41DmmkhUSzdfhhHxm0VDfHmDB0E6RgihbK2UfpJfSkbOj2cSGvpuZ3JK6kh5TBkLs3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797041739;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=Laq9aH5Be7LjnTsGS0rQqDBx8b4DytXqceayCYtJBdg=;
	b=pl3T7LPi5yuj/BAzeVoWV74/qQb7FmRZrV2F852WL2PfZmLNBaav8fHJoyF/ElVRS26H
	 4K2SZljJiVynwW0m/PCEflvL4jRF1+jB0MM269ASc/SeijIvDZgHCJhZJPMHar6WOrrv9
	 kw9TcPuUD/EkMObQJE22iDNTxDGgqnvPcttJXgSoc0+f899S6iVF6IVr3XwFsI6UsijWi
	 hrTB34QpdD9kMtxEbOcWaAoLET+lA7DW4GJVpCXL3gOIo1UaoCZOdF9tutFg9C0t7z/U0
	 RZBnBmqfVlxd7e5WENgeSv2zoj152pto9VgHSpNS6dvVOzmpx2Agz8aXnTt7MFV8Bkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UVOVThz4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5A41606A33B;
	Sat, 12 Dec 2026 02:15:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UVOVThz4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797041739;
	b=G5jJhQ+yI5h3OtAiEvT9oyi7Gr7Bhi+9i5iQjAnRXvNQ7YoocZgYEGBiI1xNnF50mfZD
	 PpfZyA9oKSZP4QKBrnuuN+1n/xUjN5duVH84vayspYP8Lte8h9IxENzGw2Wm1O+JuMko0
	 19dAzewxfZZlhkOGuC8uucxrZTnaBQr2zHhCUh8h47qDxRtqycWyBBDXemXx5I8oCif2N
	 ERXoW65PnwusrhtsMrTxuqRFq7jzJMf5o9jtiKpbDEoM93hjIRUV4KN2bikNDQB6ME3Ip
	 hBn4fJzD/31fKsJgdhTBieepfOjZCrWTO1JoJpXWdRniZ8sVXsFMmGuchfWfRq7swxg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797041739;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Laq9aH5Be7LjnTsGS0rQqDBx8b4DytXqceayCYtJBdg=;
	b=L8k8QCfBYacKWVv3ZCQxIwqlQXQQ6QS/OszVOqEvKACS0Xhs1DdmRq0871Oa2KDsTsu0
	 Tiq+llgVo7SiHQsKz0kvXcQKa0wQ0GnCcWLOsBduabVUH1EMlfvfTl/1pz9ALe8r+oUWO
	 230Cu7eUVqB+q0Eh3fdMxRqNWCGHTUVlKnpNm6fQHzUa3+qtRkqng6D5rTmwm00n15rYx
	 nbYgqWZMUjRo1BfPhe2lrro0uijbX5UGvWQKtQhf1frsTNgc3+PDW3G5Zc+bgg2U7wU5s
	 eQfGixnkkfg3yRpgaP7O/SBRssXeTDeHm14otDMzDIHJPdORtkI5/aK0WXEhLU0WIbg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 93CD51F00936;
	Sat, 12 Dec 2026 02:15:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797041739;
	bh=Laq9aH5Be7LjnTsGS0rQqDBx8b4DytXqceayCYtJBdg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=UVOVThz4dhnxzRCTPEwWeLiV9To2S6SPNH3IQw7uNUB1vQG45sK+tmmzBy/N/kxmU
	 XRCbZCYbZVynj5V+T54mgr8kf5DzwMzH9FN2yrQWZ3hfNWPd+5klYh+EZtFb9QHK9d
	 LPbfQjAxdMWRgbDRcMGZchOtVCcTb7B+CrDVyFFGsz8g0bUCA1GENoYCKbJrPUzNL0
	 gWqcTV0h5XsVPXUNXRvoXIMewRXq1tIMy/XOO2eVcQYHka97lhzOnUD7Yu8iz5zwh/
	 kkMgtGbErGawbrz7SpJpNWfiTQNWwqS13UyRjU8ISCHSXrS7ktvy+E/KMtLqzw1Y7v
	 e++NGRWNqfnGQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1F60B52BF0;
	Sat, 12 Dec 2026 02:15:38 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Sat, 12 Dec 2026 02:06:04 +0000
Subject: [PATCH 6.12.y 3/3] wifi: cfg80211: get the wiphy out of a dying
 network namespace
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
Message-Id: <20261212-wifi-612-v1-3-25650eef67bf@certik.com>
References: <20261212-wifi-612-v1-0-25650eef67bf@certik.com>
In-Reply-To: <20261212-wifi-612-v1-0-25650eef67bf@certik.com>
To: stable@vger.kernel.org
Cc: Johannes Berg <johannes.berg@intel.com>, 
 Yuchao Zhang <ndaugoing@gmail.com>, linux-wireless@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797041161; l=4587;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=ZDHr0n8gNO0xthMLQCZxDIYZHI7fH+PMguOhydfE/Gs=;
 b=SeqIJI27Kdjhn11OMYDHFxNWMT6rldGXHZqmtRxAT9votWA96Jq7N7RKEu0fxXaYmlXk2mDJh
 l5dwS5etB3aArHpuvRvhcD5hSJuQukubA/Tpjctt+UvrLkjoD5p5ntf
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

From: Johannes Berg <johannes.berg@intel.com>

commit 4635b1a1c1d693178a537446a6e09963f0fdae52 upstream.

When a network namespace is destroyed, cfg80211_pernet_exit() moves any
wiphy back to the initial namespace, and just warns if that fails. But
moving an interface can fail (due to allocation failures), and then the
wiphy is left behind with a garbage netns pointer:

  Kernel mode fault at addr 0x30
  genlmsg_multicast_netns.constprop.0+0x46/0xcf [cfg80211]
  nl80211_notify_wiphy+0xcd/0xe8 [cfg80211]
  wiphy_unregister+0x169/0x3fc [cfg80211]

Note that commit debac3a20dec ("net: Remove conflicting altnames for
dying netns in __dev_change_net_namespace().") fixed another path
that could reach it without allocation failures.

Remove interfaces that cannot be moved instead of failing the switch,
so that the wiphy always ends up in the initial namespace. In this
case the netdev core will unregister the interfaces anyway.

Assisted-by: LLM
Reported-by: syzbot+c5f8a81e794d4a4f2014@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=c5f8a81e794d4a4f2014
Fixes: 463d018323851 ("cfg80211: make aware of net namespaces")
Link: https://patch.msgid.link/20260904170220.7f3edc6d9992.I5e57921011244d3d8ef14d89e738aa19a5d972a0@changeid
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
Applies on top of the previous patch without changes.

Tested on v6.12.121: W=1 build, QEMU/KVM boot and cfg80211 KUnit
suites. The namespace exit failure path was not triggered.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.

 net/wireless/core.c | 37 +++++++++++++++++++++++++------------
 1 file changed, 25 insertions(+), 12 deletions(-)

diff --git a/net/wireless/core.c b/net/wireless/core.c
index de6c3ef4d2e76..c49cc75ed70ed 100644
--- a/net/wireless/core.c
+++ b/net/wireless/core.c
@@ -168,20 +168,24 @@ static int cfg80211_switch_wdev_netns(struct wireless_dev *wdev,
 	return err;
 }
 
-int cfg80211_switch_netns(struct cfg80211_registered_device *rdev,
-			  struct net *net)
+static int __cfg80211_switch_netns(struct cfg80211_registered_device *rdev,
+				   struct net *net, bool force)
 {
 	struct net *old_net = wiphy_net(&rdev->wiphy);
-	struct wireless_dev *wdev;
+	struct wireless_dev *wdev, *tmp;
 	int err = 0;
 
-	if (!(rdev->wiphy.flags & WIPHY_FLAG_NETNS_OK))
-		return -EOPNOTSUPP;
-
-	list_for_each_entry(wdev, &rdev->wiphy.wdev_list, list) {
+	list_for_each_entry_safe(wdev, tmp, &rdev->wiphy.wdev_list, list) {
 		err = cfg80211_switch_wdev_netns(wdev, net);
-		if (err)
+		if (!err)
+			continue;
+		if (!force)
 			goto undo;
+		/* remove interfaces that fail to allow wiphy switching */
+		dev_close(wdev->netdev);
+		scoped_guard(wiphy, &rdev->wiphy)
+			cfg80211_unregister_wdev(wdev);
+		err = 0;
 	}
 
 	scoped_guard(wiphy, &rdev->wiphy) {
@@ -199,7 +203,7 @@ int cfg80211_switch_netns(struct cfg80211_registered_device *rdev,
 		/* this only fails on allocation failure */
 		err = device_rename(&rdev->wiphy.dev,
 				    dev_name(&rdev->wiphy.dev));
-		if (err)
+		if (err && !force)
 			wiphy_net_set(&rdev->wiphy, old_net);
 
 		nl80211_notify_wiphy(rdev, NL80211_CMD_NEW_WIPHY);
@@ -212,8 +216,8 @@ int cfg80211_switch_netns(struct cfg80211_registered_device *rdev,
 		}
 	}
 
-	if (!err)
-		return 0;
+	if (!err || force)
+		return err;
 
 	/* set to the last one to undo all of them */
 	wdev = list_entry(&rdev->wiphy.wdev_list, typeof(*wdev), list);
@@ -229,6 +233,15 @@ int cfg80211_switch_netns(struct cfg80211_registered_device *rdev,
 	return err;
 }
 
+int cfg80211_switch_netns(struct cfg80211_registered_device *rdev,
+			  struct net *net)
+{
+	if (!(rdev->wiphy.flags & WIPHY_FLAG_NETNS_OK))
+		return -EOPNOTSUPP;
+
+	return __cfg80211_switch_netns(rdev, net, false);
+}
+
 static void cfg80211_rfkill_poll(struct rfkill *rfkill, void *data)
 {
 	struct cfg80211_registered_device *rdev = data;
@@ -1688,7 +1701,7 @@ static void __net_exit cfg80211_pernet_exit(struct net *net)
 	rtnl_lock();
 	for_each_rdev(rdev) {
 		if (net_eq(wiphy_net(&rdev->wiphy), net))
-			WARN_ON(cfg80211_switch_netns(rdev, &init_net));
+			WARN_ON(__cfg80211_switch_netns(rdev, &init_net, true));
 	}
 	rtnl_unlock();
 }

-- 
2.43.0


