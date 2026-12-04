Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796428615;
	b=ABrQ/9w4uF8MITBYHPA0H1oBOYoc2xon+ifwI6nRGwqWveB0RZHJbp6gZYj9jrP4taU2
	 pRZ6cB+qzJEs+yt02qyLTXIxqJR/8yfKd4ynQ13uvoPjyY5a145aaN11SuG8uWehMpU3u
	 gar8r+fLyS18RceRgQRXMpgUKn3lW6W4Wn23uZiUoaO/nu3ATtJq0kM+/WBPIbUhN5FKH
	 Nwj2YKDkDiobC6ZpNPTZSDMHqIOtixvV7XttOtUvAprhh5Yxff+EuoV1lFkrzp2HN1SC3
	 GY1n44/X7KW87tWsqhR2zF44ZEqaYFB3kB97elBdeyn7aA6JgTusf0hhjv6gj/3o79w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796428615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sa0eWLCUgRB/laHzy537c7gZNelCVbIKlV7ie7XWDtk=;
	b=Il5GhqnHbu/oujigd1zwV+GPcrnh7lb6fP2BHuFWcrGC2jYUP6IeB37CBd3pFjIkGVpE
	 NEiU7YSsFnRAYvwMhpUZxy1CvSBCK9g8sx/887v/eDj0SIaWDOZuS+wY8SIq8nloFprok
	 MQTiKyh5cxZXc7B9jZJHM2fzM27ebEEP+XtPW9vmf5iWVnLkM7gKM2HqKJ+PmNoma4fit
	 20CYsppB9qxEh9sG81u0Tfci/Xov5orPlQkkFp+WezUktmyaVh0seTI1bWBNYcKFT3m/T
	 4CBwmTRQCpPEy3vjL8ZB9zyAFAtGynCAOrt3Udw0sMJuU/ANki6Ly2Knc8kx8l5XR6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=G+a4RHrA;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF6C8606A695
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 23:56:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF6C8606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=G+a4RHrA
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso1686665a91.1
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 15:56:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796428611; x=1797033411; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sa0eWLCUgRB/laHzy537c7gZNelCVbIKlV7ie7XWDtk=;
        b=G+a4RHrARRuv+VTSt+1emdt/94gdyhTUGdhpzTz/SdKBo+lRQzW9TgWjKXI2VIVRey
         ErKlS2ysKK3P2fx9Tfh6dWNc5ouN7mxaBN/dnvGGCC9RIksovfViLPnD0UViF9UqI2b9
         XmNS1t90A9AleNx/q5HiGgbqiJH9sIeADhK+gxphiGwVokyv3aQ6VIRPq2wxPURH9vCO
         35pYsI0WhUuVBqkHiTI/pefyJFBC08ra31JrjX0WOtvF1bNd+qi59G2BeKcCWf5j/1g8
         7Zgaa4Bjayco8/o+orqi0U+nzYPm3g76+bJKdCV7fFhtbZqmuPlIIpd7Y7oUxAQ5VK3n
         9i9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796428611; x=1797033411;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sa0eWLCUgRB/laHzy537c7gZNelCVbIKlV7ie7XWDtk=;
        b=y5klQiK2wYhQ6Ku5S7LNpjwHJCID3M71KK5+NfRJ4O3MWVb5m9GCkzPJTjV0JND7yG
         lrTBLpjwGCbxKGiB0iduZxsohCXdubHh/NPofrqLKUROPoz8qAyPVWhXZ9X46XWNNSLV
         vRGbgAfW/gf0gXStg1j8xxY1RgzXmvDVWp1W5NDeNMb1/XBNxGx1y1bGfxv5c9TNbO2M
         k/ZluJ/WK1MT1KGHh9UaOMP9vwagskjP8Cr9Dg4md7jX7ANLV1AWqb2U2Lp1K8Nhrvzg
         y8ay45Z64gyqVwVG5gmuKNv9aQ+Gu2vdrh6p8oxNz0AszdDIdwAHIsXxTV/6FP9dKaIW
         PvDA==
