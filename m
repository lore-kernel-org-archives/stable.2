Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796227046;
	b=OqAozP2gbCC9vePgsW/g++0aKBOuOxUzTuOO6G1EkWFt0rUJR7/aiaFXtpH3kB/H0IYl
	 M46YtlwaxCV5V6MH1ygyoZR8gYE3shsiNQmNTd5J2oPXfuQjm/RHf/cFk001mVpEyIW3p
	 dVody08yPDJC0U1iaDAHdt+++a+bnQPND3rqN2YOlsAlDZlnmN3+lfenlv1ONlomzcc/s
	 UA2Z7V2dTuytDquYwEbPLbNS943W2d9SrR1bbUoW0zwvrpcbiJgCuchAeCNTDNSfbY2lk
	 F9dUBLoWs0maar4NipuqDV4tpZvJwUQDNWUTIJxs2GmrVogmhIZHx59Y0Uwkrs0WkCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227046;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=WUXH3nVEVtoQ7gSfOyoNGbi0LdPuXIs70QMuZLTwM2M=;
	b=W71OXSG2cFlXfNB5z6jeGtJ0oBbMkW0hRVD/TyEeOwUuDgBiy8SRzdjmqsZeXtvJj8SN
	 hkYrUgKc/n4wmD9MRrM7TZH+so1AWFVrlTgnk6E2NFeJ/6+mx4LNtu5XtPCVm/XccfE3V
	 ssk33UNJfcm2ICN69i5NQ71K/IYw+v9GMOgKhRV/ivoCrln6dVtME/I0j5zlW53posZ35
	 wkxV8gqFtk4yIweSGhWwDheTQcGsFA0SjQVoFYTa85u9uOxEtNvAYmlqKmA/ySWFKYKGu
	 aI0rRfFyUXedXrkZEuEj6mR404YUpxqrzjqNuLZXspHYZO042EvgqOpvLPqAJSxw59w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KKTtluuH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88C6A606A31A
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 15:57:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KKTtluuH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796227046;
	b=Y95soWjchAZhJXBJ41SSdIvNsD1o4/D067qwySPsWOmNqBQjWD3qtXWM9m7pqNnsrVf8
	 giL1daQ0W1LrV01irK5EU4wE89YggFuVnG0ODpUJcaTIHPqFvYr/YZzbVbvFURDlXIh8k
	 fPe655RafOKceK4gC08IE61oS2u6+PSKgr1GO5jL4tZSYG+XRvBwH+aFZ6nWBN28gNj5H
	 kprBzWYjA2sieakr9pZ9TZycVQmIxAoszyTnyflqCTxnzz6sGvwD2c5ZciRzoAEi4+D1/
	 WJiDu/h4oRwrwwE3A/TKtG/k89ek4FpHB4GwxJdyBAoc1dNYURiOnrHTrydx9d4wQoA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796227046;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=WUXH3nVEVtoQ7gSfOyoNGbi0LdPuXIs70QMuZLTwM2M=;
	b=fSa0Qnm380rqVDUkP0RhS/Tq1i5cioqGxMj4jBgLTqa6J04sr7MqS3/uRbRzqXAlXpNR
	 zrzaXmM6H4pvTfQPbdRGGwoap0U/9VaNUMAqw1FWCWbldche7lI6bqsZogo8B6po0YHN3
	 xqj1zy5VhDftdPFUGSuFK6o+2IgcbsOQ+WsbV77pKOUf2DOtHXi8ebmsvkaLDspGBw4nI
	 x6Bia9fWqyrE4qX6N0s6Hjj26z5Y1xKRbQ13ydzCnUegbpdIOoMYnhP2luljvC2eJ9Ne3
	 zt8QCDusqnH7Zliay+GxtxbH9lixI/2Za1rBokNsLZfFsPnVQiMRDz+NrsmRCpErOJA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 029B31F0089B;
	Wed,  2 Dec 2026 15:57:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796227046;
	bh=WUXH3nVEVtoQ7gSfOyoNGbi0LdPuXIs70QMuZLTwM2M=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=KKTtluuHXPFbcIxkMTrDF2S4xwDo9k5IFJ+hBvPFLX8wWzHRodkBIOjqI1uqXjFjn
	 xZyCI8iBVB4Du2b+Frl1ZOjOn6v6vykUIWlcZuRuDTAK5oLdQsJOaOU0FZslXtP9oK
	 O94ZeoTbi2O4ay074HeC9gTWHqHybnSdkB8ccWczeDVWJwe0KsqQXQ/4VCuufY5ne4
	 v3ddJ5on53R7Dvl7vZJ15l0ueoqyjaZMt7MtWbhN2hCKzjvt00+Sc8z8CRQV94NsNk
	 fe4Wa0UrhciBhzx/V+7BKH22YKbqQAfVz9DovRSjcbohEjRUW2OOGDZuvm2zvvQxgR
	 jetMsoipu6bTg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 86F374F4D5;
	Wed,  2 Dec 2026 15:57:15 +0000 (UTC)
