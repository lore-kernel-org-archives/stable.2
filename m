Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797168131;
	b=L5QAIiqdFVOE7ZgUzgxlVurN7/VfHeUaevgX4Lr521lYdtbqXQ4IiEkoKWPf7oGvuvI4
	 czXx1MwZAtssX7OKSINWh/EpiTZQtKHPX2VfLJymDjXwu+Cwbntw2YbLVx7N6x5ukT9KO
	 e+FXcxlaWxomzPNUKVHkkerqX23A+Q+nHJlFRRxCY8m/qswUVHuigLw24zEwRDIg2P3Ti
	 QHkpMUJZM5PVNmD+4UmyiKeuX4PauewMX4rFRijsvO+yfAH78Pg3OMldj9uPzjiS104wb
	 DDy/c7xWK/Mu3BlfpsgonDIrw69VxxbWEvqgO3Bakaj9wJryz5vLfbZo9BY3VPnlOtg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168131;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=d+Da7j2A4HWwzcoHp8y7ixi8eFTt094tt/yUIjXEwRQ=;
	b=qF7Y2kizgaRHzbWcLBQKMyQRHXn1Fhw3t2qkwW3hyXoO6BbJmBSJTqaM9+A2pO+o2AhK
	 qm5kHkw9ag+twI7ZOHJ+nlySw018tE27nbFFGPcuJF6hewMxFVkEv7za432QSLVQG+Dr4
	 fSE7sBPGIR8WSBFWm5Ii+Lv7B5e5jEmaHTJ/PTG7D6gdMIp4fZQOwykWhT2cmhA0VkUly
	 oGMmbF/QhdZ+YYyoyRTpYGjGjRfLFajaRL8yeyrY/s3X0Ox/M0yuiCuyAtgyGECmSmPbY
	 x+MikZeO449uilZ21n1kE6EAzD17GcasYW7aveegGePzE/6HdYDiARcSxpBa4dIngTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jro+YhFa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24DE8606A31D;
	Sun, 13 Dec 2026 13:22:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jro+YhFa
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797168130;
	b=Xbza2wxiWFtot/7RAwNSbqc5xaIUspBFiW6dYsX4CQ6izK6NClYwv2pycczv6ZYmjExo
	 2HRsMTGRbnUlkne2ujEw0HCfeBLxo1iYLshMaonaI9lpEGALib6F9npE25UTGKZfbQLeq
	 sSmFWefuaE7Qf17OIrMmryK1Xk8XN7nav0Zl6FqSe2CfJmogBP2iQfOrTdGNY/kEHMMU1
	 wzJ0vIAoeBDtvV/P8NkUwSvvsxdX3mRtTdigeO1rU2HWF6Z9OCvt9tSV0HcM1L6UKsbh0
	 E37H9esGnv9Wa3gZe3Is9uuJNEvvO3QRnCVRrMHz7UGEcxnw83iV6VZiyssEsY5UUIw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797168130;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=d+Da7j2A4HWwzcoHp8y7ixi8eFTt094tt/yUIjXEwRQ=;
	b=NUQ9vX8jOoB+dz5RaT5Rr41rGefk0oEx3GnXIZ2N2z4RkVKKQKSxpYGl58LgvtqYL6CI
	 x0J/svmeASNG5A3zC5vRN9hcBGOplKW9u0scw1k6MSUR31JWO/IXvfAHylSZGOLLZJbFC
	 /thErnKrMRrHSk0Er/R8f90gVLKAGLx7HEKZn7L6YVj7xPYKsYEG7v1pqWDYRCrU4y7J3
	 pkf797mRRJGCMepoC0CaIJpIgkoql5LOQ6kDsqqq0xaKXoIiJDl8sSTp+AHqq7Jz1VQjO
	 5vYtk2YdWv+wDhe/okFcrLvLgMHL2EiVcb33yFL3uv65wn0TRKTBE6WDypO4ajcd6GQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 268941F00936;
	Sun, 13 Dec 2026 13:22:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797168130;
	bh=d+Da7j2A4HWwzcoHp8y7ixi8eFTt094tt/yUIjXEwRQ=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=jro+YhFaoPCjZ94VW5ksYBym8d+UkG4oZllLXfBs6HYYoDBohqnB83cyZ2rghV68t
	 26YBYqjMcsfqzJFBT2CyWW29xWfv8IYz9R3tsZ29Svsa5ZqN6gY/PsdRX55UT51Txt
	 I27n2X7wNbYnaaMROMkPrPdiHYOOkCANDinbVc5Dg9TVutA56myNtEbohwJ9a66Tx7
	 tDb6fH3GVB7pGhmAt9nSpVcVIP0Fcu6gbvxTDG6Q4kwxKZf20lc8gstj2r4A9EvP8X
	 Y1JQu7PHX1b1aeJCAFt5bJN7jSWTd8FhC2FvNdLJhywFZYPBBOj18fEnUkUtjbCAL8
	 tiuQg5CWslGCA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 76856534BA;
	Sun, 13 Dec 2026 13:22:09 +0000 (UTC)
