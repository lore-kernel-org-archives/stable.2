Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798472818;
	b=0LmVdxjIO9/frY+tP2JnKvy60ArCwQh2kJ7tYBkBX6dOLw1iz7AticZtEoQ0w4H4ptv3
	 9wDXu8cY2oTcZLk6T62lL2eO8sK8AMbsu/dOOurJz2usdMl7b1etZsJipfst0gKBiar5M
	 Bbm6UITcW6jXYkd1LZch3d080Ubebid8L5FEEOD3JS0jkhPQbtjFVMgOM0OW9U3IFaa2u
	 mPOXNdJM7lYxJdmEtLDGvl1RqE0zzUNTFmZoZ/XMUweEOeHEJsBCgFONIt6sfA2d3PiM7
	 GBBla88MaJF+agqAVhV443dMsKqgn1noOq2ESTmIQBNgaXkkdwoswCZWSt6UNivALug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798472818;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=MTlBhb/WfexUHaiGyn/CPPb1qlDArxfRWg2qYmeiaQ0=;
	b=O0iIKEejUnNPSLRPGAOYHP/ga3CBiuhJ+uqXIh7UjLz8HUMt0YQcWls3KE1IYhWe+lEZ
	 flPlSJ5VI/zyoG3zniuMQdwGdc2RuZjJ0PvqpEE2EGqbyI6Kw9DHMdDKy9NAuoj+Dv9xf
	 OZGn25jc9ZTghHfCojd2i24Ob2xYdfcxjgoQH7J/2Zs+999KiGPRze1U52yn08WodM9zS
	 GtbJAacGs9vKZ1074KNZahFTfvef+cvvWfKl7DgLi+oGnYEvbIQtHxPU1gP4G0uaK423H
	 1LOQ1eAuXXXtHgILx8EjyRM+rUB+2nhFJa2OkF6LYBNClWN7kCb/VfUA0u6BiaB2Ktg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VYqu+dMy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4005F606A335;
	Mon, 28 Dec 2026 15:46:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VYqu+dMy
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798472817;
	b=pOcsYYVFSYwFf1qExRhqfbPmqpYIyAZlkD0t/hxXxZPJ1GMRs10XSoJUcJ8j18o/aSTN
	 sI2xxC6lRXIoXr1UCGkqIpmZj7E+6ycJEgUqrnHnffjIgBuClbMIPkjkWwlRAuQxpb1hV
	 Whhg50IOWelMVJ4xfvioM/vfo44xGWEtME1i1uVgq0JgLOfVdDYmzbz3QQ9lGrEynXK7w
	 yhc7rDNUE1UnQFu1bNUvTD6eGUKkZCFT+9gwKG9s3dK6rPtxVOoeifrAA3PwRhNeBROAn
	 QB3MqZujIqEonvrCDHD6UlvrqecrqY4iBnRLzPBdbKHGFYGgGpNv6hNeBZfsmpL7ksg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798472817;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=MTlBhb/WfexUHaiGyn/CPPb1qlDArxfRWg2qYmeiaQ0=;
	b=2NqZnBCuptF5pYPx51x+wf1Q4olg5wQbyA9F52MdG9aPIjeCxLqkdsyJk+x46YCcfyNl
	 4rfGPiq1sJT8Jq3YvPXx5XaCwMtCFxqeGUMiIpNs2MFbLKRR+MUbtB8nX+U/ugf5SUr3H
	 fVUclBrI75zWHRCr1BFmTrVWPNJfsM8J+UXmdSzoBPRao1EGpIdIPQ5i2OPup+cb5IgOT
	 5E0WXoMX5oz2oD8GLz+gZRkufjl5a7JdTOAdkR/OLXooubtPaZUCRTveuzmA8bv+FMZFy
	 qgTGafyXDz8cAWVd49XlYd/ivthq6Cuy3TElSQBunBX+XpToe1BHZG8mM/14S9x/f6w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4C9A61F000D9;
	Mon, 28 Dec 2026 15:46:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798472817;
	bh=MTlBhb/WfexUHaiGyn/CPPb1qlDArxfRWg2qYmeiaQ0=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=VYqu+dMyjX53r24BXai8CNkh8NmUp8D6cROruGgVHEnw9c5viBfLTW4rMX8FBHuyd
	 xwFX4TXai44pFtP9ujE3Mnw1ke2x1e5rU//Nyp58/C/BTqCUF/FDGJ1oXTEKDwH8Bd
	 1tsL/lG1TAS0xbmPpgFfXV9Pkju3HkxCyN2DH8CCmh/JYMtXJFmxACAJjd2FQ4IVQ6
	 x8lDylOkyxfGOSOKPqIXFoFf+2VOb4xojToIkDfsukwu/b/1hWS9leLA7HUL8s04EM
	 q0bTJsX3fYK3mv5UmSmgWaz+z55mR3i6KLGn92Q1QWevLXFGuUz2sOT37WfiU3VxiF
	 co1H/AzQ4lT9A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A3726583AD;
	Mon, 28 Dec 2026 15:46:56 +0000 (UTC)
From: Christopher Griffin via B4 Relay <devnull+christophergriffin05.gmail.com@kernel.org>
Subject: [PATCH net 0/4] net: ipa: Four small fixes
Date: Mon, 28 Dec 2026 09:46:55 -0600
Message-Id: <20261228-ipa-four-fixes-v1-0-644f89377e7d@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAG+EMmsC/yWMQQrCQBAEvxL67IA7oka/Ih7WbEfHwybsJCKE/
 N1Vj1VN9QJnMTrOzYLCl7kNuULYNOgeMd8plipDt3oIqq3YGKUf5iK9velyPOk+xTYF7iJqNBb
 +htpckDnh+pc+357spu8V1vUDO6rPx3cAAAA=
X-Change-ID: 20261228-ipa-four-fixes-7925da8d1e3a
To: Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Christopher Griffin <christophergriffin05@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798472816; l=1927;
 i=christophergriffin05@gmail.com; s=20261024; h=from:subject:message-id;
 bh=NasJ6EPX2hXNO7u9sB9RJ4uZ+Tes4GcoQBMz8HOo2vA=;
 b=vAYuKpBCNXX6Rw+Vu5EtLJjRn8pnkezDOU3ZlvNpPibJ1ODDSuaeON9CQfGtKDmeNhfyhKYDT
 1faZX1r+sP9BqmsrF+PGSJUIoEsThqZvySuUxW0gTdBf9IrTjx/NsIo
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

Compile tested only, for arm64 with W=1, after each patch. None of this
has run on hardware, and I have not seen any of the four bugs happen.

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
base-commit: 38541e1876059ae879107224d2e9e86d11bb7504
change-id: 20261228-ipa-four-fixes-7925da8d1e3a

Best regards,
--  
Christopher Griffin <christophergriffin05@gmail.com>


