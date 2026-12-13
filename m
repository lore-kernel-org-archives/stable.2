Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196301;
	b=Kc9l04waEZrG/R0NgKP4v55LsARwcoI11Ufxd4xigsZVHmvg1Rx9leMopUCEtrNUWWfv
	 mzPtEmprmQALtkeCaLQc+Fvl87vcCdEgHpTLKqeD9Tm/VzmdA8TK8PYAvoyCYY5vQzDYG
	 9Ixz9+IzFgxK3IXETbb1SBjDnACewgImNpa8Biavyri6fbm19GFogPq0e1C9GThK3gyuJ
	 Xk/R2DYpdyv2YshfxSK9nBeHfM8jT5csUn5mjWXMkvnSWrC/zU1dQUbYYyZ8Fw5hjWFXr
	 fsHmCMxlL+teyiEtrP0EiO+3iMZcouR0FcH+IR93OpuulfeEsUJWLtuvsu1iIiwC5kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XyKLnvCEW96h3gZ3CrAV22si5vut0OEKcr9MPLN58GA=;
	b=MKjIaWaNvvzLS8aPQ1EJSgqBjrk/9zKxlxWmSHeWdKACx/CodEo4LOd5XCf99FhggdZk
	 dY3PwEIVV0QPfSVLUkunaNdzDVF8P3Xz1xdSOR1FiDYOG/CGpOMEqULmmv03WFRw3ktD+
	 I+NXv5LNvcxvIc9grZGFvj4/PnAG8vkPYKZZPDDMUqmhmv4KxI6kRmR+iJ4OMbvC1m5Je
	 S43kW2f0iMJqmAXXtrsrA+ucFes0iWmf7YCxwvARj5u3pjA0ZlB8+/5aOGd62+8c/ZoNN
	 xt7dNb+1douGY2xJf3Yqim86deMIZWlKmGPwr+XwQfkTj6sDgRTAAuaHA8wvwR0P38Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=il4KiKvs;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B46B606A68D
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 21:11:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B46B606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=il4KiKvs
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386ab9ab619so4397409eec.1
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 13:11:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797196300; x=1797801100; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XyKLnvCEW96h3gZ3CrAV22si5vut0OEKcr9MPLN58GA=;
        b=il4KiKvsazOhrqA+NKMNR5lOurU1a6AWgZbZbksd/RPtMX8W+2cXwOPMt4n7OFrsZW
         xx7H2zQVdY84NUlwfMxd4Xp3ArFghqkyXzKtW8njR2Pv6L0g4D5Tmr8eSgq2jaOHnXrR
         depTbtXEY0JY9CKTsMcc7oZfdsiSGC+xvUvXmt+0eSzGcplbO0szzHpjZ9HGomWC2YX3
         J6owRDx/2mS+ikQrZYzd/isMWPPD7Y5G5Ph5QxOpJiOuj4y833VVuNY/ToxkElSQfxis
         t2F+vQ1MQiNk1YEtdDkvOi32kg+4/b92sGI4Ic+9LwWJddz5YiFAkJ1IxDlMWixB7cLu
         n5Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797196300; x=1797801100;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XyKLnvCEW96h3gZ3CrAV22si5vut0OEKcr9MPLN58GA=;
        b=fez+0ip7zx2U5MB53fz/SPPQhnvuCma3eRWYX4qDtDpKzmoo10cdt9ejmSTpgzPrJ/
         ma/AaY4SnF5Wrvw0N5JdFY3cq2Y8ciUslinUMi4xIXwQeSYdq0PRUh5xOGWkDPWo7tsu
         JeehaZdYHFycsQiwhNTTXnyBIdofcI6iZk2Pycg/5Veb+OqlsstO1xelt6ykysbDlnys
         jFG4M6RUHpOBMQ849byIUCqnPTm2NTCvYixB/oa2f+fUfP6AbQmFKBxGW9kk1M9cIA/s
         znba246R40/3GQIIyZRiWlIalTD5MeeKYJhyMpWjES2dZ/1+9IudWMS0Evai93l1Fr/t
         bMmA==
