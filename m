Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798304162;
	b=UFvtEUle/qblsmYIM4CZAxSKbLghTVdIOmOE7ExYD7tLpjEhP0NFLptuhHfBQSAqSM1I
	 j00bzBS3rlewAtPOIxOr6MCSYAfGdAbL+PUJtHpPOHBnLk1mha4rtclGqoncLO5uuWeBJ
	 melvSQzYHETGuORUlNC9ObhXVd/yqQXY2wBMvg8BRpHdvpXxSj4jT6RwrFxdRvcRkzs+P
	 0giON9RF9TE1mB2a4rMdarETHSDsi6pOpR5KCnGs8WV1i6+JRK8w/3OCsc6wI/6gJtqxq
	 CNk9+0J/3B0gkdFQd4Mw7AlSZznr50b0+UymlTod6kTOIFggaogkyXA0p37TU6ebJpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798304162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1h09fDXgNTEoP2drdxlcxr1WV2BQkC5vOcOCBipJNjQ=;
	b=lGMuNP2oDzCcehAh+oSx38XsyfI0Xxdna8FqJb0QRxdkDlr8AzMLi63UUN7/TxUEX9x4
	 ytoYC1XIHc+33zNRyEDQ7Op9OhdYXe0cvb0zw+tdkx+BdkRl5d9H61trouY4bRGBq4q1K
	 eLSoNUNFdcLbS2DtdWQPh2KEZwPodrtbwqFBOAsoWxDwRHmnZBpfqZqMEYC0L+1jZ2oIm
	 Z4AyUDgOpikYAxrhKKwqimblqtDAobr8sOBEYy54OK+hGHzu4qhGSrGnusZAal/byoeZl
	 8XtQFH5Z/Fb15M0B8xmqVHIVzT1aPQLwmB8MM7IZiUVFM8+VOxhU36RbCuSpxOZY72w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L555gWYI;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C8F6606A31A
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 16:56:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C8F6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L555gWYI
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4efb90d8790so2596394f8f.0
        for <stable@vger.kernel.org>; Sat, 26 Dec 2026 08:56:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798304160; x=1798908960; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1h09fDXgNTEoP2drdxlcxr1WV2BQkC5vOcOCBipJNjQ=;
        b=L555gWYI9Uaw6neYpBfo9GRq6lrEkHK4ex2n5qRsS/DzWM+kvP5uwpkhVp6fCfhWtc
         Aiqa6alBR5pLa8HthHuO5JMJXa0hY2HILAAUQmQt+O7sSvtGqW2MGM1NM4SgVF+WYbvu
         tNtEYwnYfefXmCfXDxLmU27J11laiXhhrrgaWUeu47lXK9CAfeBcdBePziizb9eZipV7
         ncpScBq9OGq+jyKSvTkzbNBvXWMCaQGZV7Bgf/XvGYMZ4PQKPRlCQKpnBu5uC3i5wS+d
         6MiJVBRyLEIY/SGV1lfhWg1WkvPC9aK0X3NUR3hY9+KzlCtX5GheMO64ke6cl1poI7B8
         PtCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798304160; x=1798908960;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1h09fDXgNTEoP2drdxlcxr1WV2BQkC5vOcOCBipJNjQ=;
        b=Kp+nL414ETTBD8PCEAF+tZ07Z8qEq8wljAz/n8NDdtxSPthatRyAbeOFDIWLZFAMtp
         HIr9S4GRNJLXmBY+sp8PgPkcXFVHvQ83KKZORtivPbclTw41ZSt8tFFR4S2E/FLLMUSx
         KN7AXO0zFE3rM5JxKY9B1Fn1k+pCjDu4Y4wn/b6bHKOrgH+M94dgyhPrpMdwCjXgPxwS
         S9VPXnPku1tGu8lCwB/xti7P26OmaFV69Zgs3H1S2gPzBJjCRvnAhENGgsWXn6uB7o0N
         K4p00CgDtiy66S7T/ibTaiHayBEIS3yP00gorcP69U0XzvTuxwpYgHpmb3nryLhNbAZi
         FYOg==
