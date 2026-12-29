Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798517145;
	b=oVLPo7ywEzsHbsK6Gb00NzV6AbQ8NBuSUcAbPoiZryY1ghqAd9nOQ9QbZgkBeVlPVNh0
	 l7BH0CBGlQQ8YIT/T6GByNi7f8iHtLCKrl/HX89tVvtkJV56anw9jA47z6ja2rehccdBs
	 noTM8K8J7I+aYGaWpiaBzjG2nd7mtWQ+tj1ReeWWmMNMb5t+jTzs/DAfNVqqbwLJ6spOf
	 JVeuUOKnbpqEvPPRUbWN6P3BTWqSvMRNtqcNuG13U81dqSioPvVN4yOH0Tmcfwi/FE+la
	 /LgIuNBvcq37Dv31sXkVSn09oMn0FmPjNb6hMMu8+hT/BvNn1vBamzyWFioaFhjPpLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798517145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=v+rxQILdNygKBNxchfH1yyes4ycanGpZiStJOZ4Jx6w=;
	b=1YdVSDxRGw2xFZwn04QReJAV0ZHmpnw0i8Mcf3abvxSw64Ecyrf0RzaYdfpD3VICj+oL
	 ayZWhY7KyEoF8dfIg3vayi/KDUzboSke62s5XcHl78wSaQJDY9YT3yW8hwy2gaYYS7nDH
	 8LrCoDeyoLxb1p8xNOevJp40mqm8J9N7ES/TJrS/i6oY2J0gbdd9s9OforcAFjGRV56Ik
	 EMmLvmrqJzfQdBL5S5aQBl81em9Kcd3asRczwhjpS+9OU+4IxqEt94dzPQohvtViV0fYl
	 rldMmdppDOwm0UNusnNhcyWS9C8mqW0tpbwD8yvSfIC1CsEI6QzoB0W2s4SfXpUWWSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G0oQ3QjL;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18134606A31F
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 04:05:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18134606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G0oQ3QjL
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f59c999af7so40517395ad.2
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 20:05:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798517144; x=1799121944; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=v+rxQILdNygKBNxchfH1yyes4ycanGpZiStJOZ4Jx6w=;
        b=G0oQ3QjL65/1BYTaJ/fNkKwZwnVsqLWjpTwZxMKYkwjRf9u6k8K+DWME+CJmd6QO15
         kweeETSaUgj8k6IG+hrps+yvtqtdPKH4Usx9eSugvpJvq5Db1b0Qoef+Okswxn45eWNs
         wc8kUKXw4my8Ykwc/NOdebBx5A/54uPstZuy0Kjt9CvOrzjz7i4kvXnw0e/dfC7LqDKh
         B94YiikB/R513DSHDiuOP15X0k2srr0KmWempds+u2SOaUyOdDOEU9L1YKYu92O/+g6X
         jNJCqgU2dtmrS58phT6+b3n1gIDu+6sW0fZLqs+1ZGzahBECp8I/ty7wnqOVr87HsYQ0
         jR4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798517144; x=1799121944;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v+rxQILdNygKBNxchfH1yyes4ycanGpZiStJOZ4Jx6w=;
        b=E0La7jAu7KVGg3jIyX/TDaulwFavMPpk7D5XTRyKT+NoD5WO/xgRZioZ4m0aIuiEwB
         GbHLUjBQgxdb1cvnSIKFQcukGwA155U+jseIt+fgDfs38sd/rJb4TR0ZbETGCVeOx5Uq
         pJHxyL9OYvIUA4XhmBySToLUu8OEdkdX0GeJmcY6vrh6c3MknuXSa/eq5tIq8rihr9ZK
         dpQAaaYlzNXZqXuEr0auFwAgdGKIF8zv8o/XeY6/w8Dhn7OHu4Wr5A4rj1x0NabFzVGO
         CnsRydQd9J8GKcsjRcKjxJIOj+u1O2IQB/WVXmsnHjDh/A2LldtLmFdQlMXOgR4xqU3d
         apQA==
X-Forwarded-Encrypted: i=1; AL+hErG2h6nE9mSs8RNl8t+r4sC0eXklJ1deG5E3Xqw0bX+AQZxGIQsCRwZprq7YQjRFwnlGdljpCQc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOe21nfaF3XcSoBIJcEMZKcWUZoNX8/oJtet6GNxBHvFNGFWne
	vYjP8S6rIyBX70PqTxn+rQr+XirV7aM3KUo3kOS49FjZbyImXPidc0F+
