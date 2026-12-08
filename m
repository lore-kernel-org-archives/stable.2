Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760476;
	b=Cm9JFGMoBEU7Rj4AulXUpHp2fQIZn8mLBnyEsuM0Q8bk0VOx2CrRoTPm0Wn8k7qKMkNO
	 a9c2XBT+w51+vPNp9XnP5r9mJXY533c9aOpoJlNYnSoQGcduEFNWYaabsIBot/cRCPhhy
	 J3v9AX0fg62yFJo8WQrJLsMALCapGcvBnxPvkQRw8lezNWFxs4pWhzauYSPIVscp/T4SJ
	 mUSEo1JuGb7we9KTd4NW8yDDl89GF/7QYpnpqlwOqaM4lhklhT5ndvfXpM8q1Srl0n/gg
	 fEMev6+rAZ59coJ6DjCIKhDp9JcfiOnYdB908Xubsm3Y85Zhds502h6grqWbVdKQBtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=3OjZKLJjHJWMylv1MTeeAqPrCYwRU77TS8v857l7p9I=;
	b=ac+d9DN1DMBGDEfiU8aoeKkrA53OXFuSKoplPT1n5VmYDec6pEqXoCGl865kaUuIIdlX
	 o0eCFBj/twTjhFhkI+m2kOANO9zW1tXCP4NgIJbbGvF0Jv0aeJ59ZK9LsxTC6uagmd/8/
	 NVwoB6K3ILOnzuxNM5Ojubv1jcBD2yhXZzaN4Dfyq07f+JG8jONzDD9XuhoJ5zyhCa3Te
	 HFjeASz3LlR9ysBcz06S3epG3wyomDkV8tnyqeuQdKXnwY34UDz1l8/oNwHEH82wEuIwl
	 x6sEXta5y2e/u0r7vqYVF5Yw6e3d/F+6k/Ec4/9Te3ZvKyOpY7+aCf0BLU4/ab38aeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--treapking.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZvAPP2CL;
	arc=none smtp.remote-ip=209.85.210.199
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B811606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 20:07:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B811606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--treapking.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZvAPP2CL
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e3cce972adso236130b3a.0
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 12:07:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796760475; x=1797365275; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3OjZKLJjHJWMylv1MTeeAqPrCYwRU77TS8v857l7p9I=;
        b=ZvAPP2CLWNPiQt1QgkPgwsoKb0qjMhXDcqATtepmdxDV27HEbbXdIjFWYwNvD0la3T
         8gE0rrodD5YuZWS+0wBi0Z0xm3HKtDM7ggqcq3zhwLeUm81Y6rkBVK3pPuM0pDSHE8GJ
         HS/nFAe31dPGxwq0LiN8/VVV6ZFzMsXCdzgSiSUprTzrjIi4co/MmNnSRYq+Pv7Yb70N
         c7OSi1Boi0aa74EEyyWFksiKLJqwDKAqWC6pDVoP6L7mYuPA1rLjaYWDZDjgyEqlzjnC
         ZQPq0U33jI3rZQbKeN1W8KU3YMa/8g5kUftP1i2gF7+p8yAUw+9E3pjLVEu/r+wF660m
         N1Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796760475; x=1797365275;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3OjZKLJjHJWMylv1MTeeAqPrCYwRU77TS8v857l7p9I=;
        b=V0piWTNjhV5vnRRHV45TOoDnJFnM9sZyTFvS96Ee6cWkdX2iTCuuWMil+KWl7qQf6P
         QODgnlHFXHGnQDWZDe6kaJnH58jpKXRg4V2FrCBMWW6iBqOndgc6GLvaQvnPv+6BTWNp
         IYlGKO+pdT5Ri2LxgMFfWXpgQSqLdVMRnOhmwr6dKyInKS7Hkd/D58YwPvZV535U4Ql2
         GxWEw6YTd1tQsd3jL1buiUMccMCemOyxzpKZp3P6tvCQENZ8wS4Le6n0bGtc448lz+1U
         bpJBGVvMiPB3QKju11fRAox48qsQv7torLVSKjM9UXXnaNViN8KICmX+q39SmCWwiebg
         1TtA==
X-Gm-Message-State: AB4q+uFIAKv5+K/mMjwio/jO3SK/q2Vw793mKefTrl0hRCcyAVX2iWMu
	Y6t7Lc4NFf8hNV+9h5P5yZqIgN/pl3cYI+XjAnMWwd4KQxT74WQ+RsD262FBrXu7YmuWkAnxo1s
	KLkHnPVjvxforfYoxagK6cx7/8tu57pPhZHfoTP+B4YQPHAbrNG4xyiny8RQOnz90NOyAD9N9qL
	+INb8PdAhGKoLeT/5Y1LX9BgRK+zB+tPr0yBUJdoA9aiWCZaUlcsre
X-Received: from pjoj16.prod.google.com ([2002:a17:90a:9090:b0:3b3:b733:4d9])
 (user=treapking job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:4b90:b0:3b4:d4a3:3a47 with SMTP id 98e67ed59e1d1-3b86f361d79mr740119a91.13.1796760474682;
 Tue, 08 Dec 2026 12:07:54 -0800 (PST)
Date: Tue,  8 Dec 2026 12:07:50 -0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208200752.1471802-1-treapking@google.com>
Subject: [PATCH 6.12.y 0/2] gve: backport fixes to 6.12.y
From: Pin-yen Lin <treapking@google.com>
To: stable@vger.kernel.org
Cc: kuba@kernel.org, hramamurthy@google.com, joshwash@google.com, 
	Pin-yen Lin <treapking@google.com>
Content-Type: text/plain; charset="UTF-8"

This series backports two gve fixes from mainline that did not apply
cleanly to 6.12.y, in mainline order:

  6752dfc316b9 ("gve: Fix backward stats when interface goes down or
  configuration is adjusted")
  b1a53c452457 ("gve: Fix link flap after ethtool ops")

It answers these FAILED notices:

  https://lore.kernel.org/stable/2026112548-flannels-activism-bc1a@gregkh/
  https://lore.kernel.org/stable/2026112553-maggot-unclad-c635@gregkh/

Each patch carries a [ Pin-yen: ... ] note describing how it differs
from the upstream commit.

Tested on GCE c3-standard-8 (gve DQO RDA) and n2-standard-4 (GQI, for
XDP) VMs with KASAN and lockdep, stable 6.12.121 vs. 6.12.121 + this
series: counters no longer go backwards across link down/up, -L, -G and
XDP detach with XDP_TX traffic; no carrier drop after ethtool queue
reconfiguration (0/90 vs 70/90); dmesg clean.

Debarghya Kundu (1):
  gve: Fix backward stats when interface goes down or configuration is
    adjusted

Pin-yen Lin (1):
  gve: Fix link flap after ethtool ops

 drivers/net/ethernet/google/gve/gve.h      |   2 +
 drivers/net/ethernet/google/gve/gve_main.c | 147 ++++++++++++++-------
 2 files changed, 104 insertions(+), 45 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

