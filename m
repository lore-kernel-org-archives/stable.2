Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796012370;
	b=PfCGtU1rnQhRJH7Jq0Buy9tO7dYbirz+KA3Lwc00dWuZNgyPtEqiZHIPcICXCT2ijqhS
	 ailjoyxkS292hEU0Jx31I+u3GaSExtnJVqx2AtSgW0F6FboxsJ+wxqUVuGZuPcc5LE6Ea
	 g1U/SzQq/ta43LNWGBp/Ry8ulnO51py96N9bcEYiLf/pAmIvr2GBKoJvH2+jYlALbLiWZ
	 mupx6BA9xhWKDD6j3QhIlTYRTNpyuwphvPwglg4Qq0J7LDI5q/xZKbIji6nfPge3AMmQP
	 iqmugM+AztnuSbGI+rbRPavC16YUG5JlvKzloIGQ619JiRZzvdnWOSV8WOgjY57fX8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796012370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4qT9F17kJM9YofIQ1Yp4PILOhkDaKYmLTN3NcVAnEWM=;
	b=RmS7Q6eggdSemOzVVkhA1vhFgDFaPF5sOgsJx2VOKzzBHczVcX7sjyhu6oRZVKyrF64o
	 VF4H60XxKMBESt9XYdRwNWVswMoO8vBldjlJQZEz23wWpl8xIQCAvJmYW1Kb/50GVI+41
	 KR5C+IILrZH74fvgPwcH6BkhRxyZwWTieprI8qFzJ+CPgKh30T2Ygph9KWFBlcBeapzMw
	 cJszsz9DQyycfvakPc6Xje7aqG4Z/jtdmbyQlLvH/bJHH09JvntkERNiCPxcwrDF77eNg
	 anSMXZzTcahFLPGWBoidAQjHg85OHteqeVOG0rRBFe8pMLSAOIvW2QqV6KX5GOjqNiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hi3RAGD6;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E56A606A333
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 04:19:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E56A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hi3RAGD6
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8b5e147f101so1116692b3a.3
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 20:19:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796012369; x=1796617169; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4qT9F17kJM9YofIQ1Yp4PILOhkDaKYmLTN3NcVAnEWM=;
        b=hi3RAGD6fXJzFm0eaZS/J/GOUgXZiYhO+GCqIdroYNKUl5NKc1myzQotU4m+EYpUc1
         2ULeiLjlfF48lY3heZvaj2R2kYVFcbkwu7Sb7pYweyxBbujfaMAq9PsuB/RrV3lLKvji
         IK4PMRNc0JZpbTvbKUjl5BKMTVoJeJyMC3/m2O5W6an7AK2DhD4qOWYBlKs2FGtIMhke
         grQxePOT2J1/OAPfG1+1+wSyEsZg7qjKhRGP45AxiKDtvmQtPgb25kwR/H3Cis8WIQjG
         ru+6N0MuvbhqPcsltq5ajRjdf8p0SrKuyhECByhcCZfuKfNX6TzNZ7isJaS2bXyi+Jhw
         xciQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796012369; x=1796617169;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4qT9F17kJM9YofIQ1Yp4PILOhkDaKYmLTN3NcVAnEWM=;
        b=NFnXKjNnxB75GiRCOlOoS5yfPhe0OPy75TdmrNa1ul4VjezTFdxwDHIQ6GWLmEvbfD
         Rl6DtJzO+qIsqb2LqWEA2gNB8qAaA138Ag2FxP2HCLqmftxiYxwL20Y5FdeeBFDp62CG
         y1W2GJu26i8AIS3n+AOC0/4E+K396UHWF38vy8KPRPq4YVPzuImTC0fdovzokOYEkUSE
         nQG+fSAwezEwAArF1I6Qjbicoe0daagq3pyth8+XY43a3E8ZEjU5KWEuFtuwLN/W+OyN
         79D36qV1IyQR+PFAwJVEiSL7Eq8BC6LiZVsfISB1FUVjk7ehZWdXCQwT+Fo4ybEsflnr
         WUQg==
X-Gm-Message-State: APuU4Z+pepfM4OHG9/4jSebzXHW6brg7jnrnxo9J1nuKZzdBD40I0QA7
	9weQUVxnt/30eLgiXYUChok8wbrziEeZ9neFnkfBeeYZWaal+OK1YFXsaY03WXHIvGUn4g==
