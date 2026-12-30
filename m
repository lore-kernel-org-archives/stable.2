Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798642903;
	b=YaCVcPZQuDD8mOaMs3Nk8pFT/2hDOrNHoV5XEm4UKW8r0yu3XFhkgPDQ8QcdRysF2QQX
	 zGSGdpL6xglGJEkePSicLDm5PF5GvwlFg5JUau/9j4CkpjtIdLP68tbEDad92R4PJ87Ii
	 RQ2D7gFGH6ZlrRrO0yiFakKSJXyLXhwWPZS31mMzPAWUAbY6ZyorrMYZl5vOu5kv2PElL
	 Za+4+piuWR1fd1k4xGdBGtxO5+D2tEi6yts4rSbUgE5S1MfX1qkSyNt1xWxNY0zydFm3T
	 IshHUPnm+9kkBR/KUXiyxL5qnOBbwIIeoXWxg+DKWZcCjN9K2Pkwu2p5mD2m5bG83hQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798642903;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=YVE0vAsBqTZihh6ikfubnnphAObrUiTvmuRVXPqE7wg=;
	b=JtDkV2jctRQHKKEhaLcPsaHss1XRnxzdlg0kuP+qZLYVwyb69fIW4ab//iVD7HFaK93D
	 bPqGrtb9qPcAtBn91CKPPGRqfjvZVyrGo9e+QsSP2VAjLx2qYkEJixtQvOShMWZRviqyA
	 m5jXyK1cfETIJi+CXl3weI720g1gsszEkryYRy6SmSJoceHyhlh7W9m9LdIHft1b/WUZP
	 /tCl/MStTnroT/aYgW2h5TOn+MLlcKEuQI4d7W4isp2nz9Fu8KJ2BGvQT9LUsL7M/7Woh
	 zUcU0xPnSB55uS2gfBjk1IUBS93IGizSOAK1XKsmdGqdJqTslznWJQSRrMnG15kVBQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lHMs3El4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F4B6606A687;
	Wed, 30 Dec 2026 15:01:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lHMs3El4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798642903;
	b=fuT6le0neWb9PM2qf6ru1kzVOCiHIAjaVmRQ05arXG/VcSLx1LXc7z1X/hiuLOpYCpaM
	 JOFHkK+5RdnNlzUjVMeYV/GYupgd6Ywq+uvw/uCp0P62z+2+Unpbew9Do7MBMVX6McqxT
	 tdu22aCb74BNKhlkgJs0dn4bibf3V5O8S/HreXdzsZiWJAy6VCHfeBnP8ekckM7IeEM/v
	 E5tXRXMNklAklqnMbD3iKJrEaLG0d+VQqmhtnAI4Jb6+peHzXPdFteS5YDLoZ+ghwTmoT
	 xvyhV+3AzcXy7v1HpQuHxkoilee148ZwKddySaDuSc7tIEG1oBn/mYLg64oo/LfP/xg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798642903;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=YVE0vAsBqTZihh6ikfubnnphAObrUiTvmuRVXPqE7wg=;
	b=C3cZ99qmk/pp0G5nKhZyHNSpwU0ymKgbggZVSObR+qpLJ6K2+myNo4ydWVVOkkFi0+hE
	 c3dQw00j4EVVvoWFDWdSAtrhAnZfqOeopI8RqoJLtENfupltfK4eXRB6jDL1rbYtcd9BJ
	 hQFlaTw+odYHmSlgWx3U1MVKLegUhYCM/xxbsE//YscK/6775q3NdpdVX+BZYRCSxSp+c
	 fLKUKo1mHZtQyalZlyIptaKxFoog0p3azQaRgL/v+NON2RdUqMcJNG1NsmrB73M5EVHxj
	 yXohFP5jDHajMGT6tmYbUPq3Ry/B2TZottpLZzFr328tfzkU4UJw2xs0F3uy5VB5bgw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8431A1F000D9;
	Wed, 30 Dec 2026 15:01:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798642903;
	bh=YVE0vAsBqTZihh6ikfubnnphAObrUiTvmuRVXPqE7wg=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=lHMs3El4Jav3afBiLqg5uJQE+MqiUHMMAW3d+ACWz6k6FH35D6eDhrZJNVL7CjQox
	 n+DCfAbMLjlMqv6QA6juQtDuAzYiFbOassEWS6uWogyXVSpB0MUBbdcnzAnafYJnXj
	 N7ciUvhhHQGc4EuPplHLGLrZUa+PKjbePjlLtPsMCzL5bvxZ+p185foZX0dGqSdchZ
	 Z6Jeu2EGw/egQYDnSW345RXB6ZHPifeqylBHpA5Zc3HN49JumFc/q9RFV1WwVcf+RW
	 GIQ3LkFV7jL8Er9KyEtS5LytNcYQRcjcELeOrGO5jceBWNG6kM1hf68G8mkBK38xNR
	 agueKoszqa4Pg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D502258B99;
	Wed, 30 Dec 2026 15:01:41 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Subject: [PATCH net 0/2] net/sched: fix reading of the VLAN tag in
 classifiers
Date: Wed, 30 Dec 2026 15:01:37 +0000
Message-Id: <20261230-tc-vlan-ingress-v1-0-80bb9c34e2b4@jamessawyer.co.uk>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMwQrCMBAFf6W8swvJViT4K+KhjWtdkVWyaRFK/
 92oxxmYWeFSVBzHbkWRRV2f1iDuOuTbYJOQXhqDAx8i94FqpuUxGKlNRdyJ9ymFMXDKsUerXkW
 u+v4dTzCpOP+lz+Ndcv2+sG0fGPclE3gAAAA=
X-Change-ID: 20261230-tc-vlan-ingress-24880b028c13
To: Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, 
 Stephen Hemminger <stephen@networkplumber.org>, netdev@vger.kernel.org, 
 stable@vger.kernel.org, James Sawyer <james@jamessawyer.co.uk>, 
 syzbot+433fcdf30a7bbd08fe2f@syzkaller.appspotmail.com
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798642901; l=943;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=Drd2D1N/NuM+b52krUs/9R5m+sA08A4G5njGRi9eT5Q=;
 b=mQpYZwCTp28AaWraD2sK3898tVdypwSlBLYep57md1XSD5b3LasH6PstIN93wLo22w7Xdk5U1
 MhpqGOuMLFDBhpGhr0JwS2Wk8nnV8NKekj5laTWejaC730YY27ge6VW
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk

em_meta and cls_flow read the VLAN tag with helpers that are meant for
the transmit path. On ingress these helpers read the network header.

syzbot reported a missing length check in cls_flow. A length check alone
would stop that report, but the wrong header would still be read.

Patch 1 adds a helper for classifiers and uses it in em_meta. Patch 2
uses it in cls_flow.

A reproducer is available to maintainers on request.

---
James Sawyer (2):
      net/sched: em_meta: do not read the VLAN tag from the network header
      net/sched: cls_flow: fix reading of the VLAN tag

 include/net/pkt_cls.h | 24 ++++++++++++++++++++++++
 net/sched/cls_flow.c  |  2 +-
 net/sched/em_meta.c   |  6 ++----
 3 files changed, 27 insertions(+), 5 deletions(-)
---
base-commit: a522a9955927556602df5ed2d8be68cd72531f16
change-id: 20261230-tc-vlan-ingress-24880b028c13

Best regards,
--  
James Sawyer <james@jamessawyer.co.uk>


