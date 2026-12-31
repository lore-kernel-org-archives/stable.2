Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798721190;
	b=U2HM/MSndREreMzQ8ZXIJcuEoFuZwuK6lZRn9tPXBgfVOlOWuWxQoejQ/N2x0X8joQDu
	 f02hyXoftk7cMT8UcYLh003yQJumptfDbowcEnNfpqxDAYB7N7zjTiigrfACOlmMLHBmG
	 S1Q3mzMCGTKLZ0rice+7ag3Fd3UWVokCSELUWwnBwHW5BygNTQCLgU2TU4Lh9pDZFNxRJ
	 aF94rKK0sooI8sulCEyTcxeveAbZpxvjM/YerS1uvqm5eg1bn1F30TnIJEJBtLkOP1BM4
	 BMNynVu4YJrC1b1BT8bd5zzBF2M+vPcdDzoUROuLDEEJ9h12S/yjGm4fyUTVXJTtv7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798721190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ADzP5nWnQ3Dlr80AcAK9VguaHC7fqdI5PTsyhLYuZUk=;
	b=vUFVBHekt2uAlKxtr9R/L+ewPRG+YzFzwI8pQpCWKVolZpIb77MX2GepFQ7i1sq9jTJW
	 NmqMiiv5tEfhBuBQkSLWIf6U4gs/z8Q3B/kqQQ/lkLnLv7vIBhD7h8VJSsZ92bB76qEt5
	 gAXSToul7tuBLVks7KQ5taC7ClX0vugozd0P5lpAUaLbCt5Sy9WYBjhrvovM4Gp6d5ep7
	 1kKoMD6VP+FSnVUE20YXywrK0QWIcqTfGcJqSMYyWDP7YPDVzBkOpSIIQy8Ts5x0BHAE5
	 RafTAntmR3bj5837XJf4cWhWLQbdFRIYdGLsx05LB53+Wt9uy38BE8adFnNUBdl+7Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NGeyuvEa;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59DF9606A68B
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 12:46:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59DF9606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NGeyuvEa
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6de557d8bbcso4443495a12.2
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 04:46:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721189; x=1799325989; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ADzP5nWnQ3Dlr80AcAK9VguaHC7fqdI5PTsyhLYuZUk=;
        b=NGeyuvEaNA91icFx4KtPSMsf9sJqBNWNxDbKnIs3kX8AZ6w1HV7yoVmgVR78KXRjqL
         /MA5LPebg1twXG0Wk8FeHM20/ECkKRLhVNOVRZJzQ1gV4SGmuvk45iWzl1k7Mbcjr6oB
         IKXY3E5oaTnt265uef35fgZ4W/qs0/496Rfe8X7HGYCceyrdX2CzM+9H6bzNnKbsyTuz
         NiBhTzDxYDxhkcObwbl0lNhumcbMCtUQyqLw45epTuMCOMnEcVD7+A1+SM0MTOkl5BOj
         +wA6JoDewcinb88dEdCYxqbYfHoOkAu7j0S0L9g0rbC4BEBOmtNaGQLfTVC2ZHS2m0fH
         FiHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721189; x=1799325989;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ADzP5nWnQ3Dlr80AcAK9VguaHC7fqdI5PTsyhLYuZUk=;
        b=OrHwNXlh0vHyRS4h1JcSkiqKm7X+gMLWjp59yAwpzUZ9Y6b1QBcHzWpO14EqWSLQHp
         A8aX6gel1SZ5xEhopIYqHjoGkvRXpGDlj1H+IbTSt7+6ZSo+mJj2jzf04TbXOs4TNOzo
         wzQzwp3Tc177qn8+qfKE7y95AbxTlpbCuA6I8L1g6nF6qFcmJA+7aK9UK/6IJHj8xMpR
         AJpC8lC/3zDhaCcazKmKRg18Mf1XFQ7AzSI+SxJvKVj5YV6dB4G2Pf1DnO3jOrx/Czbn
         znokhe7oJySqc6lAd2furheI3x6zfafCYBZUtIQen1jnFHGf3XIPTbVC360HIZ06ft6J
         ry3Q==
X-Forwarded-Encrypted: i=1; AL+hErHnkM2rjBHp6DSPMbSUbTCrKUZvf7DjGz65gAbWxrKgafQxFJ4Kd1R1mQ/8NUXa+y+Ip6d3kww=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBudU88svqdb3IPBEh7RwGa9VniF6/ASBozkTdy2Hvnqt3DUQ/
	abAzTvA0GhckmPLroEkX4/neEmr8W0SXMnXS1DZH3o04H6uF7LL7jAis
