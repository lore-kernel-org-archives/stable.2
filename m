Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797041738;
	b=VZXOpKUNzmPbKbAueI7e1bxo3atXoND+jF7Xlk8k2LIqBRa1Pe6F4jGWg0XsASBwGNzC
	 QnnzNvtH5ziC2aL7REndvPRj91KaC82mjfQi/0G+C4jW/NgzrgcecDFQSGFu1+ct9ZC9h
	 cfv0qLUUjspCscQiGQPzzehUUmQfj94yHj97rOLdNVqUY6K+t9e/EA/Fg67zMDi2RtM8h
	 K+ldbzrrQUAB6DkgbmIrxGIXeVHeyG8+ZOIXLdjmBrWZiixFHfyPUq4BVptnEGYEEUvbf
	 KKCNnc49aIxSqqVHk742Rzuy7V4Gi04JLoYz8+t3NV0qY5E+lhvsM8xi9mKYw9ji95A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797041738;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=QPt23s4/tzANmD/eQxV0/hSZ1Dwv/gM6BtUrbxy8lM4=;
	b=oEdSNnhiP+E0S8PIH+mihFm/mYgEPq7LqGZSCJuq4G433/+wSNeKRyB3n0zLoRvRBrAY
	 M2pTp8Ci1HPB6/Z3F54+ZApR2ChoQ/kvAxPGHKXpyOAypWCp6k7LCRkeiirx2bF5Khplw
	 3n3b6HLOaOp4X0SG6Hj27qr3vZx5e7HPeMxNFCGHO36bFQbZyHeMFmG2fUxEqcv6dpjcv
	 l5O8N2t7uw40WF6QzzfkfMI+y4W3GmTruEtSxpa2izusIATyGj5PePkrrI38SbiDYl7wV
	 VR+72K8CBmZTgSW3VP/WXoMAeTochXFfl6mNADZlGTUaY5AoaUqwmdWUNx403oca0ig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YUAeJlV8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6488A606A31A;
	Sat, 12 Dec 2026 02:15:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YUAeJlV8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797041737;
	b=gZsS/XlE93GaQWApVdGmf+8bm/59yCzihmhtmhLA/2X3cuuCG9a2nhRxStBaQNfVw9t7
	 loJtW5x0bNzA+HQ835xiLriWJAdTk1dwNdTTvCErHcjN1qz7B5sX7GGW7ywSwm8DPwMR5
	 kPaW0np8zxiOeDS+UH4BV5b8F57AAxRbTnjisD3imL9gZCrmNvSkwhObM62rkBHUABgxP
	 vnubDUuD9hfOf5q3Iwwvrk8g/yu990y6d5i1vYNvvRCzoKEQYXzbxWIrbCq9wn+3MIz+9
	 N1CAuo0EtScniOnITVWIAiKKUj9Gad0MIQRtZwnpeAPeo8mkrtBQ8iRMwMVUN2EguWg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797041737;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=QPt23s4/tzANmD/eQxV0/hSZ1Dwv/gM6BtUrbxy8lM4=;
	b=l2xeNm3YndHRW7A6HW+xpDt5kTl+nnpMj7/bHhQ+RYpHIu9P3qqpOiReOXkaFq/8qM88
	 uhB2w5cUwHGtOdHoYkTlSKej1pRhXLFFdxC1TZACFw053OGxhFWaOIQPgJfDSUJ8bSOGw
	 onGqCQq5kD4cbTLPcgeMTghBAIYvf7+FsuGFA0IO8Ckgb45AzrwPdBPqJyaOeRXpFpb7Y
	 rnvY8vIXeNN1KdYBEnUCCFRm1e7sqn51kNVxU6OH1sNpJOToqd3fkCwQLqcsnuesmj3WZ
	 frgzSWjVszXf7ZU0dwlSydokx5NBjSjflFGpuiNFPAVYsvwfA7b6gGX1ezBrK6dDxYw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 71AE11F00936;
	Sat, 12 Dec 2026 02:15:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797041737;
	bh=QPt23s4/tzANmD/eQxV0/hSZ1Dwv/gM6BtUrbxy8lM4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=YUAeJlV8arpQWCNtroj0jFYj3nDQP7RmmLjFYjK4PcpMmORN3wIhgNOUNj6hk/siE
	 u+Df3pM8hpuzDSeuSuAOgPRVRzC51YQ5jyC8hBpiRFtcUA8uaL7Af/4rnpPAJKjLPi
	 Q3+pCjwxGM/XWyx+wtqRczMC7FM+BK9FbotCFErxx4Gt2A8hv4fmwSPKxYd1hj0Z+q
	 0lAPgnp3vTLMG3aBYq7HIBKEijr7r1SxGpOi/2wc44tXNh9Jl9F+WWv1Vuhf+1LLyU
	 gOFK6lp+Y/cyDVeo1Ycp/TmSd1O/W9H7Ft/kSbqt4wbj1MR/Om83pMnAaWopzFbFjj
	 jSnjoxF3VykGA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F10B752BE8;
	Sat, 12 Dec 2026 02:15:36 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Subject: [PATCH 6.12.y 0/3] Three wireless fixes for 6.12.y
