Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798439456;
	b=HW1CRFEs99mDWYGP+s3OnW8vQaGXZgtO9GrbVfKLE/pIFBERedEb/qWV8QR/VUJDf0nh
	 HIODGpPsOt5v3oJT1gEF3wtbIdwNhhSBjFBDjpQmL0V0G//Wso/AjdD/gUvumsvG+rSOn
	 BrG71QnaMRy716ax8sIGo0dnXf9974l3Bx4r/P4ndBcocy9YvMl2rgn3+VrxKW+Ist9ly
	 sVNbe6zBkSdnCi/NjrNfMCCGMReaAq7ljVpF5CaKTDVkAgtm7NfCrz+PQtVbliEFD9N7Z
	 rBdY1t7EUTxFE8N1aroC52wz1aTO9pgSD96lm3oMjC9j54Sa/9J/7Zzm70DXyAaCq1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798439456;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=nMh69raCSCj/ckOCpDkRah+lVWZr/VLgadTpYY3qB10=;
	b=PzMy6T2FcQTufy+gy2o+4kB2EbkldgVYu3lhfEKOOTAKyR58VcwN2KOkDa6uLge3RdT7
	 0KvyxUoD+Xxm3CVaZApBdIXtttA42mIYsLHft1tblUpq7Bi8s5lYJvNL0/RXFrIe3YBf1
	 c7k22BAgJVsCTjLF5fTSGZIdMFdP/VbviF8jU3AHN4KlOmMIFsKSHw77rbj3lHGJmPgj/
	 qesRLF5UdK60C4KL5inaoj/I7V37USPYaG+jm3RJ7L0/iTzR8QYrzM0Xj7mnRjsUCV5HM
	 AmMIyxvL7efQUQncV3+Iwbi5fssGe65FLZydJ9qJ0qfl3/GVwmxQq/6qO28bCS8q8wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=E2uE66S7;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DD26606A682;
	Mon, 28 Dec 2026 06:30:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DD26606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=E2uE66S7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=nMh69raCSCj/ckOCpDkRah+lVWZr/VLgadTpYY3qB10=;
	b=E2uE66S7jpQCPhSfoocG+X1FgYG+qQBIkn6TtNsay2QiW/qQrA19rSHQsRh6MG
	yD5RibM2Amh44IVvcL2y08i7fSP1PQENEf95rmdxLp5huCXXkRVNEpJZzWKtLfl2
	am1yrKKJl5/qQFRVwXP3avL18I+CeOvxS84LsBdlxHhXQ=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wBXH8_VATJrH7pZRg--.56320S2;
	Mon, 28 Dec 2026 14:29:42 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: vkoul@kernel.org
Cc: yung-chuan.liao@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	srini@kernel.org,
	david.rhodes@cirrus.com,
	rf@opensource.cirrus.com,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	perex@perex.cz,
	tiwai@suse.com,
	i@seaslug.moe,
	j@metarealtyinc.ca,
	gregkh@linuxfoundation.org,
	arpith99@gmail.com,
	hverkuil+cisco@kernel.org,
	sakari.ailus@linux.intel.com,
	linux-arm-msm@vger.kernel.org,
	alsa-devel@alsa-project.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 0/17] ASoC: qcom and codec fixes for SM8250/Y700
Date: Mon, 28 Dec 2026 14:29:38 +0800
Message-ID: <03-audio-cover-20261228@163.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wBXH8_VATJrH7pZRg--.56320S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxU3j2NDUUUU
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7Bbc4GsyAdYgcgAA3a

This series contains ASoC: qcom and codec fixes for SM8250/Y700 for the Lenovo Legion Y700 Gen1
(TB-9707F, SM8250-AC).  It is a focused subset of the Y700 out-of-tree
work rebased onto Linux 7.3.11; each patch is intended to be reviewed
independently by the subsystem maintainers.

The series was tested on a Lenovo TB-9707F running Linux 7.3.11-y700
with the corresponding board support.  Generic fixes were also
validated in the full Y700 tree.  Some patches are RFC because the
board-specific driver/DTS still needs mainline review.

Please review the individual patches for details and test evidence.
---