From: Lorenzo Golluscio via B4 Relay <devnull+gollusciolorenzo.gmail.com@kernel.org>
Subject: [PATCH 0/2] soc: qcom: apr: Fix GPR probe callback race and
 teardown UAF
Date: Sun, 13 Dec 2026 14:22:08 +0100
Message-Id: <20261213-apr-gpr-callback-races-v1-0-64cd546c3a65@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAACcHmsC/yXMQQ6CQAyF4auQrm3CzKBBr2JYdErBKkHSqjEh3
 N1RF2/xLd6/goupOJyqFUxe6nqfC8KuAr7QPApqXwyxjocQQ0JaDMcypmnKxDc0YnFs4pCPtez
 bNiUo58Vk0PcvfO7+9me+Cj++Ndi2DzywGSF6AAAA
X-Change-ID: 20261213-apr-gpr-callback-races-42fb90e58833
To: Srinivas Kandagatla <srini@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Mohit Sharma <mohit.sharma@oss.qualcomm.com>, 
 Shawn Guo <shengchao.guo@oss.qualcomm.com>, linux-sound@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Lorenzo Golluscio <gollusciolorenzo@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797168129; l=1684;
 i=gollusciolorenzo@gmail.com; s=default; h=from:subject:message-id;
 bh=cel4ZkDiGt2zna6re30ogydRp6vvnFl8cxM9zvcRUO4=;
 b=ZG4JKiSkD7So3iXjNy3cQ8E6jklEm7psFbRBO93IW/eHJ+yZdgaMwK4y5fg43WCgsJcrFw2/b
 aohKHTU/3kGDyJYKwuYzyicVdzSwoGd0U+uSJp5JKDWHhh29W+Fbup0
X-Developer-Key: i=gollusciolorenzo@gmail.com; a=ed25519;
 pk=vjvEHm9EM/iCs/65F4jmg3XrFaZZvYGvZQRkjy5izFE=
X-Endpoint-Received: by B4 Relay for gollusciolorenzo@gmail.com/default
 with auth_id=1767
X-Original-From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Reply-To: gollusciolorenzo@gmail.com

This two-patch series fixes two RX callback lifetime bugs in the Qualcomm
APR/GPR bus driver:

1. Install adev->svc.callback under apr->svcs_lock before invoking
   adrv->probe(), and snapshot svc->callback and svc->priv under
   gpr->svcs_lock in gpr_do_rx_callback(). On probe failure, clear the
   callback and flush apr->rxwq before devres unwinds driver state.

   This resolves the probe-time q6apm command timeout previously discussed
   in Mohit Sharma's series [1], without the extra router-type branching
   questioned during review, while closing the concurrent svcs_lock data
   race and probe-failure use-after-free.

2. Flush apr->rxwq after removing the service from apr->svcs_idr in
   apr_device_remove(), matching gpr_free_port() and the apr_add_device()
   error path so an in-flight RX callback cannot outlive device removal.

Tooling note: AI assistance was used during audit and patch drafting; all
changes and build checks were reviewed and verified by me, with the
underlying probe-race fix runtime-tested on a OnePlus Pad 3 (SM8750).

[1] https://lore.kernel.org/r/20261022144130.2443667-3-mohit.sharma@oss.qualcomm.com

Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
---
Lorenzo Golluscio (2):
      soc: qcom: apr: Install GPR callback before client probe
      soc: qcom: apr: Flush RX workqueue on device removal

 drivers/soc/qcom/apr.c | 27 +++++++++++++++++++++------
 1 file changed, 21 insertions(+), 6 deletions(-)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261213-apr-gpr-callback-races-42fb90e58833

Best regards,
--  
Lorenzo Golluscio <gollusciolorenzo@gmail.com>


