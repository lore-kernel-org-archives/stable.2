Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798186935;
	b=B4OhwIiJHPvV/DG7uYqdtYgw58NeLsRsrx8kkPi9jtzvGJeW81aJlBMqZwCIif2iJ/Xw
	 fOvRqP+5KDEwMJnIlKCNsx0kJNoPShi6ByAP+BIoB/8V6HLU2ldGX0ymUOSRKCn+H54lx
	 PeuuqhF6Nu4bH2P9tdWJsDadT0+Bcxf5o5XdBPHMW+XRDy0JxP8KrI3A7vmQRaQW30/XJ
	 YHIQe8d/aaQoVgODafwiCzLHVhFJSt8vy07T0t3wJ5SS/M7ugWtq8Wyu2WCwsEg/w1PNN
	 G1omhL0cFYdglbfvWO46ehgZV4wRCbI4yKSAashzbzyMdizRhvxc9KUirmhpnCK/hDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798186935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=B6IYjigIBFHvRKhCc1L+X9O+3XcLu1i7L9tIqVqCz5U=;
	b=EotWxZCbyWYTfEubluWfHVwf9Ejd94lk1qrwXWw9sausaj7+clbPDNr5QRaCRj8HKfRz
	 wNJzDz/IloWkJ2XQq8344JhpJvr6n5VgpByWzTdan/vZohXBUlUWUgWs7T+AGTq+FXpsU
	 VUSDsMPipQtXbiMoxlNmkgB7JdmBIngIqkxYzXyKAcwLdZI8eHi/CZNbiGUWDfWYO+imj
	 TrKCge9boA+1U2yB2GEOpEvE6Leuc+IogJgGZOsaUj5B+ECsTXHyeYJNlznIP2iW533O6
	 5pRXJM8Bp4a/QCrSb2saseQyRT5ib+uejYvt4wdoiSmNNNqTlFFvm8NimEui9GmWVUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mgRDoduq;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30074606A320
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 08:22:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30074606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mgRDoduq
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f76f7542edso24713785ad.1
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 00:22:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798186934; x=1798791734; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=B6IYjigIBFHvRKhCc1L+X9O+3XcLu1i7L9tIqVqCz5U=;
        b=mgRDoduqXBy6VSRf+p+oaXr/5aLszHXDU1QO3v1uNoLpDiiEfcryph4oQD78jihCUV
         c4o2dulJ/0+1p9d/+AsSZmhnPehwGtMoazRKcHVHYpwrlhIkWDQAa3q5gIOKRe2tMCYP
         awJJyfBtiGAphPprVNlcu6AKyA6iXuX/25P00neEI69z0NVoj9y8NFNyGNrMFeVVtYm5
         yF2b9NGG3hGXyjksya0B6N6bSHKSxgLwTMbP4RqeR2X7pjtAMY/95e4gUgUHspbAGOfa
         zhNQGqxdpwfXE/fumJv1qJ+OnQYg63A5hZyTivSNOz5I40cKl2N4NkUXrQLBR3kLGC2B
         PZ7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798186934; x=1798791734;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B6IYjigIBFHvRKhCc1L+X9O+3XcLu1i7L9tIqVqCz5U=;
        b=pRPmtJYWOWChZMAUcMNzbL6lrni3FP9lIMjPWmJLF/3dYMoYWrYZH2rfdRxmE6YXMv
         H0uzIRBzzOvoNRoBHtT5fo6/4YAVppuH5IqMN5u9jeBVkQy3OSdwy19BK9vaoolOkmNK
         0nmBLfXsbgthinRGuLmDb03pPfYwAf16PradWws9NYWP5Rs+CQnxOqvml/Bq7wpxV+TN
         pkRhzVB0Apkk96a5746btb3vDfYXLaBk2wtINBpk6xP5sKq/Ba9KvBPhk80XovcybnOF
         XU8fTD5qU2t3QFCE4Y7fuHF48XJ9gMX1jRK7M29h4LQP8hABHolZANpyJHgcYJqTHRRd
         o6Sw==
X-Forwarded-Encrypted: i=1; AL+hErGCRWDysTrJtv3sQvzL19yvSSnQ8Z6JqsHQanM/hq3mGuwOM8CALQeZsppxtr9bbv1Buu1zjO4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG++3zwNbYopnPYUOd5ZgpOb8GHYbjHBaUVRnTsT9X9zuZpbsFE
	BuTuWfJlN8El6VHsTibUlT5Zsv02BcZnGTo0brsRLhTGvyJ3CqGXydw=
