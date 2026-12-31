Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798684432;
	b=sgexrAytmXi4CjF+GhqFiG+Ue/0zfruCdxy0hktW/svAe6KManmCVElkrj+cFyVfQwqT
	 zAQZyj356li3upIimFcQ0jR+kFyh+/OL7WBIAd0WiFv/nKvBPUfRJ4DDaB1qZzkqVK8CZ
	 4FpJyrRgdyI5zh9KiCqTCibabSOfkWNKUA4CfRVCvR4XdX+jnjzFJPpUd9i9jekx10kn5
	 SR/5fcZPL/KTayErdtYriVCT3DxSHTHi+Nm89bOZsiisnowibQgO79QXTInuYeyNOxqg+
	 +je1PS1ALWz+4km2mixHa5fwnAUTPxO2w4LHgh49NpDMqVGX7HerGOh6rvlQhjU5X4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798684432;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pjluYBZcqkkHn7q+oF5iQKu8okaxL28PhaY9AYkMoQM=;
	b=a4KughzGTTSm7bx0hrcu1QNl75g7kzw2QjVNWjjrmzFD1o2IvbJmLxWGT7x2EDtk93Wr
	 XzEK78QK/1txMwtySIYa5PofCqMijUOUe9mbCO0uuGqvIiHJFf1CTYkxxJ2ndruPeX5+I
	 YbgdZoChT8Y4Eav5E6wIANT0k36XullOiAKof0jaacWqyWqDB7XgHkYYMDSfF7v3cDjyK
	 PxwzSkiGLGvM8vmEG5iuqKjqo2QqaSfJ/5g+iu6i+XreE5YFhYD6BIPxXLLwXIEfqdOas
	 H4XSeVb8kBEQ37qaOjAHBLyznWjMHjmvYTTvQxiE48QD0wHNsyG1tqtUBYWPJsWNNhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qbur1Rtr;
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90796606A684
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 02:33:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90796606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qbur1Rtr
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-38ab487eddaso2382807eec.1
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 18:33:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798684431; x=1799289231; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pjluYBZcqkkHn7q+oF5iQKu8okaxL28PhaY9AYkMoQM=;
        b=Qbur1Rtrr3d8ulCs2DWJH1CLWnHGbRWHQ3X6I0DK80p2aU1J8hkchrbDc0x0aYlolY
         vE5+h60/dpgFiqvEvegmh9ErHc1gx9mndY4x8CGWesVnn4mwu/cTU0LiIVc9kwsGGmfX
         tLUCTt4xufRBvC0/Q2P68Z+8+YmNvLlsW9uHEygL+mWRJwqOMedBgEWuydAHfVP9A+jr
         xrZgp1oHv5epwxh57LZvGQZB3bTHHHTKf22mpjwaSVO6aZ3Wp29pqZLPbvHNNdGwlQ8d
         TxRStjZyq0cP3zinKRNDPZZQXQyF2ESmi0b1WQH989QwIu+NuTBc/LL11gklMqgQpelL
         HmBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798684431; x=1799289231;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pjluYBZcqkkHn7q+oF5iQKu8okaxL28PhaY9AYkMoQM=;
        b=WI7iE9OARDJd133TuX3jyYw5lcJPN0RFGdGt6AM0jXrSjqLiMfJJeDvXDnAv+os0JF
         GFWawTsaECXtXO3oNmXS6f9qWxvuswshR66gkkhIHtwRNg6h48S1/yNKGa9FQm7Sx0mR
         Jcwf2MQZQp9Jf2w5XqWUGYm1yaWmQnpcIDxDLlgSNh58fADxOg0v/X0sInQbLEUtr8gt
         73vejDMrNXF4pAn/NmPgYGM7amjYTNlnflC9OvEA5BeB9kR4QxiAh7eyMQ8L4hdkSrUu
         fEUYNY4xeKjOseaR3kHIetG84KX3m73EJShLpPbR9bJAVeazBKNwcT2ve7a+zPaKj4ZD
         l7Mg==
