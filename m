Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798555388;
	b=WXC74/llkk4Ng2kUzVYvXH5AJx4v9DORy/HBSCe9Mw1GK5gvS3MT9KBttZZHivOz28dD
	 vD9eekzDOLvhraIUlp/GCNeB1MPN3n644aB51enbeZNZuNCW2CHCmeIuhXPloiFlMZWb9
	 iJo53wLA5MNm/e/WXdYijPq1xgks8jFWTAWlJietKSaUy3hxmB4KLWdHOJ46R2t+2EKyS
	 TU53kwPzEQUJ5/o6VY3OyP+G9+ENQm4I4M4zKMvJUYSIkKhG51IyxqbDAbwN7MNdGWvZL
	 CxfH6RQIeboN3EQNEMfRpAHpzh1iuZ7M68uDU55bi4bAGGSRMVJZQ18Dq/BQCHP7byQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798555388;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=XPle7XN0lHijVOWPLWtmV55B6CBragc38l3E5B9qnco=;
	b=IcFfFCbYdE4H+czSqJvkx1sHajsoUdLhCcbQVxGxHXIsOsjgoNZ870Yv8ElDsox4NTof
	 n4utTLb3ReJVO7q48juGI0gxFP9SPWoL1v0sU11uhU6gfuqBudfaqra7q8ovR73tKswYK
	 gli/sFH1Ele/LG+vxkXa0KVy1zT7bcv1hTjRNB1HC/WEE7lnZFPT9ZsZjhWZ4pSJgJ6CQ
	 x1Eai9v9PpgSpTyNffBLOdsKehQABYzqtuDq/1njdQyUqr7eN50cqJi9zFT3oxnLsplTF
	 u83J0QZlIM3lroSuPz+rtleSBWarThvXAOt5uESDvjOhkQFDwMq1G19Wv9kKyohN04A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d1sVbF8F;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44BBC606A682;
	Tue, 29 Dec 2026 14:43:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d1sVbF8F
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798555387;
	b=I3l+vtinuX6S/DyNvz38Ot+k8tUQgfycLQTLSjVSzB+BHx0RMB3jE9yfH6xkvJicGaQR
	 ZQxrWezR7N7IZ22hgBglib5oqjdwa9sXvJPXp5ffJPge5iNm2ZYEjDRJfr201lUMwIdPZ
	 9e1auOHv8Q6m9k8ZGAO64ljOtvMzItIKs9da1Vl0RcqjIbhx5H9uJYXJVIagbuZzDmwaU
	 glvR9znNhEkne//0HMyh7W9R17Rg/uO61O1GYZ9e+TCoW1Iup0vceyeQ3XaeFyjUKpvPF
	 JA2VVhIk9eGmhE4fzv44T4uFVLNCKOIdaL/OYCOEgH0VgxV/oYMGqVZpUpVyTzqz1Ag==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798555387;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=XPle7XN0lHijVOWPLWtmV55B6CBragc38l3E5B9qnco=;
	b=HK+ptXTlOXVUGknpmH5swnsfoq3NffUmZbimO/FK7oehl5Knyge3PTGW8k5F7Z7vtCFM
	 IWcE9XilrVJXmYU35nlz2fkAb94e/kyc3GTj95KRFNhUgIFhcmKC8KBSKzCtgZn1ItYML
	 EyBIEN0dTPKD8gDCJx2vbAkWiCHmqU+vh1c/T9bixVE3mJX6KlTHlazjmdPhGvrXYwqSN
	 dwpP5FEHmAqJWHabOINSMNycE/YSPuV+dWbhHMRJ8U0tvW8drOVDjQbYMLDgTrG/ddJJX
	 GBUzXzxVRS14E2vRgVqMVC33q2p4NeA2myIThU+Ksr3Ya6bAIPDowv75W48qEN0b1Ag==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4171E1F000DA;
	Tue, 29 Dec 2026 14:43:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798555387;
	bh=XPle7XN0lHijVOWPLWtmV55B6CBragc38l3E5B9qnco=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=d1sVbF8Fa6pTaD1+Gd3li1oL8Yu11V5dET0Vz7kLsrqMpJiBV3Cws4VmpH3heHz4t
	 JpIChlNtC33t3T69u4HiBy3Bp6/wRCCw1WWrkzkwaHjSPf41GK6gGZJzPPUsl7nWe9
	 5Odnjw17CetY9QmcHg0pTjgO7DOPbmvYNJD+2MEy91a+m4r+DTQUFQRegNMWzT0G3E
	 iMMAIQhr42FvH578E9W36FHrkHiuo9hJz3auskykBSNbFdIReM/9C2BaS+qTvAgjz9
	 upnMDBiN4xUmXWipx5DTZG4Rg39R0IOaJKCF+u5ZbjlE6gWu3mc3ZcJDf9xXGGt7dd
	 QUqDepkb+dDYg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 94890586EC;
	Tue, 29 Dec 2026 14:43:06 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Subject: [PATCH net v2 0/2] ppp: fix two multilink reassembly bugs