X-Gm-Gg: AZFdTZdygsZSa5ZueYF+9JNHLh2zsqHhXnHq2wg7HaILCeWe8l+rgszmL2N+AW/uDms
	cnEtGRU66eELqCRP9GPaVwM4ycyXoHjUbkVfVW539Cm+6t/p47bPYpIYRQrfRF7rBlyGCBIMApB
	zlHYPYrsT2VQZpUwBqTIhtAu5bSRRDXJY5mvO0AzRbZeZ+AYcui9KM/g9CcrEjGSJt5e6+0N7Nh
	UvO8CSNQyvhbWiVK3eljQWVQ2/ZBvGbtRtVfCyuF+W6JneHT7fIJk7naZhvpvkOoLV1+mRR07pA
	g10V+iZN3X37Fc/9zScD8jOWWgcH1RRN0NMeGOoR/fYUGwkwwm0ZJ6x4COLeRXvRkFFP/W7LJdq
	PfeJYci31UkboBz2CW3sB6OnTf3eWnNMOpAWVenO7v0dUS94sfDSu58U1ib6eKa5ELf8yrxBGVl
	sc32gqCM+R0V3bxyCYiS0sQFnILoKqrNBR4RTnxkrvUb5sSMVYuMMNz6YdE81L+2K8OFS0LS3Jw
	ZRjVaINIIAlJq+1sGuEMnTYBPC9fnCCSz6LAUWSa5gARqq2TdkhHuRQhZ+ke4dZMP8FF1/W6jJQ
	9PbqGWLVHzH1WcbOM6VccM4eq9YORWjQKh08PcbyQeujny7BVDrVIKkhd1tQeaoYs0A/5VS+N94
	=
X-Received: by 2002:a17:903:230f:b0:2f7:1d93:623a with SMTP id d9443c01a7336-2f7723824c7mr92547715ad.52.1798186934245;
        Fri, 25 Dec 2026 00:22:14 -0800 (PST)
Received: from main-desktop ([49.216.225.133])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f72cf31eaesm103693725ad.17.2026.12.25.00.22.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 00:22:13 -0800 (PST)
From: Jhong-Ken Chen <kenny.kuo.fs@gmail.com>
To: johannes@sipsolutions.net
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jhong-Ken Chen <kenny.kuo.fs@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH wireless] wifi: mac80211: don't build A-MSDUs on slow-path frames
Date: Fri, 25 Dec 2026 16:21:44 +0800
Message-ID: <20261225082144.553604-1-kenny.kuo.fs@gmail.com>
X-Mailer: git-send-email 2.53.0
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

ieee80211_amsdu_aggregate() appends to the last queued frame of a flow
and assumes that the header of that frame has the length given by
fast_tx->hdr_len. This isn't true if the frame was queued by the slow
path: fast_tx->hdr_len includes the space for the IV, but on the slow
path the IV is only inserted by the encrypt handler after dequeue.

Both kinds of frames can meet in one flow queue when a station leaves
powersave. fast_tx is cleared while it sleeps, so its frames are queued
by the slow path, and further data can arrive on the fast path after it
wakes up, but before the driver has emptied the queue.

ieee80211_amsdu_prepare_head() then puts the first subframe header 8
bytes too far (with CCMP), behind the LLC/SNAP header. The receiver
takes the SNAP header for the DA, and the last two bytes of the real DA
for the subframe length.

This was seen with rtw88 (RTL8822BE) in AP mode. A Pixel 6a acknowledges
such frames and drops them, so their data is lost. A Pixel 10 that gets a
large one (2296 bytes; 1504 bytes did no harm) stops receiving anything,
including beacons, although it still acknowledges frames. It typically
loses its connection about 50 seconds later.

Only aggregate onto frames that were queued by the fast path.

The cause was found and the patch and this description were written with
Claude Opus 5.6, from a capture of the transmitted frames taken during a
stall.

Fixes: bb42f2d13ffc ("mac80211: Move reorder-sensitive TX handlers to after TXQ dequeue")
Cc: stable@vger.kernel.org
Assisted-by: LLM
Signed-off-by: Jhong-Ken Chen <kenny.kuo.fs@gmail.com>
---
Tested on 7.3.10 with an RTL8822BE AP (CCMP) and a Pixel 10, with bursts
of small UDP packets forwarded to the phone as it wakes up, 25 seconds
per run, and a monitor interface on the AP:

  before: 28 malformed A-MSDUs in one run, the phone stopped receiving
  after:  none in three runs (about 17800 good A-MSDUs), and none in one
          run with a Pixel 6a (about 8500 good A-MSDUs)

Injecting a single A-MSDU with the same wrong layout also stops the Pixel
10, while a correct one of the same size doesn't. The patch was not run on
wireless.git itself, but the changed function is the same there. I can
send the reproducer on request.

 net/mac80211/tx.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/net/mac80211/tx.c b/net/mac80211/tx.c
index 77d0325..200540f 100644
--- a/net/mac80211/tx.c
+++ b/net/mac80211/tx.c
@@ -3607,6 +3607,13 @@ static bool ieee80211_amsdu_aggregate(struct ieee80211_sub_if_data *sdata,
 	if (!head || skb_is_gso(head))
 		goto out;
 
+	/* A frame queued by the slow path (e.g. while the station slept) has
+	 * no room for the IV yet, so fast_tx->hdr_len doesn't fit it.
+	 */
+	if (!(IEEE80211_SKB_CB(head)->control.flags &
+	      IEEE80211_TX_CTRL_FAST_XMIT))
+		goto out;
+
 	orig_truesize = head->truesize;
 	orig_len = head->len;
 

base-commit: f6d1bb828be5f391126146200bc99f4b4ad0fee3
