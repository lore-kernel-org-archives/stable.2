Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798052485;
	b=IgICVul5gSPipMl601TjURn4qw4GNH7X0qrKofcEVNQnqXn97OosXJhcU8B+SIAyWQn0
	 IDs6RIIdFXEBEUv/KeexIfNL3RQHm6sgKAesB5u/X8QlvEIForWPUxi/Egb0yQ2gzW1rE
	 3ci24iFIj7WxKOmgFFX4ldqJ0ZUButz/r02TwgD4UkAZGIUH3wHMZxWgce8nojtRGRDYW
	 +Q0DawEABXC0FwGtAXtX+FPt7w6IFQnYvGN6PyoRL5y/0ZesPrY/nP7gaax/CfkYXbVs9
	 IXUAmEViNWFnMreQiIx+vGQdFJQb3Yb4kZaMRIyhQzQ6AIyU5+DGcdgoRYJIGmmRvKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798052485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YN2+PM11DjXdCIo2OYtGtafibZFcPtUHBp2c8waKBh4=;
	b=SfXKmpgSkBCiYWqsoYEsjt5i+NaUKcEyXanYKXOO9dRyzVvWWpfZGEIG8pmKP7eTAYXT
	 /9GVAeMq5fvu7s9s/XX4CHLCuBt+3/enhYKqoP5bZ5F5/os9cQEdu9lTmVhfeCeOtB11r
	 6X8yRL23Q5n692fF0Uqnk6qwGVfJEFPlkpgheGdmUIC2GwTuR0OCN0Q2eD1P0hfR6hu0w
	 JlsMmDQmG1zepA1s9MzcN1dBWuntO0fX2XeoLgWrNZQPpjxK33V0o86HAXZZgUMHm6nXe
	 Msg+DRef11eUcqGmSYSoPv6DHyBtQEOjPdSWgIzqhmpNVtkRH8xghCGjW6k86RwEK/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=niHGVKJQ;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA1A6606A336
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 19:01:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA1A6606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=niHGVKJQ
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-387486ad5abso3849660eec.0
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 11:01:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798052484; x=1798657284; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YN2+PM11DjXdCIo2OYtGtafibZFcPtUHBp2c8waKBh4=;
        b=niHGVKJQ7J14h65ni4UKVFq/w+HBVL/tFxKxXG4skGz1JDvJmSqFW0lsS/Z4SopnFV
         muTiJROxk00dOEYypX3t60QOf4hcMN5nHUAiuHKtVpsRxPa+sxMT5j8glBV617HeNgzQ
         Szx/ljLfL94hTOAvOlkr56dHst24CFuVB++ujezylVLwq0phElu3W8INnunsrZwMsHo9
         BkAtPTrYCS+jtaOCz/nvKXpwFzKEUp12PCyCf/O/yQh9vTr2/ogVihE+JllJ08MGIN1i
         h1EQfguEVEysWcsA75RRUYrcQIJbLvLw3UTDHN42Bh/pUgwpl7Tyd+mtdWEVGyo+e1y5
         CjRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798052484; x=1798657284;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YN2+PM11DjXdCIo2OYtGtafibZFcPtUHBp2c8waKBh4=;
        b=y2+oGDyYI1h9My2ukesT7AStyZkgPJLebUnr8iXOa2UtssWzVZxQp+u7b29e0/y4fB
         a70iTfTuDCixmgvwfjDxBHvjlcP9oSDUk5RBBwvxDAlhLE+BE6uyXOaaqJZSOXDNvpz8
         FbIIaDIcbslC0GBRmu1CzkJmlnx4QrNtElZUQ4Uig9zWgQcvPSxW8rhTadMY0yaH3DbQ
         d8Q/k8+OCBYuuFuZm6n8/3z+02xE/3uuGRePwc6Uhdl0LvUk8v1KMQPTG5QTXKwZR9Nw
         BFubaFrpoumWkkudcQeEecfJwQxyTtTkfNR1h6JJskvwYvwZ00i34ppoDb0O7fxjr3zi
         Ja+A==
X-Forwarded-Encrypted: i=1; AL+hErFoOmuyWmEXJUNpkDHSYGSdKVPvM1pL82oCWW413Lcnnlab6jGEGys7ccL+OFzoIxIrCjfTasU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGiYyJGUv8B2q4x6ZopdvbCnUIRr6HMdPJrVKKCAE4RYbvwqknW
	I6t4PEotQVnIh6JyomMBWllUnuJhtgN2Im1eYMbsOz6yu22ofqAtM2m0
X-Gm-Gg: AZFdTZfQEkYDgD/3f6xj4MU9bPadZkgd9vBwWZ8eKF9MdOlXPci7xz902LRLZeJVzKZ
	5SE90qsVWcIeZAaxghWdSTk9QBk2FlEEJyNo4MloUPj3pkrL0Nb802p6usko9kmBOzW7SNcGuG2
	S0Fgt6cEKov0EelXpnld2jQ400F1/sO0pTaZQxnq1AnbwuNBu4N8izw683MxjlGi2oesQHJ0562
	AAhPVG7RAGeSsSY+8Q7q8G9SuuT7abHZym8RDlepXbnlJ70oOwf9Dq1PmeZMlhUNNlDxfGyQZjC
	fkntheX6ZCl6U6KfAGmHk6SZL5FyUraVNPTm0o2s3F4DydxCim8niZv9ALDakTQ4jA0gabC625T
	EV1bcjrb7QdIQupDnw+YtKP1jbIgTIeVgNVJIcjLX4Xt7b1+3RwkaR9QzvTUB3RS67vWsVDdmd/
	5gSoW+lEiZCoobB+jhtv1DliZrji6ZtK75TyA3b3eFaCyImSKtRMiPwXMXkVI9OuzLMrzyA6uvR
	4Q0AKQ42aFpZfzN/Bhqsh81MwqXFg+86VTesQFDf0/rZLhtwZpNkN27lM/1TZVQsmbUsV9Mg2WG
	D3yjfwdpGKQCjFkJNzk+OZG88xtBQ/ctd5JdDMjjxq4QyQfpBlrnolmg/rilxEMdMumZOSVy4aD
	gsKN/ClFtryhRn3y1VTmXbeM=
