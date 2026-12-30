Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798655871;
	b=Fqq1ySMKAFc8NromWdgV5eDZgiPRFvFArUbhKC7QzNl7Fl1RMh7x0+r7mH37JzeQuc1n
	 5qyloWGjyuOt3EXTo147fgCRC/WDdeoQR3HkJUpozQ5rsqjE423vHrePPSbItCINn6V7/
	 GZhFYQ+kv8mFVkgeurDfLJG31eQ+tsw2gm8KcDUizNkIztKeYY7kQ9kASR8+HVyjksxOy
	 OmdYyqpJI0nE2S3Q8FCqqXg8DNjYcr6ZLh9FQjd5gUEksceM95TisMszFmX/QtCyzBNRV
	 pqoolp309uJNT5LLZ8KMOYLLi/4dlzZsOfGs/mx4BDq6WwuSmLlOoEQ9qesPYKO3Tew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655871;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=APEaw7FZtaBgNmDfrUXmtpgkj0cQuQ73Nqo9XttN50Y=;
	b=AtfhSIbLKlD+542U0IV/MP6KHao0dbNV98JwD3Uv5YSUGzQ4bdbPeqcYilAiuq5TmOuq
	 0RRi2Xh/q+c411Ik/fSDVhefQzo65QK03RHgvA8Pn2QsdSq242XeQP4RnOjIIELog04LO
	 VgrsPbAXZjeNrocyLI9sUK7T7o7v4mX3ygA8v1VojLb0bJJkBTmFOjmLoF1W3jnHUhoBc
	 vFo+55hukWnvywaKI+fMSiZB7cFyEVnFbdZC3u3e1w5O8MNN0Buq4OSKFppfe/ngFrsRM
	 PgqohQjZKdEJS0Ss+t6f1yXEMJGvUuZaXjHRh0Qf4E7Kf7jQr5rPkZrrq2aW/S+tvKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Q+2UjL/f";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1F38606A31F;
	Wed, 30 Dec 2026 18:37:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q+2UjL/f
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798655871;
	b=b1P7PdcCAmaEcLIR1tw6BUZhM8P08cy7fNDH8z4MTp0D6M6zxLli83xzeJS8dq7o8I5v
	 xwZxWmU4dq+SocWj8xc/zm7SInC5SkCm6v+6xb3H0h/1xcB8DhXxgX+GpAumt6pebuR1S
	 PJNGvkBPLqp6OmDVLjfYCSXqEudzE2C7quqUACDP2JRQTrSev+BgaZpQcQmpnvAimgPik
	 KqyJoyysoC31cLDfDORy/fEbpWJdCjqAekfCYaxwYg591wPfhL2tEso4IvDZPKeRhxNaD
	 JHp6S1DSdCRFjukAUf1ixomNIV9gBTmGkVPGkyjahcx0wjrwzAKFarY3XnT4VFcjf6g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798655871;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=APEaw7FZtaBgNmDfrUXmtpgkj0cQuQ73Nqo9XttN50Y=;
	b=PWLBA9JPxF2SRBgeqzghGgLkuDqpUdomXcmYQQgSsoAMPyRT6r/q9nWLJlBAivzObO3V
	 JoDfXzpC3BHCRL6YXQHGi20oUXW53eClEJe1EpuDQQPK9Cnqu7OteztRIrpOHya14pmXK
	 3JPeYXCU7jmXv1p4782eq3Agd26Y262s0CE9lWLN6gmEmyPnDgCqH0O/4rQ128VHNp6GN
	 LiYlSpnEbRuEwCFHMzb4P2z5N03Z2gpFxJ5Le6nLTZ1UxCui+husLvZSNaFfid8uyTfCI
	 7MFvG8YpWxjSjTgBa6Sf0tNFpqQ4qlNrM83+SATZIZ9rtJvMfZWzXFrHZLzuEXQu+4Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E45651F000C2;
	Wed, 30 Dec 2026 18:37:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798655871;
	bh=APEaw7FZtaBgNmDfrUXmtpgkj0cQuQ73Nqo9XttN50Y=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Q+2UjL/fkeJyf0VO0hAkYpQNeeviLSxpiIh//k8fCeEaLRBGukFF9/5YCex774/uU
	 h7+f2pUtDIk6lyNeCbwFytqliNLzzCInS+EJXs4yI8g7UlojJBEFIVCJcO1n0Ok4AW
	 SLHSGyaPJAj57YqRSSKDiTWiz1IiFY0CwQK8aFYi3KH6+Ll7HwNtuscVi415Q6bjaw
	 A1370XrlZEfNvn4GA/rrzL+MjYMDaszLydrH+F1gGGum+nLBzmc8RPC6pt31VNHy0K
	 DnX8tyJ4vfKHxOAhWAvmz8YalFwME1zPc7HYW9G2SK0yq/bbozmrldgkZVQhNFOHkA
	 UhML2CXJNpPQg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 417FA58C11;
	Wed, 30 Dec 2026 18:37:50 +0000 (UTC)
