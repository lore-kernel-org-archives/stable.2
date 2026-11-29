Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795917654;
	b=bf5J2ZdttkgJcSJTNNkMD8p503sloYnOZu5JhDQR61Y2FRaCJvjYR0PFD8qOduh9331v
	 XQmqYS+6XzOIQy2663xE+1retUTzzNHOInesNSFZcmXlRseU9U91fepUZxRujB+RYY8cu
	 Pprs0uSQzVnlZl6KotffoSqFR9BF+0CUmHvVIt4IW0yIdWk+2k20vPDyk2+HipRJ4SdzI
	 /6Ar/iUtYvzODfCMrpS+GFzCAnqWbIlFiDWvjiEYKgbNaXBbw5B6eNDZSOkbVqiFKCvhO
	 tB9Kp2HXw0xL759D4TiLq09OG+Ufbq28V78O9hdm1uVNpUIH57CKQkoUE6eOJGdzeAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795917654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Kr4+CIp0OyMS3P43z0dXIPJU2QAiHr5wTzugTPF8gCI=;
	b=EXga5cQyDUsBB7o84p1xFDhBoHl+VhgsHjYjwVVAI09yNS8PEyrPlgcERkJcguwqWwkD
	 ughYjrdA0zdMsJvR2T8m2xcME6sYbD9BSHkWwztd5uVkwIvUNMgOiopCqRRqbd/3lM6/0
	 /OeqAd8G8YS2aMxEzEpw8wLZR1H4R5utnQaZC+CKxYosjv9cthJRFZcNxaHLlUA4FfZz1
	 MOmWklOlmYXSxygWaJUGy4SfOcr+Gvd3asgmiWHC7Y0VdnNYT3WZZ2DSVtVb3uCquN4Og
	 Ngo3Jw9nN0LqlQ1r5P00V6IPzU5A1ddV4kxlzy2eh3B0lUENMsFXdc0jiUoI+ChGcvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=GXoqln+N;
	arc=none smtp.remote-ip=209.85.219.100
