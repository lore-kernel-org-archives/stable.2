Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796012367;
	b=UVaRQHkZ0ybc7tmoAePaX8mPXJezUlU18DS9Vjf9UR1oe8laIrsQe7r+5sgWyp4ccxJ/
	 XDTtj+Jqz1aQU9pwFYkTeabK3m4HmBj+BtMRvo85wljlBx1ViArmqduiSCaF6WfU/atjh
	 FZnRxp7v7JwP27HQyKo5xpO3ticGJ8UleLcjNYG/GrV5Qfju7xTNC8n/ue9EWYOt9pVlQ
	 j8O4+NsmOM78ZhZtrhXIhD3L19CPuADP6Hiznwrbu4O7dYIQjA1GeFVvaxv2F0oqgf9Sp
	 x/9w7C5b3Vlx7cVvjCSGLxAvn00KAtEsKwEZ9+QGnnngHTT9/GnAzZgh2IOVxVMt1/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796012367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5gXVJ2IuHgWmVLzKOMhNc4VulMN5SX3sr5INBYNra40=;
	b=TPqBn5mavdKxhkUS3gBugEOioOHk+gbdLYT3JPNRlD15BTgvVznAmefo3KynCmq1XufK
	 CB5RyLQk8RI7sPi7UoJyKiDBIlsLbaDO6JRoSsak9FAq3zODGk1ILVvi4P+W6GePMWHk8
	 WctrZTnN/UrjjnbUcXitY3Ll6enaoLhlbZWHtvEmpuTTUEcWSPlyMA374ntjnfwDOl4QK
	 7p2ldf8Qe4/LLOjNRXxMEKOgLbjVrJjw9UdiESfQBrBqYz6kEgmnBphes7V8MadYFWALI
	 TqPL4S26URZAKYgJEJHIophDJGczLgAgf8riUJjaCwUnNQjoavBJDzonvbNmKi68pew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Ou/hQBD4";
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E58F606A327
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 04:19:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E58F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ou/hQBD4
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f0aa5aba4aso8595785ad.0
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 20:19:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796012366; x=1796617166; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5gXVJ2IuHgWmVLzKOMhNc4VulMN5SX3sr5INBYNra40=;
        b=Ou/hQBD4hnunsuYFrlEWZ/kf47F6jR7VB1DpOt+mDhjPVBVQUbzGHKafOsu7BcYks2
         Mt4xuxLfijwiA2mbHN3Q1yvfT6IKxZB7LJoYwn7h8VAFZpYoYKQcLXqRig5m8gVty/o5
         XpLSmarAwCdl34uvvkqWxY9MG73mzizlXAKQnX5OkeVdFgIHsRIvczlHV1fw8bWZNw7H
         VwKxg1AxVlk2q42E+Cxk5DDD/8mgdSbZqM/mTx2dt7eisjGP2HkqJMPkcPdRF2TtGXD3
         WJpwaz9HRiIDOUJQ7hJadxSlVsy6m6sUiYUVM+7SevJll7kHTe/fhkoI9Pe7B0EWtyDg
         BmZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796012366; x=1796617166;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5gXVJ2IuHgWmVLzKOMhNc4VulMN5SX3sr5INBYNra40=;
        b=1PzdR7ked7jah3sXQWaq93hBkOWpoWZR6M2n6IKUZTM2QkhK32sI1r6KPmrv8MJrga
         lLLbafpp6VEHvrZuq/5hmSbiEONOiZtENOgru2QDv9cT722XCog7Kd4Mb9mrPgZK9cIG
         Ld4QhuYCuQeF38hxGCw6CtlUqiShOA8n7S6mvVbJnGFMCF0eTAT/7xReOtlIUfbkwMWN
         MVUMmbEuuzRwv2TeW8fVjW41mZSaOpVpqS9meokWDdrNc4LNUi7NJrbHBxiucssHjFmR
         DNe0WOlowEhEqR4/U/OGw0AtifcVQYVLjSJzeKUX6oICdlDzCSnu/DCOAhow7eBeFdvi
         0r7w==
X-Gm-Message-State: APuU4Z+QOlkeEUZ4cBhQtgbWhlAILVBvSES9hzyotbsIkLxVLfUylzLW
	yp6cEHH8QQjDSjDWfV09uAdQl+H6PiU4jel3oqL/yzGEDC0x5ffvgEv8eS7GCejajNKGsw==
