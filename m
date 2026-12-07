Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796640883;
	b=iu/z9yt+LUDRNvCEkDdF3+VN0rhLLIwyDHd6ZjzMo0518ZbTunpjTWUVgjem8CX00J8K
	 4GRwRYdNguvBOw6GPCESHawWgZWIDzyepW0xGDgjAFA53zTiUexh5sX+0ExhfUZ8B5CRg
	 46ICCEYNAJkJIqUz2oFCRe8wv5D+GWKUSTPyqhKEuGVVxnxQyOFPDeVvERA32DagyF28x
	 5GoFnhlwIlNg28uVDwXQRW78Y2SMhPoRBxAOMU7oIImGApM8OElQVJg3weRG/MGKu5/w5
	 e0lmSymh3l65A4rOvSR5ssO/JkEpfSOgHy1mnJOQnZUElBpAZA5kNPnYMQbumMHToWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640883;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=VPV5LRVmgCoiyhZL57wjUp/hkCjiGIbM9s49as8ESv8=;
	b=ycWYM6jSz4CCaKp7SqWKERXrd0QKLxt7EOVKVsRVDCRldEbrK9hspFxNvKtbx6X5BKM4
	 Q1hKNSMUFhVZm58bAVRIR/uHBGLkb6rh6cKEP46ezn+SdGOATdlD/izHrVJDQz/czIUQw
	 KgEAoATksX8tw6hqUiOFujqnpB57VFfl3Yee3qR3TShUzPmj5qZ2Ki3nlMWt4cTmVkfFo
	 xx++JCvpFUmyX3G1PnM7hisC3NyI2H3ru+IjQrpvEqT5MQEJGd4TBIPYCBs/LMZX5yu/q
	 nhL/MfnClbXIzbbW+EaO5ieU6QgYo3HoafsxWF3EZ5sn6B3QmkCFfTFbos88pVR916Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ESCU7H4u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0B60606A336;
	Mon,  7 Dec 2026 10:54:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ESCU7H4u
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796640882;
	b=q1mQixDuXa/CytI1b/6KaLwReOZdwIu9tSgsXtUp9pKR7P85nV3c8HMzYVzsXkfGWj/H
	 4LslJqAOo9KSpyDJBjTNfAZihIrrLkEhZwGRWT0ChvB2k2lqGBJtjd1f7VUsEa2rAGzIL
	 NO6xRoMP87cGaRETJgYOg5o575p6y4jHcFpjGNaX2S2hpQahMUGLkax5hBTq/DC5KUtpT
	 r/fFEGkNpYo1NbojfS3tCxhQ9AraHrxcYrHJ4tbMgei7Wk561Onr8nHTm2EKOojAR/4UV
	 wK6DQhWbiS2YJCuCnVVdUaWGWot9hi++BN6WiqJqy+6F63E2yUgj5nCc/eAhlYN381w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796640882;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=VPV5LRVmgCoiyhZL57wjUp/hkCjiGIbM9s49as8ESv8=;
	b=S90cYtZaBI+atp0MWx02WHOlrV/WloajfIJECS2iaPHyFV3nOigVubO1kahCeujo0dl2
	 dRdHxToffnMRFCFJ1wt7rUanrhkINzkK63e2hkLvVJqsWN8ilFiZD47E7BwdfCu2suqxD
	 ZP8+IbZBC8nucHGZoXRp2mBn330o0MQSjqxpr0wUS4muO1RUzXSesrFPZj2PHeEYYYIh+
	 oW/UMSuKpmy4PGYbPz5akZkyzBrCsYjXqu6ukVHnFZjjCcRlJUtOqkDBW6JbAM+i3kp1b
	 DktSP0/IXi43JqxIF2goxaOnOeOEzSq9GtjY+C1gLiRPqzdF1dioZ4masbJCgtKa7AQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1162E1F00A12;
	Mon,  7 Dec 2026 10:54:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796640882;
	bh=VPV5LRVmgCoiyhZL57wjUp/hkCjiGIbM9s49as8ESv8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=ESCU7H4uY0D6YMaTHBLa+7eADZs3AveJPlVt2e5dgtLRWq6Sf9x9XAuhmvHQw8Iyd
	 dp8JSMRwx10pR9155FE3puVusjLpEnA5xPYE0otHGqT2s1dDiGiknkNN2bvWz7XpnY
	 nHKrSAGmlwqtL10oRiukTljqb14vMCTUedwdIhC6PQewgVp+zo81h2VVKRe3ghcJfz
	 8q7Z4LTki2NtapccU6uqo82igaXDTlJ4IfqnmE1Ret3qtRZivElceODUWgk3WCD9gv
	 WTuf4i4RdTsghSJ6jJYic8ZShn5wxmRG5OHChXIIFBsiSWp2SJsx0SnPQGKt+k+e39
	 WqWU5ptS6K/cQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9428A50C6A;
	Mon,  7 Dec 2026 10:54:41 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: bleung@chromium.org, tzungbi@kernel.org, abhishekpandit@chromium.org