Date: Sat, 12 Dec 2026 02:06:01 +0000
Message-Id: <20261212-wifi-612-v1-0-25650eef67bf@certik.com>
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
X-B4-Tracking: v=1; b=H4sIAAmsHGsC/zWMSw7CMAwFr1J5jUvjRQhcBbFIUpcaoRTF5aeqd
 ycBsXtvNJoFlLOwwqFZIPNDVKZUjtk0EEefzozSlw/UkTVkCJ8yCJaJ1nE05Dq/c3so+i3zIK9
 v6gi2NdS+4fTjeg8XjnPtVDN4ZQzZpzhWpJz6eZquWPn234d1/QBiQg24nQAAAA==
X-Change-ID: 20261212-wifi-612-68ec1280a789
To: stable@vger.kernel.org
Cc: Johannes Berg <johannes.berg@intel.com>, 
 Yuchao Zhang <ndaugoing@gmail.com>, linux-wireless@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797041161; l=1620;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=XjBJXslwCB7T5sUYmrj7t3EHGayr7hJfdDbiMV139/Y=;
 b=cB71Ga6qw+gx4dxeGfyjB9/U3MoLVf948Hi0VUBCJjxzOF/FVjMS/ir1mNqH1BcGU35Ov34pc
 cWZ79F0gilhCm50Sor+U0+x2pKd83VZZf1IOxITZ+1SrBQZa78GG+FP
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

These fix CVE-2026-98829 and CVE-2026-98424. Patch 1 drops a reassembled
fragment chain whose total length would overflow extra_len. Patches 2
and 3 undo a wiphy network namespace switch when renaming fails, and
move a wiphy out of a dying namespace even if one of its interfaces
can't follow.

Tested on v6.12.121: allmodconfig W=1 builds of net/mac80211/rx.o and
net/wireless/core.o, base vs patched, no new warnings. Both kernels
boot under QEMU/KVM with mac80211_hwsim, register phy0 and phy1, and
pass the cfg80211 KUnit suites. The overflow and the rename and
namespace-exit failure paths were reviewed in the source only; they
were not triggered at runtime.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.

---
Johannes Berg (2):
      wifi: cfg80211: undo netns switch if renaming the wiphy fails
      wifi: cfg80211: get the wiphy out of a dying network namespace

Yuchao Zhang (1):
      wifi: mac80211: drop oversized fragments to avoid extra_len overflow

 net/mac80211/drop.h |   1 +
 net/mac80211/rx.c   |   6 +++
 net/wireless/core.c | 115 ++++++++++++++++++++++++++++++++--------------------
 3 files changed, 77 insertions(+), 45 deletions(-)
---
base-commit: 9d1a0a88d90ae4f45ec1a123b0a20ffd35ae54e4
change-id: 20261212-wifi-612-68ec1280a789

Best regards,
--  
Dickson Wu <dickson.wu@certik.com>


