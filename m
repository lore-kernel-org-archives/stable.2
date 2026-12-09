Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802614;
	b=SHBaF4qibAuAfSGFXh15tA82h1B0ZGLROsQLPgnx97c02Q7KXJwjLi4rczZgQuNQCmKj
	 h8P5q3DLJYXn2Y5oIfg7Kjmn8wxhD39BlovD5slx5FpQ2dq1UYC0eLUwJ5VXsKJ39/iOs
	 Q34GktHdiNTtbQBLtY9hU7MJ6zFHril0Iq2wZ3xdtUa+W/hFPjN5hsiAgbEnnGD/rzq3q
	 4rJDS1oz4xgo/PSk+WAydYYLvR7gFOgfIH/Sr/CsKPM5VFyucdIKA7GvChYJNEhmUHX/n
	 4Cz5YPBbpz49tuJKAHQP1RD/iqiZtNgfooQziy/9V48fRK2hPPdW6GhW7YpkzXaOwtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=U1DAlKdIPq6WAxsTHzYR2pfx4b2b8TIPPrVefdpW/FQ=;
	b=l8bThbv8xb2mFNfc7aArtt6BN8bFHI07wzXsGe07wPvsQEbpcPdDmMznJnseNQvr0+yy
	 5n6spKzEqdGCYdJ1qe4URT3WAEVswE/vQaiiCFFq2/XnMIFa4sNxS8ef4AvxUKef1T5mm
	 hbfV+D2gbcUjf54CdK6/NH/UrpUKoTmQMjPTG74LXeXobBr6rk6noVIoxN/+8lwKCCQtJ
	 TEkLXWXJLljUciz8PYxUENVL3I6ut+nsiuGvbiiSiQx+7pUtkf7vwB7rtZhx59//00VGC
	 TV6esUsF/JYPorSwmDO/nQKaZDrtC1W7ZQOFQKK3S9j4xBdp/klvA9/Nfnw5poh3RGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=qtrX4Jhz;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B391606A32D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 07:50:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B391606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=qtrX4Jhz
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-5365f9a04c5so5964431cf.1
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 23:50:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796802613; x=1797407413; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=U1DAlKdIPq6WAxsTHzYR2pfx4b2b8TIPPrVefdpW/FQ=;
        b=qtrX4JhzJbUKh7heCR4aYGNHYAGsOGdLi4aj68iMe1vskDKTFaJES+m+K9RbfFcaKY
         kn2Cw1BDLy2jXaKTdhzeoDAOV2LK2kV+5kuKpXkMitRDexUVgo2OSEgTvi/iYpCNJgYI
         ytD31G2M3eYt93Gg7G8UfdjAtgc/jx/Gi+LME=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796802613; x=1797407413;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U1DAlKdIPq6WAxsTHzYR2pfx4b2b8TIPPrVefdpW/FQ=;
        b=o/P46N7GfEe8RmezOHzESXe/vuwUuPx6BG1p3aIxujSeP1xrQzu4ypyxO1iCl91IHw
         4uebPIi2WjZdU9/elStkCauv0M9CfqQEe/KDdtnsEeU7wQ9hm95wfuD5sIg1Ga3E/rIG
         0x3mjJ+krUpCZW8/U+/V8zXHFu3nj74quI49FY7xYdbKbFqsxOgBKWV45/dOg2ZZxPGC
         fg5ZLDf/zL2IWxrHCaC7GyM7L8mSphZkcLWD0xamL4T3ub5CDRILylWiCgAFYNJinS1S
         lIIkk9pSB/6/U1Tdv5P68qd0JT63+X433jGBwqBYT2V+A0oIPZYCLw/oLWxJzFXqPQQm
         B5DA==
X-Forwarded-Encrypted: i=1; AL+hErE3ITYrXVWKFRMc2KIItdpiA3V6reTr6rvdILIyNlG/aVwaqK1O6rrCED3qAS79g1tvabe99Xo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8HRH8ClS2DMdgOfMChGF79qL8lDiOwUv41caL9CsKlqwlpsv2F
	TdHHlRhh3Vv0X2e0Ktf5GLwhhEZHo7+LvFXML38FkgYWEY3D6000mPqjt6vswwhIew==