X-Received: by 2002:a05:7300:8b2c:b0:38a:b5cc:97f7 with SMTP id 5a478bee46e88-38b2787bab6mr7978023eec.28.1798052483544;
        Wed, 23 Dec 2026 11:01:23 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3652besm46015385eec.19.2026.12.23.11.01.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 11:01:23 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: "D. Wythe" <alibuda@linux.alibaba.com>,
	Dust Li <dust.li@linux.alibaba.com>,
	Sidraya Jayagond <sidraya@linux.ibm.com>,
	Mahanta Jambigi <mjambigi@linux.ibm.com>,
	Tony Lu <tonylu@linux.alibaba.com>,
	Wen Gu <guwen@linux.alibaba.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: linux-rdma@vger.kernel.org,
	linux-s390@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v2] net/smc: reject CDC messages after connection teardown
Date: Wed, 23 Dec 2026 11:00:51 -0800
Message-ID: <20261223190050.2063989-2-bestswngs@gmail.com>
X-Mailer: git-send-email 2.56.1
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

smc_cdc_rx_handler() drops lgr->conns_lock after looking up a
connection, while smc_conn_free() calls smc_buf_unuse() before removing
the connection from lgr->conns_all. Because smc_conn_free() only holds
lock_sock() (sk_lock.owned) and smc_cdc_msg_recv() only takes
sk_lock.slock via bh_lock_sock(), smc_cdc_msg_recv_action() can
dereference conn->rmb_desc after smc_buf_unuse() returned or freed it.

Update conn->freed under sk_lock.slock in smc_conn_free() and
smc_conn_create(), and skip smc_cdc_msg_recv_action() in
smc_cdc_msg_recv() when conn->freed is set. Found with LLM-assisted
review, reproduced over Soft-RoCE (rxe) with a test delay before
smc_lgr_unregister_conn(), and tested in QEMU with KASAN and lockdep.

Fixes: a6920d1d130c ("net/smc: handle unregistered buffers")
Fixes: 69cb7dc0218b ("net/smc: add common buffer size in send and receive buffer descriptors")
Cc: stable@vger.kernel.org
Reported-by: Xiang Mei <xmei5@asu.edu>
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
---
v2:
  - serialize conn->freed updates under sk_lock.slock and clarify the
    socket locking and guard scope (Sashiko)
  - add Fixes: 69cb7dc0218b and rebase onto net
v1: https://lore.kernel.org/linux-rdma/20261021171256.166870-2-bestswngs@gmail.com/

 net/smc/smc_cdc.c  | 3 ++-
 net/smc/smc_core.c | 4 ++++
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/net/smc/smc_cdc.c b/net/smc/smc_cdc.c
index 32d6d03df321..499a2473b79b 100644
--- a/net/smc/smc_cdc.c
+++ b/net/smc/smc_cdc.c
@@ -428,7 +428,8 @@ static void smc_cdc_msg_recv(struct smc_sock *smc, struct smc_cdc_msg *cdc)
 {
 	sock_hold(&smc->sk);
 	bh_lock_sock(&smc->sk);
-	smc_cdc_msg_recv_action(smc, cdc);
+	if (!smc->conn.freed)
+		smc_cdc_msg_recv_action(smc, cdc);
 	bh_unlock_sock(&smc->sk);
 	sock_put(&smc->sk); /* no free sk in softirq-context */
 }
diff --git a/net/smc/smc_core.c b/net/smc/smc_core.c
index 747d13adcb7b..b204c5e1ff70 100644
--- a/net/smc/smc_core.c
+++ b/net/smc/smc_core.c
@@ -1285,7 +1285,9 @@ void smc_conn_free(struct smc_connection *conn)
 		 */
 		return;
 
+	spin_lock_bh(&smc->sk.sk_lock.slock);
 	conn->freed = 1;
+	spin_unlock_bh(&smc->sk.sk_lock.slock);
 	if (!smc_conn_lgr_valid(conn))
 		/* Connection has already unregistered from
 		 * link group.
@@ -2092,7 +2094,9 @@ int smc_conn_create(struct smc_sock *smc, struct smc_init_info *ini)
 	smc_lgr_hold(conn->lgr); /* lgr_put in smc_conn_free() */
 	if (!conn->lgr->is_smcd)
 		smcr_link_hold(conn->lnk); /* link_put in smc_conn_free() */
+	spin_lock_bh(&smc->sk.sk_lock.slock);
 	conn->freed = 0;
+	spin_unlock_bh(&smc->sk.sk_lock.slock);
 	conn->local_tx_ctrl.common.type = SMC_CDC_MSG_TYPE;
 	conn->local_tx_ctrl.len = SMC_WR_TX_SIZE;
 	conn->urg_state = SMC_URG_READ;

base-commit: 52ea7895c537e60cb3b6e15831ab729d3f9fac2e
-- 
2.56.1