X-Forwarded-Encrypted: i=1; AL+hErEEMmt5S0jjwsWk/6H007bpSA4yogzrvIGVnSRg7/qLd0u6agPmJV/RUlwdQnkHVEuO+djk0KM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHofz03NveuCKaRwU11qy6ouv2qR4ftWLkMSPlmxC7jpsrPFA6v
	aVZmqDvoj45R1VMO4KgqPsu6+dnaHwAhslzF5t7jkCR0MnT6KZG7dZIj
X-Gm-Gg: AZFdTZdfdgkzvbPoBOifiIuNm1FXF1pZL9vCIU3AM4zcz8xnkNdYQkWgzXFTOAfcF3C
	tKzc2EzD79U4ys2UWaFWQq6+ffiwW9x3gcmTg++zWdHWPchBcirLCukgfqwp3ANvN4VAMlDPXMp
	ydre8T70QHKM6sjIY75k809q+GATQrfmYUJSfvvPUVTClQ8mB4MJ94VwkklDkl01/pZJ0PY3l3t
	prMse4CgEgvNGf3haBYK7nsPwPNzf+HV/5D9TSS2tJEEBIzOwaliYyLhPSCafeCikAf28K3ssGa
	tYjujJHuWBn3qQGuW9/u0PDKVASnkNvjYccSt0wanFJ10RsbPCZ9PvwBqqCZg2DMeETimMLzYHA
	UGhIHY/tL9xCYMiFVuMAUi79CrvfIDpkNDvDgzvYBaJ9R8ZSuoMJuyC/Km4U0jtAwqI92Cfax4v
	JVRtLjKptMEK7MDNoPTpXCvZHBGJXtyWLWh+ktIUQlD1oxA/kQFdI66ZPZU5PAI7anzaa1w2HTM
	cSv18oFkWY3bhSloKJFlOqsIX5dkNCywg2uFh92DC+7hMALT04UjWkNs8MS7BAPMEfmMI6tksXf
	0I7mSj0+lVys7BNSg6dDm8g4bdmrxYx3BV/V4EJKWe+Cyq3GujYixdQwvr2NqPhaB6IFHRRSx+R
	NGiy7zM96AwAaAKz5xpxC7+8x4sLjHw==
X-Received: by 2002:a05:7300:7486:b0:386:a8de:2bfc with SMTP id 5a478bee46e88-38b182d1fc9mr39547519eec.6.1798684430488;
        Wed, 30 Dec 2026 18:33:50 -0800 (PST)
