Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796555051;
	b=yKPWkyMEIsD5qaxJ8RFVX2NDHXyH41fO7rUO7fu+vEurX1mhNYUtKnuial1Y5+A0vZ8F
	 ZpwMgMJV6YNgQGZRkEDkQBeCREK8i27kU2kdInGIVpHIDa+5epmZudw62/vGKa2r9IUDA
	 erbcVdqZ8Fy03dpaIzr8eUUc0UKpOpAALwNShqCwHNJ+9zLvkIypA4ueg9gwa3nj5zteL
	 U7/7d6IrwfLWQJ8S2SgnB6xQQYOF9vjEGysPW1fCx5vk+qZLIvEzcIcHdvRtj/xAqK1bV
	 JTFTGQMVMqvOaWYxvUj8WmtBqXkYpDEvlIQ6UZp4jcjl2cZlpQExtW2uNU+u/ljs4bw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796555051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=6v0HiJ4qPdRZ8CkMdZDWb1lqkYdQd1XiU5kzLSL7ssM=;
	b=yyiNsaHmwEZx1KtP8GEZgeBGVtcNkiqLj/vCk5vdTQJG89/4T8SCo7DYTzeEbzrmuIRB
	 y13jz8sExuPlgIGVH6N+GVxni4QPPfJ4x+9HpGxVzWkImGFl2UPnHKz8iMaKkcTCgLAlH
	 hWm3VYezMT0oDdKVv4dF9kkWtmzdsfk63cDLfVzQU+TZiQl/ysQ4BcdRPOEuo5SIuJroK
	 rot78MjUd+LFsKsZGBNLTER2ZvrNHvAe7k4vGOJN3gyfUlK5xekuTxrLXMNjiO7VketGO
	 WRZf5mJqs+8yaDoclwK+U4n0j2N7Q/NQCnIJOpsBU/S+dNjr+9GZ1uDijSoe5/7DWlA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xHCKK/wE";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDD9C606A322
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 11:04:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDD9C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xHCKK/wE
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3acef9307c7so20130271fa.2
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 03:04:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796555049; cv=none;
        d=google.com; s=arc-20260327;
        b=c1ugaI92Qd/nlbuyYLLewp/hAgQctG4iTE+5plbEeb7JN7/SSLdGzb4zuRRN1jSShJ
         v9AA9Hlf0JAAktf7+iI8gx3B9RoIJYW1ZAkW01zgYYuvHoj2Zvtq/y0TOYQA0OdPisUU
         bvwjp63pC8rpGMx3iN1u+6DKZdhP9GNfxL56QroDX6seL4KOR/02MoGKIhoFZBqoPDgU
         G9oOGp4QnNUKIG9jrp1JCcY1/Jvlylgx587sAWr1+HTbSSocZ0eWCEMbgdAzZ1NAP0Jk
         BIPCkcDhoXQODgAtI1qD+jAql8a865wZzR0eIzhY4qf1ieSe7QSnEDUpOuzEefV+JSuf
         lAcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=6v0HiJ4qPdRZ8CkMdZDWb1lqkYdQd1XiU5kzLSL7ssM=;
        fh=k6SIF5btVDJd3PwR0SxbSc6MybfYi/rE59KxmKyIguQ=;
        b=jL1i8+ObVuVkXTVRdI9peRzebXbhs3i0aCNfA/AUPU53EwXtV+RpwWAbFbKaxaUmev
         PZGjg7UG/U/nOY8cotTAuH/ehI1vQHEVeVCMM3yxR4DupNvvjDgV3Qo1RX/b7D/sQs77
         pQ7jceB5RRsLOJRfvmqzpwOhLPh780yxhiK1RFkeH5AYxpZM05b5JIiGKLbO3y87I6uE
         ysfvpX0bCa9BDb0pM3rO9ODmUkweLaCjSFYpkUsuEtVOoDhiwt7H2E+blZnlUgllVUC5
         jXZbvD+YoSp/wmBnhTfTadkAwLt64vfcePxlNbXJjvqBmzX11bnmpHMHjtoWKhZwVjCK
         ISnA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796555049; x=1797159849; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6v0HiJ4qPdRZ8CkMdZDWb1lqkYdQd1XiU5kzLSL7ssM=;
        b=xHCKK/wEWoUCQ305Y/gefgdYrV5FjmsA7a9K4bpdD4bKSudviuHUfu+rXIfnKDW6jv
         JNU4eCdkaPfShAGePaxLWp1265oR1cHeR92uSsu3aa6gpJidk7qCdAPq3RX5uHDQCdvJ
         pntYLbHKSMpuzCPkz9kyycjfrHfkxBw6eP5mKn3Dvyy014JrVmv6iQludqoY0IlV6QWJ
         14wNdsnrG5ocREHjMN9Wt8ItCExu2O/bAMyqmNQmjQWY6KW8fRxlELkjF7Jw2PORuArl
         ee8imznO4Vxx2ALIGOBqQIW6hVdyjBKawzK2s5l72kWllr7aL0iN3anwSPzDGErcW+pw
         SeJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796555049; x=1797159849;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6v0HiJ4qPdRZ8CkMdZDWb1lqkYdQd1XiU5kzLSL7ssM=;
        b=2JuEmQC6W/8o9zlVm9mwS/MDb/ojz0WXEDtQBHNGYI7X9rgFbVFFGvGlXAEH4TGNaJ
         yDQt2BdyZzhhnilEzMu9gpkKRLU4mqH9DBmkzu8Caldsqs1GKQxpl7fhyMJhP3GB+Hfh
         Xs0kDuIRN/cyMO8u7LyJtMkPKH5MAUmgLBLA/W3ar36MjLnMHcHKoOqi+tOjHZ60OAuj
         L1L8hrNhjiKPCVaE+PzrqhkzC+GVJIx36epRETt6CTHdkpRYlZ7QpGrRDl1wazsVpcEb
         nGAt0WoY9ohueRt1TECmJ/aF2pGfclxdsNFypgZdtR/tT7yiMaDwGXTz4RGCe7l14Rnw
         WivQ==
X-Forwarded-Encrypted: i=1; AL+hErHdYTk9Gkb9i5jrjbv0UXRFPMiFEhNv70I8VnBO/I3PnjMVaQJlFuxqsi018AftIIa+OKHv6FM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFrVsvnYhpX0KNmy5jwHusSSpw3N38+Ar/eFSLmVLsgRZAkRIDP
	9RrxEBAGQ4ssc0qIjFI0lK8HHUBUBp5es5H/56pa9IPwXkYAqxRRNn0Gi5GiluXDJvUT7SCZc8i
	xgRTYM56xT7SKSwTVvuLSnfyLJ3lK+bs=
X-Gm-Gg: AZFdTZfw0VHV9Tbyq0zkJcm4YPDxAWziu9xJVVVX2Dg3fLhD3J3ZDaMKJy7DgHabtB0
	JRJWQdeACxhSeKZIhxSyKH/d3+pQ2n8QkN5N6P560KBjl1SPPxlmXQmkNL95YIQTITLIwNP2L/D
	JJ062HCsCMJZObOaq/0k6pDGOhFwkkgvdCwJ9MmOngoCL1EALcjdNkipC0I/BoluDTIN3ekUYKK
	AW/tRcz8exx5Yekv1T3Mrtw683LTsTrS51YqSlQeBBEhiWTYltNPIzWYooF6mbUPDuMkLu9iNy8
	MBPNt6OndjnvkX6qFdb8GwG0ZEiwzQEPyr5yXw3kVIC8qb0PY7PtLrP7Z819j/fX2d6d6x4yU31
	K1SeD6ZW090B5CmWCDLqVPGW0dx8m9uh3WH6iKxNLQkZwbii6vSUShl81GTpmC8btQF1mPiBEBs
	NL8DwiniRsDsvelGNX3PH8bCROAqhBzzZPzcMA632LothUSkujMLglxiTSTa9DM9r8m4UvWrRWo
	EVbRB+kTbl27Sz6HtEpCA==
X-Received: by 2002:a05:651c:a142:b0:3af:ef91:e010 with SMTP id
 38308e7fff4ca-3b004444262mr19066601fa.14.1796555048770; Sun, 06 Dec 2026
 03:04:08 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 6 Dec 2026 06:04:06 -0500
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 6 Dec 2026 05:59:43 -0500
In-Reply-To: <179655463739.3307.8964647663655164670@kernel.org>
References: <20261206105211.379-1-luob87709@gmail.com> <179655463739.3307.8964647663655164670@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bin luo <luob87709@gmail.com>
Date: Sun, 6 Dec 2026 06:04:06 -0500
X-Gm-Features: Aa3M54pjCMNW0pFz23kcxaGATOWxYC5rzi5q4ttmmfd2dfqsrD_Kun2097Swk5c
Message-ID: <CALa7h7EQzextfmm9=ja0V6D2g72s0XTfKnovHAu4kdOBaF6Odw@mail.gmail.com>
Subject: Re: [PATCH net v3 0/2] nfc: rawsock: fix teardown races and
 destruct-time deactivation deadlock
To: netdev-bot+sinfo@kernel.org, Bin Luo <luob87709@gmail.com>
Cc: David Heidelberg <david@ixit.cz>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Here is the discovery and reproduction summary for this series:

- Patch 1/2 ("nfc: rawsock: serialize SEND_SHUTDOWN and write queue
  teardown"):
  * Discovery: static analysis and AI-assisted code review.
  * Reproduction: the race window between cancel_work_sync() and
    rawsock_write_queue_purge() was confirmed via ftrace on an
    unmodified kernel; the crash itself was not triggered standalone
    without delay injection.  Regression-tested in QEMU KVM (KASAN,
    LOCKDEP, DEBUG_OBJECTS) with tools/testing/selftests/nci/nci_dev
    (8/8 passed) and 600 virtual_ncidev teardown race iterations.

- Patch 2/2 ("nfc: rawsock: avoid synchronous target deactivation in
  rawsock_destruct()"):
  * Discovery: static analysis and AI-assisted code review.
  * Reproduction: triggered live in QEMU KVM on an unmodified kernel
    using /dev/virtual_nci without delay injection (an AF_NFC
    SOCK_SEQPACKET socket sends one frame and closes concurrently with
    the NCI data response), producing the 30-second ndev->rx_wq stall:

      nci: __nci_request: wait_for_completion_interruptible_timeout failed 0

    Verified fixed in QEMU KVM (KASAN, LOCKDEP, DEBUG_OBJECTS) across
    600 virtual_ncidev teardown race iterations (600/600 deactivations,
    0 timeouts), 35 targeted deferred/synchronous deactivation invariant
    tests, and tools/testing/selftests/nci/nci_dev (8/8 passed).

Best regards,
Bin Luo
