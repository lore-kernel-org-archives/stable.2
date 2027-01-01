Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833922;
	b=rn5LJp28SYOd3wUPKdRh7gZGJ4sLW6dWCmGHj+UNC1hT2rsUGEWq4lTfZ3527jocL+Jo
	 YocGjhp/4ZHWiNOtfDhxKKq8TOlESmAZP26duMEeFVdV4G2+M8LuTi4wnB/+Up0v+Hon3
	 iS1dqUNoI4RNqMoIir2X2WD4eVHEoMgHVTG7sdF7PVHlRC4L3vXy0NwzMLiHP7+Ovjr2P
	 kx9Vj545HNi+BDLIja70LZvR/UmRL6vJoYGXKpKsW/N99P0NnSquNxmxeG/C5JUQrldmL
	 HNref285i/rZeHBAKDI/YoJ1vnLY5qgMOHEkORPF8YtLWQO14KOa+yflHyLHM2feSyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gIyoFXze5XmN7IeyhXiKBxwPiZKoul4cmTUyMeu+/dU=;
	b=rZ/d+lRZtxtM3ry8/dA2Qmjn1vFfXZ4JMQnrvG1p15fUNv99iwk8sv6STE6pQQCnh1BH
	 WYQDCMVCWVWVV4g4jGka9NLuIXClkTju1HyP7pP1T4vfhNif/VPu35Iu2Nh+dPyGKARIT
	 lw/rnksnf4kuJB9Zt7MN0izWQSalAL0skPrxTvXj5/m5u+bOLwYsk0jQV4tA00LhXAqIP
	 sMOM/8GhWF7PC+u9kylQ0j2zpk2GUzJNOnWste0LcxpzU066q05EwrAccjQDKaesWCYEf
	 kJRHgUnnv0mJnep+PFDSzbhWmCgTlnpYoffQvwF1LDZWorPyWxS5T+2yJT5QKAqKRuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Glg7SyXw;
	arc=none smtp.remote-ip=209.85.160.41
