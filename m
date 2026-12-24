Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798095211;
	b=GV3UPkeDhLKd2e3tHlPRsGqShEvtaX3nJckypgZtYl8mz3iCbET35uVQWZ2xRQdPaMFL
	 MN6PW4FPJEzd9n09r0mNQpL9dTQKZQ7PmeU6phQTHJMRdAMEn/2oZ8NeWvw2jwz6JRPmU
	 n2Axcfo8PhpVHY35eMiXhnFR67t2jzGCPral09d/+0CL4Wz4xab4BUSdh/hSTLmQngfGS
	 dXKLiYLgsT5lTcSyIM7L2U/jE4Uvz0v9pPTXofF46pNT+z0jOGxuNtSwieL+ct/14wzBZ
	 xIAreEncxKMVLIFYLQK7bkx5C9Mb80C+CHqk7wG8fqPq6O9/gIyOqfchfrN8dv1RzEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798095211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DGqfyXSRh2bOVZGmBWmSIK15j6aSytj33T/7Yfe2kqY=;
	b=jFo2B0dCGV6G6l/ND8vpQ7cBNpog1CAUtAUcp3OXK8lhtpouTnR22ueS5hVzYD2x3+AT
	 pJodOS84gVAssKhWH/jMVSQsEjrh5Yy5lxk0dF9Je5pTrZkZpzmPEkuhTA5zN7LLtmt24
	 jtn5nqVk6ewvYpuksKpAA8p7g3Y2ctygKG2ZhrY2RI7ajd92i41zzkK8Y1Z0QDtKIq11B
	 oEwEztA3ZHvTnGZo/Act4mAtQghbeRscRU372OQNMdxdoVKR21NXYiIqzn0GQSEdxvqBF
	 K8gF7DWHMrEj7oW2od6y9y0C78ZVejBptfb3UfHd/LlayAsKOQgTjsMJwIyVbm/Qdtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YOYwGBKV;
	arc=none smtp.remote-ip=209.85.217.51