X-Forwarded-Encrypted: i=1; AL+hErEunHC0h6HJqDO2Nsx/lU6KjRPHMwE08on/aboEzRixd6OEeQcNCv0ET7TmVvG+7y2a8yWBPVw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcxsLu9BJsp7ZV1k309gkM+zq5ZjVj0aUv5pildFX+juKeSKmS
	Iyg5BWwoPt5NbFF2MCbdcWv5UoWz6ZrTYopivdD41rvg4rSdjSzPOxGM
X-Gm-Gg: AZFdTZexGyQjEGyKDtwFZMgL4Jl8q1uhW039J1p21ITwPuct3z9UtCIrhMUuJ57UlPF
	qs/zIm/4Z1cN/L+jy7qXBZJt2pOIV1VAp36vHJTh8zfqST1InXMHlKFBUvqxTbomHOUW1ReIWxR
	wanCdS93cFw1q4oPZNRl7LFiLcmRTNcxaxnts7ZDHoBcAy22HIM5z5Nc1xszj10Juc/7NLs0SoM
	yRba5O/PSOU5NZ1FVv4nMZaES4FfptkS+jpcTPvtUmdwah1vyl0c2V65n5WY+tfLwL549Ck9LQJ
	IACJOJuprOCRrW4S7TyXpIqAd+FD3LRVPyO57NUxL5ilrv/Rxeua5YLDxBVZqrZ+me+mfleCGcE
	1aXm2zB3NoAYQYSYVQl6Mc21ApldFG/pLnQjZ4WBhIAZ7iT3UhB/njd3jNssXgGiiUJNNqGrhLh
	bgCuLUmppda8vZB9lh7Pft3l+ALFjQbIy1D58kiYq1j28JCRF/u8um2aRl0CAaqnCl9UdRzIYce
	OEs2GmCwJiyzSfPeRnQxxZ2fGkUkoig9wwHe7acFLilkhe95w5VBj6+4U06oNZpp3oCRdSa1dKm
	jOzwO53j1CsH91um5BV2OPXgpYV8U2vWqOlciJhA8xMHnN6L7+pWGoOj4dwxm1pXoPG/xzFbF04
	KRSoMeVFofgyj6wWdOcxXFCNqEE/SFwa8xeI=
X-Received: by 2002:a05:600c:34d6:b0:4bd:b775:74e8 with SMTP id 5b1f17b1804b1-4bdcf8bec9bmr245187695e9.12.1798304159591;
        Sat, 26 Dec 2026 08:55:59 -0800 (PST)
Received: from dohko.chello.ie (188-141-5-72.dynamic.upc.ie. [188.141.5.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm564548005e9.14.2026.12.26.08.55.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:55:59 -0800 (PST)
From: David Carlier <devnexen@gmail.com>
To: rostedt@goodmis.org,
	mhiramat@kernel.org
Cc: mathieu.desnoyers@efficios.com,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Carlier <devnexen@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] tracing: Fix NULL deref in cond_snapshot_update()
Date: Sat, 26 Dec 2026 16:55:56 +0000
Message-ID: <20261226165557.673095-1-devnexen@gmail.com>
X-Mailer: git-send-email 2.55.0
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

A plain snapshot trigger passes no context. If the instance also has a hist
snapshot() action, cond_snapshot_update() dereferences it and oopses.

Fixes: a3785b7eca8f ("tracing: Add hist trigger snapshot() action")
Cc: stable@vger.kernel.org
Signed-off-by: David Carlier <devnexen@gmail.com>
---
 kernel/trace/trace_events_hist.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/trace/trace_events_hist.c b/kernel/trace/trace_events_hist.c
index 33d4292b4b6f..4f463c2cbf45 100644
--- a/kernel/trace/trace_events_hist.c
+++ b/kernel/trace/trace_events_hist.c
@@ -3472,7 +3472,7 @@ static bool cond_snapshot_update(struct trace_array *tr, void *cond_data)
 	struct action_data *action;
 	u64 track_val;
 
-	if (!track_data)
+	if (!context || !track_data)
 		return false;
 
 	action = track_data->action_data;
-- 
2.55.0