Date: Tue, 29 Dec 2026 14:43:00 +0000
Message-Id: <20261229-ppp-mp-v2-0-1c8347fdf5d7@jamessawyer.co.uk>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/12NQQ6CMBBFr0JmbQkdCgIr72FYlDpIMUDTAZQQ7
 i7gzuX7eXl/BSZviaEIVvA0W7ZDvwNeAjCN7p8k7GNnwAhTiaiEc050TqS1qdIsxiRSOeyy81T
 bzxm6Q08jlL+Rp6olMx6JQ2ssj4NfzrtZnvJ/eZZCiuyKiapUkseob63uiFm/F/KhGcLpBeW2b
 V+kieYSuwAAAA==
X-Change-ID: 20261224-ppp-mp-6fcb68325049
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Paul Mackerras <paulus@ozlabs.org>
Cc: Qingfang Deng <qingfang.deng@linux.dev>, linux-ppp@vger.kernel.org, 
 netdev@vger.kernel.org, stable@vger.kernel.org, 
 James Sawyer <james@jamessawyer.co.uk>, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798555385; l=1359;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=0CGmadmwVfsa/OP/yVLHDAvJYeH0mqxS+qZbLMM3GgM=;
 b=eovDdiglX823Tz1420L2Or6CrzrldPuznzf+m0ioHG76i3/RagjnmmsmvSn55+B9Qrzrz9T0Q
 VLdsisesn5KAifSTuXRbauCsMh+u79G24v8JaTCPHe5V8xyihJ13mr1
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk

Patch 1 fixes a kernel panic when a multilink fragment arrives in an outer
packet that was reassembled by IP defragmentation. Patch 2 fixes a
use-after-free that Sashiko found while reviewing v1.

Tested on v7.4 with KASAN, using network namespaces in one VM. Fragment
list support was turned off on the outgoing veth device, because veth has
it and physical NICs generally do not. PPTP and L2TPv3 use the same
receive path but were not tested.

The PPP peer can trigger both bugs. The reproducers are available to
maintainers on request.

---
Changes in v2:
- Patch 1: move the check after the test for old sequence numbers, and
  skip frames that hold a complete packet (Sashiko).
- Patch 1: unclone or linearize, not both, and unclone only first
  fragments (Sashiko).
- Patch 2: new, for a use-after-free that was there before (Sashiko).
- Link to v1: https://patch.msgid.link/20261224-ppp-mp-v1-1-87254b45932a@jamessawyer.co.uk

---
James Sawyer (2):
      ppp: do not overwrite the frag_list of multilink fragments
      ppp: fix use-after-free of the multilink queue head

 drivers/net/ppp/ppp_generic.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)
---
base-commit: 4fce10a18a46651e1994b112e8fb44038d1c02b3
change-id: 20261224-ppp-mp-6fcb68325049

Best regards,
--  
James Sawyer <james@jamessawyer.co.uk>