From: Christopher Griffin via B4 Relay <devnull+christophergriffin05.gmail.com@kernel.org>
Subject: [PATCH net v2 0/4] net: ipa: Four small fixes
Date: Wed, 30 Dec 2026 12:37:49 -0600
Message-Id: <20261230-ipa-four-fixes-v2-0-b62d77b7ea6a@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAH1PNWsC/3WNwQ6CMBBEf4Xs2TW0IAVP/ofhUOkCa6QlLRAN4
 d8tePY4M29mVgjkmQJckxU8LRzY2SjkKYGm17YjZBM1yFQWQsoSedTYutljy28KqCp5Mbo0gjI
 NsTR6OoLYuYOlCeqfGebHk5ppn9qxnsPk/Oe4XcQB/3tYBKZY5HlbVplSpMytGzS/zo0boN627
 QuqDRjTwwAAAA==
X-Change-ID: 20261228-ipa-four-fixes-7925da8d1e3a
To: Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>, Philipp Weber <kernel@phwe.de>, 
 Amit Bashan <bsnmyt594@gmail.com>, netdev@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 Christopher Griffin <christophergriffin05@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798655869; l=3228;
 i=christophergriffin05@gmail.com; s=20261024; h=from:subject:message-id;
 bh=1v7ne+VOSbU+6/16p9dv9UMZlqOGvkW403+kS+VnYoU=;
 b=zOHrS8DGk+jIpb82D1VZWgmn4mUJX6IKY6oRRm3oXNfm+hngRpvw7a2PSdns6llWFDbW7u79K
 rC+VIrl92TAC+DoJelmUJHGW5+9sMFPN9Pp0M/daTm9npC9HGzWG2Pu
X-Developer-Key: i=christophergriffin05@gmail.com; a=ed25519;
 pk=oa9tkTNpiGoFWdGvpDHXLSobApmsh9BfrJRJrRJAvWA=
X-Endpoint-Received: by B4 Relay for
 christophergriffin05@gmail.com/20261024 with auth_id=1309
X-Original-From: Christopher Griffin <christophergriffin05@gmail.com>
Reply-To: christophergriffin05@gmail.com

Four bugs found by reading the driver while adding support for another
IPA version. Each patch stands alone.

Patch 1 matters after a crash of the modem: the wrong entries of the
filter tables are reset then, and with IPA v5.0 and v5.5 one of the
writes lands in the next table. Patch 2 is about cleaning up after an
error while probing. Patches 3 and 4 are about the messages exchanged
with the modem.

Philipp Weber found that the bug of patch 3 does not need a modem: any
local process can trigger it. Thanks for that, and for testing patches
1, 2 and 3 in QEMU with a simulated GSI: the bugs are gone with them [1].
Patch 4 was not covered by these tests.

Philipp Weber and Amit Bashan are also adding the missing length checks
to qmi_decode() [2][3]. Both ask that patch 3 is merged first: with the
checks alone, a request with four or five of the optional fields would be
rejected instead of answered.

This series is compile tested only by me, for arm64 with W=1, after each
patch. The same four changes have since been in the 6.18 kernel I test on
a router with an SDX72, together with patches that add its IPA version.
The modem starts, passes data and comes back after a simulated crash
there. That shows no harm done, but it does not test the bugs: I have not
seen any of the four happen on hardware.

The limits for reads in QSB_MAX_READS had a bug as well. It is fixed
already, by commit 28180aece46c ("net: ipa: preserve DDR QSB_MAX_READS
fields when configuring PCIe"), so it is not part of this series.

A question, as I have no hardware to try it on: the limits for IPA v5.5
in ipa_qsb_data[] look as if reads and writes were swapped. The driver
has no limit for writes, and 12 (DDR) and 8 (PCIe) for reads. The vendor
driver has 12 and 8 for writes, and 16 for reads, which does not fit the
field and becomes 0, no limit. Is that on purpose?

This work was written with Claude, an AI coding assistant, from the
analysis to the text.

[1] https://lore.kernel.org/netdev/20261229113745.322359-1-kernel@phwe.de/
[2] https://lore.kernel.org/all/20261229114547.322819-1-kernel@phwe.de/
[3] https://lore.kernel.org/all/20261221173015.381607-1-bsnmyt594@gmail.com/

---
Changes in v2:
- Patch 3: describe that a local process can trigger the bug, with the
  KASAN report from Philipp Weber, and add Cc: stable.
- No code change in any patch. Rebased on net.
- Link to v1: https://patch.msgid.link/20261228-ipa-four-fixes-v1-0-644f89377e7d@gmail.com

---
Christopher Griffin (4):
      net: ipa: Reset the right slots of the filter tables
      net: ipa: Clean up the right channels when gsi_channel_init() fails
      net: ipa: Make room for a full INDICATION_REGISTER request
      net: ipa: Send the plain size of the statistics regions to the modem

 drivers/net/ipa/gsi.c         | 8 +++++---
 drivers/net/ipa/ipa_qmi.c     | 4 ++--
 drivers/net/ipa/ipa_qmi_msg.h | 2 +-
 drivers/net/ipa/ipa_table.c   | 6 ++++--
 4 files changed, 12 insertions(+), 8 deletions(-)
---
base-commit: 750d641b34bd02d1cf4d6c57919585f72db142d2
change-id: 20261228-ipa-four-fixes-7925da8d1e3a

Best regards,
--  
Christopher Griffin <christophergriffin05@gmail.com>


