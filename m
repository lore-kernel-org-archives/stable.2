Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928531;
	b=AGf0KXRI+LqnvPhcnW7X9Tl510sfJp9ShPYAYDz76Fanc0XN4rrcVcA8BCjw8hnB83dL
	 YVez45CkDxm80q1HiQW+JDd/R0M30dTKI6ht8RKUQm2j0ErAN6l+xRu+bWV8x8860NGWy
	 nYJG8+/0nPApN9vWsSPm81NahyYkPxlJ3D1ebe5IJBzfvyCjbx8avAHZc5Ndg74KtLGZH
	 IWsZ7l9ROFe8fzgaprvIqZd12GGyxC63y0BrzRQBCbIUbd5C7uk7CoxjDLtIh/zDNFA4+
	 cXW2crNEj287fSVaFTwwtoHRd+GzFjs/IIPI5jtiVNDd8W8c1Q69ExXjcQCOuXxlWsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nGGmpOeD6RCeWBwASOGHn0031Di/XGoodae+MpCUJwk=;
	b=GxnxC+QF+rmNcRF3c0xfxpIoO6zs04j/U19ee4TSpUfATkjMQ29E0sD69Y1068qtjnp5
	 ahgbYcExg2V1GGhZ36hGq1SllrhhjLK1RIAoEBKCsR4Opps2MuthMs9ST0oDsM5FJrJTf
	 SSwI1UtsWI/ynWY+nMBFJ0PDByM3gPl/2sgf3BAgjYfqma57Fw50nqpTJUcL1E9Y2WPxQ
	 mjd+HrvjRs+2mRmAypwsrjFwnp8zt8b5gLXUG7B8h/V4e4tT5EjVE2k4bID3DcuePHy5q
	 df0vh0T/fi9CkakP0pw8s8oLrefPj+jqJ8F1caTYwPmEOrnYRpBfW92SmofBvZqdr2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b="d/SUi7R9";
	arc=none smtp.remote-ip=209.85.214.225
