Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798754833;
	b=k6DdvZDJ5OiG0hOxxdqkViR2rS6Ymz27oxPWZXOUF2jmfwez9JMuw5nPTm9nixc/P3yq
	 z35KkXGEkWmGSYPIR1SIw7hkCzDlYP6aAMvnque75AhcHw6qaZMaKrjj4WeT4l/v/CcPM
	 zvcTg/1KX+H6e5LOz2vAq6jP9ObM7O4EPnKpFJwwOZ2GCpmBGJkFznX8az59dGgZZzfxE
	 Gm3Ga4RKhl3biSvVBn8icLDeYTbNsD4YC1JwH1Yy/7E1OBJ7yjJzsFE1aCi3a8R5t1Z9w
	 /PQi4FKCMJ0yGZqAa35kMy9lMeloF5WqIuSoUCwk5xxTk2PW2BPbCfdvhkh/xxd0fhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798754833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qgCDEfR+IVJf4d92Z1dCcpWqtsSCF7M0s7pEu0XehOc=;
	b=CJyG0/VC6fUV7e9c+e4B/MgaPHxEzI6qqeoi7ssjU0zA/xZ79jd4rzkxCp533kHJU+ew
	 IFbEe5CQg28bnmBrmyi1xmK90a0CphElc41i1Wpg85Q9qZDOq86TOdMuv+7Ih0BU+W3+U
	 TNR3W/TrGICkKUxzm9w+Iz7ebFp294fWXd8YYiRIyL2To5SFOIVDW/UffoNx4mrCtTe26
	 LjAzRP46mX3Fbu8aBr75visZfoSYksWJkE1wiX5DxsZKnbkfOuRLlEJQSZqGDgMta9dHR
	 NxGPeN5XvvHZXSxYc6vo4S7bnwTGJn/Ci4CV8sSjmeLL1eqAYlnJafpKaFIzq9lowwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=BFe2r75n;
	arc=none smtp.remote-ip=209.85.215.227
