Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798472850;
	b=4EwAmoBXpYPM1A20IjLbj5SQsJARmmyijR0TWSSGCKjz4+iq579ROmLDxt4VBbjRDrQW
	 uos6udSdaw+2n94Jqx4PJ7WMZunxE13MQU+mYMvWpiBwW/tmOlvXQJ5qPrN3N6WiRUS8w
	 ZIqWflsj/62tyzEMNttugvcn5kKjP2K2TiHchFZeZpaOBeBy4zaacrjsj9lzZbVyRu8r/
	 bQX0vjD779dUbZMP0SIHfZRK/lHRDCGTxH4T3xf9UHjgk5GIKkxmmAawjSyLe45dMAyrl
	 TivENqTqdZrcvr1GMd0O+PGIhDxHVEedDCcbmmpK32EeDdHUyiN69iP9WwtoIIUeC1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798472850;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=yJsH9BJJvlczyQsqQFOjPqYOqX6+Uc/IGB80M2UVUZQ=;
	b=eHa1hTcqq/gTAitVTqaNq/W9Cd5E6cCq5P91SSyFwcRKNGfTE0kw07COQ87XpOXwzRxQ
	 U7ymAy2kk60iQS6PSbKBW7ORq/xVHKQbMVtfHfVnAF7A8DcNHld/KaoOVRtbDX56xmiFg
	 DK4p+mJh6G5Ck52c2NCBy9H+3MFT5jMxXst1yo7QEbY5iW8ojUrV5Y9up3Vm7uDL4qyQa
	 d2yM7KTX0vgJyCXlBpiE2LOodpDNXFCIPOoO/lEmaRgzcRs5DVRO3ERPiZZGqhnLKoA+N
	 99qUdkXUKr8D2iO8SIB6SrbmAn3vL1ZMrfdxiS/daBDZo6REn2+2T5BnXCS7iyTP/Cg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="glm/vr+M";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11719606A682;
	Mon, 28 Dec 2026 15:47:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=glm/vr+M
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798472849;
	b=BXVzqZBFU3PzVGUx8fKNcZ7pub/fhGcCus0G92sy8TsYIOBPZP6iPI7ZJYdyaFLCoW4V
	 P/qtGGoWA+ccMfmdtthAxfwG6jQv9pKpUwHPS4sWN5u31mWHNBgxHWXTE3I7f1iO/iG/O
	 q7oBSKX4vEaq8ljUb097FG0RiRrHa98a7AMlDBQC8vSu2gnVdRZg2FZL329XHf1fV5aHP
	 +gIyJEc32U6ruPO6fkihQHn+TlWrX+3oLO0CUKfo1omTwdyMfCYsDLzC0gmmZtdDkLmxT
	 cmBktT434txsKTdclGjTYtCZlzeV91Cg/9r0n/lFV43uxofzsUcBjIEy1f/zjddgVpw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798472849;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=yJsH9BJJvlczyQsqQFOjPqYOqX6+Uc/IGB80M2UVUZQ=;
	b=m/Q8dffLiw6ShIR9IsJVQ5ppWKe2UkyoTW2e7VgUoDZHJ1qofdTgsxSEEURcha3SU8ON
	 YmQoWRr7fLYLKio2vqD72I/QY2XL4z/67RW3pHuxOHHGIXh7mPayiXSftuf5vwPMm/YV7
	 N0wacKA1yOGLr25Es3fhe2AJ04GrE5KyYntP74XWtBLAynkG7APql4RmtsRmnwKNjxFL0
	 HscYNWpcAxmzhIGIfzV1Kx8zfHC0SR9BdT+irx6XXRgbwpn567JXctxcmq4Evg3ybk9Ps
	 mc6IBLV2eLw7hvemTKNc6WcAdw7gRb5zIvJM1zkJb0CI/0o5b1vs2ZbxOEKlrk1cyPw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1D1FB1F000DB;
	Mon, 28 Dec 2026 15:47:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798472849;
	bh=yJsH9BJJvlczyQsqQFOjPqYOqX6+Uc/IGB80M2UVUZQ=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=glm/vr+MYQLD65vreKOKpiJSgiCCuDuBaX3ZYaLVuf/iu8uXAhyp1CqyFC+E16KXc
	 7q8hqPqdSUxeGBMJzwqAzqKujr/m7YjwxnsihOLh6KGrMCtsgfA0RFJsSya3c9pxEm
	 Kovuc64t3O01oKE13Oj8MWjwxciW/XDCt7V4AzsgZfnexGROMLz6TfBcaB5hR7Sb97
	 mXGSg7zWknREngKYRZQ8yyZHKnkjV30CLaxx1lO++iM5QXsTWRQa5BxsjyVXIQA49g
	 amx8uJHsRWMPHr2fkJDOUPvs38ou9ah43TiqoYOCbXVRl40b5X2ewmlMvT6wAO0hnV
	 Qxp6aRNEcPSeA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A372A583B9;
	Mon, 28 Dec 2026 15:47:28 +0000 (UTC)
