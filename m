Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796958242;
	b=iZ2iCD7aY1x/Wgs3mxEOMp/uI3wOkV54bmE73Tl4dLnZTLRoeCdPqaFK0moJ7qnGgSNO
	 hBRn40JL4FY5BgBvPeHtLnIInLyIyILaixOQta0N/xkOOkNBnunvO+9xdwLEOtbu2uKtZ
	 x5JGk/rN4LM1OvoyTZoH0TH5hHPfqt8n2csDtr/1Ciwe8HAW1mpPHT+ftp5Y+qjOIDzrl
	 EfoERuwHlXZPohi9Tz5omcILDo9J5Et1G84V38kcAmx56VTfQhqKLcczI+T5rQNJ0mw7U
	 IFAH9esyhhdIOM9O/v2tmvRAa/zoC9hZe2f6eCExGzK6PmxIOV9BbDRHdYIytSp02XA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958242;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=wP7xbZo47kvPzAjmQENh4yc9nQ7bJMhu410ApuBE8aw=;
	b=j+jGhlFXcrpNVKV/QQjo1qZN1LlT4COz6420cK7ghinTJWK0KU67JMGPtR1it3dqkWPB
	 4Rf9k+qRnrIUVnGdRDVO9owg211B4ULLRAHa/FLQg13EdiNEzJqmpttO6GvHrZ7UrAhKc
	 gEIfoyt67+1Hmhari6GsugI5FJM4EQLUW9nUbE4iK9WNRQBQqnf6hIi8foW1uFUVfge39
	 MpjhAZ1qIJ46gaAtvSTTPgh2e1dG0l3K6LM8A0BBsLbkgTTRL5Vr0GL6fQymNTtf2byaU
	 oJ9rhy20UsbHu6oYYU6h5nXiL2Kqt2vpG8RKrBuT4GVGqdr5/+CU7wx15GyDDJE+LNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cI1dwR9x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66C16606A31D;
	Fri, 11 Dec 2026 03:04:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cI1dwR9x
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796958242;
	b=AgjhzC0xK6X5nD8mZ+y/Jza/eurfksdz2Fp8Z+gzK5hwhMOx9XqAxgq1tptxSPhZQ+SN
	 mK4EzH5BcXuZI9QKac0LE+GP1RaF8Ujf2Zp00c8f7f+rVJOEYRfuOhBWUIDSdkqGdJM0i
	 gNxyBQLcqziN8xfqaRmNePqHuEV33AdKnEU6rIxJY1zphNbFBiyPXSXlmgJOndR5hPdmM
	 ihq8R6+HpXkCw13on99zRDtTB991bebQwTgr8JAKDUofcVq9CNxBqAXoCf7py/jT1YNSN
	 +uBoSaJocoEq7Y6Enu4h35+1i8nlJTQjMsM9dWsMPQVCzNATvACsvWBorBagmQUCG+A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796958242;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=wP7xbZo47kvPzAjmQENh4yc9nQ7bJMhu410ApuBE8aw=;
	b=jU1T1uZ1S+vxTYMbk/2zpKJevSYPREB3cVOJlRrRTzpy+Z6oh49kqEAw/Qv/9KFUlWul
	 tAkm2u+291dQgvOj59QsVwf/0TxFaKQ6ZDSp1G0X/CLUs68pA2vqNuk5IUuYk2O8dtf+I
	 jDBZ0zEQyyEgPnu83q0LFvP5/KgTBXWeL7qv50QV3luxFSGuyoWysrbXu0g/Y/fRZUIcc
	 JG0ikVU/TFK1oTmyVIsDm8fp7fE/Bp8Qo0Y2gDQ+5Xw519qgaKOXKIQOenfdZTn4dHTV9
	 YciRJy/7//zjGxS7we8+jy4W3JxCswxN0ctFiFIiNHCrF71tKeE7Xm789zTdOt1aRZg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6042B1F0092B;
	Fri, 11 Dec 2026 03:04:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796958241;
	bh=wP7xbZo47kvPzAjmQENh4yc9nQ7bJMhu410ApuBE8aw=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=cI1dwR9xkhCHbQJTCIBhHoRv0Fb+lnjsOeW9+zfWsJj3aiLuFFYZZ464CGMIoag5E
	 /CMzqLXrFc4ban7ZCYuLAiSBUwx1PV+llyUoqVE0nlrRv1MKEryXiou3lW6fB0Lckz
	 ILyR6KsTC073d/FKkykobmLPKQJ/R/hYEbNoGOG7pBvGUNWmV0J9GxIEU/4kHaRezj
	 UfX3O0unl/bsNqlv5yZ9EolGpayuvdsQaafwbosiQhwH93WkPqhiDqwD6m0lBGyrkI
	 vK1849NArNs9vuapmlVbFEvU//NxHJYR7535FxuQ3jvYylTmLJyvarAcbRrhPxpnhz
	 wiNDDDbq/BnFA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B0F1652467;
	Fri, 11 Dec 2026 03:04:00 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Fri, 11 Dec 2026 02:53:40 +0000
