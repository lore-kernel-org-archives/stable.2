Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798797282;
	b=LhP4LO18GlKWi4jBKmY4O1wHeVG/m0pFbl4h32MWItzL3TgQYQ3YasfuCOKgTmAXoGgK
	 qMeBSsq3tDsYx0BRKbMTuFK8BlKSiC+FMOXVWX4KCAS95iFya3HVDE2V9aVznX0EK2gqG
	 SnQXEjcNIaKz9PvO9nWcbqKlsqyDfv4ZKg5Q8szCxI596+hnNzLQ8lOKKbB5LiE16rjEI
	 SEOKXX7/aY+8P2pPBJ6PBCGKh4E293tS/Vhpoi9GRd1a6XjeB6gCe8OR193DWOA3znEBq
	 0v9SS59cLMqXW2E1X2+I1bdZEgypQazDvpN5LkdEvzSEvsdRx9slPeruBgc8iuD6PdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798797282;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DNGNXq5pHgVLVx/0C5y5zI8XRzgWByh+hFw6mOi0oCQ=;
	b=uSfcK43KwRsWikOGSG7q4vcsykxlDWxasND5qiqJE4Wg+cHnUd4WpEHfH4U8hBjNPfMD
	 /Syuw6k7QbJlClx+HbqsrEFGHVKkfB+xwQT8G7CSrDP82KBHHyGu4gHbdIRMyV4T+hfSD
	 FT2BjLUI7dAus5c9C0SxBwpmlAtiqAMObSsVIXi16cMKqB7/Ek2L8BNcDXQrPECIfFhDe
	 ta+v95gYfS/Ir4QG6gbtNlnz//ELNgub8HbqJBkcOKKTUX2GRmEaxxRrlnwlzekAvEouw
	 yHTaO1gj6zn4lKR+zTsRgVZLRCozfWI0sKxx0zId0j9ERpj3sTVyAmAe2iLbMXGqA0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QyKe/gEh";
	arc=none smtp.remote-ip=209.85.221.175