Received: from localhost.localdomain (c-24-5-74-208.hsd1.ca.comcast.net. [24.5.74.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d4f4535c9sm33087491eec.5.2026.12.30.18.33.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 18:33:50 -0800 (PST)
From: "R. A. Yin" <ryingp@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Hui Peng <benquike@gmail.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	"R. A. Yin" <ryingp@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v2] ppp: pptp: fix out-of-bounds read on short payload_len in pptp_rcv_core()
Date: Wed, 30 Dec 2026 18:31:45 -0800
Message-ID: <20261230-pptp-short-payload-v2-1-ryingp@gmail.com>
X-Mailer: git-send-email 2.46.0.windows.1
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

From: Hui Peng <benquike@gmail.com>

payload_len is the payload size that the sender wrote in the packet.
pptp_rcv_core() pulls headersize + payload_len bytes into the linear
data, and then looks at the payload without checking that it is long
enough:

 - If the sequence number is old, it reads payload[0] to payload[4], to
   let LCP echo packets through.
 - If the packet is accepted, it reads payload[0] and payload[1], and
   removes them if they are the PPP address and control fields.

If payload_len is smaller than that, the bytes were never pulled.  The
code then reads whatever is in the buffer after the linear data.

The second case can also panic.  If the stale bytes look like the address
and control fields, the code calls skb_pull(skb, 2).  The skb->len < 3
check before it does not help: skb->len also counts data in fragments,
while skb_pull() can only remove linear data and otherwise hits the BUG()
in __skb_pull().  This can be triggered from another machine:

  kernel BUG at ./include/linux/skbuff.h:2840!
  RIP: 0010:skb_pull+0x32/0x40
  Call Trace:
   pptp_rcv_core
   __sk_receive_skb
   gre_rcv
   ip_protocol_deliver_rcu

Do the first test only if payload_len is at least 5, and the second only
if it is at least 2.  The bytes are then known to be linear, both for
reading and for skb_pull().  A shorter payload cannot contain what the
tests look for.  Do not drop it, because a single byte can be a valid
frame with a compressed protocol field.

Check payload_len and not skb->len, because only payload_len bytes of the
payload are known to be linear.

The panic was found by an AI code review (Claude), which also prepared
this version of the patch.  It was triggered on an unmodified v7.4
kernel, in User Mode Linux with a tap device and between QEMU machines
(e1000, e1000e, virtio-net and pcnet32; not on real hardware).  With the
patch the reproducers no longer have any effect (checked with the tap
device, e1000 and e1000e), and 24 test packets (IP and LCP, with and
without ack, compressed protocol field, fragments, old sequence numbers)
are delivered to PPP exactly as before.  pptp.c is the same in v7.4 and in
current mainline (f69035c81d74).  The selftests were not run; none of
them covers PPTP.

Fixes: 00959ade36ac ("PPTP: PPP over IPv4 (Point-to-Point Tunneling Protocol)")
Cc: stable@vger.kernel.org
Assisted-by: LLM
Signed-off-by: Hui Peng <benquike@gmail.com>
[R. A. Yin: keep one-byte payloads, rewrite the changelog, test]
Signed-off-by: R. A. Yin <ryingp@gmail.com>
---
v2:
  - do not drop one-byte payloads, a compressed protocol field alone is a
    valid frame (Sashiko review of v1)
  - check payload_len >= 2 at the address/control test instead
  - describe the panic, add Cc: stable
v1: https://lore.kernel.org/netdev/20260919212856.3241262-1-benquike@gmail.com/

Sent with Hui's agreement. Hui is still the author.

I will send the reproducer to the maintainers privately.

 drivers/net/ppp/pptp.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ppp/pptp.c b/drivers/net/ppp/pptp.c
index a797a0606f6b..7aca03ef737a 100644
--- a/drivers/net/ppp/pptp.c
+++ b/drivers/net/ppp/pptp.c
@@ -317,16 +317,19 @@ static int pptp_rcv_core(struct sock *sk, struct sk_buff *skb)
 	payload = skb->data + headersize;
 	/* check for expected sequence number */
 	if (seq < opt->seq_recv + 1 || WRAPPED(opt->seq_recv, seq)) {
-		if ((payload[0] == PPP_ALLSTATIONS) && (payload[1] == PPP_UI) &&
-				(PPP_PROTOCOL(payload) == PPP_LCP) &&
-				((payload[4] == PPP_LCP_ECHOREQ) || (payload[4] == PPP_LCP_ECHOREP)))
+		if (payload_len >= 5 &&
+		    payload[0] == PPP_ALLSTATIONS && payload[1] == PPP_UI &&
+		    PPP_PROTOCOL(payload) == PPP_LCP &&
+		    (payload[4] == PPP_LCP_ECHOREQ ||
+		     payload[4] == PPP_LCP_ECHOREP))
 			goto allow_packet;
 	} else {
 		opt->seq_recv = seq;
 allow_packet:
 		skb_pull(skb, headersize);
 
-		if (payload[0] == PPP_ALLSTATIONS && payload[1] == PPP_UI) {
+		if (payload_len >= 2 &&
+		    payload[0] == PPP_ALLSTATIONS && payload[1] == PPP_UI) {
 			/* chop off address/control */
 			if (skb->len < 3)
 				goto drop;
-- 
2.34.1

