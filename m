Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462748;
	b=Ry1eYbxwIg5bzZkGdgkWO2e+Bc80wNUcMZeNarh0h0F9AIiXpvbDuJMrGL7HyUBcEvlZ
	 gM+NU9g1i9LcfxsR+t98NhCqsJEPUtwkqfEjSGO72dkB/7jkN+HkQG24+ItDe5h1ZNYtb
	 zpl9m5eMATvXSwa7PUHz/xsyvDnqELscNGV8+kSgp4gVTIDHgZWO03d3Yk8UwEwSG9qmy
	 KXHKfDgIhddEujnYfucKAgJxKXMQmK5b8ltPNpYZ9iD+oEJFXbeLSZ8aIiLehE0u3zGZE
	 YSsXZ/eM6tw9CsU4Vh6E2nAbxgc6KqRlvtgp0f+9MjX+BN3ZyUVBvfG0B4eKfg4BH2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462748;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=fY3chDwir86ythBfHG5CFN+wcpHF5Qj+MU66EpkVFug=;
	b=wrOjWZr/baQ/GlQpIMWYB5FPuVEgh1FIKw/h8dx1Hc1GWKURTkc6RqzZRyCmDzxEE7II
	 kDAsnzcHdYpTmcRSM2roA0G5Hewm8+YNYgaObSUGd9N29XYwNYEkVHJ12k/f/SlRWHqMU
	 23jUmUMg/wML7HexMD+a4h8HiVRDwLyoFlMrdf+Dk+shRw+0/8ZHaHkoTnUl4XbYOici8
	 SzMhY+0/471jSv+Dge7g81iklq40EHiY4/rgHHAAEL9ERvEcDB9wBl2u0Glo5IzFPfIdx
	 Z0zp1+0YXdm7roceMG8dvrI8Qp6tQg6oWVGfQf56mM+ktpTYngS80YT++9FnnH0sC/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VDqhXCPA;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35CE6606A685;
	Mon, 28 Dec 2026 12:59:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35CE6606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VDqhXCPA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=fY3chDwir86ythBfHG5CFN+wcpHF5Qj+MU66EpkVFug=;
	b=VDqhXCPAgSuS1/ds0NzRRhkq8ayXopvSQtD9LGt3kiz7y7V6PEP1Z9to8/1pCz
	c5pDUvNPZUKNAP8QBw0/8jQ1NUisdtaGn+flAXDWi63JL39NpRLIBjuh1azLT2z7
	D2t14MRJJlPLheAe15TOeAOFRH/Ie3QAa2ikUG7l9vU94=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3l0UCXTJrR0hRTA--.22221S2;
	Mon, 28 Dec 2026 20:58:43 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: vikash.garodia@oss.qualcomm.com
Cc: dikshita.agarwal@oss.qualcomm.com,
	abhinav.kumar@linux.dev,
	bod@kernel.org,
	mchehab@kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 0/1] media: iris fixes for SM8250
Date: Mon, 28 Dec 2026 20:58:39 +0800
Message-ID: <river-08-media-cover-20261228@163.com>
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
X-CM-TRANSID:_____wD3l0UCXTJrR0hRTA--.22221S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxU4fMaUUUUU
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6wO+wmsyXQPrxAAA38

This is a corrected series containing only patches authored by River Zhou.
The earlier mixed-author series was withdrawn.

media: iris fixes for SM8250

Testing was done on Lenovo Legion Y700 Gen1 (TB-9707F, SM8250-AC)
with Linux 7.3.11 and the corresponding board support.
---