X-Forwarded-Encrypted: i=1; AL+hErF8gHuIZ+qzTuamDfc5nXPBYuwaxB/PetztHcwJhm0rqwd3dddNGgdECYiEPttANTOxkMKfd1o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmzAVJmnmEL4to5q71nondmj35daXtWrNjOOU17d7MxtGsHwRK
	SdIdMKQJALn1gwpfUp4bXUbuyl5Zo/V0A+/K8TxOcBep+A/yeVIKSML5
X-Gm-Gg: AZFdTZeAoFT2IDvCWpxNkuOBnBc5nlegK4+jZaPWpN+kbsEgl/JtCUCl4QzFlPZPG3c
	Uu2oDBLQEdqRv8PzzLE2rIdWPB3jxjiCJeSg2HxsTUZdh9/cwQNfXuqyFf2tg+4o3kOE6q37+eh
	mhJBRZH+066ufKtrkML4blqT8fGJwWF+6RzVseT4QjDbqmZkMAQvhi9Ro3XIPRBYFLYyJDyf7jF
	7OgqnA+NOd4odxPgeml3E7n6K0reIXS4wvyt7V9rfmNGqTM6VdMPm4Yk9oXjwfN7Zvw0hfn/836
	eLpYce1ZrEXtovcdahCf9ctNE3CXzJ51R7wIezJldGs77J1oAXTcXLJX4lM9IRnkf5ENr6/IWTU
	b/YqqhmiD4bqqJEMLmMv9TAy4GyJULboRL0d4UHgunOOHm1JK3q1znE7mLQLLlfdtzc+IwyXdyn
	Eo3fkRvbv4lEa9YZ9V9kYAz2HafQxH6g2uQT8LitPvm9JnmgWNHfLHSspa804YWOBC+qFevJ/DI
	lPFKHJjdfk9dZ713QBVXawmn7MpqnJa63mBdqx0BayLoFmkNQ39qkJD4ILujn0Z1MSUg6rY05Tv
	yDc5135qy6m5ij4uOBLvbJtvF1uvs+o/BtpE9urVqU0WLraZzJ5If/QIbpJSiZl4TwK/UZldVkv
	7SqhRXJg0qrYykGQwDzbXIM7TjvFnJVh3ybSEEV7AGN9nFYVZ685FFa91
X-Received: by 2002:a05:7300:1486:b0:384:6487:b155 with SMTP id 5a478bee46e88-389f63ca50cmr6650518eec.29.1797196300263;
        Sun, 13 Dec 2026 13:11:40 -0800 (PST)
Received: from server1868-4.tail96fc24.ts.net ([199.188.91.198])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7288d2bsm23146750eec.3.2026.12.13.13.11.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:11:39 -0800 (PST)
From: Austin Schuh <austin.linux@gmail.com>
To: Xin Long <lucien.xin@gmail.com>,
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Austin Schuh <austin.linux@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net 4/9] sctp: deliver the lobby first when partial delivery ends
Date: Sun, 13 Dec 2026 13:11:16 -0800
Message-ID: <20261213211121.1036527-5-austin.linux@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261213211121.1036527-1-austin.linux@gmail.com>
References: <20261213211121.1036527-1-austin.linux@gmail.com>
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

Messages on a stream with no partial delivery wait in the lobby during
partial delivery, after they've gone through ordering.  Complete messages
wait in the reassembly queue until it ends.

When it ends, sctp_ulpq_clear_pd() drains the reassembly queue before it
empties the lobby.  At that point ulpq->pd_mode is clear and sp->pd_mode
is not, so with fragment interleave on, sctp_ulpq_tail_event() puts the
drained messages directly on the receive queue.  They overtake the lobby:
later SSNs get delivered before earlier ones on the same stream, which
RFC 9260, Section 6.6 forbids.

Move the association's messages out of the lobby first: they all arrived
before what the drain delivers.  sp->pd_mode stays set for the drain as
before, so that it only starts partial delivery again if fragment
interleave allows that, and with it off, the drained messages still go
through the lobby.

