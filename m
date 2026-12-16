Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417703;
	b=SmYt9KUvSJy40AW6vrQfe5Uwrasr1BCtBrd4V9SnqlUVSVOSTwuUvHtfGu0mEc4HFOvE
	 JperhviwM8o1VFsqJfrs+lNiX2uibOh+d2NgXO5RNFvgykdS90kHsAR7wgoKPzeQSROVz
	 1UsXSOuyw5CCvNjhvrAAOn6o/mGg3SffnxnOtm46wIGEThtKNVMufq01Smp+Ns1vn5X4A
	 XojYC2+DOe+3x4Z+pKDQp8cduk0i4GtFC4v7ZTDH0dar6xHczQQfnYYMesjGdcNOSVc7k
	 vwwD4/yY/yLx19Xx270I6bpGbFPxuwXGTOIVDdnhuN1atNhmS/K+RRLqXB/L6/hmS9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417703;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lLz7zb2mYI6wqDNRgrDw4pCWaAOuUkOLWNla5qWiGcM=;
	b=sfB//VvK5/CYVHa0fbs3WfbHQiVOV03dReYCjjwGyIhyBnWJ+h84WzTGdAy3ktZNoxgZ
	 AiOCbcT+lHwpr/ySf6QFtotUcnnRlLCGhXdEKDKnQPgaEWI9GCAYoDe5B3aLRGjSGdv/b
	 onCewzG09MDfkf5s4ZtvoaefrduJuBXERN/UvEv9iNd/yPt2utSS+eo8xCoL9lCVOcKQG
	 Y59UhFmup8rOmsDvEoSHL52G/5gMupGg0MsGYhhbBpXldRJmPHZH4VPfma10nPr+5zZin
	 2cwGThn6yTU5ShcJ0g3deiLKtVxJNIQlUB27zin9qtk2ZY1jScwJXWDtLD19SljIWdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pCby5Wbf;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63714606A321
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 10:41:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63714606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pCby5Wbf
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-55eafee7931so20911721cf.3
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 02:41:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797417701; x=1798022501; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lLz7zb2mYI6wqDNRgrDw4pCWaAOuUkOLWNla5qWiGcM=;
        b=pCby5WbfrXUabZnHgXo2G4vBtMWsDOO+6OF6lp+hMq9ILzUeB+2tHx6U3yr4hxcZd2
         2b3FpErbUCZ9ikry1s8jKOGmw9g32dwocASdi5H4ujPYGB8me6D6y6wkBTcFfDiCpYVd
         axrCJSFhJlOnZd0KyKPKnvsGb3ckN+zgKBOmSLNFPkCEUiQ1QSy9dvZXrEQdtlBBFePu
         asJDaf8AtxEvcAZ/7qjv2dyoJpibvsBhmnPfydN6zdCQ8YAjNVIN2/lXPj1D1Yf/+uox
         pYphpuX9wYPXTwo639lWcTOElpE9CSznoNcIm0fGN351bpTw1h9Vj8MTOU6foiDK8Vn4
         qiEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417701; x=1798022501;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lLz7zb2mYI6wqDNRgrDw4pCWaAOuUkOLWNla5qWiGcM=;
        b=D06Eid3RFCiYbwiMRlEhSyvRt+Ob4vBz08t+uV8WkOVuuMlSzdzHxidzPpsTsaWZzL
         wt36QXuzzIUaaLF/T1SrtelaWKAxgykt3DnB89weyEmcrqAzqoi5fiNRn2ynd5Ug6Xv3
         193hDVsXd/I9Nec5NqawwCzUVRMr8vrlQPzhQboaAcKyVymRU+2VMxlghv8/Udw9weZU
         ydXO36fDdetig/dzRhQLkOZsIvJ+4kOl9CgbFXmNgZa5dq73J1hJczhL+AQebkRkrnHM
         avERoVwcFk1J/HS5MFF1muffEGYNJ+IBs+EekLbRHIbXk1H6trVbo8Jqn1fxUMwXrUlp
         jNgA==
