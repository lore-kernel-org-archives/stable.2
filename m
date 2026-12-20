Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778098;
	b=hic/PwQ19nkxgT2ixsW+6Ju/MgWRVdlP/KGZwj+KMo8GQusjVjGRHp+G3XEPAfFYLLyE
	 tlCj1GPV75y0x4vuXAjIDTwzl2wDoejKduzdzDSJ9mJzX03zvsVu9Jvn+ouTvEKLzSw78
	 lGs2KphPXDDopEaBUoAnDcJSr+90wG7vQ3X14qMjVHsuuH1WISTzZ63kRSa34SGbxv8uq
	 uPmRTLakv3AO6sW+IPopARM7+pjG5WZIcqRQJ2kAmGVp0mXgkd/YLgPHfxrQRPDq68A+r
	 WfscXcCpbOpRpuuYUcMuAR4UGXtU1OR6zGrhNkFA1NZ66++SEZhDCn8xOiU+NK1ycFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qkuwP5AVcjmL+yszgMTHIuT0uXZtwMGygHHecmngVyc=;
	b=evQPJC9/CoZm0fXFaSGiusBPmvSWIbRv5BRt7j7S4FjEDfrqDNogWwkFQgt8PnaTEJYT
	 tXNAyRDgmuI5am6hcIlEhSEOXcumggfzkJMJBSYURdh3XD69+Ry2sud6/dVLD5VeZkwA9
	 Eep9BI8bhwuyz3ECPEXDU92vCr1ZruwPqM+lhGG/uaz3beJ3JpORwEUFk0PIPDD+RGA8v
	 Kafp280hWsnVrcTluwEVCNuEk3kysWAFq/juKRCWS1gaKBwfJKlKb08O/tweW/aCrwLZQ
	 rf0jF4t+VYbrje8we42u4kESXrxmYKIpHvs42hP7t20hyNeEg/ObScIYSDfh1cI41oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Or3YZhMQ;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 737F6606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 14:48:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 737F6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Or3YZhMQ
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-94c9138f7edso414493685a.1
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 06:48:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797778097; x=1798382897; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qkuwP5AVcjmL+yszgMTHIuT0uXZtwMGygHHecmngVyc=;
        b=Or3YZhMQ+jDuuJqPVK5VU8HOWTRNADfq4I1kZAfBGvk3Ob++1uFxZkNshYNLbmRKga
         hmPnLSDldvMIdeXi2ApZzR8UxpDOy7HvRKUG9ivTadkyo8J5RLX2IbAX0/w3QJdLUqYN
         3Eer/1XKUPUkggCbAbhF8qUOkP8BYvbiNRbs6Cp2DIDLD8lqGj31JXzBigDzFQfsFotF
         /h8H5+XIrM8swSpPbCYDFjoPWMF7+dpER5o+W/8eUNPJnyXo/WGAxHPehvXkPLG+ujiw
         Rl/V3MrPqET+KcIX7JyxF+/fsDAr2yZfPtPLZy80m/iFuKLj/cq17PNHTuUxNOVh6GEo
         Svgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797778097; x=1798382897;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qkuwP5AVcjmL+yszgMTHIuT0uXZtwMGygHHecmngVyc=;
        b=R7zwUHasFKgdsLi4Mz30U6uMKeb+AEq2tqosiYRTuPpro3faiN7JZEMKZYETjxh+sK
         vV6KZ2YPUL0cRXh+WH0ycL85gkOgrufKhftcADVq3BDVpqqn9fyCqA5PIe4cDLSd7q6h
         nXn9BV2MKEcIoOcaLkMkuqBqWXAoQkWFn5KQq85kVsZZitIhTOOA8s4mAYA3vaOpSuz4
         Vrr2ufzrZ5UoKfudCr6xVr+MivKev//qPRghWWsmyTgTOkfPC7OEm+MBWnTDU1+Xats6
         8MquTjpDwluztwMYe0rgd4wVabP20FQOhNy8ZKZqc9n9V4BmUBi5HYRa4zEy6ML4CLHy
         GeHw==
X-Gm-Message-State: AB4q+uGdtkCAz9VdwzKK1IPBFcN4jenxUd9QZVLXNMENucEWnh7svFKn
	oGD0R4S5dsld/NK4T4pP2BQv/8Y/4KReIa/2u6vCVyHSRKwmVr2mutwBcgYEcJ28E5A=