Received: from mail-pl1-f225.google.com (mail-pl1-f225.google.com [209.85.214.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25055606A695
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 18:48:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25055606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=d/SUi7R9
Received: by mail-pl1-f225.google.com with SMTP id d9443c01a7336-2f03920c477so195655ad.2
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 10:48:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796928530; x=1797533330; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nGGmpOeD6RCeWBwASOGHn0031Di/XGoodae+MpCUJwk=;
        b=d/SUi7R9z/HBII129YWNjujs5dP4518QYNsDPVQxKVRrT2qqNdH/0/jFPZ0BkBsM8+
         ikRlXAebMlK1eBFMXQ+kqybwZt1zcT4TgxiC68nB3JkW0SXJy8B0nqtamhrLZ2yjSt1P
         Sijt3sMQ/7vz+/qCrjE0k+efwwcQzjaMsx9oBYSUVR37Rds8IY71IlZ9idwciWi431uA
         xWU975g7a2zJTTEY2cr8Ch36uauhy/52DsUx1l6sF4gR02isAfd3IOETr++zKkWSnrie
         ij6qpyCEzu4eVcJcybupU0e1UF6YsxcAjjCoEkyfuQvLk8FHxDfCuV6nrCNcZpKGUl/Y
         SZwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796928530; x=1797533330;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nGGmpOeD6RCeWBwASOGHn0031Di/XGoodae+MpCUJwk=;
        b=N3iLfxmqM1Bc+V1Spo8FZnviHv7fKmNpdB2pwNAO/2qaLGpjqJgEhzytpt0PK8DqD4
         I9K+NNVnOLkNqrrOFB0DcjtWncGatcJ71OOzOVKBw1RVoS1H5OnVr8CvjXmm2J1Pv6dQ
         IMkYTyl4kvu/xSOMOkskJ5pLGTGJrG3WjFas23yeKfv+mfXMcFhFPkXoONsshfJAsD0R
         1oRtRNBGsTY7rX10V74l7HaGNlJQE9E8b7SlzYo1PVW5DtvHVKlUb2nGQqn89OqDY8bw
         yLMYL5xu1hemFl9n4T4ByzaDqq1cnWmxPaUG53BBf8CZ79PGFE297jl3mYJLUdeYRbU4
         2sgA==
X-Forwarded-Encrypted: i=1; AL+hErEgysEswMybZRL3vFptgjZGKOpxqjZP+oKAMseJtPdd0FtZyIggWGXXBaXBaBTdYmk2bP4rwdM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgWu+SxKpf7Kq2P9Mj/7VQ8YR4tO2VY8NYiDkCmGdqLLd7VjY5
	JV/dQ3PQOWZuS7AoaAYWtWBH4FMPA7izPO/dIe8H4M23Qdpz4lqFB9d7gjW+HFwdsaxwr9ZROUW
	L3Wp4Zh3qjXY94wuagVKRFwTCFHGR7lhlSTQ/
X-Gm-Gg: AZFdTZdhYw2kjKax9rOHz79tsieW7031yor0mKJ2RXGZf5L6b7/T9KRy3hgxQwYL8U1
	23PkL/CZ8QqdSwSShoA+7X+nNOQLHBVnZTncySL4tIafJ6OpQfO1sqhljKaJ+7e/+Yt3gnuGuN4
	RecloKMwPyrV7RIGsbhz9HTD6/+0dyahGiSujdUQCZnemCxXKmrs5GPAc0daw4apBY/3aE4rqQy
	qS9yN2boDRKuAYTQYhipOopqRqxS0cDaRkpaSHI5E72IQrpDnYi1XVtbyCQ5Rwx6G39qen880I2
	4iVSjqVzQnWV+QQGQu1fNx/zfvfjPOQ0YUkMaJvkgCPAk6EU5hWhgxM/JAn4xAVH0j261ajTo7P
	Cgfv8rBd4H/9tEgy4tqdZT35c5KJZxYsKPls=
X-Received: by 2002:a17:90b:2e51:b0:3b1:2810:dfd6 with SMTP id 98e67ed59e1d1-3b86f513db2mr7089540a91.64.1796928530344;
        Thu, 10 Dec 2026 10:48:50 -0800 (PST)
Received: from c7-smtp-2026.dev.purestorage.com ([208.88.159.128])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8b926f30bsm34285a91.3.2026.12.10.10.48.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:48:50 -0800 (PST)
X-Relaying-Domain: purestorage.com
Received: from dev-rjethwani.dev.purestorage.com (dev-rjethwani.dev.purestorage.com [IPv6:2620:125:9025:23::2ea])
	by c7-smtp-2026.dev.purestorage.com (Postfix) with ESMTP id 7A7B3400B7;
	Thu, 10 Dec 2026 11:48:49 -0700 (MST)
Received: by dev-rjethwani.dev.purestorage.com (Postfix, from userid 1557719937)
	id 77BC7DCE176; Thu, 10 Dec 2026 11:48:49 -0700 (MST)
From: Rishikesh Jethwani <rjethwani@purestorage.com>
To: netdev@vger.kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>,
	Sabrina Dubroca <sd@queasysnail.net>,
	John Fastabend <john.fastabend@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Willem de Bruijn <willemb@google.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Joe Damato <joe@dama.to>,
	Alice Mikityanska <alice.kernel@fastmail.im>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Rishikesh Jethwani <rjethwani@purestorage.com>,
	stable@vger.kernel.org,
	Aviad Yehezkel <aviadye@mellanox.com>,
	Ilya Lesokhin <ilyal@mellanox.com>,
	Boris Pismenny <borisp@mellanox.com>
Subject: [PATCH net v5 3/8] tls: device: don't let the NIC encrypt fallback output again
Date: Thu, 10 Dec 2026 11:46:52 -0700
Message-ID: <20261210184843.1791918-4-rjethwani@purestorage.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261210184843.1791918-1-rjethwani@purestorage.com>
References: <20261210184843.1791918-1-rjethwani@purestorage.com>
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

Software fallback leaves ciphertext on the offloaded socket. A driver
that checks only the socket can encrypt it again and expose plaintext.

Require skb_is_decrypted() in tls_is_skb_tx_device_offloaded(). This
depends on "tls: device: keep tls_sw_fallback() from encrypting its own
output" clearing the mark on fallback output. Bonding and cxgb4 also
use the helper for queue selection, so pure ACKs, pre-offload data and
fallback output take the normal TX path.

Sashiko raised the upper-device case during review; inspection of the
TX path confirmed it. On two mlx5 hosts (TLS 1.2 AES-GCM-128), the
macvlan reroute corrupted the echo before the fixes and passed with
the series. Other drivers were checked by inspection only.

Fixes: e8f69799810c ("net/tls: Add generic NIC offload infrastructure")
Cc: stable@vger.kernel.org
Signed-off-by: Rishikesh Jethwani <rjethwani@purestorage.com>
---
 Documentation/networking/tls-offload.rst | 4 ++++
 include/net/tls.h                        | 3 ++-
 net/tls/tls_device.c                     | 4 ++--
 3 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/Documentation/networking/tls-offload.rst b/Documentation/networking/tls-offload.rst
index cf0e599c06a1..1c4becb6d3ea 100644
--- a/Documentation/networking/tls-offload.rst
+++ b/Documentation/networking/tls-offload.rst
@@ -138,6 +138,10 @@ through the driver and which belong to the offloaded socket will be after
 the expected sequence number and will have kernel record information.
 In particular, already encrypted data may have been queued to the socket
 before installing the connection state in the kernel.
+Such segments do not have ``skb->decrypted`` set, and
+``tls_is_skb_tx_device_offloaded()`` returns false for them, as it does for
+the output of the software fallback. Drivers must not apply TLS offload to
+them.
 
 RX
 --
diff --git a/include/net/tls.h b/include/net/tls.h
index 0b001b8ab1c3..9998b5582091 100644
--- a/include/net/tls.h
+++ b/include/net/tls.h
@@ -365,7 +365,8 @@ static inline bool tls_is_skb_tx_device_offloaded(const struct sk_buff *skb)
 
 	return sk && sk_fullsock(sk) &&
 	       (smp_load_acquire(&sk->sk_validate_xmit_skb) ==
-	       &tls_validate_xmit_skb);
+	       &tls_validate_xmit_skb) &&
+	       skb_is_decrypted(skb);
 #else
 	return false;
 #endif
diff --git a/net/tls/tls_device.c b/net/tls/tls_device.c
index fa7170cd4fd1..65478b5089cc 100644
--- a/net/tls/tls_device.c
+++ b/net/tls/tls_device.c
@@ -1198,8 +1198,8 @@ int tls_set_device_offload(struct sock *sk)
 	up_read(&device_offload_lock);
 
 	/* following this assignment tls_is_skb_tx_device_offloaded
-	 * will return true and the context might be accessed
-	 * by the netdev's xmit function.
+	 * will return true for skbs marked decrypted, and the context
+	 * might be accessed by the netdev's xmit function.
 	 */
 	smp_store_release(&sk->sk_validate_xmit_skb, tls_validate_xmit_skb);
 	dev_put(netdev);
-- 
2.50.1