Received: from mail-qv1-f100.google.com (mail-qv1-f100.google.com [209.85.219.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADC06606A33C
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 02:00:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADC06606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=GXoqln+N
Received: by mail-qv1-f100.google.com with SMTP id 6a1803df08f44-920fed989b2so87272276d6.2
        for <stable@vger.kernel.org>; Sat, 28 Nov 2026 18:00:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1795917653; x=1796522453; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kr4+CIp0OyMS3P43z0dXIPJU2QAiHr5wTzugTPF8gCI=;
        b=GXoqln+NmGvnoMiJbSTZ4bK8VeLYfIuZTcFPeIpb27FWRclLb4Q9v/mQ8iyhilmpo9
         Y4nuTiHbULAQp5HQGZ2pU51OCHRTkB8MIMMQm9RgEPy/YAXqihLtnMocRKoDjABDp2gP
         1JsHagsywpLkUYB1Q0RyeLo2+kZJbs043YRLD8+Olh11mP1c5bxSAmvq0OaRJEReVHfj
         xQg5CV7K6uRgqDW1SRbNbaVSdhCq4FstiNF7DKrC7ebTxAwLUTb6XK6PvsScUPDcqjxW
         Zzg2AyE2o0eNwr/RJtUNvWyhdprmLXh81HxKIOxBmN0C40UvnmNjwUy5nTlMMKGxYeBz
         3GGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795917653; x=1796522453;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kr4+CIp0OyMS3P43z0dXIPJU2QAiHr5wTzugTPF8gCI=;
        b=IrvqlBaio8AGqqEneWbqhTQz5JbsulzfsiszrEo+PHHNWrShKqTvwIkC70kXB8WrFc
         uz0rYK3+okGx8zvPGY1MUYdI9AM6/z8CYB09i3xUHxJm8ufEJjWh3ip9+KCXD+BTQ+rm
         0CpT4IwGfLpcHQ9q4OySPvAgGjkejh8Gtnv2sMGRWhhbiWWHXyVrjX/YkvbgXo87St8L
         y5p/G8whFNIi4TZbBsKEHusNxxBVvDYf8ezRToj9l7l/FlQUUajHqpScAr0TwFfxcrtm
         n6FysVR/4mXDRYGRzS+b7hXP2IDVtITcoIb56sPeIdN2sYNCUqeq6dC5QLvJss/NtIdt
         sRPw==
X-Forwarded-Encrypted: i=1; AL+hErHpv2kLEZJDVdJ7bKRAn7KJ3oEn2N76nCIb6ZomTSUsrV+Nm1uOQALN70HNajCZ1KxqgE8uNHk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+hUF4I7ZAwyqEVI38HcZrllj7koQlWhYL0U1QwdhMo8rYc5rgM
	87CJqDTjjv8s7u4L9DON94liT490FLPRbk08c/lvCTsF+zgvDhMAtWVNZaCpT/qM3MtZhQhtuG3
	ozktP2CkJwmaJESojjolP4+bVpxciAakM9+rjlMcjsJ1A7AEG6yzY
X-Gm-Gg: AZFdTZdQpwrh4zkbK99jmHvt5MXYoGCqzziUDGe+3pMbCQU3kNWPFMXA1+BniKWnyuP
	54L3kX2KTzGniHuW7f6wkmgUcqn0aJuZim4H/HkJbZ0ZXFoFXQMiv3OcJae6V5yTP4vJk7moQMj
	C8d4GrvZeK/NROKULkzVT35fv1RlwZ1GW5xabZsQFC7nk1VjL8Frm0bh6A3qvbHZSLTBIZqNqB1
	XJxXhbn7AMmE1IidcEIrnyqHAqgCSTWIXKQCrXarx2hgPvww+AcgJ6ddg4q8hE1pQkkfFTQ0p2z
	mJ0xNZ+cwp9f4X/ansEVdKrpbcBABU/PxSTo+qum7TiZPcFrlYLmoHndU/iBqXqyk/yHptQxFIN
	6UtnwtxawVs3Fq/Ue8TKA0Z3GTpQ=
X-Received: by 2002:a05:620a:2728:b0:93e:fc4e:c490 with SMTP id af79cd13be357-949ba9c721emr5335840485a.15.1795917652572;
        Sat, 28 Nov 2026 18:00:52 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id af79cd13be357-949bb3de1c9sm246959985a.17.2026.11.28.18.00.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 28 Nov 2026 18:00:52 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Christian Hopps <chopps@labn.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Andrii Tereshchenko <opensource@andrii.net>,
	stable@vger.kernel.org
Subject: [PATCH ipsec 1/2] xfrm: iptfs: charge shared fragments to the inner packet's truesize
Date: Sat, 28 Nov 2026 19:00:43 -0700
Message-ID: <18d5643f-80ac-426d-9c41-9c23de7ef087@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <11df3eb5-b410-41bb-9198-b6c64654d029@mid.andrii.net>
References: <11df3eb5-b410-41bb-9198-b6c64654d029@mid.andrii.net>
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

iptfs_skb_add_frags() gives an inner packet references to page fragments
of the outer packet and adds their length to its len and data_len, but
not to its truesize. Socket receive queues and IP fragment queues then
take these packets at a fraction of the memory they pin, and reassembling
inner IP fragments trips the truesize check in skb_try_coalesce(). Any
host whose large packets cross the tunnel can trigger it, on a receiver
whose NIC driver builds skbs with page fragments:

  WARNING: net/core/skbuff.c:6355 at skb_try_coalesce+0x4bd/0x4d0
   inet_frag_reasm_finish+0x12e/0x2e0
   ipv6_frag_rcv+0x9b1/0xda0

With panic_on_warn that brings the receiver down. Charge each shared
fragment the bytes it references, as skb_segment() does for the
fragments it shares; their real truesize is not known here.

Made with an AI coding assistant, reviewed by the submitter.

Fixes: 5f2b6a909574 ("xfrm: iptfs: add skb-fragment sharing code")
Cc: stable@vger.kernel.org
Signed-off-by: Andrii Tereshchenko <opensource@andrii.net>
---
Tested in KVM guests with 2/2 on ipsec master: without this patch it
trips the warning and finds a socket charged 1.9 MB for 2.9 MB of
queued datagrams; with it and panic_on_warn=1 it passes, two boots
each way, with lockdep, KASAN and UBSAN clean and xfrm_policy.sh /
xfrm_state.sh passing. Under KCSAN-strict it reports nothing beyond
the unpatched baseline (tick_nohz boot noise; nothing in xfrm). The
proposed IP-TFS KUnit tests cover this too (iptfs_add_frags_test and
two more).

Found by an AI code review agent. Validated with the 2/2 selftest on
ipsec master, no kernel change or fault injection. Tested against
that selftest.

 net/xfrm/xfrm_iptfs.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/xfrm/xfrm_iptfs.c b/net/xfrm/xfrm_iptfs.c
index 0313a43aa8a97..0b9642208c71f 100644
--- a/net/xfrm/xfrm_iptfs.c
+++ b/net/xfrm/xfrm_iptfs.c
@@ -460,6 +460,12 @@ static bool iptfs_skb_can_add_frags(const struct sk_buff *skb,
  * that the destination @skb is compatible with the walk and has space in the
  * array for the to be added frag references.
  *
+ * The truesize of the source fragments is not known here, so @skb is charged
+ * for the bytes it references, as skb_segment() does for the fragments it
+ * shares. The source keeps its truesize: from here on it never enters
+ * socket, fragment or qdisc memory accounting, so the bytes are charged
+ * once.
+ *
  * Return: The number of bytes not added to @skb b/c we reached the end of the
  * walk before adding all of @len.
  */
@@ -495,12 +499,14 @@ static int iptfs_skb_add_frags(struct sk_buff *skb,
 			tofrag->len = len;
 			skb->len += len;
 			skb->data_len += len;
+			skb->truesize += len;
 			return 0;
 		}
 		/* advance to next source fragment */
 		len -= fraglen;			/* careful, use dst bv_len */
 		skb->len += fraglen;		/* careful, "   "    "     */
 		skb->data_len += fraglen;	/* careful, "   "    "     */
+		skb->truesize += fraglen;	/* careful, "   "    "     */
 		walk->past += frag->len;	/* careful, use src bv_len */
 		walk->fragi++;
 	}
-- 
2.53.0

