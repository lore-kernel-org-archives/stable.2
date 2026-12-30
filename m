Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798615986;
	b=S5V65NuORYoFQygJnX6jRJQCUlQMTqk2UvVK6esoKUJPZfJKEjDMFcBlm2qO6SCspIWL
	 bYoql3+Ul9excNV7uWk6ttTkNLAjA8apSWuNbAdfMNsPfB1YF86RVF8ccnc8xEiMfvRzw
	 QBHyHoU5kvoq0jUUpuBLqJKdoj3m/8bNNt+4BghwMhBK2PEHv0Nog4OK+aCNET3Cy8riL
	 33JeLcc6fw+eepci0Y499iXcLZeibEQDRKSx1Au12ItKS+zufa7nVWS/v/MSI4AJKjtJc
	 LIsUX+VWCVCofY/C2AMf2gLI1j4+PhCLPMW1r6ogL80zXvWOi2bQiyfROCum27cr85Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798615986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WLmU0s4s6NBagnj7aRzg8G9iM01zr49+7YE6dsnjB24=;
	b=3ULPrWq3PN3f/V85hLHymwFq7cJbhKP2X1zRJmaVtSnOoepPWJi+DU/j07vXEbeNEOcc
	 JjQFjtP/Ei6Y9uzeTnx3+SVQiRQ0OxqQtossqWb1LVjUXrPpCQTxqmgcdJYzhOoeSfFVm
	 cPy4ThnCW46ONeccePl5I5fsHiA5TzjIbjGK8yMCf0mJlLsYENN2x6LWkFiB00KrwlL7Z
	 s+XN/O38mpTGa6H00oqariF5H0XashHcsvpmwFmmZBqchitlqxeAgJfC+dqvJndZAjAgX
	 HTCPZit9BtkXjkUG63n3+3DjdbEBkEk/NWm+4RRO4oDPIrvB1f9HBU3P2DG/dQhao+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BzBUuJ77;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20985606A335
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 07:33:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20985606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BzBUuJ77
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3bca87acdd7so1269292a91.0
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 23:33:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798615985; x=1799220785; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WLmU0s4s6NBagnj7aRzg8G9iM01zr49+7YE6dsnjB24=;
        b=BzBUuJ77H+l/4pdQCtJeDtINcXn1NlKzNzDvxETih70uIsT2odGxPpCMRzKmAcEuIx
         M1wseo85MItTA9+BcSYttJPrFoxcA1DqcTxHhsoNI9FsGbd1eUX3x71k6CrJYwsk7nsH
         q23A9bpbJ9zOHtNNuwIh1Q42H+B4xcJHwsGDAz05w6y5q8GlJYdDYZGwvFGkbsYGticL
         sLyO+XcZ2tpjW5CTO2Y/Nvar4NFbeEG2LnvazPq5AEzY8L/Q2avnx12drht2Sknq1aml
         jLbGjTRIOYFTFxJlR0PgnfZuk32pn+s1b5q1wfDN0pDvSguRtJUEaB39BxHhxoP7dd0W
         Z7CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798615985; x=1799220785;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WLmU0s4s6NBagnj7aRzg8G9iM01zr49+7YE6dsnjB24=;
        b=LLkS0xXReuP1v2vUGApqJ+sd1PrUtsNWPo/zJiZA6ZkJFkncJIgEJQEQuU0ReAstde
         wTcewb2hjRwnOCrgtcoUPCtKTF2XYySBgIO9XDsgNM2EKlL63p44W26w3Ew3E4DGHFxf
         kQNzg18IKOxOY9wdjsADuw+KFN8yWO7UCcwTNY4U3CrlZEhI/FxVFbm2FkTmXI2XhGOP
         kwu3PonhliWMYijYSiYKAULxg4cLeBSQduATyuqxvWUfoqpv/Wdvv+FrbjQ7a8cQuOdN
         nLMhUAGHPpNUqpiXH1QQhEOorFihOiZslJAVOC6TxpMNVvi8WJ/q4+E2e/OY0/D+NrHt
         yyrg==
X-Forwarded-Encrypted: i=1; AL+hErHLEDuiqqlTtykYM9Wq6d4fE5wvLN5ImHfloetQOReyaZebRhHRtAej2AKMy5CzRyjkkklgdAU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1mVa36DeUvSiefAxB7OUwpiat82+ZQO5F7aWNrwGkdO/Imzw1
	Wsymbj6tgAKKkAq1fBpXiSdsUeRYrWDO8W+Pp47K3qqAD3Nkd3X+DTml
X-Gm-Gg: AZFdTZciP9WlF8Cul5CvZTbxYM3plvVXCzwlIsBWEAix3yQvl1yCJ3olBHC/kC0nNim
	jQ237GsCxbcCR3jjTviGEdZ9RIaze7WTb50mNQTm7kgEo5wylOOB7MtLF6vKV4aLYcp60rZf+wX
	wGQUnqoA1I3G+9G0qJVLCoxmrtjAzDDkhCr0BSK4ylGNJQ5Ot2NvJKGSuZTEXdKoTiD26XzArf4
	+wXcrAq58s9NFh5nRNZdmcTB1gqjr7Lddwtec5GpXoHffsW+7W/hCDMSUCIARdVgxpYSEyBn+Q6
	BAFi9mpG1re8Xr70SX0YE7mZt1MVThj7gnJvkO3oAl90OxWnzlr6iE6LBp+zlN/Yw1usYs8WdJv
	JGdEMUNf1NHAIzWe1yXW1CA5fhnrI4xdnPntD6BCdj6QzPlrxhvGXHmwU+Go4mKPTKa95MgQ2nz
	GH5XQx2LOqf3qxxN8jeFkkxO2BWoIrEi+FzRw4Fd/fP6d6jBgaHKE9gt6RDGac0glIT4Ut/Rvtj
	xoRvNUmWkGjeo++RfmNA0by9IG3UvghY0QpBieQTq3znOl43C7zjZJ2djfZkau0QYdefbqVdXUL
	JP278wIIsIqrmEM6nNQjDOXrqiZ1444a15bGF7QuhjDYFjQvXUprjvvB2E9NC0qAQ5/8CHZIqLZ
	0hYTlMOJVMlk/kjFpEI22QqrIspcOips3IlHBeOWmaKpl
X-Received: by 2002:a17:90b:3f87:b0:3bb:8751:43db with SMTP id 98e67ed59e1d1-3bbbaead3bdmr14146889a91.2.1798615985382;
        Tue, 29 Dec 2026 23:33:05 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad0:3705::57b:1d])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7c841951sm51345725a91.14.2026.12.29.23.33.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 23:33:05 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	netdev@vger.kernel.org
Cc: Xuanqiang Luo <xuanqiang.luo@linux.dev>,
	Victor Nogueira <victor@mojatatu.com>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Zhiqi Zhang <zhiqizhangg@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v4 1/3] net/sched: cbs: fix 32-bit overflow in packet transmission time
Date: Wed, 30 Dec 2026 15:32:37 +0800
Message-ID: <7028fc2b3ff71847bf5d43c0cbe0de34c93f4edb.1798609869.git.zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <cover.1798609869.git.zhiqizhangg@gmail.com>
References: <cover.1798609869.git.zhiqizhangg@gmail.com>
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

In cbs_dequeue_soft(), len is multiplied by NSEC_PER_SEC before being
passed to div64_s64(). Because NSEC_PER_SEC is 1000000000L, on 32-bit
kernels the product is evaluated in 32-bit arithmetic and overflows for
any packet of 3 bytes or more. For a 1500-byte frame, the dividend
wraps from 1,500,000,000,000 to 1,056,413,696, collapsing the estimated
transmission time and breaking software CBS shaping (at 10 Mbit/s or
100 Mbit/s with 50 Mbit/s slopes and -750 byte locredit, both measure
near 100 Mbit/s).

Sashiko's automated review of v3 identified this pre-existing overflow
because the new CBS notifier selftest in patch 3 relies on the packet
transmission time to distinguish stale and refreshed port rates.

Change len to unsigned int to match qdisc_pkt_len() and
credits_from_len(), and cast len to s64 before multiplying by
NSEC_PER_SEC so the multiplication uses 64-bit arithmetic on all
architectures.

Verified with ARCH=arm CROSS_COMPILE=arm-linux-gnueabihf- W=1
compilation of net/sched/sch_cbs.o (no warnings) and objdump
inspection showing cbs_dequeue_soft() now uses a 64-bit umull before
div64_s64() instead of a truncating 32-bit mul + asr. Also verified
with arm64 W=1 Image and allmodconfig sch_cbs.o builds (no warnings)
and the arm64 QEMU selftest run in patch 3. No 32-bit runtime boot
test was performed.

Fixes: 961d0e5b3294 ("net: cbs: Fix software cbs to consider packet sending time")
Link: https://lore.kernel.org/netdev/179860216610.2435140.13179778943101452279@kernel.org/
Cc: stable@vger.kernel.org
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
---
 net/sched/sch_cbs.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/sched/sch_cbs.c b/net/sched/sch_cbs.c
index 9ef31ecdaa..b4da23bbc4 100644
--- a/net/sched/sch_cbs.c
+++ b/net/sched/sch_cbs.c
@@ -180,7 +180,7 @@ static struct sk_buff *cbs_dequeue_soft(struct Qdisc *sch)
 	s64 now = ktime_get_ns();
 	struct sk_buff *skb;
 	s64 credits;
-	int len;
+	unsigned int len;
 
 	/* The previous packet is still being sent */
 	if (now < q->last) {
@@ -222,7 +222,7 @@ static struct sk_buff *cbs_dequeue_soft(struct Qdisc *sch)
 	if (unlikely(atomic64_read(&q->port_rate) == 0))
 		q->last = now;
 	else
-		q->last = now + div64_s64(len * NSEC_PER_SEC,
+		q->last = now + div64_s64((s64)len * NSEC_PER_SEC,
 					  atomic64_read(&q->port_rate));
 
 	return skb;
-- 
2.54.0 (Apple Git-157)