Found with a stress test program we wrote while working on our userspace
SCTP message bridge application.  It sends large ordered messages over a
link with loss and reordering added by netem to a receiver with
SCTP_PARTIAL_DELIVERY_POINT set.  On an ARM64 board running 6.18.39-rt,
with SCTP unmodified, it reported messages delivered out of order on
ordered streams.  Some of that was the partial delivery start fixed
later in this series, but one stress case only stopped misordering with
this patch; a stock 6.12.121 kernel misorders 4 messages in each pass of
it.

The pd_lobby_first case of sctp_inject.sh, added later in this series,
reproduces this on net/main.  It fails without this patch and passes
with it.

Fixes: ef5d4cf2f9aa ("[SCTP]: Flush fragment queue when exiting partial delivery.")
Cc: stable@vger.kernel.org
Signed-off-by: Austin Schuh <austin.linux@gmail.com>
---
 net/sctp/ulpqueue.c | 48 ++++++++++++++++++++++++++++++++-------------
 1 file changed, 34 insertions(+), 14 deletions(-)

diff --git a/net/sctp/ulpqueue.c b/net/sctp/ulpqueue.c
index b3f9bf3d4c02..96ac3490065e 100644
--- a/net/sctp/ulpqueue.c
+++ b/net/sctp/ulpqueue.c
@@ -119,6 +119,28 @@ int sctp_ulpq_tail_data(struct sctp_ulpq *ulpq, struct sctp_chunk *chunk,
 }
 
 /* Add a new event for propagation to the ULP.  */
+/* Move @asoc's messages from the partial delivery lobby to the receive
+ * queue.  Returns whether there were any.
+ */
+static int sctp_pd_lobby_flush(struct sock *sk,
+			       struct sctp_association *asoc)
+{
+	struct sctp_sock *sp = sctp_sk(sk);
+	struct sctp_ulpevent *event;
+	struct sk_buff *skb, *tmp;
+	int ret = 0;
+
+	sctp_skb_for_each(skb, &sp->pd_lobby, tmp) {
+		event = sctp_skb2event(skb);
+		if (event->asoc == asoc) {
+			__skb_unlink(skb, &sp->pd_lobby);
+			__skb_queue_tail(&sk->sk_receive_queue, skb);
+			ret = 1;
+		}
+	}
+	return ret;
+}
+
 /* Clear the partial delivery mode for this socket.   Note: This
  * assumes that no association is currently in partial delivery mode.
  */
@@ -141,19 +163,8 @@ int sctp_clear_pd(struct sock *sk, struct sctp_association *asoc)
 		 * associations that is exiting PD (all of its notifications
 		 * are posted here).
 		 */
-		if (!skb_queue_empty(&sp->pd_lobby) && asoc) {
-			struct sk_buff *skb, *tmp;
-			struct sctp_ulpevent *event;
-
-			sctp_skb_for_each(skb, &sp->pd_lobby, tmp) {
-				event = sctp_skb2event(skb);
-				if (event->asoc == asoc) {
-					__skb_unlink(skb, &sp->pd_lobby);
-					__skb_queue_tail(&sk->sk_receive_queue,
-							 skb);
-				}
-			}
-		}
+		if (asoc)
+			sctp_pd_lobby_flush(sk, asoc);
 	}
 
 	return 0;
@@ -171,9 +182,18 @@ static void sctp_ulpq_set_pd(struct sctp_ulpq *ulpq)
 /* Clear the pd_mode and restart any pending messages waiting for delivery. */
 static int sctp_ulpq_clear_pd(struct sctp_ulpq *ulpq)
 {
+	struct sctp_association *asoc = ulpq->asoc;
+	struct sock *sk = asoc->base.sk;
+	int ret;
+
 	ulpq->pd_mode = 0;
+
+	/* The lobby is already ordered and goes ahead of what the drain
+	 * delivers, which with fragment interleave on bypasses it.
+	 */
+	ret = sctp_pd_lobby_flush(sk, asoc);
 	sctp_ulpq_reasm_drain(ulpq);
-	return sctp_clear_pd(ulpq->asoc->base.sk, ulpq->asoc);
+	return sctp_clear_pd(sk, asoc) | ret;
 }
 
 int sctp_ulpq_tail_event(struct sctp_ulpq *ulpq, struct sk_buff_head *skb_list)
-- 
2.47.3