Received: from mail-vk1-f175.google.com (mail-vk1-f175.google.com [209.85.221.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5705606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 09:54:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5705606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QyKe/gEh
Received: by mail-vk1-f175.google.com with SMTP id 71dfb90a1353d-5f1c65634c3so2987341e0c.1
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 01:54:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798797281; x=1799402081; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DNGNXq5pHgVLVx/0C5y5zI8XRzgWByh+hFw6mOi0oCQ=;
        b=QyKe/gEhW3XXkHRRG3ajXEK3ANRAFsTn9Xs3zagVoz8OBIlLNuDD7wHL2RslQLqnbX
         QMWv3iZG0K1ojeSjkvMWZNhsYMTjFZKkfYMTfD3YbWV858dNJjPngCi4kFLZk3y/hd25
         Q/1Vt2ZekzZpaPA1h3PDiJGfghB7dF0fWekLD/E++X6vQa8gwEuh91OJCrH6Qqu5sVqW
         7BerLEmYGXyiN9ss7e1xujQaSbEOS8W6KKSKYffY/XZqMLzhB7S4bUOGEg6VQto9kupd
         2AffE6brSMhyz2n5/TcTe3oypxFlpdsFIIqFM5ONehr0sz9sNjNCA9T6n/ewrWY00kYl
         RH4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798797281; x=1799402081;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DNGNXq5pHgVLVx/0C5y5zI8XRzgWByh+hFw6mOi0oCQ=;
        b=DkN8pWEvDfbwfYckJnbWuwFDf79V9TZKsear7YFeiyprEAM84XfzPZSfC1ORepcYEl
         loeLuHKzzEaMk0hmI3pQl3XC5RE2hck6JqdVDBbD4IDLlkQ+yhZaXFXkRwqo4xwkc8mc
         PF8B68wpZ1Q+p+1DISMKAE5Fs9rg9AlImNyvPL2SFDGrkD1XnneJkL18k/yotfUdcrnF
         LPIuzlNrUKpUMZMVX91YvLQGaCCcZkm84IGzq38Esze0KJ9Fzc6ARnk6yLI3qmMCuj9g
         PLCjCkJYNp8nVc1ipG68p7jrLFrV4DuBU2YIzudOCsbBv6Lsfldy9OCSbRJ6B3R6QNTy
         sJ7w==
X-Forwarded-Encrypted: i=1; AL+hErF8P3iw/aFyj+8+xOqe6MVO6iIR0kKEko/OpiBOiTFjFYeNbB0KGI2ejDMPcZHdY8PmfVmtS8I=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpQjyWBa0gC5iy+wR1ni83LHSpZqB6cK3CzOE7dHGm/vuCcRAu
	7u/FugOBzWVnlV9ICLDYp9nxrvBEHR+1OLjTP53XwbKjmMxipRc2rjhD
X-Gm-Gg: AZFdTZe44Gfml6XDWkwLdO8nG8+8xoIPJK2Nj35XZHCDDcVsl4lMxsdnybnKb1ZiW30
	+odcdIxnJz30Ra9faEmHwdBNqeVjJeQRb6WO6e2wtC5ygbZwxlL9dXGT6EcF916rvAAkTdZwa8j
	EjEjrzi5wPKQ24ox1o3UMvXyYQJFkP2C8Ti/dMCSzZanq2zkQ9kk0lazKOOl6I0WZ7muKBdAZZy
	BRAWsZzySE4FU4HBS5GZ3Ur8dTMHLWjQbCK/t0/l27X6UMfA5oRA/FShXXkVWINlaNkPjh0F31a
	ya1wItu1zLQd3UeNZW2W3ENDGoC/TYyt6ludAhLtF2Q+4fosZHJppcUjOSnd5V2bfDTRYUgF8Oe
	o2zmelX2dOu7etM/1N6rSFADaqEDS34f/T9PGwapRNDJzMI0VnPOaXDM3DwDVh0WQIO2P7Ugwrb
	1AgOS8lvAa3nDURNURk2kFtXM8k7LrmWvJtKDlsfwbqdVNPua0PvWsvjPOGiE2FgSrk6LMaEOwC
	8BbzloMYG/kGopppLOYpTh6Hj4e40XxnBDlVATmnQTM+VpWpXpeqPko6P2G5BpxL0y+MM62jKg/
	ApuicYSJKDtsi5ENJw2FoYSUBYgEbSaHLNwy+nKA1aChvHrFIZ9CDdVUSq2J/neJjUJ2+gExi/g
	u87F85fq5oFS+BVuBiYrNzcRBNDzf
X-Received: by 2002:a05:6122:2986:b0:5f1:a1b2:7b90 with SMTP id 71dfb90a1353d-5f1f4b0abe9mr8679976e0c.2.1798797280774;
        Fri, 01 Jan 2027 01:54:40 -0800 (PST)
Received: from houminxi ([61.170.226.198])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d8f50fe5sm10268882e0c.2.2027.01.01.01.54.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 01:54:39 -0800 (PST)
From: Minxi Hou <houminxi@gmail.com>
To: netdev@vger.kernel.org
Cc: aconole@ovn.org,
	davem@davemloft.net,
	dev@openvswitch.org,
	echaudron@ovn.org,
	edumazet@kernel.org,
	horms@kernel.org,
	i.maximets@ovn.org,
	i.maximets@redhat.com,
	jesse@nicira.com,
	jhs@mojatatu.com,
	kuba@kernel.org,
	linux-kselftest@vger.kernel.org,
	matttbe@kernel.org,
	pabeni@redhat.com,
	paulb@nvidia.com,
	shuah@kernel.org,
	stable@vger.kernel.org,
	tgraf@suug.ch,
	willemb@google.com,
	zoltan.kiss@citrix.com
Subject: [PATCH net v10 2/3] net: openvswitch: do not record user features when the change fails
Date: Fri,  1 Jan 2027 04:53:44 -0500
Message-ID: <3a1b3f0df86fc3ca56fb9141aa37704429d095a2.1798727565.git.houminxi@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798727565.git.houminxi@gmail.com>
References: <cover.1798727565.git.houminxi@gmail.com>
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

ovs_dp_change() used to record user features before updating per-CPU
upcall port IDs. An empty per-cpu-pids attribute makes that update fail
with -EINVAL, leaving TC_RECIRC_SHARING set without taking its tc skb
extension reference.

The reference also needs to be released when new_vport() fails after
the feature update and when an old-version OVS_DP_CMD_NEW resets an
existing datapath. Both paths now use ovs_dp_set_user_features(), which
changes the shared static-key reference only when the recirc bit
changes.

The %OVS_DP_F_TC_RECIRC_SHARING bit holds a reference to the global tc
skb extension key. It is not a per-datapath packet-path switch. Packets
continue to use the extension while another datapath or tc classifier
holds a reference. Clearing the bit drops this datapath's reference.

Fixes: 35d39fecbc24 ("net/sched: Enable tc skb ext allocation on chain miss only when needed")
Cc: stable@vger.kernel.org
Signed-off-by: Minxi Hou <houminxi@gmail.com>
---
 net/openvswitch/datapath.c | 47 +++++++++++++++++++++++++++-----------
 1 file changed, 34 insertions(+), 13 deletions(-)

diff --git a/net/openvswitch/datapath.c b/net/openvswitch/datapath.c
index bed2ec57c20b..41b69d88feb4 100644
--- a/net/openvswitch/datapath.c
+++ b/net/openvswitch/datapath.c
@@ -1707,6 +1707,31 @@ static struct datapath *lookup_datapath(struct net *net,
 	return dp ? dp : ERR_PTR(-ENODEV);
 }
 
+/* Called with ovs_mutex. Keeps the recirc sharing reference in sync. */
+static void ovs_dp_set_user_features(struct datapath *dp, u32 features)
+{
+	bool now, was;
+	u32 previous;
+
+	previous = dp->user_features;
+	now = features & OVS_DP_F_TC_RECIRC_SHARING;
+	was = previous & OVS_DP_F_TC_RECIRC_SHARING;
+
+	WRITE_ONCE(dp->user_features, features);
+
+	if (now && !was)
+		tc_skb_ext_tc_enable();
+	else if (!now && was)
+		tc_skb_ext_tc_disable();
+}
+
+static void ovs_dp_clear_recirc_sharing(struct datapath *dp)
+{
+	u32 features = dp->user_features;
+
+	ovs_dp_set_user_features(dp, features & ~OVS_DP_F_TC_RECIRC_SHARING);
+}
+
 static void ovs_dp_reset_user_features(struct sk_buff *skb,
 				       struct genl_info *info)
 {
@@ -1719,7 +1744,7 @@ static void ovs_dp_reset_user_features(struct sk_buff *skb,
 
 	pr_warn("%s: Dropping previously announced user features\n",
 		ovs_dp_name(dp));
-	dp->user_features = 0;
+	ovs_dp_set_user_features(dp, 0);
 }
 
 static int ovs_dp_set_upcall_portids(struct datapath *dp,
@@ -1776,7 +1801,7 @@ u32 ovs_dp_get_upcall_portid(const struct datapath *dp, uint32_t cpu_id)
 
 static int ovs_dp_change(struct datapath *dp, struct nlattr *a[])
 {
-	u32 user_features = 0, old_features = dp->user_features;
+	u32 user_features = 0;
 	int err;
 
 	if (a[OVS_DP_ATTR_USER_FEATURES]) {
@@ -1804,9 +1829,7 @@ static int ovs_dp_change(struct datapath *dp, struct nlattr *a[])
 			return err;
 	}
 
-	dp->user_features = user_features;
-
-	if (dp->user_features & OVS_DP_F_DISPATCH_UPCALL_PER_CPU &&
+	if (user_features & OVS_DP_F_DISPATCH_UPCALL_PER_CPU &&
 	    a[OVS_DP_ATTR_PER_CPU_PIDS]) {
 		/* Upcall Netlink Port IDs have been updated */
 		err = ovs_dp_set_upcall_portids(dp,
@@ -1815,12 +1838,7 @@ static int ovs_dp_change(struct datapath *dp, struct nlattr *a[])
 			return err;
 	}
 
-	if ((dp->user_features & OVS_DP_F_TC_RECIRC_SHARING) &&
-	    !(old_features & OVS_DP_F_TC_RECIRC_SHARING))
-		tc_skb_ext_tc_enable();
-	else if (!(dp->user_features & OVS_DP_F_TC_RECIRC_SHARING) &&
-		 (old_features & OVS_DP_F_TC_RECIRC_SHARING))
-		tc_skb_ext_tc_disable();
+	ovs_dp_set_user_features(dp, user_features);
 
 	return 0;
 }
@@ -1942,6 +1960,7 @@ static int ovs_dp_cmd_new(struct sk_buff *skb, struct genl_info *info)
 err_destroy_portids:
 	kfree(rcu_dereference_raw(dp->upcall_portids));
 err_unlock_and_destroy_meters:
+	ovs_dp_clear_recirc_sharing(dp);
 	ovs_unlock();
 	ovs_meters_exit(dp);
 err_destroy_ports:
@@ -1964,8 +1983,10 @@ static void __dp_destroy(struct datapath *dp)
 	struct flow_table *table = &dp->table;
 	int i;
 
-	if (dp->user_features & OVS_DP_F_TC_RECIRC_SHARING)
-		tc_skb_ext_tc_disable();
+	/* Clear only the recirc bit: the datapath is still on the list with
+	 * its ports attached, and an upcall can still read other bits.
+	 */
+	ovs_dp_clear_recirc_sharing(dp);
 
 	for (i = 0; i < DP_VPORT_HASH_BUCKETS; i++) {
 		struct vport *vport;