X-Gm-Gg: AZFdTZdpW5x6LrdxtYOcdNR04G+4bGV8jHtbAM/gVqJ7Xz5walNi63RKPwo5JBfOjs+
	DGZPUWr5sOgHdMFwHxPz2ymGSF/YoEYVRgSWHEKDpAecOe+tKJ1KbdUmipjAI+WfQfe4Zp8d6UR
	9iF/YI6KMD8syIVxvPavadhIRGj1s4P0Mv5ZmHerUxg2T2D6riXGMzt/Ens/4wRj6hjD8BTPusY
	+rMdx3vxcPXPLwlAbhIS6HqGdWjzoa8hkawjFlnJEKhYApxrcfirkcaF8uTOUMgwLUp0baCerfK
	yjwxtfNdPP6q+R9TX8K19QTQVOS8oySURTYOXBh06r6WorE2KRA4D5XYoLli/dUQPy+xx2KlJVB
	vSxqCfeqa4vMWR9732sdYbJ7FxRpwDprIPGK6ucPsDUdjwwwSXSX+IcaLqMilasp+PQnk4ekbmr
	/8tGzmqoBIrocL6KNTU+sjIWDSUrIX55u7p0Ro28ZGAYPygXDS8HtybK6rSprYjb3uJPNFFusBb
	XtimZrjEtIkHD0vPX61nj2WFP5XXVSs1LSn+mBxWo2KuiCzoKhyCMTSUd3zufdSELt3ErlGUmol
	gHyfAxgeb2O5sybcHfkDENypY4seiAlWGiaJPt0jCsH8tZnxhQ==
X-Received: by 2002:a17:903:1c9:b0:2e9:5714:607b with SMTP id d9443c01a7336-2f03ee6aec7mr553050835ad.0.1796012368761;
        Sun, 29 Nov 2026 20:19:28 -0800 (PST)
Received: from security.datascience.hku.hk ([175.159.181.20])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f105b76sm159432355ad.50.2026.11.29.20.19.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 20:19:28 -0800 (PST)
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
Subject: [PATCH 6.1.y v2] Bluetooth: hci_core: lookup hci_conn on RX path on protocol side
Date: Mon, 30 Nov 2026 04:19:16 +0000
Message-ID: <20261130041916.132-3-junzheyu1@gmail.com>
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
Cc: stable@vger.kernel.org # 6.1.y
Signed-off-by: Yu Junzhe <junzheyu1@gmail.com>
---
v2: standalone linux-6.1.y backport. Subject and changelog match
79a2d4678ba9. This tree has l2cap_conn_hold_unless_zero() only.
sco_conn and iso_conn have no kref, so those paths are unchanged.

 include/net/bluetooth/hci_core.h |  3 ++-
 net/bluetooth/hci_core.c         | 25 ++++++++-----------------
 net/bluetooth/l2cap_core.c       | 29 ++++++++++++++++++++++-------
 3 files changed, 32 insertions(+), 25 deletions(-)

diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_core.h
index f47a88d39..1a483be00 100644
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -824,7 +824,8 @@ extern struct mutex hci_cb_list_lock;
 /* ----- HCI interface to upper protocols ----- */
 int l2cap_connect_ind(struct hci_dev *hdev, bdaddr_t *bdaddr);
 int l2cap_disconn_ind(struct hci_conn *hcon);
-void l2cap_recv_acldata(struct hci_conn *hcon, struct sk_buff *skb, u16 flags);
+int l2cap_recv_acldata(struct hci_dev *hdev, u16 handle, struct sk_buff *skb,
+		       u16 flags);
 
 #if IS_ENABLED(CONFIG_BT_BREDR)
 int sco_connect_ind(struct hci_dev *hdev, bdaddr_t *bdaddr, __u8 *flags);
diff --git a/net/bluetooth/hci_core.c b/net/bluetooth/hci_core.c
index 7ec3af3a4..580921ff4 100644
--- a/net/bluetooth/hci_core.c
+++ b/net/bluetooth/hci_core.c
@@ -3802,13 +3802,14 @@ static void hci_tx_work(struct work_struct *work)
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
@@ -3820,23 +3821,13 @@ static void hci_acldata_packet(struct hci_dev *hdev, struct sk_buff *skb)
 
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
index d7bb11931..a8a3afabe 100644
--- a/net/bluetooth/l2cap_core.c
+++ b/net/bluetooth/l2cap_core.c
@@ -7908,13 +7908,24 @@ struct l2cap_conn *l2cap_conn_hold_unless_zero(struct l2cap_conn *c)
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
 
@@ -7922,11 +7933,14 @@ void l2cap_recv_acldata(struct hci_conn *hcon, struct sk_buff *skb, u16 flags)
 		conn = l2cap_conn_add(hcon);
 
 	conn = l2cap_conn_hold_unless_zero(conn);
+	hcon = NULL;
 
-	hci_dev_unlock(hcon->hdev);
+	hci_dev_unlock(hdev);
 
-	if (!conn)
-		goto drop;
+	if (!conn) {
+		kfree_skb(skb);
+		return -EINVAL;
+	}
 
 	BT_DBG("conn %p len %u flags 0x%x", conn, skb->len, flags);
 
@@ -7954,7 +7968,7 @@ void l2cap_recv_acldata(struct hci_conn *hcon, struct sk_buff *skb, u16 flags)
 		if (len == skb->len) {
 			/* Complete frame received */
 			l2cap_recv_frame(conn, skb);
-			return;
+			return 0;
 		}
 
 		BT_DBG("Start: total len %d, frag len %u", len, skb->len);
@@ -8020,6 +8034,7 @@ void l2cap_recv_acldata(struct hci_conn *hcon, struct sk_buff *skb, u16 flags)
 
 drop:
 	kfree_skb(skb);
+	return 0;
 }
 
 static struct hci_cb l2cap_cb = {

-- 
2.53.0