X-Forwarded-Encrypted: i=1; AL+hErEPC1qOydOOjUwlOtr9AjpT6gNbb8227sNDoaMNz2j3YQ3Iro4joLINSZtKnAiM8TOc7IMzepw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLrwOH0AdUjNFgNC+BbIv9RU7GOAmKAbRRAwnZyDN41T8plhGv
	ysIqdJK+9CSdunZRbmfJuSl4jaGJr2YqVSvkFofUXVujyORtTM+8F32P
X-Gm-Gg: AZFdTZcVPWDyOHmTtnUfhtTcLMImM8+6ohz9UBV6i2jzNB2dNBqzSzwg1YUABH2yghG
	hwGSABW+Xa01J0vDPpX/sH0dP97gRWWX4AfO7IwuvgTo/KXlUR4cdE7HZl8SqhRSg8JKLb8c/Br
	2Tyr+L7hHOQvfIaTGtXMFeyjOl2YmJr6/ct6+G6C4L6xz2k+LEmXXmijgZrG1reuRS+S/J1Scpq
	v1wUqDXHNn14IWVj8R4fbd+wFoHGutC4K1oVmLtAZL26N7gAtAzvUkQC2GEImaFJViF1aP8J0Re
	LTPGTmZ/n4mCnYMo2fwwGXsjVfml97atJhlzayrGdumAKfYpV/wWkEiqB32xym3lXPma0cF/fDV
	Kmn40lsXBAvd0SRQt05HLuHQHKkKKwEhDgcfFKubzysnkIUJXpzuTrdZ3jOZEm/IErKXWQgA2iP
	vR2J2r9sVXLyWEVRdnEmWl5C1XsfkYjoMXoDYLxN+TnLbZTqdN2PhzT0YFaTqAdyTG63DiFX/x3
	1IdByisxNBeosBMX1urQ49WyBmCcgDFSB2b4z5i1XAycZtodoPQjPM5PqYVh7j6ptEnneCQ9+hY
	SP4eUGmf6NE8A5py/hLpopV0OCsbT1pJNZ76BqcBDwmRrARPjNn4weU5ukj7z3gqpLTgN7ofJl4
	aCm9WeQ==
X-Received: by 2002:ac8:5f82:0:b0:55c:a7a8:c648 with SMTP id d75a77b69052e-5603fd22880mr26261051cf.11.1797417701155;
        Wed, 16 Dec 2026 02:41:41 -0800 (PST)
Received: from houminxi ([61.170.224.199])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d38e0sm15988926d6.15.2026.12.16.02.41.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:41:40 -0800 (PST)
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
Subject: [PATCH net v8 2/3] net: openvswitch: do not record user features when the change fails
Date: Wed, 16 Dec 2026 05:40:12 -0500
Message-ID: <20261216104013.2701388-3-houminxi@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216104013.2701388-1-houminxi@gmail.com>
References: <20261216104013.2701388-1-houminxi@gmail.com>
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

ovs_dp_change() records user features before updating per-cpu upcall
port IDs. An empty per-cpu-pids attribute makes that update fail with
-EINVAL, leaving the features recorded without taking the
TC_RECIRC_SHARING reference.

Record the features after the fallible update, and use one setter to
keep the recirc bit and its reference in sync.

Reported-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://lore.kernel.org/netdev/998d522f-e61d-420f-9834-6bdcbaab1361@kernel.org/
Fixes: 35d39fecbc24 ("net/sched: Enable tc skb ext allocation on chain miss only when needed")
Cc: stable@vger.kernel.org
Signed-off-by: Minxi Hou <houminxi@gmail.com>
---
v8: Shorten the commit message and the setter and teardown comments
(Aaron Conole).

 net/openvswitch/datapath.c | 49 ++++++++++++++++++++++++++++----------
 net/openvswitch/datapath.h |  4 +++-
 2 files changed, 39 insertions(+), 14 deletions(-)

diff --git a/net/openvswitch/datapath.c b/net/openvswitch/datapath.c
index 960d97c71fc3..944cd31ae273 100644
--- a/net/openvswitch/datapath.c
+++ b/net/openvswitch/datapath.c
@@ -1710,6 +1710,33 @@ static struct datapath *lookup_datapath(struct net *net,
 	return dp ? dp : ERR_PTR(-ENODEV);
 }
 