X-Gm-Gg: AZFdTZekOIFqsLKzMjl+/85QQgCue2dR3OoWxhGHy5Od7kSuOUjBnQbJVH1PB8/PNlS
	UmIdAM6wgj6AFY3IzwNu9O/uMyzQkEhbf3scTkCm51G2qBVEEZRgau4HSxTgwBM/jko3v3PloJ/
	OSceTp2PHWCgxq3VN7L+BpN5ND2UqFP0ml9B++k2PeFPIH52joW0eXEj2WKs65kjKNx1gIFJ/g1
	8kN4HeZPHzwpWwfcStzG8CMff65Qp+5MZqInYUhQx/T5iW0y2UFn93RSFyuLSjC4fjifqUE+PE/
	3f3KpCP/ZYng7E2pQQA7R9XF0UC4/o2itqrccOnXN56LsC1s52vLC6K0tCB7omXnd0tN2id5sNF
	vLl75CqTwXcMD154SSpML0zvE20TRSMTJxcQvVVPmGCFwCC7V0rJStNQCQ/pOdjkUOpnovXRXSn
	GIzuKWSekN00ACzVr/dCAOyHwK+LZ0DDRI4GQ3HKAfI1gybIGok4k47zQPYUakqKTHVwSzzXmE5
	ZJI364tjGosEBkklB4yBTiblJ9NFA6fYdRTEICD5YjCaIcS/NrMGQSx0MNoedUEyuv5l88hOdCg
	AuqI9zF22Bmk9hqvBV6BMKrGg3SRgN78x2KGFRHBqeb9aTnpow==
X-Received: by 2002:a17:903:298c:b0:2d8:f4d4:7044 with SMTP id d9443c01a7336-2f03f21d05amr526191885ad.3.1796012365806;
        Sun, 29 Nov 2026 20:19:25 -0800 (PST)
Received: from security.datascience.hku.hk ([175.159.181.20])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f105b76sm159432355ad.50.2026.11.29.20.19.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 20:19:24 -0800 (PST)
From: Yu Junzhe <junzheyu1@gmail.com>
To: stable@vger.kernel.org
Cc: Yu Junzhe <junzheyu1@gmail.com>,
	Marcel Holtmann <marcel@holtmann.org>,
	Johan Hedberg <johan.hedberg@gmail.com>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	linux-bluetooth@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	syzbot+d32d77220b92eddd89ad@syzkaller.appspotmail.com,
	Pauli Virtanen <pav@iki.fi>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Subject: [PATCH 6.6.y v3] Bluetooth: hci_core: lookup hci_conn on RX path on protocol side
Date: Mon, 30 Nov 2026 04:19:15 +0000
Message-ID: <20261130041916.132-2-junzheyu1@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <2026112622-galley-skipping-e8a2@gregkh>
References: <20261118123533.25-1-junzheyu1@gmail.com> <20261119035758.45-1-junzheyu1@gmail.com> <2026-11-19-1-daily-reply-0012@kernel.org> <20261126075554.106-1-junzheyu1@gmail.com> <2026112622-galley-skipping-e8a2@gregkh>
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

From: Pauli Virtanen <pav@iki.fi>

commit 79a2d4678ba90bdba577dc3af88cc900d6dcd5ee upstream.

The hdev lock/lookup/unlock/use pattern in the packet RX path doesn't
ensure hci_conn* is not concurrently modified/deleted. This locking
appears to be leftover from before conn_hash started using RCU
commit bf4c63252490b ("Bluetooth: convert conn hash to RCU")
and not clear if it had purpose since then.

Currently, there are code paths that delete hci_conn* from elsewhere
than the ordered hdev->workqueue where the RX work runs in. E.g.
commit 5af1f84ed13a ("Bluetooth: hci_sync: Fix UAF on hci_abort_conn_sync")
introduced some of these, and there probably were a few others before
it.  It's better to do the locking so that even if these run
concurrently no UAF is possible.

Move the lookup of hci_conn and associated socket-specific conn to
protocol recv handlers, and do them within a single critical section
to cover hci_conn* usage and lookup.

syzkaller has reported a crash that appears to be this issue:

    [Task hdev->workqueue]          [Task 2]
                                    hci_disconnect_all_sync
    l2cap_recv_acldata(hcon)
                                      hci_conn_get(hcon)
                                      hci_abort_conn_sync(hcon)
                                        hci_dev_lock
      hci_dev_lock
                                        hci_conn_del(hcon)
      v-------------------------------- hci_dev_unlock
                                      hci_conn_put(hcon)
      conn = hcon->l2cap_data (UAF)

Fixes: 5af1f84ed13a ("Bluetooth: hci_sync: Fix UAF on hci_abort_conn_sync")
Reported-by: syzbot+d32d77220b92eddd89ad@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=d32d77220b92eddd89ad
Signed-off-by: Pauli Virtanen <pav@iki.fi>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Cc: stable@vger.kernel.org # 6.6.y
Signed-off-by: Yu Junzhe <junzheyu1@gmail.com>
---
v3: standalone linux-6.6.y backport. Subject and changelog match
79a2d4678ba9. This tree has l2cap_conn_hold_unless_zero() only.
sco_conn and iso_conn have no kref, so those paths are unchanged.

 include/net/bluetooth/hci_core.h |  3 ++-
 net/bluetooth/hci_core.c         | 25 ++++++++-----------------
 net/bluetooth/l2cap_core.c       | 23 ++++++++++++++++++-----
 3 files changed, 28 insertions(+), 23 deletions(-)

diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_core.h
index 62804d98d..e0deaa54b 100644
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -837,7 +837,8 @@ extern struct mutex hci_cb_list_lock;
 /* ----- HCI interface to upper protocols ----- */
 int l2cap_connect_ind(struct hci_dev *hdev, bdaddr_t *bdaddr);
 int l2cap_disconn_ind(struct hci_conn *hcon);
-void l2cap_recv_acldata(struct hci_conn *hcon, struct sk_buff *skb, u16 flags);
+int l2cap_recv_acldata(struct hci_dev *hdev, u16 handle, struct sk_buff *skb,
+		       u16 flags);
 
 #if IS_ENABLED(CONFIG_BT_BREDR)
 int sco_connect_ind(struct hci_dev *hdev, bdaddr_t *bdaddr, __u8 *flags);
diff --git a/net/bluetooth/hci_core.c b/net/bluetooth/hci_core.c
index 84d9a445e..a54d29bad 100644
--- a/net/bluetooth/hci_core.c
+++ b/net/bluetooth/hci_core.c
@@ -3798,13 +3798,14 @@ static void hci_tx_work(struct work_struct *work)
 static void hci_acldata_packet(struct hci_dev *hdev, struct sk_buff *skb)
 {
 	struct hci_acl_hdr *hdr;
-	struct hci_conn *conn;
 	__u16 handle, flags;
+	int err;
 
 	hdr = skb_pull_data(skb, sizeof(*hdr));
 	if (!hdr) {
 		bt_dev_err(hdev, "ACL packet too small");
-		goto drop;
+		kfree_skb(skb);
+		return;
 	}
 
 	handle = __le16_to_cpu(hdr->handle);
@@ -3816,23 +3817,13 @@ static void hci_acldata_packet(struct hci_dev *hdev, struct sk_buff *skb)
 
 	hdev->stat.acl_rx++;
 
-	hci_dev_lock(hdev);
-	conn = hci_conn_hash_lookup_handle(hdev, handle);
-	hci_dev_unlock(hdev);
-
-	if (conn) {
-		hci_conn_enter_active_mode(conn, BT_POWER_FORCE_ACTIVE_OFF);
-
-		/* Send to upper protocol */
-		l2cap_recv_acldata(conn, skb, flags);
-		return;
-	} else {
+	err = l2cap_recv_acldata(hdev, handle, skb, flags);
+	if (err == -ENOENT)
 		bt_dev_err(hdev, "ACL packet for unknown connection handle %d",
 			   handle);
-	}
-
-drop:
-	kfree_skb(skb);
+	else if (err)
+		bt_dev_dbg(hdev, "ACL packet recv for handle %d failed: %d",
+			   handle, err);
 }
 
 /* SCO data packet */
diff --git a/net/bluetooth/l2cap_core.c b/net/bluetooth/l2cap_core.c
index 94fddc456..5b5a9e763 100644
--- a/net/bluetooth/l2cap_core.c
+++ b/net/bluetooth/l2cap_core.c
@@ -7752,13 +7752,24 @@ struct l2cap_conn *l2cap_conn_hold_unless_zero(struct l2cap_conn *c)
 }
 EXPORT_SYMBOL(l2cap_conn_hold_unless_zero);
 
-void l2cap_recv_acldata(struct hci_conn *hcon, struct sk_buff *skb, u16 flags)
+int l2cap_recv_acldata(struct hci_dev *hdev, u16 handle,
+		       struct sk_buff *skb, u16 flags)
 {
+	struct hci_conn *hcon;
 	struct l2cap_conn *conn;
 	int len;
 
-	/* Lock hdev to access l2cap_data to avoid race with l2cap_conn_del */
-	hci_dev_lock(hcon->hdev);
+	/* Lock hdev for hci_conn, and race on l2cap_data vs. l2cap_conn_del */
+	hci_dev_lock(hdev);
+
+	hcon = hci_conn_hash_lookup_handle(hdev, handle);
+	if (!hcon) {
+		hci_dev_unlock(hdev);
+		kfree_skb(skb);
+		return -ENOENT;
+	}
+
+	hci_conn_enter_active_mode(hcon, BT_POWER_FORCE_ACTIVE_OFF);
 
 	conn = hcon->l2cap_data;
 
@@ -7766,12 +7777,13 @@ void l2cap_recv_acldata(struct hci_conn *hcon, struct sk_buff *skb, u16 flags)
 		conn = l2cap_conn_add(hcon);
 
 	conn = l2cap_conn_hold_unless_zero(conn);
+	hcon = NULL;
 
-	hci_dev_unlock(hcon->hdev);
+	hci_dev_unlock(hdev);
 
 	if (!conn) {
 		kfree_skb(skb);
-		return;
+		return -EINVAL;
 	}
 
 	BT_DBG("conn %p len %u flags 0x%x", conn, skb->len, flags);
@@ -7885,6 +7897,7 @@ void l2cap_recv_acldata(struct hci_conn *hcon, struct sk_buff *skb, u16 flags)
 unlock:
 	mutex_unlock(&conn->lock);
 	l2cap_conn_put(conn);
+	return 0;
 }
 
 static struct hci_cb l2cap_cb = {

-- 
2.53.0
