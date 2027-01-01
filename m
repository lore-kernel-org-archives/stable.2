Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798765466;
	b=blXj7bfFvJSjz3XHudhDWga4eQU7K4RMppwwyKLRPU5kqNOijB+LfKRCUu0TDZu+Wl9/
	 SCtFood7rK/yQCzKjwAHkw1EbNWz/E643uYTU4BErQk9pbbefwWej5kGroMtJ0JtT+fEf
	 +x3iZ/elOP7vY8D8GHRK91mFZx9ASLWRmsFtFrI4ek+kvu3GwJvdpDkX/W18Q5NiTjW+f
	 Fong6eV0UyMqlpviaERQlOMnHlcplFS0qFL69f3vpjoWfQa7QOoeTCK9MaHjrxvKkDSOn
	 s1tLZLQ7gbtaNzqagHamSCaxmu1cCj2WsC10Ib/V/wh6dlGMmTHk4GVIH5oQeejQVDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798765466;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=vKs4r5+I37sXl/1Pv1iEHTJbSE3jugQwu7yKHRDryIo=;
	b=x2ZGvQ4DbhXQstQEnV208w/agoXttj9K6aimxnds0h+oQYM4AGTAhFdDkuiRZmV3780U
	 CVyai4jDI5qrI1BY+umxsUYcdNh+hQ3KUQ4zlHLsTWuKKeBsS2ksNN4XyGI+xd+9CQfMX
	 a1wywhSB+nJFrFDANjA1HegZDuxYmJkJlZoA+w6FDLXh2rAatlhg9+Qp1t0yQO9ZR4lPY
	 s5Y7BMXeUbOILJ6eEQDLmDWjX0/ucHUOtcn+IbjNM6Vv3MgtEKZtt9a344TpEGquysA0I
	 tX3EGIwWlUAltp76rAf9W7YNi9LoITBnvq3G/r5eFc+E9IWB/HiR40zOLlKG5/j54Fw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WUZuHilr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFBA1606A31F;
	Fri,  1 Jan 2027 01:04:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WUZuHilr
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798765466;
	b=F3smnipkHoEewt6F8/7iMbJuyhg6rPXwNQ0GgxLJQwSkQZuhU98LYT2YlpxfWrK22TnS
	 vc4u+412+3bO2R/iS4+ImNAXaAvFciW07oVtgUwvrOWNS1HYz+lLPP1Mw0Zu0JrQ1AenG
	 MzTki7TMdRey7uaVhTyIc/4tKy7wxPFrG3+rHIjdXJA2w17XgJkP2whgki84s+FH3eSmI
	 YyAgemb72RGf2eRhVZ1jQoHi/6gURMkhxNohN6KBy+U0Y9X0X0L7K04/fNFnW8qqPqb+x
	 lntMt0ytbLA2+iRW00sGUwtwcTItSJGP8z1klSXqfrQQNAK3rDzeoWW6J9sB4AZhQpQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798765466;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=vKs4r5+I37sXl/1Pv1iEHTJbSE3jugQwu7yKHRDryIo=;
	b=FbHbW0hRxxuexjX/rIQlMJ/+0utX3+rWotZl9cgdvBYNrSmRgHC9MDSvUY5U7sMubeUp
	 Nwn7Kwe4FDCN5sCsjOZYeXVyU2Hb05FLKBPZs0ntsVeB+kR6SxA5WuEIZ2FaOHCWLo4Yi
	 dvb226W7jqsexUgS/GvXrGsvNwDkbpuFKVZfy1viCZZA7qnVjVevoAmsD0wzuby9GvLCo
	 8O6d3apnrv9QRy93w76xlwDnAv2ul0YYhN+jq9lmAlZ/OmWHsCvNpe9cULMCceEgoeT7L
	 TADQ6dQFBFntxAv4+HT2jrZeuIgNDVeFGogvDMSPI2wfEkYu5CiTDb7uwoQk25jC8qA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E2F261F000C4;
	Fri,  1 Jan 2027 01:04:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798765466;
	bh=vKs4r5+I37sXl/1Pv1iEHTJbSE3jugQwu7yKHRDryIo=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=WUZuHilr+lTIgR8OarV0L1qWQdzgpE2kLUDqiRkyyX33lvjz8De7Tlk8zDeXSx0Yf
	 gTahlvNPRD7DCr5fcT5C/JSqRMVMlqrlnjL/txejp1D5Li0D1FPW6ZWX3F3XqYRQDQ
	 fJQVPfEIeOnKLAgmhfkm7S3lPsWmngYD365SLSYfMW87BLnzxXS3unM8TmKHXpMffd
	 aG6PC245/nWUf09IWdJyCKcTcxtxNp3qsRMF13lqhkQJrXOZzKBQIwCvk6ICbUXDIz
	 lgXFk9RjLxoUySAB823pkpZb1kZUSX9fDi7NLFszKmMWJ4pGpVOh6MWtlHjudg5UJI
	 1Sqc8fkrzjx9A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4142454F6E;
	Fri,  1 Jan 2027 01:04:25 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Subject: [PATCH net v2 0/2] net/sched: fix reading of the VLAN tag in
 classifiers
