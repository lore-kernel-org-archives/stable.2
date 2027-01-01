Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798825618;
	b=xOU35aEwgoGKjYG8BiF79S1omCHAgX1oiFSRJkGzcNY8wfPwjkpG3lJ/VMxK5vX51i3c
	 UGE/vNTpBcSwPBabsuVV/7gk7v3E4v5ixbD9TZKS7k3JMhxppSCX6KnTb7KAu9NTN0/U0
	 VtkBCyqxzlWbl5wADKW4YWDNU3XxY+nRrjNOVZYxOqAve2wifyQClIO8LZi1SVxTWrDJW
	 905HMReCG0yzCO/gIjoAQM182ryeJhsUBedHhYPbRF3BNlJK6pZRX9/S2hVvU8fboaFzp
	 Jpwk/VHSy+fttJ/Qa7JA0sI2yviCuAnlefmB2+DpAP6pw3HTHHaIjQ3TRPW8cV6wdGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798825618;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=7sBdL+S2JXmGbpUTDW1tBp15+RNx5EhqITcxN6mSStQ=;
	b=bDDrewuEcca+QRwqIpImmdcUgj0Jcfjq+o966lxPiQGzzjgU5cP1vQkBXf8sARivjFz9
	 xA0htHTVLMWMJoSeCAFLV+oHHLMMg+jzRoAstEwl00SrfSInwIgfjyaFr7ciKeOP/pRMu
	 9/eHX6XpCNkmhORFkrV1RY4hb0yTE56oeKDz96+seV1jLiGbkrwKLZlXVd0tlP4Cy2jTP
	 1xL+fT7JJnypR80mk93jui/c34Z1SDeTgUE0EN+D0A3EAQ+yXZPfLz6D+4CngU2/lig2J
	 ANq2bm0KeycF8O1JdJkPycstWrIe9eIzoJqOcgUEXJYbdb999Xc6AZdBC2V1XseAQnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=invisiblethingslab.com;
	spf=pass smtp.mailfrom=invisiblethingslab.com;
	dkim=pass header.d=invisiblethingslab.com header.i=@invisiblethingslab.com header.a=rsa-sha256 header.s=fm1 header.b=rbhk20Am;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="BmH/ehdv";
	arc=none smtp.remote-ip=103.168.172.158