Subject: [PATCH 6.18.y] wifi: mac80211: only operate on TDLS peers in the
 TDLS code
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
Message-Id: <20261211-tdls-618-v1-1-5706459a27c7@certik.com>
X-B4-Tracking: v=1; b=H4sIALNlG2sC/zWMywrCMBAAf6Xs2dRu0DT6K+Ihj9VGSiLZKErpv
 5soHmcYZgGmHIjh2C2Q6Rk4pFgBNx24ycQrieArgxykQokoip9ZKNRi2KEepRvtYe+h5vdMl/D
 6rk6getT9G84/zw97I1fap5XWMAmbTXRTU0zRl5Rm0fz2/4d1/QDoH54dnQAAAA==
X-Change-ID: 20261211-tdls-618-041872c7b95d
To: stable@vger.kernel.org
Cc: Johannes Berg <johannes.berg@intel.com>, linux-wireless@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796957619; l=3506;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=LSmesbl+DnpiRQUoKcWcPT+puCTPFqNDv6kNcUIeM0w=;
 b=0k3WD4QxPKvt75+7iTLBE5tDqPAuzgzb8P9isUoWxvDyMbJ+pIAw2umMFBuvUsxTNbZJRRflW
 FLis3W4IY3bBoz7YC4STE8BH894SjsNGcP16gSVE8/s1pOEFJVgSW9B
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

From: Johannes Berg <johannes.berg@intel.com>

commit 6f0a100df8539ce90f37c14e1945f396ca2410bc upstream.

ieee80211_tdls_oper() can operate on the AP station, which then
yields various warnings when the AP station is removed then or
at a later point in time after being confused for a TDLS peer.

Always check that the station is a TDLS peer.

Assisted-by: LLM
Fixes: dfe018bf9953 ("mac80211: handle TDLS high-level commands and frames")
Fixes: 17e6a59a365a ("mac80211: cleanup TDLS state during failed setup")
Reported-by: syzbot+a59b5291776979816910@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=a59b5291776979816910
Link: https://patch.msgid.link/20260904165722.3bad8b79679b.I99618745e83cbe9b9804179387be15fcd3505ae3@changeid
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
Clean cherry-pick. 6.18.y has the same TDLS station lookups as the
upstream parent, and the setup-confirm sibling is already fixed here
by fce36d242a18.

Tested on v6.18.67:
- x86_64 allmodconfig W=1 build of net/mac80211/tdls.o, base vs
  patched, no new warnings
- booted base and patched kernels under QEMU/KVM with mac80211_hwsim
  (two radios); five mac80211 KUnit suites pass on both. The TDLS
  setup and teardown paths were not exercised at runtime (no
  wpa_supplicant in the guest).

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.
---
 net/mac80211/tdls.c | 21 +++++++++------------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/net/mac80211/tdls.c b/net/mac80211/tdls.c
index 83ebd9ab2e9b..bca300e5d0d9 100644
--- a/net/mac80211/tdls.c
+++ b/net/mac80211/tdls.c
@@ -1143,6 +1143,7 @@ ieee80211_tdls_mgmt_setup(struct wiphy *wiphy, struct net_device *dev,
 	struct ieee80211_local *local = sdata->local;
 	enum ieee80211_smps_mode smps_mode =
 		sdata->deflink.u.mgd.driver_smps_mode;
+	struct sta_info *sta;
 	int ret;
 
 	/* don't support setup with forced SMPS mode that's not off */
@@ -1169,14 +1170,10 @@ ieee80211_tdls_mgmt_setup(struct wiphy *wiphy, struct net_device *dev,
 	 * Allow error packets to be sent - sometimes we don't even add a STA
 	 * before failing the setup.
 	 */
-	if (status_code == 0) {
-		rcu_read_lock();
-		if (!sta_info_get(sdata, peer)) {
-			rcu_read_unlock();
-			ret = -ENOLINK;
-			goto out_unlock;
-		}
-		rcu_read_unlock();
+	sta = sta_info_get(sdata, peer);
+	if ((status_code == 0 && !sta) || (sta && !sta->sta.tdls)) {
+		ret = -ENOLINK;
+		goto out_unlock;
 	}
 
 	ieee80211_flush_queues(local, sdata, false);
@@ -1458,6 +1455,10 @@ int ieee80211_tdls_oper(struct wiphy *wiphy, struct net_device *dev,
 	 */
 	tdls_dbg(sdata, "TDLS oper %d peer %pM\n", oper, peer);
 
+	sta = sta_info_get(sdata, peer);
+	if (!sta || !sta->sta.tdls)
+		return -ENOLINK;
+
 	switch (oper) {
 	case NL80211_TDLS_ENABLE_LINK:
 		if (sdata->vif.bss_conf.csa_active) {
@@ -1465,10 +1466,6 @@ int ieee80211_tdls_oper(struct wiphy *wiphy, struct net_device *dev,
 			return -EBUSY;
 		}
 
-		sta = sta_info_get(sdata, peer);
-		if (!sta || !sta->sta.tdls)
-			return -ENOLINK;
-
 		iee80211_tdls_recalc_chanctx(sdata, sta);
 		iee80211_tdls_recalc_ht_protection(sdata, sta);
 

---
base-commit: 18432203ad73e7a43af5a25973d8c8f0746a8121
change-id: 20261211-tdls-618-041872c7b95d

Best regards,
--  
Dickson Wu <dickson.wu@certik.com>