From: Christopher Griffin via B4 Relay <devnull+christophergriffin05.gmail.com@kernel.org>
Subject: [PATCH 0/3] mtd: parsers: qcom: Accept partition tables with up to
 80 entries
Date: Mon, 28 Dec 2026 09:47:28 -0600
Message-Id: <20261228-mtd-qcomsmem-80-v1-0-2c7aaee8ff16@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAJCEMmsC/yXMTQqDMBBA4avIrB1IBq3Sq4gLTcZ2CvEnoyKId
 29ql9/ivROUo7DCMzsh8i4q05hg8wzcuxtfjOKTgQw9LFGNYfW4uClo4IC1wZIqKv1ge1MVkKo
 58iDHfWzav3XrP+zW3wau6wsP3kvjcwAAAA==
X-Change-ID: 20261228-mtd-qcomsmem-80-52725df1b074
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Manivannan Sadhasivam <mani@kernel.org>, linux-mtd@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Christopher Griffin <christophergriffin05@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798472848; l=1428;
 i=christophergriffin05@gmail.com; s=20261024; h=from:subject:message-id;
 bh=qruqK7JBBlp3+ff7vENxRtRCxW1Yfs70oMdNEYCi5WA=;
 b=bL3mgtssgOJYqUfUPc2PpOD8uyHhWt6euj0EFlyzsRHGfkfB4gSpIOTE3n42W/Tu3p9CI5H7t
 zobKQ0NStuRBwbI4Lsa2Zj0zuo708FXxjhtoa67j9wahDLBe4vJqMfB
X-Developer-Key: i=christophergriffin05@gmail.com; a=ed25519;
 pk=oa9tkTNpiGoFWdGvpDHXLSobApmsh9BfrJRJrRJAvWA=
X-Endpoint-Received: by B4 Relay for
 christophergriffin05@gmail.com/20261024 with auth_id=1309
X-Original-From: Christopher Griffin <christophergriffin05@gmail.com>
Reply-To: christophergriffin05@gmail.com

The Inseego FX4200, a 5G router with a Qualcomm SDX72, has 56 partitions
in the version 4 table that the boot loader leaves in SMEM. The parser
stops at 48.

Patch 1 fixes a missing length check that is there without the new
limit. Patches 2 and 3 raise the limit to that of the vendor's driver.

This version is only compile tested. What ran is a backport of patches 1
and 3 to 6.18.68, with the same code changes, on one FX4200, started from
RAM. The parser found all 56 partitions. Two of them, and the first 16 MB
of a third, had the same checksums as under the vendor's system. Nothing
was written to the flash.

Not tested: a table that is too short, which patch 1 refuses, and version
3 tables.

This work was written with Claude, an AI coding assistant, from the
analysis to the text.

---
Christopher Griffin (3):
      mtd: parsers: qcom: Check the length of the partition table
      dt-bindings: mtd: partitions: qcom,smem-part: V4 tables hold 80 entries
      mtd: parsers: qcom: Accept up to 80 partitions

 .../bindings/mtd/partitions/qcom,smem-part.yaml    |  2 +-
 drivers/mtd/parsers/qcomsmempart.c                 | 34 +++++++++-------------
 2 files changed, 14 insertions(+), 22 deletions(-)
---
base-commit: d9b68b04256078f8918d9f6bfeabcc85f98aa83c
change-id: 20261228-mtd-qcomsmem-80-52725df1b074

Best regards,
--  
Christopher Griffin <christophergriffin05@gmail.com>