Cc: jthies@google.com, akuchynski@chromium.org, groeck@chromium.org, 
 chrome-platform@lists.linux.dev, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
Subject: [PATCH 3/3] platform/chrome: cros_ec_typec: disable altmode work
 during partner removal
Date: Mon, 07 Dec 2026 18:54:42 +0800
Message-ID: <20261207105439.380-4-luob87709@gmail.com>
In-Reply-To: <20261207105439.380-1-luob87709@gmail.com>
References: <20261207105439.380-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796640879; l=5042;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=iV4KTgK2IYinIK3FQyXGGbeD17m8Y9pF6XTUET396HE=;
 b=EYdDsT9/BurFnRgPEpHrFpLI7lerkshckIuvPxQLO3a/8dEXy+0zd5r2LCHU86QrkRsL7LdDv
 9OYp+oEjuJHCWG6wU8z22CDPP/TBRuwnP5Pi6MrrKEEfoyB13KvlELK
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

From: Bin Luo <luob87709@gmail.com>

When a Type-C partner is disconnected or ports are unregistered,
cros_typec_remove_partner() -> cros_typec_unregister_altmodes() calls
typec_unregister_altmode() on each partner altmode while the paired
port altmode's cros_typec_altmode_work() may still be queued or running
typec_altmode_vdm() into the partner altmode driver (e.g.
dp_altmode_vdm()).

Because typec_remove() clears adev->ops without waiting for an
in-flight typec_altmode_vdm() and device_del() then releases the
partner altmode's devm-managed driver data (struct dp_altmode),
cros_typec_altmode_work() can race with partner altmode teardown and
trigger a use-after-free in dp_altmode_vdm():

  BUG: KASAN: slab-use-after-free in dp_altmode_vdm+0x312/0x5b0
  Read of size 4 at addr ffff88800a577448 by task kworker/3:2/60
  Workqueue: events cros_typec_altmode_work
  Call Trace:
   dp_altmode_vdm+0x312/0x5b0
   cros_typec_altmode_work+0xd4/0x270
  Allocated by task 66:
   devm_kmalloc+0x74/0x230
   dp_altmode_probe+0x156/0x710

Add cros_typec_altmode_disable_work() and
cros_typec_altmode_enable_work() helpers and bracket partner altmode
unregistration in cros_typec_unregister_altmodes() with them (also
resetting DisplayPort per-partner state). Disabling the port altmode
work item before typec_unregister_altmode() drains any running worker
and prevents partner driver removal from re-queuing it until the
partner altmode is fully unregistered, then re-enables it for future
partners.

Fixes: dbb3fc0ffa95 ("platform/chrome: cros_ec_typec: Displayport support")
Fixes: 3b00be26b16a ("platform/chrome: cros_ec_typec: Thunderbolt support")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 drivers/platform/chrome/cros_ec_typec.c      |  9 +++++
 drivers/platform/chrome/cros_typec_altmode.c | 38 ++++++++++++++++++++
 drivers/platform/chrome/cros_typec_altmode.h | 15 ++++++++
 3 files changed, 62 insertions(+)