X-Gm-Gg: AZFdTZeQ3Upt0ldIw6dE4G48rupjqLmZj/5oYQebWtg5dqXiy+7i/8Vji4O5om6NvB8
	r+81h/lY9XcjVoGqX1xN3qG6Z/CuHt5UPhGqanzHwv0mTDKJz+a9IJoAMU1AnYtsLK1D3UWVgwJ
	wSPrdeZtFt8u1GMEea7Nsy1xzvkdImj2NlNBpSnrNVtuSBX9l31FntKOMmQFr8YDZHpdBzdKCIB
	0DzSrseIK+HQnOb+jHr/WhyTjAETo+2yXihvAXJV6gydpVAjGByno/cioWsG0GQmaCcGO+W/MO3
	kJnrSYGOGScP/I7HxZc6R78Lqyy2CV50M9jKjNKNA0xj5YLHAFSXGh+hAge2JcH4ZQ2JPrehEMR
	W7x6QMw5jZudInTfA084ajKpFRw4EbiEpTfCoBHw9s+arIgzzmBieffKUZ/8WCUdKmQSYbsKfP2
	JUR1WsDNX088iDr0F/PL6dFI+CXGbZDdoZGzCTmvuLvkIycsfu+T0XZaO5I5yfWv4R/9eDYUdLD
	1SB8Qq/l0ZMh9l6YPa1d50h/bfsqjMv3yTKWYeVZslZI83PGn+z5YCGK+CBPYGonyQte1Jp2B1e
	xzgnzx2MNX+O0F2zt2+K3hKkD0+syS5yN8VHc1X79zT9PVuGYV/nOEVKmullH12wxSBcuHAANHc
	27VUnQh0IdxWxD7R6NZlPHuXrZg==
X-Received: by 2002:a05:620a:ac07:b0:952:e017:380c with SMTP id af79cd13be357-952e01752edmr330161885a.17.1797778097395;
        Sun, 20 Dec 2026 06:48:17 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc34bdb9sm352842485a.6.2026.12.20.06.48.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 06:48:17 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: stable@vger.kernel.org
Cc: netdev@vger.kernel.org,
	regressions@lists.linux.dev,
	Daniel Suchy <danny@danysek.cz>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] net: always set reason in sk_filter_trim_cap()
Date: Sun, 20 Dec 2026 17:48:14 +0300
Message-ID: <20261220144814.1154-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <a8c58e67-97be-4a33-b145-cf3925eebe10@danysek.cz>
References: <a8c58e67-97be-4a33-b145-cf3925eebe10@danysek.cz>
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

From: Eric Dumazet <edumazet@google.com>

[ Upstream commit 734ea7e324ad1cee2a21f909f756b5e2d903a224 ]

sk_filter_trim_cap() will soon return the drop reason by value.

Make sure *reason is cleared when no error is returned,
to ease this conversion.

$ scripts/bloat-o-meter -t vmlinux.old vmlinux.new
add/remove: 0/0 grow/shrink: 0/1 up/down: 0/-7 (-7)
Function                                     old     new   delta
sk_filter_trim_cap                           889     882      -7
Total: Before=29722668, After=29722661, chg -0.00%

Signed-off-by: Eric Dumazet <edumazet@google.com>
Link: https://patch.msgid.link/20260409145625.2306224-3-edumazet@google.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Reported-by: Daniel Suchy <danny@danysek.cz>
Closes: https://lore.kernel.org/regressions/a8c58e67-97be-4a33-b145-cf3925eebe10@danysek.cz/
[ 6.18.69 backported c78bcbd51976 as aef506d0978d ("net: change
  sk_filter_reason() to return the reason by value") without this
  prerequisite.  sk_filter_reason() then returns an uninitialized
  drop_reason on success; sock_queue_rcv_skb_reason() can drop accepted
  packets, breaking RAW ICMP/ICMPv6 receive.  Reproduced on 6.18.69 with
  CONFIG_INIT_STACK_NONE=y: a RAW IPv4 ICMP loopback echo receives no
  reply before this patch and succeeds after it. ]
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
Daniel already identified and tested the missing prerequisite in the
original report.  I independently confirmed the regression and verified
the backport on 6.18.69.  Sending the patch for convenience.

 net/core/filter.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/net/core/filter.c b/net/core/filter.c
index b21b3cd2e448..29c94ef10c06 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -122,7 +122,7 @@ EXPORT_SYMBOL_GPL(copy_bpf_fprog_from_user);
  *	@sk: sock associated with &sk_buff
  *	@skb: buffer to filter
  *	@cap: limit on how short the eBPF program may trim the packet
- *	@reason: record drop reason on errors (negative return value)
+ *	@reason: record drop reason
  *
  * Run the eBPF program and then cut skb->data to correct size returned by
  * the program. If pkt_len is 0 we toss packet. If skb->len is smaller
@@ -169,11 +169,10 @@ int sk_filter_trim_cap(struct sock *sk, struct sk_buff *skb,
 		pkt_len = bpf_prog_run_save_cb(filter->prog, skb);
 		skb->sk = save_sk;
 		err = pkt_len ? pskb_trim(skb, max(cap, pkt_len)) : -EPERM;
-		if (err)
-			*reason = SKB_DROP_REASON_SOCKET_FILTER;
 	}
 	rcu_read_unlock();
 
+	*reason = err ? SKB_DROP_REASON_SOCKET_FILTER : 0;
 	return err;
 }
 EXPORT_SYMBOL(sk_filter_trim_cap);
-- 
2.43.0