Received: from fhigh-a7-smtp.messagingengine.com (fhigh-a7-smtp.messagingengine.com [103.168.172.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ABBE606A693
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 17:46:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3ABBE606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=invisiblethingslab.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=invisiblethingslab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=invisiblethingslab.com header.i=@invisiblethingslab.com header.a=rsa-sha256 header.s=fm1 header.b=rbhk20Am;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=BmH/ehdv
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 8354014001EB
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 12:46:55 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Fri, 01 Jan 2027 12:46:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	invisiblethingslab.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to; s=fm1; t=1798825615; x=1798912015; bh=7sBdL+S2JXmGbpUTDW1tB
	p15+RNx5EhqITcxN6mSStQ=; b=rbhk20Amzx4NM3VXuuyeP3JXRiuXHh6IoXk7W
	G6NhMgK2agP8dTv8Hrr2IvKEanjTq9ExWES2rDv1k8DchCj5RqBiPsyJFdO0ivjd
	s82PaSKIommFsPLMYG/w58roJxijiIiLF8nDyyKdOU8+s+KrMt5IASX7V/Bjm8cs
	/LwvcjL0j69VUYhGL9rhbVCAds85DrlpNyFYfy+nVDH5IGE2TAKg2BXv89UgrRRA
	l9WixpRk2C+v+7NESoOEW8Do9rtCZTFyuxkrF5GEPppAdSJiPV4aiPYm429DS6TL
	ljoUeXgb3uDcI1sSjQtsUJ31smXAiFGHHDW5OyK6brCORzPhw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798825615; x=1798912015; bh=7
	sBdL+S2JXmGbpUTDW1tBp15+RNx5EhqITcxN6mSStQ=; b=BmH/ehdvgDuQ7xmmk
	MfBtV8Xul08t/PVEUQ7wT/3/j5VBIXNwp+PS3Oy81mdv+Kp3Y3YeFDhbVDa2NYF4
	JVtKgM5r/JtiPQ//x+CH9oohP/Ev7s7rCq/gVdcPpuUSpb3I2AXrSPsBQolbeZmQ
	6OL07juAEAPci2o+RS20BER+JtWeHq/rIcBwUZUhgrATy+DfopEIZ+280PMX31CP
	2aYv9GGQvMHLCTJfgF/XLwuJNbKv9O7kyaRIGfy00jQ1Q6ToJF2QYDF/cOKcD1/H
	74de/9l9kTuvL9xawWgzqWxfxPmw2wUpnyLNlRnpFeWvEv9oezDbcrnFCTZ2RIAF
	sB9zg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=invisiblethingslab.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798825615; d=invisiblethingslab.com;
	mf=PHZhbEBpbnZpc2libGV0aGluZ3NsYWIuY29tPg==;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:mS57Cy4ZDfq0PP2GRAmmspxxMofo6XL3pJ1IS4DYsgGXLXz
	spH+BjhMz93+5hfS2by1OneQTqJsmRPk/TgKL0heUcKOYM+eqJjEiAofTntbUqLd
	PziZb5taVrq5tU3FyU5HCWkINN8JUWrO+Bx9K8TqvIWRsWrn/ButyyzJi7LrbMzc
	AxIjSO/6/bqtGpGEfBf6hxwp40VvvYLvHaXGS4MdU4Y4SDyq7Uc9Y2N+aoEzYZnP
	32iT6Rfogd1WKYJAunTWY/W91jvFMW92Fj/WaFAp37xpFsN6dkJjldOztcZEq51f
	XvxeqSuFpK/wOrRa6Ao4YSL206/0VbvDaHseG1A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:UJ4OgSQeH90EXZmnKqP1nJ6m/WW+Db1CQyXBkKlOVaw=:ll1qmWIQwoJyv86++n9BBqb6cgUXIanPFdVju91ppt8=;
X-ME-Sender: <xms:j-Y3aydY4wrBMxZnmximDdpwLF1-QrSrrdMh7ASX7XQVxhnWGkFEfg>
    <xme:j-Y3a5t14XNvdWHLYJxxwEoKr1pIzxfuO7muezM5rTpv_mwQPiipWgxXGMza1Eye1
    zq8Tsq4F4uYBzhebluMVZWQXgi16Y9IVySPwfafi6_vWmYznA>
X-ME-Received: <xmr:j-Y3a2JIUlmX2e69tWU64n_PS4ASK90XRRS_vt0MXIpOLOjNm-FIV8nPiUaqBfyT9lv6_ECT89QasrENT1uctVFBWA4JtA>
X-ME-Proxy-Cause: dmFkZTGD24/jYJ3DGBRGSJTwaMbk+uoSjabn+F/OZxaTFQtIqvu/UOxLC2mKFJwRSR1WB7
    kJ83bTBsKJ1u1xjtWzehKrQ/DKxZoHxG9ccBXqSWM6B9/BJ+6brylDUO7xIY6ASCQ7PLrw
    9zib6egeUNf43xMlUo8IQGYHpAZlEJi4XfUWNp9Iqnr3te+H6zZakOWoWOtuYgaE+riNbM
    SqYW3Wl8dwDEAAVx7dEQwW5Y6/16YVsWBIDThP9aoJ3XpmRXXCUljZduLx2gBcuQrKvxhl
    l0BrdcQQjZDvpMKR155I/r5/m3hzYp7BBu+sLiXuWOdrjj+Qciiy0o69d1mQTzGZtWuibt
    jJvANxSYnVybHI6qz4VgJX+5FHf8kIyMy2l+jLHuKPbgnmwvHCcEITboUiWHFC7yAaawc0
    J1PA2g/btE5wrvmNV5XJjVtKep2X+ias7+RE3oIEIO78tsNfJpNA5yFt9kn4dfpkeK4DsI
    Keyi/7y7lLN1LypzpVhVpisyl8Ph1Qd/FOS4UNngdMPQOd3bmaJZz76nTGnCQkHLP7WGGY
    CjN9vCP7dpqQcKR4BDXnxfolmX2vr+FuQqxKbBVPlnZD9kgS9tToMKmEbYnYgYvfqHp+B+
    mTHA/a5omtYicvIeL+jpYinWLiXvRmuQMqcTqAQGi8a0j7nzJxHy7pJXoLZw
X-ME-Proxy: <xmx:j-Y3a1Yr4HJa6wGO7jJ1LZ2eY-BF7VYCuXJNYphTXskQciVLHPBjLg>
    <xmx:j-Y3axn_KQgKxjlJn8ZMWQmMaPLEDzKbeiQgTu1YI1Sk2yuvknA5ug>
    <xmx:j-Y3a7WbiC08GduYZ32JnidM0o4i0x4lfsxI_peNdvjVgCETJjKwGw>
    <xmx:j-Y3azIpCT5k_8LfWogH2YKAKwoxU7o5i3c03OB1fYd-fIcRsWi7og>
    <xmx:j-Y3a4Gc1KicxH6LXmHPgTT3_roNm0lKYTavfkTKT6dnS-u3N3DW2h6k>
Feedback-ID: i001e48d0:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 1 Jan 2027 12:46:52 -0500 (EST)
From: Val Packett <val@invisiblethingslab.com>
To: 
Cc: Val Packett <val@invisiblethingslab.com>,
	=?UTF-8?q?Marek=20Marczykowski-G=C3=B3recki?= <marmarek@invisiblethingslab.com>,
	Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
	Boris Ostrovsky <boris.ostrovsky@oracle.com>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Oleksandr Andrushchenko <oleksandr_andrushchenko@epam.com>,
	Jiqian Chen <Jiqian.Chen@amd.com>,
	Huang Rui <ray.huang@amd.com>,
	xen-devel@lists.xenproject.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 3/5] xen/privcmd: prevent ioeventfd ioreq race with userspace frontend
Date: Fri,  1 Jan 2027 14:45:50 -0300
Message-ID: <20270101174635.42972-4-val@invisiblethingslab.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270101174635.42972-1-val@invisiblethingslab.com>
References: <20270101174635.42972-1-val@invisiblethingslab.com>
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

ioeventfd_interrupt operates on an ioreq region shared with the userspace
process responsible for the virtio layer (vhost frontend), handling only
a specific request (VIRTIO_MMIO_QUEUE_NOTIFY) with a kernel fast path.

The handler code was racy, as the userspace could've taken the request
for itself (on another core) by the time the kernel reached the locked
section. If both userspace and kernel start handling the same request,
the state becomes inconsistent, resulting in double or missed events
being sent to the guest. Fix by rechecking the ioreq state under the
spinlock.

Fixes: f0d7db7b3324 ("xen: privcmd: Add support for ioeventfd")
Cc: stable@vger.kernel.org
Signed-off-by: Val Packett <val@invisiblethingslab.com>
---
 drivers/xen/privcmd.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/xen/privcmd.c b/drivers/xen/privcmd.c
index ee4ea01692bb..af78d04c980a 100644
--- a/drivers/xen/privcmd.c
+++ b/drivers/xen/privcmd.c
@@ -1197,7 +1197,9 @@ static irqreturn_t ioeventfd_interrupt(int irq, void *dev_id)
 
 	spin_lock(&kioreq->lock);
 	list_for_each_entry(kioeventfd, &kioreq->ioeventfds, list) {
-		if (ioreq->addr == kioeventfd->addr + VIRTIO_MMIO_QUEUE_NOTIFY &&
+		/* Check state again under lock to avoid racing userspace */
+		if (ioreq->state == STATE_IOREQ_READY &&
+		    ioreq->addr == kioeventfd->addr + VIRTIO_MMIO_QUEUE_NOTIFY &&
 		    ioreq->size == kioeventfd->addr_len &&
 		    (ioreq->data & QUEUE_NOTIFY_VQ_MASK) == kioeventfd->vq) {
 			/* Finish reading the request before claiming it. */
-- 
2.56.1