Received: from mail-vs1-f51.google.com (mail-vs1-f51.google.com [209.85.217.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 060AB606A33E
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 06:53:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 060AB606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YOYwGBKV
Received: by mail-vs1-f51.google.com with SMTP id ada2fe7eead31-7db2037c561so1195546137.0
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 22:53:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798095210; x=1798700010; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DGqfyXSRh2bOVZGmBWmSIK15j6aSytj33T/7Yfe2kqY=;
        b=YOYwGBKV2q2E4SUEvWuNjgQdfCAlWSARtFBJbMfHJBJIa7LTlv1S5aIKvLnWMJp7Jx
         kQLe6+F9+TbyHOXbXaSCwNX0dItfc9lMbjeauqNHfocpJBdw7zY7j3jn0dNIKuQ6HHJz
         WLfcMsFtvYfu0Noi5SlDzCFp1qtltPh/4l7t+WGNBYulukzxUjzzSlZXPe7mduFvWfuy
         b+qEMtcEmoSTbTUIdBcmkspWiOGaLRPdz5+WXprwY2zkOGhPPU200qW0vkCGxvO/Oqah
         0lzEhkWhV93HOnsMX3ylcZoTgEW2qWcXaYtaIVW/Hd2QDJelC1J2nFX5p56ucQsJNOL6
         GMlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798095210; x=1798700010;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DGqfyXSRh2bOVZGmBWmSIK15j6aSytj33T/7Yfe2kqY=;
        b=rSkj3TtEff8/nytCb91fHdJ9cmPsD1jF3pznPzSbTEWZNFfu7YpUP1ZsCoKmOD+Fqc
         /CCXlOMvrl4gfLogB9uyK+x8k2i3yBXNSoFD3NKXDId5zJqirpxcrvryy2NlvH2U4I/P
         jimifeaHttahYnOObFyLmuVl5e3JzStVyQagvdfpWa0anVtdak5miNAPQewmR1jzlUV2
         z7RzR7ehWo+yRtVEY3iWp7vjzQLVsor1qIPRE3OQJA6+IPTfWoa4DEJAZ8RliVwhri9O
         8kxiN9dfObSVOCyf3CYYAYRKPSYaqo0m769KJmvILbQtXQwHqW7jMZdOD1TFyNGHZbnO
         7jxw==
X-Forwarded-Encrypted: i=1; AL+hErEutq6p7qiWdVuYIFERe2qmK8z6cXOq5AN7gBuFpS8jnUxpxiHMKnlpNJUQBVimLUNZbGlZOFE=@vger.kernel.org
X-Gm-Message-State: AB4q+uESw3tcKuvrusMDpM342hgAcqEmCF1TC6kY4twuTyGSxilIy8Qn
	2FZtH84DYqh/yvUyHVP9jEwvWPJJ1QsOp1kBGtgeGFwBNJnx3TiUPoi9
X-Gm-Gg: AZFdTZftMOiAPTVvdTxcbKCE/6+WBwzHsMK246T8q3Gg/WoSUbxKl9u9uu40MuWkq8f
	BmwKIegt0T2dehUHINrq8DBWicUn+cVL4WrWxx8jyyUI3wJeQP7KEsa8fpeq5GNyPqD26eFzvFo
	szKwA1PDUmG6KDLQsxNO12L4XoNpIYPpKq7ZjBFtoE5fyozZ5FSkjfdN8AZW8cWxLvVZNt09rkB
	OuGJI6HB+a4pb2dfdtkrPEGCro8i+ECHqTM9l4y1SWSj1p00O4Rqz+Cpv9Gfng6FW8LZ/qzLgiL
	3FlzXOcEhwLYfpvzVjv+8G1pnejPtp6vtotIYCehJiz0oKhpJvkqhc0kahbJVjeWnCy/B2no67g
	ymj5Opk9yW552Ouf4KTIC06cD/1y/3Dbyb44XG541fmKlRFseP4KDTLfm6OXx37W+3cqS3i9sFw
	xd9VEZu7qzujBwd74Xe7PVbj0xX1/42/GVgQ8AAGvgTuHuLxf5Xi9rxI0xlZyFug8uZaJf5CmaM
	XfLnukADuHJ+P5aUIwaM+dBtXOXQSWJ5kYNiSSsjApUg530ajFsPFmQdAWR2k9Xxhr7s1NVGIGm
	u9PK+hXAAFatAzIl9v/2BvZEnpRJjeUNqaoPAxDt4nGtQstFivb7Aw9DwLCqvivYOQN3VAhmpaW
	6BBFblQ==
X-Received: by 2002:a05:6102:914:b0:7dd:77d7:b14c with SMTP id ada2fe7eead31-7ddc005bd26mr3062816137.32.1798095209929;
        Wed, 23 Dec 2026 22:53:29 -0800 (PST)
Received: from houminxi ([61.170.225.237])
        by smtp.googlemail.com with ESMTPSA id ada2fe7eead31-7dd9087b5cesm4765236137.3.2026.12.23.22.53.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:53:28 -0800 (PST)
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
Subject: [PATCH net v9 3/4] net: openvswitch: annotate lockless user feature readers
Date: Thu, 24 Dec 2026 01:52:45 -0500
Message-ID: <20261224065246.3615325-4-houminxi@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224065246.3615325-1-houminxi@gmail.com>
References: <20261224065246.3615325-1-houminxi@gmail.com>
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

Three packet and RCU paths still read dp->user_features without holding
ovs_mutex. Use READ_ONCE() for those lockless reads and keep ordinary
loads where ovs_mutex is already held.

Document the locking rule on user_features and note that the recirc
sharing bit tracks this datapath's reference to the global tc skb
extension key.

Signed-off-by: Minxi Hou <houminxi@gmail.com>
---
 net/openvswitch/actions.c  | 2 +-
 net/openvswitch/datapath.c | 3 ++-
 net/openvswitch/datapath.h | 6 +++++-
 net/openvswitch/vport.c    | 2 +-
 4 files changed, 9 insertions(+), 4 deletions(-)

diff --git a/net/openvswitch/actions.c b/net/openvswitch/actions.c
index c8503901c953..bf8e61488933 100644
--- a/net/openvswitch/actions.c
+++ b/net/openvswitch/actions.c
@@ -915,7 +915,7 @@ static int output_userspace(struct datapath *dp, struct sk_buff *skb,
 		case OVS_USERSPACE_ATTR_PID:
 			if (OVS_CB(skb)->upcall_pid)
 				upcall.portid = OVS_CB(skb)->upcall_pid;
-			else if (dp->user_features &
+			else if (READ_ONCE(dp->user_features) &
 				 OVS_DP_F_DISPATCH_UPCALL_PER_CPU)
 				upcall.portid =
 				  ovs_dp_get_upcall_portid(dp,
diff --git a/net/openvswitch/datapath.c b/net/openvswitch/datapath.c
index 67bc2b0be82f..579a707bc11b 100644
--- a/net/openvswitch/datapath.c
+++ b/net/openvswitch/datapath.c
@@ -269,7 +269,8 @@ void ovs_dp_process_packet(struct sk_buff *skb, struct sw_flow_key *key)
 
 		if (OVS_CB(skb)->upcall_pid)
 			upcall.portid = OVS_CB(skb)->upcall_pid;
-		else if (dp->user_features & OVS_DP_F_DISPATCH_UPCALL_PER_CPU)
+		else if (READ_ONCE(dp->user_features) &
+			 OVS_DP_F_DISPATCH_UPCALL_PER_CPU)
 			upcall.portid =
 			    ovs_dp_get_upcall_portid(dp, smp_processor_id());
 		else
diff --git a/net/openvswitch/datapath.h b/net/openvswitch/datapath.h
index 7a7afaeceee5..beae706212ab 100644
--- a/net/openvswitch/datapath.h
+++ b/net/openvswitch/datapath.h
@@ -76,7 +76,11 @@ struct dp_nlsk_pids {
  * ovs_mutex and RCU.
  * @stats_percpu: Per-CPU datapath statistics.
  * @net: Reference to net namespace.
- * @user_features: Bitmap of enabled %OVS_DP_F_* features.
+ * @user_features: Bitmap of enabled %OVS_DP_F_* features. Written by
+ * ovs_dp_set_user_features() under ovs_mutex. Readers holding ovs_mutex use
+ * ordinary loads; lockless readers use READ_ONCE(). The
+ * %OVS_DP_F_TC_RECIRC_SHARING bit tracks this datapath's tc skb extension
+ * reference.
  * @max_headroom: The maximum headroom of all vports in this datapath; it will
  * be used by all the internal vports in this dp.
  * @meter_tbl: Meter table.
diff --git a/net/openvswitch/vport.c b/net/openvswitch/vport.c
index 04e4df103b26..8e454f191425 100644
--- a/net/openvswitch/vport.c
+++ b/net/openvswitch/vport.c
@@ -375,7 +375,7 @@ int ovs_vport_get_upcall_portids(const struct vport *vport,
 
 	ids = rcu_dereference_ovsl(vport->upcall_portids);
 
-	if (vport->dp->user_features & OVS_DP_F_VPORT_PIDS)
+	if (READ_ONCE(vport->dp->user_features) & OVS_DP_F_VPORT_PIDS)
 		return nla_put(skb, OVS_VPORT_ATTR_UPCALL_PID,
 			       ids->n_ids * sizeof(u32), (void *)ids->ids);
 	else
-- 
2.56.1