From: Martin Belanger via B4 Relay <devnull+martin.nvme.dev.gmail.com@kernel.org>
Subject: [PATCH 6.18.y 0/3] nvme-tcp: consume TLS records without
 application data on a live queue
Date: Wed, 02 Dec 2026 10:57:13 -0500
Message-Id: <20261202-live-stable-6-18-v1-0-95135e33ab0d@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWM0QqCQBBFf0XucyONxLL1K9HD7jrWhFjsqBTiv
 7fay4Vz4ZwFJlnFcKkWZJnV9DUU4EOF9AjDXUjbwmiOjeMy1OssZGOIvZAj9tSeupB84Hj2EUV
 7Z+n0syevcDX7+ovb/7cpPiWNWw/r+gPoQxCSfAAAAA==
X-Change-ID: 20261202-live-stable-6-18-d4fac8a1b98b
To: stable@vger.kernel.org
Cc: martin.nvme.dev@gmail.com, hch@lst.de, linux-nvme@lists.infradead.org, 
 axboe@kernel.dk, hare@kernel.org, kbusch@kernel.org, sagi@grimberg.me
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796227035; l=980;
 i=martin.nvme.dev@gmail.com; s=20261014; h=from:subject:message-id;
 bh=oZVK8GaHOsc3KE6PllsvB2+iY1mmz3RTssCk9N0FNTU=;
 b=k5scxWjF0mJfjTgJzmkhS3nSydV1hvSdKX8YBsb6v6t0XgUTm/EaYigWwyfn1RG+OPW8JK8pO
 W5mTbvZzM0mBtOIG4LArsw1FLSlHVmUUmi/Yg2EnwfjbFw/avoCTogR
X-Developer-Key: i=martin.nvme.dev@gmail.com; a=ed25519;
 pk=4K+XXetGK35w2LzRRddd/bbHawZU222BN+YZRuSpN+k=
X-Endpoint-Received: by B4 Relay for martin.nvme.dev@gmail.com/20261014
 with auth_id=1176
X-Original-From: Martin Belanger <martin.nvme.dev@gmail.com>
Reply-To: martin.nvme.dev@gmail.com

Backport of the three patches that failed to apply to 6.18-stable
(FAILED mails of 2026-12-02). Patch 1 had a context conflict next to
nvme_tcp_cpu_queues. Patches 2 and 3 then apply cleanly.

Tested on v6.18.66 with records injected on a live TLS queue:
NewSessionTickets, close_notify and a warning alert no longer start
error recovery, and the data read back matches. A fatal alert and a
KeyUpdate still start error recovery, as upstream.

---
Martin Belanger (3):
      nvme-tcp: use an aligned buffer for the TLS record type
      nvme-tcp: move the TLS record read loop into a helper
      nvme-tcp: consume TLS records without application data

 drivers/nvme/host/tcp.c | 170 ++++++++++++++++++++++++++++++++++++++----------
 1 file changed, 136 insertions(+), 34 deletions(-)
---
base-commit: 2c7bb1d0212c23234a9f85123eb7a36eecc76776
change-id: 20261202-live-stable-6-18-d4fac8a1b98b

Best regards,
--  
Martin Belanger <martin.nvme.dev@gmail.com>