+/* Called with ovs_mutex.
+ *
+ * Keep the %OVS_DP_F_TC_RECIRC_SHARING bit and the tc skb extension
+ * reference in sync. WRITE_ONCE() because the packet path reads the field
+ * without the lock, and READ_ONCE() for the same reason.
+ */
+static void ovs_dp_set_user_features(struct datapath *dp, u32 features)
+{
+	u32 previous = READ_ONCE(dp->user_features);
+	bool was = previous & OVS_DP_F_TC_RECIRC_SHARING;
+	bool now = features & OVS_DP_F_TC_RECIRC_SHARING;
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
+	u32 features = READ_ONCE(dp->user_features);
+
+	ovs_dp_set_user_features(dp, features & ~OVS_DP_F_TC_RECIRC_SHARING);
+}
+
 static void ovs_dp_reset_user_features(struct sk_buff *skb,
 				       struct genl_info *info)
 {
@@ -1722,7 +1749,7 @@ static void ovs_dp_reset_user_features(struct sk_buff *skb,
 
 	pr_warn("%s: Dropping previously announced user features\n",
 		ovs_dp_name(dp));
-	dp->user_features = 0;
+	ovs_dp_set_user_features(dp, 0);
 }
 
 static int ovs_dp_set_upcall_portids(struct datapath *dp,
@@ -1779,7 +1806,7 @@ u32 ovs_dp_get_upcall_portid(const struct datapath *dp, uint32_t cpu_id)
 
 static int ovs_dp_change(struct datapath *dp, struct nlattr *a[])
 {
-	u32 user_features = 0, old_features = dp->user_features;
+	u32 user_features = 0;
 	int err;
 
 	if (a[OVS_DP_ATTR_USER_FEATURES]) {
@@ -1807,9 +1834,7 @@ static int ovs_dp_change(struct datapath *dp, struct nlattr *a[])
 			return err;
 	}
 
-	dp->user_features = user_features;
-
-	if (dp->user_features & OVS_DP_F_DISPATCH_UPCALL_PER_CPU &&
+	if (user_features & OVS_DP_F_DISPATCH_UPCALL_PER_CPU &&
 	    a[OVS_DP_ATTR_PER_CPU_PIDS]) {
 		/* Upcall Netlink Port IDs have been updated */
 		err = ovs_dp_set_upcall_portids(dp,
@@ -1818,12 +1843,7 @@ static int ovs_dp_change(struct datapath *dp, struct nlattr *a[])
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
@@ -1945,6 +1965,7 @@ static int ovs_dp_cmd_new(struct sk_buff *skb, struct genl_info *info)
 err_destroy_portids:
 	kfree(rcu_dereference_raw(dp->upcall_portids));
 err_unlock_and_destroy_meters:
+	ovs_dp_clear_recirc_sharing(dp);
 	ovs_unlock();
 	ovs_meters_exit(dp);
 err_destroy_ports:
@@ -1967,8 +1988,10 @@ static void __dp_destroy(struct datapath *dp)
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
diff --git a/net/openvswitch/datapath.h b/net/openvswitch/datapath.h
index 7a7afaeceee5..bd48aa5a4529 100644
--- a/net/openvswitch/datapath.h
+++ b/net/openvswitch/datapath.h
@@ -76,7 +76,9 @@ struct dp_nlsk_pids {
  * ovs_mutex and RCU.
  * @stats_percpu: Per-CPU datapath statistics.
  * @net: Reference to net namespace.
- * @user_features: Bitmap of enabled %OVS_DP_F_* features.
+ * @user_features: Bitmap of enabled %OVS_DP_F_* features. Written only by
+ * ovs_dp_set_user_features() under ovs_mutex, which keeps relevant feature
+ * bits in sync. READ_ONCE() locklessly from the packet path.
  * @max_headroom: The maximum headroom of all vports in this datapath; it will
  * be used by all the internal vports in this dp.
  * @meter_tbl: Meter table.
-- 
2.56.1