X-Gm-Gg: AZFdTZewTKbETSzNYcUseBDfC7tOCgi+gdvVIu50DjOP7v86+f2fBFcrm8V5ju1L/ZN
	A1GaaTkQg9X7w8fSteJh6i/eZlYplKblXy+pOFLh7Z2lOvKnNyLo+OcCR90cu8sAxfqeb/Ru2r0
	gY+rh2+QpjUZFQlXLBFWQxtaOhYQc/DKsTnMiI2QbQ8XMVAozofxAILphxksIkB1RIweosAAp49
	RwujLkxi7GoTzwiyXU1FjMFOmWTbTfwN5iUchQgI9kZnGgiZR1r8HK4wkrZ6CAPg28H+6RbIkR2
	IMgiGxesClPXiTjKMEhpC2YLpL9TvCPHm3ZeRsv2O7ajDhVUokYt4rYTR2Bax95im2WLUSsd8bn
	LD5oHh5GFSZttwE5qIWWLpv8BVzBboNKKU6plxHXHANW5LTJ8eNnNcAAQNM7KpEPubirmboy29t
	zMfdmmJa38yYb47VYJYdd5U63jkG00xnr6fPLHbvJlfgOVEkALQnk47X2mP1wLeeFCnQTCwbaxq
	/rvWxqKGzJUMdSyqnR8Z0srw2NhXe0yTJZQodc3cXaLpJoEeoB20ia1eNFSYF9MEzUnCpjbzx6x
	gQF1FFMntJ5n76AhZ7IqTcI158a5a1RaxiDr0uv4O1CyBSYTHLDuQX+CBwzLAJ6H87IDKkvKdFD
	x3gjGtMlq3QqH1vexW6PQjMeIyUyKt8wLL0BUaIkN8nIOO7GCuWbqIH2tuTXhZba4XpktvIygKu
	0E
X-Received: by 2002:ac8:5747:0:b0:536:e29:e774 with SMTP id d75a77b69052e-55e7da89f89mr23464231cf.77.1796802612772;
        Tue, 08 Dec 2026 23:50:12 -0800 (PST)
Received: from tg.tail33bf8.ts.net ([174.94.28.232])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c4a1a34sm15460311cf.24.2026.12.08.23.50.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:50:12 -0800 (PST)
From: Jamal Hadi Salim <jhs@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Tariq Toukan <tariqt@nvidia.com>,
	Eran Ben Elisha <eranbe@nvidia.com>,
	Jiri Pirko <jiri@resnulli.us>,
	Adriano Cordova <adrianox@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net] net: re-notify tx_queue_len when a qdisc resize is rolled back
Date: Wed,  9 Dec 2026 02:49:21 -0500
Message-ID: <CORE-ATNO.v2.r0.20261209023921-1@mojatatu.com>
X-Mailer: git-send-email 2.43.0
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

The issue:
netif_change_tx_queue_len() notifies NETDEV_CHANGE_TX_QUEUE_LEN with the
requested length, then calls dev_qdisc_change_tx_queue_len(). When the
per-queue resize fails, err_rollback() restores dev->tx_queue_len but
does not notify again, so listeners keep the rejected length while the
device reports the original one.

tun, macvtap and ipvtap resize their rings to the rejected value, and the
rtnetlink NEWLINK reports it too.

The Fix:
Re-fire NETDEV_CHANGE_TX_QUEUE_LEN after restoring the original length,
as netif_set_mtu_ext() already does for MTU rollbacks. The notifier's
return is ignored: the rollback cannot be undone.

Some context:
This regression was found while analyzing the per-queue partial-resize
rollback report (Link below); that per-queue rollback is a separate
net-next fix.

Conditions to recreate the bug:
- a multi-queue device whose per-queue qdisc is pfifo_fast (netdevsim
  with four queues works) brought up, and a process subscribed to
  RTNLGRP_LINK.
- a fault-injection kernel with CONFIG_FAILSLAB, CONFIG_FAULT_INJECTION,
  CONFIG_FAULT_INJECTION_DEBUG_FS and
  CONFIG_FAULT_INJECTION_STACKTRACE_FILTER; arm failslab over
  pfifo_fast_change_tx_queue_len() with ignore-gfp-wait=0.
- change txqueuelen: the resize fails with -ENOMEM, the listener sees
  one NEWLINK carrying the rejected value, and the device falls back to
  the original value without a second NEWLINK.
- CAP_NET_ADMIN in the device's network namespace (unshare -Urn).

Fixes: 7effaf06c3cd ("net: rollback orig value on failure of dev_qdisc_change_tx_queue_len")
Reported-by: Adriano Cordova <adrianox@gmail.com>
Link: https://lore.kernel.org/netdev/20260928142233.1131459-1-adrianox@gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>

---
Note: this is a new fix for the device-level rollback, not a revision of
Adriano Cordova's earlier per-queue rollback proposal (Link above); the
per-queue revert remains a separate net-next item.
---
 net/core/dev.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/core/dev.c b/net/core/dev.c
index c39a588d9c0a..89c0cc158167 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -10232,6 +10232,7 @@ int netif_change_tx_queue_len(struct net_device *dev, unsigned long new_len)
 err_rollback:
 	netdev_err(dev, "refused to change device tx_queue_len\n");
 	WRITE_ONCE(dev->tx_queue_len, orig_len);
+	call_netdevice_notifiers(NETDEV_CHANGE_TX_QUEUE_LEN, dev);
 	return res;
 }
 
-- 
2.43.0