X-Gm-Gg: AZFdTZeDI79/K5TLwBOH7FHjPcJ01mXBSWV68rjREwl1mBlwC3UIti7h9yA7MX0KKqc
	+2qxZCyqgplVko/WW/0KMSsY8YVn7Z04XaPp/EPijCvKpTw4OSQl9NpzPnpKuCGNhAeA0uzOelh
	3imnH0O3a5Na0D4f5ipGoyGhlO1LoR8HFJ49Vwoy+YOnGMtlB1stGpQ9HsbMgcZjlshytzL0guw
	bisxy+Nd5pREmPf9hxohTpRqzEpLVKgRXNizWA/lr+wcg57n/aTFiUpEo6S2+1+ycgChBe/TRAy
	fiVvFtJpEucaWIkBVkM56rCBcc+XWiK5780XvWv/2z2FM4ddfMVNMOHFf2AkXw23ZtFtEU6YNyH
	wkd2EhYsx0PZ2eo31h6Y2QafDA7ciXt9JcD8WfxzIboM8ECqTT0QY4qHWZfIogohH22jLzcbzB0
	RcVRl7YK05YDK1NN2Th9DME8FCnFf/OkP65+nHTbGk64cz3eKeMdPrAhoYN1PBthA6qqZrEszCB
	TmzikVxe28QJMI8g45ExTPzBecuDKbmKwdg3fmDhNqIsUj/2N2q6aUbbXoSpoc1sVtUSxCD4Q7A
	D3DaI2H700jdBmZBt+oaMFypJ2jUeHQ7omdHBGwDg5XgGToQe9Np5UHkNhNwWNaDNutINzvpSIe
	yQmdu1/Fo75cXXCuV
X-Received: by 2002:a17:907:2d2a:b0:c55:47e4:686f with SMTP id a640c23a62f3a-c59ea7f87edmr1757327366b.12.1798721188874;
        Thu, 31 Dec 2026 04:46:28 -0800 (PST)
Received: from buildhost.darklands.se ([2001:9b1:ff:d701:51eb:176f:63d9:53f8])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6374basm1076528966b.63.2026.12.31.04.46.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:46:28 -0800 (PST)
From: Magnus Lindholm <linmag7@gmail.com>
To: richard.henderson@linaro.org,
	mattst88@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-alpha@vger.kernel.org,
	linux-hardening@vger.kernel.org
Cc: linmag7@gmail.com,
	kees@kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 6/8] alpha: fix unaligned clears in EV6 __clear_user()
Date: Thu, 31 Dec 2026 13:45:28 +0100
Message-ID: <20261231124614.1639465-7-linmag7@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261231124614.1639465-1-linmag7@gmail.com>
References: <20261231124614.1639465-1-linmag7@gmail.com>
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

When the destination is unaligned, the first masked store clears
the rest of the first quadword. Adding eight to the original
pointer leaves its low bits set. The unaligned quadword stores
ignore those bits, but the final byte stores use them.

For example, clearing eight bytes starting one byte into a quadword
should clear seven bytes in the first quadword and one in the next.
The byte loop skips that last byte and clears the following one
instead. If these stores run into an unmapped page, a read can
return a short count even though the whole buffer is valid.

Reads from /dev/zero reproduced the misplaced clear on an ES40 and
under QEMU. Under QEMU, 516 of 1,600 valid reads near a page
boundary returned short counts before the fix and none afterwards.

Compute the base of the first quadword in $2 in place of the unused
tail count. Advance from that base after preparing the masked
store. Short clears that fit within the first partial quadword
still enter the byte loop with the original pointer.

On both systems a user-space test checked the return value, the
cleared bytes and their surroundings at all 64 offsets within a
cache line. Mismatches fell from 56,280 to zero in 72,768 calls.

OpenAI Codex found the problem and assisted with the patch and
testing.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Magnus Lindholm <linmag7@gmail.com>
---
 arch/alpha/lib/ev6-clear_user.S | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/arch/alpha/lib/ev6-clear_user.S b/arch/alpha/lib/ev6-clear_user.S
index 35f8f8b58055..85a6fe038462 100644
--- a/arch/alpha/lib/ev6-clear_user.S
+++ b/arch/alpha/lib/ev6-clear_user.S
@@ -54,9 +54,7 @@ __clear_user:
 	beq	$0, $zerolength # U  .. .. ..	:  U L U L
 
 	addq	$0, $4, $1	# .. .. .. E	: bias counter
-	and	$1, 7, $2	# .. .. E  ..	: number of misaligned bytes in tail
-# Note - we never actually use $2, so this is a moot computation
-# and we can rewrite this later...
+	bic	$16, 7, $2	# .. .. E  ..	: base of first quadword
 	srl	$1, 3, $1	# .. E  .. ..	: number of quadwords to clear
 	beq	$4, $headalign	# U  .. .. ..	: U L U L
 
@@ -67,7 +65,7 @@ __clear_user:
 	EX( ldq_u $5, 0($16) )	# .. .. .. L	: load dst word to mask back in
 	beq	$1, $onebyte	# .. .. U  ..	: sub-word store?
 	mskql	$5, $16, $5	# .. U  .. ..	: take care of misaligned head
-	addq	$16, 8, $16	# E  .. .. .. 	: L U U L
+	addq	$2, 8, $16	# E  .. .. ..	: next aligned quadword
 
 	EX( stq_u $5, -8($16) )	# .. .. .. L	:
 	subq	$1, 1, $1	# .. .. E  ..	:
@@ -79,7 +77,6 @@ __clear_user:
  * (The .align directive ought to be a moot point)
  * values upon initial entry to the loop
  * $1 is number of quadwords to clear (zero is a valid value)
- * $2 is number of trailing bytes (0..7) ($2 never used...)
  * $16 is known to be aligned 0mod8
  */
 $headalign:
