Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811999;
	b=rfdByyuUlRW52KUJSyaVcRrGKiQzYd3JyWtSNvzY7I1gj4jZzZJNLzmRei5VutKTj7VZ
	 1aVqvqVq/OwJiW6xrk7S76+1v4W7YWa1nrtmORW3P68l6XMXCAknk/8g0scwyZFRqbcse
	 Ei0xuQOB+N/eAWGu1vnIdpDcFPnrPWxsHNPQtaC5W6wWcupQr25AoQqDR1QNpflQL976P
	 Um+Uj0Y/Rv6oCKfpvbDSJMEpkYqJO6scVV/tk1V+ZEphyJJ2ZRFhbHIAHlBHY6wISbCi6
	 VciLn5mDVwpqHU0dB5OM81gnVmegPFcKaPx5hp/28qkNP9eaCvdVhMP1jfC26rSLeCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811999;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:Date:Mime-Version:From:To:Cc:
	 Subject:Content-Type:X-MAIL:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-CLEAN:X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=onFSUGI01hZUYl0bbRUnoQsvHo6WUAi/W3oYM5Tr9FM=;
	b=EOdlIrhqT4lmcVyOlUiBYLoGPATqbZFXjfdjJC+znUl/41RXFvKNadrXmW+EfShEOUbE
	 I0cahx7g3WQrjjHTCCcLwIV9H/E25DvyzoirerjOHn5JXcGfkC92BSbzsp4S2f6mPJ8gi
	 yWABHv2P1k/Vh18k3v3yPsBwqk4UUdIWdhJMJs6GnNGpIUI2V3aEAyd/AOI9CJuq22P/z
	 ugqkPK0vMs5uftvzyqCAeXgdzsgZkdO/B0oD0/JdD1heBCQGRAZ07RynoamKRJebp6ARA
	 TuhPZ5AHBp/pcJYYR8T3dTr/DsUB1Q42N2/pKCVIkonu6b/hRHWt3GvUw8Y4g85/bdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=l4FV1Kzb;
	arc=none smtp.remote-ip=160.30.148.35
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF81B606A31D;
	Wed,  9 Dec 2026 10:26:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF81B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=l4FV1Kzb
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jksSl0bJzz8XrrX;
	Wed, 09 Dec 2026 18:26:31 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796811991;
	bh=rzTS5fjqNvuLAmuPAcXnimotHL6LV8GmVj8H9FLnTVQ=;
	h=Date:From:To:Cc:Subject;
	b=l4FV1Kzbk6iIpcdUqY6F/uviEkxsz2+VShTcotpT+APvhzKtMwEdWqtEjo5V1MsMx
	 sVSMeHFq7PgizFAnErg6wNovyIlhTWIN8D/xH9RH2TZIAVX/NlGdAIYUOtIYzFvFkO
	 SF1Rq5mWx7TyzQVVKb5/s5S1qRJxd5l6TQ9NEOeH1KjhS4boVM3cNh5PyfYlNuxxid
	 +ZDqlRuRIFUe7PHg6avNhdKXHJyZCNzcri9XAgVzms7ru42iaq8J8DzNYcRYMjnnLO
	 1vHstcejLTy9Cb1UlxxZsJHy5/LoY3JhZle3xDo+Gsjs39zJu6+cLhWpUwhqaINJly
	 KDnqYguCjhKYQ==
Received: from xaxapp05.zte.com.cn ([10.99.98.109])
	by mse-fl1.zte.com.cn with SMTP id 6B9AQJT6000690;
	Wed, 9 Dec 2026 18:26:19 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp05[null])
	by mapi (Zmail) with MAPI id mid32;
	Wed, 9 Dec 2026 18:26:22 +0800 (CST)
X-Zmail-TransId: 2afc6b192cceacb-9e145
X-Mailer: Zmail v1.0
Message-ID: <20261209182622332_Wn2AQ2xdI76otVWY4ieY@zte.com.cn>
Date: Wed, 9 Dec 2026 18:26:22 +0800 (CST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <kbusch@kernel.org>, <axboe@kernel.dk>, <hch@lst.de>, <sagi@grimberg.me>,
        <linux-nvme@lists.infradead.org>
Cc: <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: =?UTF-8?B?W1BBVENIIDAvMl0gbnZtZXQ6IGhhcmRlbiBwZXJzaXN0ZW50IHJlc2VydmF0aW9uIGNvbW1hbmQgaGFuZGxpbmc=?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl1.zte.com.cn 6B9AQJT6000690
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Wed, 09 Dec 2026 18:26:31 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B192CD7.000/4jksSl0bJzz8XrrX

The nvmet PR command handlers trust the host's Get Log Page NUMD and
Reservation Report NUMD without comparing them with the fixed log page
size or the host buffer.  Two malformed commands can therefore consume
a queued PR notification or trigger a multi-gigabyte allocation.

Patch 1 rejects a short PR log page read before kfifo_get(), so the
entry and lost_count stay intact; the host still sees the same
SGL_INVALID_DATA error.  Patch 2 rejects a reservation report whose
computed size exceeds the host transfer buffer before kzalloc(),
returning INVALID_FIELD/DNR.

Patch 1 carries Fixes: and Cc: stable (the defect exists since v6.13).
Patch 2 is malformed-input hardening: it prevents a 4 GiB allocation
attempt but has no OOB/UAF/crash or demonstrated hang, so it does not
carry Cc: stable.

Testing: both were tested on next-20261130 (253f86660c1f) with
nvme-loop in QEMU/TCG.  For patch 1, two controllers share a
reservation-enabled namespace; a 4-byte PR log page read leaves the
queued RESERVATION_RELEASED entry intact, and the following 64-byte
read returns count=2 type=2 nsid=1 (unpatched: count=0).  For patch 2,
a Reservation Report with NUMD 0x3ffffffe and a 64-byte buffer returns
0x6002 (unpatched: 0x6 plus a 4 GiB allocation warning); the legal
64-byte report still returns 0.  Both patches pass checkpatch --strict
and the combined tree builds with W=1.

Shao Mingyin (2):
  nvmet: reject a short PR log page read without consuming the entry
  nvmet: bound the reservation report to the host transfer length

 drivers/nvme/target/pr.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

---
base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
