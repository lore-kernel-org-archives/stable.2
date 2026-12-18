Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574161;
	b=D/0IleLB8GbLcAnbu+s9TsVd6I9hGXwuKGO2RDIyu3HtMiRC90M4uE05HwTxh+d4yyX0
	 xY4JH71er31DDXzM5lKzzvWNlc7fvoeDC8F41eJra/HZWyG4RvkOIcYzvEHEY8G+Ce6D2
	 mF9GTmeUg8AtPCc0JjLe/6UBl01Fha0ADgxZ6g/75m2SJO2Shw0T7kDAONuAft3lJRVUW
	 m0zk7jzuDhDk5k6gnAH/f8UK1WYzyT6lFez+GekaRTXA/Xz8LNiv+7sZ14VoBX5TKfpFi
	 QuIYwP5onxk6z2qhgLXALM5C0DP8QKMEr0wy8ZtWQhaSA7+sHXJ/Obo+o2T6H4Q9CIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CkdoPS9g0zew456NnMZHHSAmnLPVKX+53xh0s6tKuWA=;
	b=Efv9vDrkkOrA1bIaLMfLeLawVrfvKImi4HtymdTmPyRJvF/fvkXdar2HzhkvRUkCnQ82
	 QINZgMhfoqtaNWQDFgW4Tk6EaZGjzhhLZJ4yTD1zbXAEjyXYCbC97ILctbB8bUKJOGjRQ
	 mToS67JWYfem9qM/aObqmF3aEuEFxmp+D0l0+bikZ35BURgeOZaIun01ps6Zclyhwdygd
	 Sp4gLZWcp1zaYCRlOkKMa7hwXELbT3EqxPDTYROfvfKHOlGOtGtJlf/u0lLHG0gF4FBhP
	 RmxlaHkom8mtJcpxiucm/7mGX7m+uTCsnDPL7ZZChj2lQsD+odF/7o2ZygN5LcfWcQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=klMifZcf;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1C4C606A32C
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 06:09:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1C4C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=klMifZcf
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3874cf7625cso2187461eec.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 22:09:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797574160; x=1798178960; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CkdoPS9g0zew456NnMZHHSAmnLPVKX+53xh0s6tKuWA=;
        b=klMifZcfyxyYcGD7E/fyrM/DlbtsSTAkqhaShJzvOR1lY/g0+EX1TPMfssoxi+G3yA
         hENbZbUFR3dSHX6kG+uzx03r1akTewvciz7ftITuVztWHJ0sH9vsAhGQRVRNy+V74C1/
         OZE47Bh474NRCI+dTnS7Ti1yyAiar8hUJEnWs9IfUvw+82F+HggR+fZKERWX+YR9GXAv
         rcY4HP07Di9pMODFrUx2+vvD/hkSydR3qqC3RW14fiOWjOV8c+R3p8Z6ilhTKLNxE44d
         Str6LXC86MBrSAO3GfqroYRKwE4NfuuUSb2El6Z3LLdBs31qHz60uXMP+Gk1am3rhHTG
         N6/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574160; x=1798178960;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CkdoPS9g0zew456NnMZHHSAmnLPVKX+53xh0s6tKuWA=;
        b=0ZwxU6XvnLrCSuS+asFSooV1AoyuXh65nPYHwb/IrT1eoMK1+hoOFVo9WonmLLT/Se
         0tiOgWPCWukr7JYzyqo1U37G4RFNUlrcvZUvybfyAAa6JjW5XYdUptuorr87BxdDVqRh
         RPXmuKFAwjgZZHfnxN03UU8dvuPSV7ixzmOH9VK6BAKt3nSdSVj2RFA6sMxkKWTl4Zr4
         8s/dUGpBXPsu59OcNQ8CScqfBm5+8gD5IbByo/7EKuc9j+XCkgNZN3HdXozjnXECslI4
         3OLNmXjh/SajzTNFCyLHnxiPq1mrdWwUSEiU8cFoFfPWICE79EXqk/sxkXHd1k1JCGn0
         ntDA==
X-Forwarded-Encrypted: i=1; AL+hErFpljChG72WVXnMM3XNdnzyt9uPw1OrimiT5X8q+13OQvh5eakKYkSvK6nWcPfiJb9kTN1hROg=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7AgeRkavo153bBrU+3zqBx384//lJkhHCcufDGyIyCU9sr2wP
	o2w4HGaSBj3+NV/4xP4PEaFiArk/F1m5eBFMunJuHxiam4tnNaTgSSDE
X-Gm-Gg: AZFdTZfJvmuismV/DhNBwZyNYW43au5dWQcxBu2O3L+rmfb/G225rbqtOm8yEGbz6iu
	zCNOtPSPRRv0kA8YXbXlSv/WKDZ9cPCUG7J12CRvB7XZ/hIhPa48BVwWH1r1Q4Fjk9zLJOIj4Fd
	MtKIuTnFw6mn22ua9H3Xokt4XBunxX4TtzTkQZ+fGIMUbR/On+H63CmkNjKZOTbmQmq/uIk52BZ
	w1K0b/r73GEamrpqRFSMxUsTaKgdq9yszOSVxqHHdQzy/q+em0tHWy9pNGYkEPmxQBt67QaZhT4
	y/Z8YNwZmnQnrSBHwCUlXLhyOJElL1Gk34RFjXLbmPq2C+Q1Vx44snlwIvpreJurh6UjPVQcDxE
	jxoheWex9pi0iazAagsiakmKaugY5AKX0mkpufEbZZ9LDWD7tmnhFWJdPUmUTzmtWRLoi6jGq+l
	khCJZRA6MXnkk7JhoTRlX6697CIfWuWm9uRTb6QmU28dZI/MuU2QviDk2JQhdGvbgASNxDhJPWM
	Tvp485ut8RNeDlTO4stov+44bNNuY3JIQq++Boujg9mVHpYeULYksZiyL1SVQ0GGkuR6PRKsG2w
	uORDjHi1vW0Tf/sEMZ5cBwiCL5OzUCzbfjt/PQ2yhWOpfqWqqahS0W6VSqWv3APnp0lJvEeol5T
	pxE09
X-Received: by 2002:a05:7300:a145:b0:387:4c40:b7a0 with SMTP id 5a478bee46e88-38a725b3710mr5270134eec.14.1797574159402;
        Thu, 17 Dec 2026 22:09:19 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419ffe03sm28980265eec.13.2026.12.17.22.09.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:09:18 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Jakub Kicinski <kuba@kernel.org>,
	Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Paolo Abeni <pabeni@redhat.com>
Cc: oss-drivers@corigine.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>
Subject: [PATCH net] nfp: flower: fix qos_stats_work deadlock
Date: Fri, 18 Dec 2026 14:09:09 +0800
Message-Id: <20261218060909.55086-1-xyangxi5@gmail.com>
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

nfp_flower_setup_meter_entry() holds fl_priv->meter_stats_lock while
nfp_flower_del_meter_entry() calls
cancel_delayed_work_sync(&priv->qos_stats_work). Since
update_stats_cache() acquires fl_priv->meter_stats_lock (via
nfp_flower_stats_meter_request_all()), this deadlocks if the work is
running during deletion.

Release meter_stats_lock before calling cancel_delayed_work_sync() (still
needed because update_stats_cache() unconditionally re-arms itself), then
re-arm qos_stats_work under meter_stats_lock if a concurrent addition
incremented qos_rate_limiters in the interim.

Fixes: 26ff98d7dd20 ("nfp: add hash table to store meter table")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
 .../net/ethernet/netronome/nfp/flower/qos_conf.c   | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/netronome/nfp/flower/qos_conf.c b/drivers/net/ethernet/netronome/nfp/flower/qos_conf.c
index 111111111111..222222222222 100644
--- a/drivers/net/ethernet/netronome/nfp/flower/qos_conf.c
+++ b/drivers/net/ethernet/netronome/nfp/flower/qos_conf.c
@@ -599,7 +599,7 @@ nfp_flower_add_meter_entry(struct nfp_app *app, u32 meter_id)
 	return meter_entry;
 }
 
-static void nfp_flower_del_meter_entry(struct nfp_app *app, u32 meter_id)
+static bool nfp_flower_del_meter_entry(struct nfp_app *app, u32 meter_id)
 {
 	struct nfp_meter_entry *meter_entry = NULL;
 	struct nfp_flower_priv *priv = app->priv;
@@ -607,15 +607,14 @@ static void nfp_flower_del_meter_entry(struct nfp_app *app, u32 meter_id)
 	meter_entry = rhashtable_lookup_fast(&priv->meter_table, &meter_id,
 					     stats_meter_table_params);
 	if (!meter_entry)
-		return;
+		return false;
 
 	rhashtable_remove_fast(&priv->meter_table,
 			       &meter_entry->ht_node,
 			       stats_meter_table_params);
 	kfree(meter_entry);
 	priv->qos_rate_limiters--;
-	if (!priv->qos_rate_limiters)
-		cancel_delayed_work_sync(&priv->qos_stats_work);
+	return !priv->qos_rate_limiters;
 }
 
 int nfp_flower_setup_meter_entry(struct nfp_app *app,
@@ -625,13 +624,14 @@ int nfp_flower_setup_meter_entry(struct nfp_app *app,
 {
 	struct nfp_flower_priv *fl_priv = app->priv;
 	struct nfp_meter_entry *meter_entry = NULL;
+	bool cancel_stats = false;
 	int err = 0;
 
 	mutex_lock(&fl_priv->meter_stats_lock);
 
 	switch (op) {
 	case NFP_METER_DEL:
-		nfp_flower_del_meter_entry(app, meter_id);
+		cancel_stats = nfp_flower_del_meter_entry(app, meter_id);
 		goto exit_unlock;
 	case NFP_METER_ADD:
 		meter_entry = nfp_flower_add_meter_entry(app, meter_id);
@@ -658,6 +658,15 @@ int nfp_flower_setup_meter_entry(struct nfp_app *app,
 
 exit_unlock:
 	mutex_unlock(&fl_priv->meter_stats_lock);
+	if (cancel_stats) {
+		cancel_delayed_work_sync(&fl_priv->qos_stats_work);
+		mutex_lock(&fl_priv->meter_stats_lock);
+		if (fl_priv->qos_rate_limiters)
+			schedule_delayed_work(&fl_priv->qos_stats_work,
+					      NFP_FL_QOS_UPDATE);
+		mutex_unlock(&fl_priv->meter_stats_lock);
+	}
+
 	return err;
 }
 
-- 
2.34.1