Date: Fri, 01 Jan 2027 01:04:20 +0000
Message-Id: <20270101-tc-vlan-ingress-v2-0-5f32b2606252@jamessawyer.co.uk>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNSw6CMBCGr2Jm7ZB2IAZdeQ/Doq0jFLWYtlQJ4
 e4WXLv8n98Mgb3lAKfdDJ6TDXZwWdB+B6ZTrmW016yBBB0klQKjwfRQDq1rPYeAVNW10IJqI0v
 Iq5fnm/1sjxdwHKH5mWHUPZu4fq21zoY4+GnjJrmV/yKSRIEZoo+mrJh0de7VMwfqPbEvzFCMd
 2iWZfkCh2C2Ss0AAAA=
X-Change-ID: 20261230-tc-vlan-ingress-24880b028c13
To: Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, 
 Vineet Thakran <vineet789thakran@gmail.com>, 
 Stephen Hemminger <stephen@networkplumber.org>, netdev@vger.kernel.org, 
 stable@vger.kernel.org, James Sawyer <james@jamessawyer.co.uk>, 
 syzbot+433fcdf30a7bbd08fe2f@syzkaller.appspotmail.com
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798765464; l=1469;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=eZ1fAS6YtticauvFNWJ8eid47y4/MqYgUhYqXb2Mjr8=;
 b=2NuyXoAYsHHRXM+ytngVTr7vxOV/eHfUryJ/DqK+wvDOWCGBFWg8G8bEotfTkrb23yF0sL36p
 BJS75izArQqCqT0ERETWerWcUBFknSDiqxiCjyrV9Iz/oVM7ixGYo8N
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
Changes in v2:
- Do not look at skb->protocol. In v1, a frame with a tag in the payload and
  the protocol of the inner packet was treated as untagged. This happens on
  egress, for example with packet sockets (netdev-bot+sashiko).
- Do not read a tag on devices without an Ethernet header (netdev-bot+sashiko).
- Correct the commit messages.
- Not carried over: Vineet's tags, because the code changed.
- Link to v1: https://patch.msgid.link/20261230-tc-vlan-ingress-v1-0-80bb9c34e2b4@jamessawyer.co.uk

---
James Sawyer (2):
      net/sched: em_meta: do not read the VLAN tag from the network header
      net/sched: cls_flow: fix reading of the VLAN tag

 include/net/pkt_cls.h | 31 +++++++++++++++++++++++++++++++
 net/sched/cls_flow.c  |  2 +-
 net/sched/em_meta.c   |  6 ++----
 3 files changed, 34 insertions(+), 5 deletions(-)
---
base-commit: 32e1a480465c3651c2afcf064910df15726ba5c6
change-id: 20261230-tc-vlan-ingress-24880b028c13

Best regards,
--  
James Sawyer <james@jamessawyer.co.uk>