X-Gm-Gg: AZFdTZem+djvOpo7mQdY3ipjgYu7SN3vCuK9MXjT3IYqsi+uHWUXnEXVhv+q03mh4Vi
	eB7d11k7AoPFEWyvpWT3ZZ2+BaiQ7RUcKWKb7fFNQ9VniQceqHEgpUPD8Jp5iFxI919Y8AiLVB3
	GREP8qvMsiKl47CgCc5fJCOoHkJHdiZyrojyZ5ACk/oO46/K+XpueU/pmVG4Tsg1zMlAFe8iu0g
	ydqm70a2S6sSX2eK1WQZZfxa7KhKtxd5gWPKfaXmJM6wM/erDXtpilek43UZkhkwuu+XIOTTJOd
	OgC0VPiVBVWWQVnPtBNRydBrMttOh+1WFlLZqxKK1ZCVW87W3Slxzex1oF57sc3TQJr154wkmW+
	+1XGXEP6mDklwf4EayGL49Ax+OCqTGpoNad2gwWOlfs8+JpPuAvLU2I8nb0lEDD+v6FqBU2Bg2z
	XV+a4o4eA9ku30Nm33640lz70zqljAXd2OlNbv0woBAic66edMXd/mpPvwjFM4o7PCWPGtcQw2l
	Fpf3HH7pHKIHyqU5Vy+k84uBid2B9viU+eCyuQnp3GbQQzXaVtz0cVtwnZdWbv1CqlZ4oaLg0JW
	ga37mYOn5Jn99EBtR+ZwEduuvovso8Bqhd2z6WqK6o+ZZlUAOCJSyXJJeMyRm9psPeYlhv6fR6D
	X0AwY
X-Received: by 2002:a17:902:e5c7:b0:2ef:e864:e0fd with SMTP id d9443c01a7336-2f7720fd023mr186864045ad.5.1798517144083;
        Mon, 28 Dec 2026 20:05:44 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f840ff1855sm12807465ad.51.2026.12.28.20.05.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:05:43 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Jakub Kicinski <kuba@kernel.org>,
	Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Baowen Zheng <baowen.zheng@corigine.com>,
	Louis Peens <louis.peens@corigine.com>,
	oss-drivers@corigine.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>
Subject: [PATCH net v2] nfp: flower: fix qos_stats_work deadlock
Date: Tue, 29 Dec 2026 12:05:38 +0800
Message-Id: <20261229040538.185120-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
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

nfp_flower_setup_meter_entry() holds meter_stats_lock while
nfp_flower_del_meter_entry() calls cancel_delayed_work_sync() on
qos_stats_work when qos_rate_limiters drops to zero. If
update_stats_cache() is running and waiting for meter_stats_lock,
deletion deadlocks waiting for the worker.

Synchronous cancellation is not needed on deletion (meter table walks
and removals use meter_stats_lock, VF representors use RCU, and removals
while other limiters remain already race with stats requests), while
nfp_flower_qos_cleanup() still drains the work on teardown. Since VF and
meter paths update qos_rate_limiters under different locks, switch both
to cancel_delayed_work() and protect qos_rate_limiters and the workqueue
start/stop/rearm under qos_stats_lock so an in-flight worker cannot
rearm while the count is zero.

Found by static analysis and verified with lockdep in QEMU using a
synthetic driver harness, which reproduced the deadlock before the fix.
Not tested on physical NFP hardware.

Fixes: 776178a5cc67 ("nfp: add process to get action stats from hardware")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
Changes in v2:
- Switch deletion to cancel_delayed_work() instead of dropping
  meter_stats_lock (Jakub Kicinski), and protect qos_rate_limiters and
  workqueue start/stop/rearm under qos_stats_lock.
- Fix Fixes: tag to 776178a5cc67, add testing details, and Cc blamed
  commit authors.

v1: https://lore.kernel.org/netdev/20261218060909.55086-1-xyangxi5@gmail.com/

 .../ethernet/netronome/nfp/flower/qos_conf.c  | 43 ++++++++++++-------
 1 file changed, 28 insertions(+), 15 deletions(-)