Received: from mail-pg1-f227.google.com (mail-pg1-f227.google.com [209.85.215.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A4FD606A686
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 22:07:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A4FD606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=BFe2r75n
Received: by mail-pg1-f227.google.com with SMTP id 41be03b00d2f7-ce46f965939so1969155a12.2
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 14:07:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798754832; x=1799359632; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qgCDEfR+IVJf4d92Z1dCcpWqtsSCF7M0s7pEu0XehOc=;
        b=BFe2r75nCjVqHGbMQRFh84jHeCEHHW/Hqsiqe6SsCbr5J4jBmmk4OsPuaYcno7cdCs
         Y7RDsBkn79yOfobiPS2cWSaYI81HxzvSqYHGjMivLreEBLt7ey5+hqUo+ezMcd0H5KJo
         7lPUxGqJ5iStTjKD7yeOa5yglvh7AMcsiguBM3Krht7olqX3s3Cj1gCQ0noXip/TrCQN
         N35QkDHiXN3WuKcFlL2OLAsGMfaFJrwjY4CXN0hyyMAMiVl3odebxVFKoJab53DMQrMX
         NS5dEdEDXWvDidf3XQyNYvi0oZzzM+tADcmCxWuDqeE7k0n9KYP2ORvfHqEmEyYSmuLm
         dlAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798754832; x=1799359632;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qgCDEfR+IVJf4d92Z1dCcpWqtsSCF7M0s7pEu0XehOc=;
        b=SexIjZNjxltRhOkRsZgALgIpu4nTyLnMP+l8rRx2hgLy37Cu4iXqXJg977uZFyWWXF
         G8t9kAZ5hhJMzHamaECF4I9FM551KlQcTwdodm1KYOI3svrKmEu8WDATR2Bwi4lEBwB0
         vx/p7CdJUDP40TvLdyPlyBq0IYQQn6jYszBf5nsrHbgzdxQK57jzwl8V7bTiFosUwBaC
         VlInzTI6Uu6W4micwPxdJpPUP8wV4+iI4gaojuYOxRSZaSwcsvnq8ThaCdbFAQZtgmiD
         n7xt+HdqVAiqliJdrrJaryiJoEZ+be3xkIk394/VrmMz2lsHATGlJXExGJP0mJBjxbAV
         2CPg==
X-Forwarded-Encrypted: i=1; AL+hErGOkZlgDl84HzlKDYzu1OhD6yJAxZdf7SKC7Y9ceorQsydc0I98iGo+mnz8azLgT6PnE6WEuLQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGoFRclljOWm9lbWuujokt05iGXHIiAQ8Pmp5SKhiiqlN09Aof+
	Ypiat8oS7/7T3cUwc8IQGoocdbRFGclrcEbCE2g+Q1tQIMTzzGUdI75XySnVlx7C//gOjcBMRT6
	QmZYRY43Sg414JaHXssJLTlMUbcPzAeFPp+mzJ+RjwE/TEgi7q/NF
X-Gm-Gg: AZFdTZdn86o53WPp/hJAYc6NZvK3MZ4Tt5f/Ys2f58CFSf6C/4dwj6Ryv3Gh/laMMf4
	dpLTMAiePKtM8bEB5488s5ldgzdWOGOiR7y6zhUZXcU5eqUNBYsvv16wpwOQDZs6bM62J3jIB49
	mcIVmAnj9yURYX3lPrzeYiZTKfhdGllCm5T+wTEskk6ZR1LiTpaiNl3PdV+K9ycAcJh+wpeQ2sV
	QLlaQAVbe0FwJMCxWKIWT4JY68+na3qsOXk2FGi5eHtiXfNQ70GlUv6fQP50neaD4xUlUsVoM6H
	Dr3ECk/V5XpJvFTpGiGFozirGGPrUa3FJ5UVbzY7PPcmpu0v8nyd4kbke2dbGovorMq8h+R6GBM
	fZkAFR9VsKtnLvs14ieWgPzZxdKtV7A==
X-Received: by 2002:a17:90a:1649:b0:3bc:2517:90e9 with SMTP id 98e67ed59e1d1-3bc25179492mr11254476a91.13.1798754832263;
        Thu, 31 Dec 2026 14:07:12 -0800 (PST)
Received: from c7-smtp-2026.dev.purestorage.com ([2620:125:9017:12:36:3:6:0])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bd280383bfsm419180a91.2.2026.12.31.14.07.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 14:07:12 -0800 (PST)
X-Relaying-Domain: purestorage.com
Received: from dev-rjethwani.dev.purestorage.com (dev-rjethwani.dev.purestorage.com [IPv6:2620:125:9025:23::2ea])
	by c7-smtp-2026.dev.purestorage.com (Postfix) with ESMTP id 67C0840115;
	Thu, 31 Dec 2026 15:07:11 -0700 (MST)
Received: by dev-rjethwani.dev.purestorage.com (Postfix, from userid 1557719937)
	id 6577FDC08EA; Thu, 31 Dec 2026 15:07:11 -0700 (MST)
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
	stable@vger.kernel.org
Subject: [PATCH net v6 02/10] tls: device: keep tls_sw_fallback() from encrypting its own output
Date: Thu, 31 Dec 2026 15:03:39 -0700
Message-ID: <20261231220634.2990932-3-rjethwani@purestorage.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261231220634.2990932-1-rjethwani@purestorage.com>
References: <20261231220634.2990932-1-rjethwani@purestorage.com>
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

After device-down, the bond and its slave can both run fallback on the
same skb. Encrypting twice can expose plaintext. Skip unmarked skbs and
clear skb->decrypted on the ciphertext.

To keep offload plaintext marked, backport "tcp: stop plaintext writers
once TLS device offload owns TX", commit 7a4b2f431908 ("net: don't
fragment decrypted skbs") and commit fc6d80eb5044 ("tcp: prevent
collapsing skbs across boundary in rtx queue") first.

Found by inspection. On two mlx5 hosts (TLS 1.2 AES-GCM-128), a link
flap corrupted the idle echo and caused EBADMSG with data in flight.
Both tests passed with the series.

Fixes: c55dcdd435aa ("net/tls: Fix use-after-free after the TLS device goes down and up")
Cc: <stable@vger.kernel.org> # 6.1.x: 7a4b2f431908: net: don't fragment decrypted skbs
Cc: <stable@vger.kernel.org> # 6.1.x
Signed-off-by: Rishikesh Jethwani <rjethwani@purestorage.com>
---
 net/tls/tls_device_fallback.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/net/tls/tls_device_fallback.c b/net/tls/tls_device_fallback.c
index 49fd9075d235..fcf5c437adbf 100644
--- a/net/tls/tls_device_fallback.c
+++ b/net/tls/tls_device_fallback.c
@@ -194,6 +194,8 @@ static void complete_skb(struct sk_buff *nskb, struct sk_buff *skb, int headln)
 	skb->destructor = NULL;
 	skb->sk = NULL;
 
+	nskb->decrypted = 0;
+
 	update_chksum(nskb, headln);
 
 	/* sock_efree means skb must gone through skb_orphan_partial() */
@@ -373,6 +375,10 @@ static struct sk_buff *tls_sw_fallback(struct sock *sk, struct sk_buff *skb)
 	s32 sync_size = 0;
 	u64 rcd_sn;
 
+	/* Skip pre-offload data and fallback ciphertext. */
+	if (!skb_is_decrypted(skb))
+		return skb;
+
 	/* worst case is:
 	 * MAX_SKB_FRAGS in tls_record_info
 	 * MAX_SKB_FRAGS + 1 in SKB head and frags.
-- 
2.50.1