Received: from mail-oa1-f41.google.com (mail-oa1-f41.google.com [209.85.160.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1664A606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:05:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1664A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Glg7SyXw
Received: by mail-oa1-f41.google.com with SMTP id 586e51a60fabf-486f013db83so2920221fac.0
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:05:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833921; x=1799438721; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gIyoFXze5XmN7IeyhXiKBxwPiZKoul4cmTUyMeu+/dU=;
        b=Glg7SyXwwvYhSgt6V5qVK6pA2TfRMm9xu2IyNYI73AKu+JsYUZapb+1PWcbydODU2J
         12ARWPSMfn+WbBEoM3CjwGjqY+wZcaq/sFNUnDGahJUve0sM4yd74HauXWEBZrweB+Xz
         1v+yAqEyAlaV0LT87VxSgfQS7rTbJ99gzxekyeBkfnnbAYcXWa6lUzi0iwGl138eSfjc
         750eCvpttVDZ4Y9Nv1EDQPBdMuJuDrfODL+monZf1TM120Mu8bpFgdK3IcHVOTZQIzDF
         bIiF3euVty4xNEq40tw2a1Kz9svyUWkJF6xdQxVImDF7j26zq3gUn+V4Zo0TQw6/jgOx
         Rvvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833921; x=1799438721;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gIyoFXze5XmN7IeyhXiKBxwPiZKoul4cmTUyMeu+/dU=;
        b=URMPAzYsm641uuvnKX83OBHhFjE8/gnWdXOZteXwtkN6vOU4P2MYync/dBQewlXmuh
         IB9936w5bhQLNS6vVj3MGhscMUj+T0eYR1rH3oUxT9ObEnu8HDkfivV1LmeXmeH8/sEj
         UAKIS/bUWBaxHHpT11S7N91+L2cGoZyMiVfDXfmd6MLvN8vfld6TJzKLK4RIkq68EAB3
         yMgT0SekpRmFOd4mGf/rNB+VFsLU0MEIEvfM0Bq0/xCAZjFR023HT9RA3tzx211YS35b
         vu0WcOpwHfogjW7uLN/yKHiT1gEmC0z8LexzTV1yBP3TUGnpb/YKumilpZDqW83MrEeR
         5L/w==
X-Gm-Message-State: AB4q+uGz8SWSgw1x3B5VnLpKCk5fPufOsHgNrTV2etUobazUU4SW3rN5
	1dOGWJRaH2hYapZLknwhgvVBkcCbSZVZ131hkbKpGR5aJv/eKUUUlGnnBX38tfR6ocEXb408+2W
	IGjCsvOY=
X-Gm-Gg: AZFdTZd5wgy/mb5au6ZkbmFLBwFvQ37Ye/zatxHTY0z8/Bjjc9CiCX7l8J4V2sQpJd5
	rCpBn8FCKGSTrCdawRLBXmpgAIs5+WOIhIrU9NsukxsCkjTWcYVdKG4Fsq2wJ2EETLO1wv4FFkN
	+3NzuDcm5YEQc5HzNJdnG8/9ag/xFnhws3umSrXJU4D5lUQY1qWR4D8xt96CPQycWuBjJNG7owJ
	roWiRA+Bq8OoOUbhWj4cAhuyEGWOTv+MdoORk6e1yaVKFpsTsyPvVRWJ9juw1fIC+vuarGJZD6t
	RyI0z1d0iQBu7uZz+DlHWBxEhINFbqd/Wn87tPDPH2eFBB+s/uxQiyB8xKH+mx6LsFxz17fUkHw
	J9BnRh0+H58ZPRxaw7sDnEl0baXrB3vH1zkk6FowJG0le1GxmSY5uvYk9tVuZzfyM5Mc8TLaYEy
	h32IIl4XcxVsj8hk0yScd2wrG/5uI+uSyeBQwJ9sx+h99RFwQVLanGTkk3cSLPwSUeUovLhda51
	oGCpJy/txHIK38veh21/parP91TuyM735ZRP4VcyzssHE3VwiKcTCwmo4xPa45aBX1UWRfkNbO5
	pO0eRxe6Lm1rUvE//FO2VbQoNwFzopgsfNyrrobbZcZJs2O9WBQ1Bvc79E/N4xNDjex3sfHMI9H
	0S0o1I8+rMI1xPx480g/PU0BulD8vlGCU1ELb9A+ITOmc3EyydjWrtrf//w==
X-Received: by 2002:a05:6808:2210:b0:574:93c0:5aea with SMTP id 5614622812f47-5899ebcc51fmr25206044b6e.63.1798833921175;
        Fri, 01 Jan 2027 12:05:21 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58942ed8d15sm24216699b6e.10.2027.01.01.12.05.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:05:20 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 19/21] io_uring/sqpoll: fix unused SQPOLL thread spinning on 32-bit
Date: Fri,  1 Jan 2027 20:04:44 +0000
Message-ID: <20270101200446.2885154-20-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200446.2885154-1-axboe@kernel.dk>
References: <20270101200446.2885154-1-axboe@kernel.dk>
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

From: Ardit Dulemata <a.dulemata@endian.com>

Commit 7608734c1361e30b96e21a0d55cb599f4c7abd6a upstream.

io_sq_thread() starts with timeout = 0 and only sleeps once jiffies is
past it. On 32-bit, jiffies starts 300 seconds before it wraps to 0, so
an unused SQPOLL thread spins until then. Start with jiffies - 1 instead.

Fixes: 7d41e8543d80 ("io_uring: remove indirect ctx into sqo injection")
Cc: stable@vger.kernel.org
Signed-off-by: Ardit Dulemata <a.dulemata@endian.com>
Link: https://patch.msgid.link/20261229-sqpoll-32bit-spin-v2-1-23cecf4eb849@endian.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/sqpoll.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/io_uring/sqpoll.c b/io_uring/sqpoll.c
index 144688e08225..61778ae843ec 100644
--- a/io_uring/sqpoll.c
+++ b/io_uring/sqpoll.c
@@ -304,7 +304,7 @@ static int io_sq_thread(void *data)
 {
 	struct io_sq_data *sqd = data;
 	struct io_ring_ctx *ctx;
-	unsigned long timeout = 0;
+	unsigned long timeout = jiffies - 1;
 	char buf[TASK_COMM_LEN] = {};
 	DEFINE_WAIT(wait);
 
-- 
2.55.0