diff --git a/drivers/net/ethernet/netronome/nfp/flower/qos_conf.c b/drivers/net/ethernet/netronome/nfp/flower/qos_conf.c
index 8c7d838..ccaf3a3 100644
--- a/drivers/net/ethernet/netronome/nfp/flower/qos_conf.c
+++ b/drivers/net/ethernet/netronome/nfp/flower/qos_conf.c
@@ -161,6 +161,25 @@ static int nfp_policer_validate(const struct flow_action *action,
 	return 0;
 }
 
+static void nfp_flower_qos_stats_get(struct nfp_flower_priv *fl_priv)
+{
+	spin_lock_bh(&fl_priv->qos_stats_lock);
+	fl_priv->qos_rate_limiters++;
+	if (fl_priv->qos_rate_limiters == 1)
+		schedule_delayed_work(&fl_priv->qos_stats_work,
+				      NFP_FL_QOS_UPDATE);
+	spin_unlock_bh(&fl_priv->qos_stats_lock);
+}
+
+static void nfp_flower_qos_stats_put(struct nfp_flower_priv *fl_priv)
+{
+	spin_lock_bh(&fl_priv->qos_stats_lock);
+	fl_priv->qos_rate_limiters--;
+	if (!fl_priv->qos_rate_limiters)
+		cancel_delayed_work(&fl_priv->qos_stats_work);
+	spin_unlock_bh(&fl_priv->qos_stats_lock);
+}
+
 static int
 nfp_flower_install_rate_limiter(struct nfp_app *app, struct net_device *netdev,
 				struct tc_cls_matchall_offload *flow,
@@ -277,10 +296,7 @@ nfp_flower_install_rate_limiter(struct nfp_app *app, struct net_device *netdev,
 		}
 	}
 	repr_priv->qos_table.netdev_port_id = netdev_port_id;
-	fl_priv->qos_rate_limiters++;
-	if (fl_priv->qos_rate_limiters == 1)
-		schedule_delayed_work(&fl_priv->qos_stats_work,
-				      NFP_FL_QOS_UPDATE);
+	nfp_flower_qos_stats_get(fl_priv);
 
 	return 0;
 }
@@ -314,9 +330,7 @@ nfp_flower_remove_rate_limiter(struct nfp_app *app, struct net_device *netdev,
 	}
 
 	memset(&repr_priv->qos_table, 0, sizeof(struct nfp_fl_qos));
-	fl_priv->qos_rate_limiters--;
-	if (!fl_priv->qos_rate_limiters)
-		cancel_delayed_work_sync(&fl_priv->qos_stats_work);
+	nfp_flower_qos_stats_put(fl_priv);
 	for (i = 0 ; i < NFP_FL_QOS_TYPE_MAX; i++) {
 		if (i == NFP_FL_QOS_TYPE_PPS && !pps_support)
 			break;
@@ -458,7 +472,11 @@ static void update_stats_cache(struct work_struct *work)
 	nfp_flower_stats_rlim_request_all(fl_priv);
 	nfp_flower_stats_meter_request_all(fl_priv);
 
-	schedule_delayed_work(&fl_priv->qos_stats_work, NFP_FL_QOS_UPDATE);
+	spin_lock_bh(&fl_priv->qos_stats_lock);
+	if (fl_priv->qos_rate_limiters)
+		schedule_delayed_work(&fl_priv->qos_stats_work,
+				      NFP_FL_QOS_UPDATE);
+	spin_unlock_bh(&fl_priv->qos_stats_lock);
 }
 
 static int
@@ -591,10 +609,7 @@ nfp_flower_add_meter_entry(struct nfp_app *app, u32 meter_id)
 		return NULL;
 	}
 
-	priv->qos_rate_limiters++;
-	if (priv->qos_rate_limiters == 1)
-		schedule_delayed_work(&priv->qos_stats_work,
-				      NFP_FL_QOS_UPDATE);
+	nfp_flower_qos_stats_get(priv);
 
 	return meter_entry;
 }
@@ -613,9 +628,7 @@ static void nfp_flower_del_meter_entry(struct nfp_app *app, u32 meter_id)
 			       &meter_entry->ht_node,
 			       stats_meter_table_params);
 	kfree(meter_entry);
-	priv->qos_rate_limiters--;
-	if (!priv->qos_rate_limiters)
-		cancel_delayed_work_sync(&priv->qos_stats_work);
+	nfp_flower_qos_stats_put(priv);
 }
 
 int nfp_flower_setup_meter_entry(struct nfp_app *app,
-- 
2.34.1


