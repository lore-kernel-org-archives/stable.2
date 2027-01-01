Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798797291;
	b=e926bmeLMEYQW2pN0tA4Ctbe/IkBakGE1PZ7BRYNd7/rmRYO0hJnwPVEZCYXStnH7qBo
	 OsawgTnj5zyhf+ZhxBAkw5+FeJ8vtyo9mlFFz1PAJgL95dmTV2PaC3uVh/hxW8hq3X1YQ
	 WSl8mWRtIiD2UzRk0ZlZjb9gK2wYuomZiyBHN77RIF4PfGHAZ03HZUCy/LUmkany6uwFe
	 AOCgphSV3flD0dtao43Fz25ZgyiSBvE/wrKMg8Khfakzk6BDr7IN1WionKSq0P6l//QSD
	 4r+wZZ//XtCEX8Fh2HPEwQGSOvrzWTIEfY2VnSkX9IslGmiH85EJPi899zMoQdIctsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798797291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EWH5JyxtsRslXOTfipYLhWJ9RDxPOQnrBmI64sKhYZA=;
	b=QgYGjykUZjQnNBVto0MDeiSCBKN89rm6yW/QPLxbyrDRibj5mN2hnJMqnqRa+KYkn/6L
	 sq9qDF/tu1dBMjLpqS+v8ELTyM95v4nC67k5IMqAgXE9Zq3xQUuh2Ne5ILsU04Tu386cX
	 tcAwMCnu8wgjaQw/VBnbXkMeWVQ/x/9WBe2+7EJ/IDXXKzbqJI58dGeotCEzGoovZWCm8
	 yTxM8ctG9gteIXYHytRynCbfjNKgJyTwKdOG1DKkycHLH2XYHOIe4qC7qbQUG4S516DVP
	 g34ENlsyUOUNGHGJjVQu8pna8L7fK822DfqFmc6FRdEdhQPUw+TruNkvk1FH9WSxlpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=APVObicp;
	arc=none smtp.remote-ip=209.85.221.182
Received: from mail-vk1-f182.google.com (mail-vk1-f182.google.com [209.85.221.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CC2F606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 09:54:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CC2F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=APVObicp
Received: by mail-vk1-f182.google.com with SMTP id 71dfb90a1353d-5f1da282e4cso6200461e0c.0
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 01:54:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798797290; x=1799402090; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EWH5JyxtsRslXOTfipYLhWJ9RDxPOQnrBmI64sKhYZA=;
        b=APVObicpj4L8BrqdSnmmP+3wjELjk76NxasIhO0DrGZ3Jhfpiq1PpfMVwmMQN7+eji
         ftMeR4sly1Qi/thJcblIxskw6cFJ2sby4+g5yj3FInUdwNPXosXGzvaFXZGnpGLQk1uA
         a4XwqcXzSbIeFrrfX/iZ9EV6t4LRS02IhZP4KRJchj++bQZQVzSCqlRCTd81Ef/5mGUF
         9vOLYyfOVRDJ1IMXjfOnZmoeiIK6Z02p0ATZOQdDWC+7WVD/lrpbAiFy6ch8UayJJPlk
         o1rhrzcgR0oB0DDjavnFW/cM9Ka+twypITIVJwX9HJY3DFf673c+s9Jnzka7znNOW8kO
         riNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798797290; x=1799402090;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EWH5JyxtsRslXOTfipYLhWJ9RDxPOQnrBmI64sKhYZA=;
        b=JwfGdFgUGwcBGonEFHpTfWERE4Jz+nkNFHWooXsTuGeI9wOnLJ2gBpr0TKIpHZIBD7
         Xc8l+kvEUSZUZWinHV/c7sCqPdEPDIOmFMAwmr+JbYkmDSzRRrMvQ2hDYkCpDvh8knF6
         p37ahzPvBJ1sAE/OCXbQLyvOw6PdxYE731CA4M3BiOuacnRtuAIpgy4Mga0oWRAdfhsz
         2H55Pdq/yqaLUbVAge1PgQ0wZ3L733avJXRJiQojVR5LVwcLqsDRQ0pdwGp1uqvlxyvo
         fxnYUm+XwSIr5H06SsEgNTLN9HzdII9426EAhYQIBKcrR54eXSEeepNz0btVkW+nviHZ
         BC1w==
X-Forwarded-Encrypted: i=1; AL+hErF8f4rPA2mr2EbWD2lT5Bz5gYplIQgl7W42AvoGspuxwv9NnSDZR3s4TbRloaY0uRJXT2J0OZk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGeZ2+xM3PIEN4UFaZ0RsEv+EZmeQCTrnL6EU2LeXYjlTYFETRT
	FPbfkDUPRU6tDY0EieKj8ceMTsCXHmP6jHuknNEoJ+kM+AcoQZdMoZ2H
X-Gm-Gg: AZFdTZfATLjtHP+dWgciFcpi3qpfVrKwt0dgACnoe8ODmHIU9nYsCC6Hd5V+mYJhin2
	l1lTJP1c+v1GtheBI5qyMVa20l8JMRn+EPgYtLe4p0ZNaCKheKFTncvGJus4M8jdnfJaBRJLwKu
	qfMOIPHBNccRNSJbvVtBO4aJfXx3QSpEEV1ts838CwAYvIEl4kVXqJmrcq3tvzkgcjhgc9rQv31
	pVuIKHlWncJT4kVbvBwN+A060Z4fxvU28N9BtgUAIu40sv4NUR4WG67P1nntn5SufAV+yHHb/lB
	mVLJxfK623kxdPQB1Tqv/EOBDEnyhGRUCtefzxsJLB4e56lsQ4iP+gO4IrxFjXdgongyAPSpXRF
	Ya5Mu4uYhhKk8/nQMk4r3Nz1q3TUhjL5rUKaw0nFNNuOW/x72pvBZtEY+U8vsmNuwCxPX1f/vbD
	ZhdmcfJl4Kmjy05dPxUvWh0eaMIZH7GQEl6mE+dNHsf5BGqBEmsFS15zszS2k388SY5XVDX2efG
	9/pIguA80sDlwWqBjAGfJk+D8T4DjGdTkeq6Rxs8JgOju/NV37jS/54eqEX1y/fuYQmJXXk/8vx
	Rsv/LRbEFxilpyga/+0+Jt4rer+5LlRXeNsxQAD64AwLc3PL7SBVYCyukB31rqpx1TK1dMF9ApO
	NdU5kEQ==
X-Received: by 2002:a05:6122:78a:b0:5f0:34b0:a7b7 with SMTP id 71dfb90a1353d-5f1f2395836mr7316463e0c.1.1798797290344;
        Fri, 01 Jan 2027 01:54:50 -0800 (PST)
Received: from houminxi ([61.170.226.198])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d8f50fe5sm10268882e0c.2.2027.01.01.01.54.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 01:54:49 -0800 (PST)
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
Subject: [PATCH net v10 3/3] net: openvswitch: annotate lockless user feature readers
Date: Fri,  1 Jan 2027 04:53:45 -0500
Message-ID: <c56e550f7dff68dd9c08433f32dba1e9c87d14db.1798727565.git.houminxi@gmail.com>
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
index 41b69d88feb4..d1fc2e6b8fdb 100644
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
