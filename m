Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617876;
	b=LnC4asFLTuajUSGHtCnWpi8TPoNFMfeAh2GAlXrlS7Y3L6xCfqPZLKK3cYxJOIkWbKW/
	 rftx68BgBilwr+VpbpH5H2QxteZlm4dJaTmIUhy0cwIfGJLTiaZLII9QutFXK+n010K9s
	 jL8mZetXftR7WdY9v86zCsXcy1E+2xtFO96oaEB44egFhOoOA2yyeWw3cJZRwqi6pEwbQ
	 qdk+mEHbSR+3QMBLZwE2EtUFDORrRaeIjmSOTAQ7uff/0gl5mAKjz2LZfqDc7v9ygORvF
	 jLWmVPWJliGiI8GjgzeH849s5GPVkVU7ISt78BiDNk7vDG8zLBSBlnaB5MyLXU6dZvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617876;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=YtYxIULRSq3qdaNiPieTMLrL5UMWJGzvMCAQMjVH+lw=;
	b=qAXhvnO/o7vCW3PJKMynOzKbMkgxZylhS50AfEt0yZrI9jICj+/tkjVoukyAYNOdKvUI
	 opK4O5qj3uJkrPgqgV9gJ+O8Za9u3jn0mmV0eFnutB4WWjlxGsnHyX39+0mzHVI5CcFjw
	 c5GbBRVLoABfrf128CapEnpzFZTjCNRzXmoHH9HBQnL/fjmtQKa3TlB3g7GkkFBqCUcd/
	 a6Z8FSyAoZUhgXkdjZdOEcUXoHHILkBZkKBda7aYHnfF96QO2CDFo97uHQT68IaFobGCx
	 eRQvvMpEFm0DSL9llASGIsc/AwHznQi+4MLnZ0JbZWLB9tN1y7rM1MBHNe8L4hh3hDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=DJhNlhTi;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4084D606A31F;
	Wed, 30 Dec 2026 08:04:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4084D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=DJhNlhTi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=YtYxIULRSq3qdaNiPieTMLrL5UMWJGzvMCAQMjVH+lw=;
	b=DJhNlhTiHTmAAStpj1dlsEWSq7I0nWfKuyS6dQ5slexz2vAbJiJr8CjkFe6+d5
	tSgwQ3CgisPC1HOs7rwkQKubjdGNsWcsX228I7Ooz7xII/rRHVp0tlmpxshdKylv
	wxAns/6WFJG5pERmSoOQ8cDAJK/9MRiu1yLBQh4mEkl7Y=
Received: from NUCI9.lan (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3Nzz7ujRr4FhMSA--.18640S2;
	Wed, 30 Dec 2026 16:04:12 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: vikash.garodia@oss.qualcomm.com
Cc: dikshita.agarwal@oss.qualcomm.com, abhinav.kumar@linux.dev, bod@kernel.org,
 mchehab@kernel.org, linux-arm-msm@vger.kernel.org,
 linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject:
 [PATCH v3 0/2] media: iris: SM8250 HFI Gen1 EOS fix and VA-API support
Date: Wed, 30 Dec 2026 16:04:11 +0800
Message-ID: <179861785187.15064.8809868865937636997@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:_____wD3Nzz7ujRr4FhMSA--.18640S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Gr4kCw18tr1xZw43XF4Utwb_yoWDKrbEv3
	y7XasxXr4xAFZxtFWYyrnxZ3sFqrsY9r1DA3WFq347try3GrnxJrsFyrWfJw4xZFsYkF1I
	yF90gr92kry3tjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU1tl1PUUUUU==
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7BzV2Ws0uvyD1wAA3x

This is v3 of the media iris series. The original patch combined the
SM8250 EOS/drain fix with the VA-API and 10-bit decode support. Split it
into two logical changes and add proper commit messages. The lab-only
module parameter from the previous version is removed; the SM8250 EOS
quirk is applied directly.

Testing was done on the Lenovo Legion Y700 Gen1 (TB-9707F, SM8250-AC)
with Linux 7.3.11 and the corresponding board support.

River Zhou (2):
  media: iris: fix SM8250 HFI Gen1 decode EOS and drain handling
  media: iris: add VA-API and 10-bit decode support for SM8250 HFI Gen1

 drivers/media/platform/qcom/iris/iris_ctrls.c |  8 ++++
 .../media/platform/qcom/iris/iris_hfi_gen1.c  | 10 +++++
 .../qcom/iris/iris_hfi_gen1_command.c         | 38 +++++++++++++++----
 .../qcom/iris/iris_hfi_gen1_defines.h         |  5 +++
 .../qcom/iris/iris_hfi_gen1_response.c        | 35 ++++++++++++++--
 .../platform/qcom/iris/iris_platform_common.h |  2 +
 drivers/media/platform/qcom/iris/iris_vidc.c  |  2 +
 7 files changed, 90 insertions(+), 10 deletions(-)
---