diff --git a/drivers/platform/chrome/cros_ec_typec.c b/drivers/platform/chrome/cros_ec_typec.c
index df502db..bb50b0a 100644
--- a/drivers/platform/chrome/cros_ec_typec.c
+++ b/drivers/platform/chrome/cros_ec_typec.c
@@ -321,8 +321,17 @@ static void cros_typec_unregister_altmodes(struct cros_typec_data *typec, int po
 
 	head = is_partner ? &port->partner_mode_list : &port->plug_mode_list;
 	list_for_each_entry_safe(node, tmp, head, list) {
+		struct typec_altmode *port_amode = NULL;
+
 		list_del(&node->list);
+		if (is_partner) {
+			port_amode = (struct typec_altmode *)
+				typec_altmode_get_partner(node->amode);
+			cros_typec_altmode_disable_work(port_amode);
+		}
 		typec_unregister_altmode(node->amode);
+		if (is_partner)
+			cros_typec_altmode_enable_work(port_amode);
 		devm_kfree(typec->dev, node);
 	}
 }
diff --git a/drivers/platform/chrome/cros_typec_altmode.c b/drivers/platform/chrome/cros_typec_altmode.c
index 4cbfc44..4a565ed 100644
--- a/drivers/platform/chrome/cros_typec_altmode.c
+++ b/drivers/platform/chrome/cros_typec_altmode.c
@@ -289,6 +289,44 @@ static const struct typec_altmode_ops cros_typec_altmode_ops = {
 	.vdm = cros_typec_altmode_vdm,
 };
 
+void cros_typec_altmode_disable_work(struct typec_altmode *altmode)
+{
+	struct cros_typec_altmode_data *adata;
+
+	if (!altmode || altmode->ops != &cros_typec_altmode_ops)
+		return;
+
+	adata = typec_altmode_get_drvdata(altmode);
+	if (!adata)
+		return;
+
+	disable_work_sync(&adata->work);
+
+	if (adata->sid == USB_TYPEC_DP_SID) {
+		struct cros_typec_dp_data *dp_data =
+			container_of(adata, struct cros_typec_dp_data, adata);
+
+		mutex_lock(&adata->lock);
+		dp_data->configured = false;
+		dp_data->pending_status_update = false;
+		mutex_unlock(&adata->lock);
+	}
+}
+
+void cros_typec_altmode_enable_work(struct typec_altmode *altmode)
+{
+	struct cros_typec_altmode_data *adata;
+
+	if (!altmode || altmode->ops != &cros_typec_altmode_ops)
+		return;
+
+	adata = typec_altmode_get_drvdata(altmode);
+	if (!adata)
+		return;
+
+	enable_work(&adata->work);
+}
+
 #if IS_ENABLED(CONFIG_TYPEC_DP_ALTMODE)
 int cros_typec_displayport_status_update(struct typec_altmode *altmode,
 					 struct typec_displayport_data *data)
diff --git a/drivers/platform/chrome/cros_typec_altmode.h b/drivers/platform/chrome/cros_typec_altmode.h
index 3f2aa95..95f130e 100644
--- a/drivers/platform/chrome/cros_typec_altmode.h
+++ b/drivers/platform/chrome/cros_typec_altmode.h
@@ -48,4 +48,19 @@ cros_typec_register_thunderbolt(struct cros_typec_port *port,
 }
 #endif
 
+#if IS_ENABLED(CONFIG_CROS_EC_TYPEC_ALTMODES)
+void cros_typec_altmode_disable_work(struct typec_altmode *altmode);
+void cros_typec_altmode_enable_work(struct typec_altmode *altmode);
+#else
+static inline void
+cros_typec_altmode_disable_work(struct typec_altmode *altmode)
+{
+}
+
+static inline void
+cros_typec_altmode_enable_work(struct typec_altmode *altmode)
+{
+}
+#endif
+
 #endif /* __CROS_TYPEC_ALTMODE_H__ */
-- 
2.43.0