X-Forwarded-Encrypted: i=1; AL+hErEGy+Sqmv80OkOC8WTButNezQQm/C+jVGRU+WSRLBhyxC0Yu7+40VZDb6/Yj0nMGQmEC5VT2k0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbP1AyeAtgbHRVu6iJp3VeY0MLbuEu/QA2hpu7/3QePxv/0Jty
	na2sXkx0YymWu4cX7Lir0KdD9frVa4yKkV8euYezikrxSsjAepqAxc6zLIQO7szaCj770+DGw24
	wl2BPe42Vt+0PsCl8EWtqYbciUK3MI/QkqMhz
X-Gm-Gg: AZFdTZc64ZuADK6UJJm54SwitCpbxIhaUWT8Z6eGR/QRPydm4UeeQ9VPDu+bD339OPu
	nz6SZmIiBw4y11+rMYUZlP+uHeTU/08VgqB+04y4/ki/WQ3t7B6SuXgex9aAHAIQQLJ0/e3hu7o
	oo+xxbqcGgoBbFY6yN1ux2F0aMZloX8O+jT12MlwT9kJilZ5lqTb8CP4UrsLQM9zTVORefSyEQm
	JQ2/59ItBWfi7sSXz4j5juXRq7QDmmlDpZScYrsTG93LmNixu5MG+a9w6QjmlxkebGqlLCK1jtH
	WHEjoIovZAckDlLSXdVCakgENGEm95UqLHSL1hlubB1+3TukuhRUZySjKpeoCRIaJqcXpjwHNIS
	nYtFryIo7H/ylGRsMSUHe0stvT9QbEspDG5M=
X-Received: by 2002:a17:90b:5848:b0:3b5:dd3e:9299 with SMTP id 98e67ed59e1d1-3b5e06194c4mr2109563a91.10.1796428611108;
        Fri, 04 Dec 2026 15:56:51 -0800 (PST)
Received: from c7-smtp-2026.dev.purestorage.com ([208.88.159.129])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b6168eb918sm176553a91.3.2026.12.04.15.56.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 15:56:51 -0800 (PST)
X-Relaying-Domain: purestorage.com
Received: from dev-rjethwani.dev.purestorage.com (dev-rjethwani.dev.purestorage.com [10.17.2.234])
	by c7-smtp-2026.dev.purestorage.com (Postfix) with ESMTP id 3891F400F2;
	Fri,  4 Dec 2026 16:56:50 -0700 (MST)
Received: by dev-rjethwani.dev.purestorage.com (Postfix, from userid 1557719937)
	id 35BDCDCE140; Fri,  4 Dec 2026 16:56:50 -0700 (MST)
From: Rishikesh Jethwani <rjethwani@purestorage.com>
To: netdev@vger.kernel.org
Cc: Rishikesh Jethwani <rjethwani@purestorage.com>,
	stable@vger.kernel.org,
	John Fastabend <john.fastabend@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sabrina Dubroca <sd@queasysnail.net>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Ilya Lesokhin <ilyal@mellanox.com>,
	Aviad Yehezkel <aviadye@mellanox.com>,
	Boris Pismenny <borisp@mellanox.com>
Subject: [PATCH net v3 3/9] tls: device: don't let the NIC encrypt fallback output again
Date: Fri,  4 Dec 2026 16:53:50 -0700
Message-ID: <20261204235642.36653-4-rjethwani@purestorage.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261204235642.36653-1-rjethwani@purestorage.com>
References: <20261204235642.36653-1-rjethwani@purestorage.com>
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

Software fallback output still belongs to the offloaded socket. A
driver that checks only the socket can therefore encrypt ciphertext
again, exposing plaintext.

Require skb_is_decrypted() in tls_is_skb_tx_device_offloaded().
Fallback output then takes the ordinary TX path, as does data queued
before TLS_TX was enabled. Backport the first three fixes together,
in order.

Found by manual inspection. On two mlx5 hosts with TLS 1.2 AES-GCM-128,
the macvlan reroute test returned a mismatched echo without the fix
and passed with it. The other drivers were checked by inspection only.

Fixes: e8f69799810c ("net/tls: Add generic NIC offload infrastructure")
Cc: stable@vger.kernel.org
Signed-off-by: Rishikesh Jethwani <rjethwani@purestorage.com>
---
 include/net/tls.h | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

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
-- 
2.50.1

