Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798475024;
	b=2PEomhrkX+JgFmLA1lHjJUSHkLnZsGBXudme464vQrBT0Gdlb6krmunnuVXwjKxjunMG
	 0NdEhS71BAR+sRM/ieA2kz14omKK17882Fy5jJ6ptNOgQMEur1t1pjuTmYI0NL7oTUWJ/
	 TbdSqGtXuTdqYuIEZITCF0rduOUbr/3AxcavxcltKc+uA0BGEr8D50H4BhndETI7wanUC
	 vRayC9MX+W5hvHxq+y1EPVQSjPDS3iToO+nAcED6L2JlKxEr2fB1izn+v4ZzVG9aSYJok
	 0PmZzMVvBsOavRl4Thw0EaU123+H9dDbWC5v0zvp8iWWH9oKmpfcf8XwXbRcbexyhbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798475024;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=cYlyP5xiSPp1KHiTjJQF65+KQagJQRmpw98bSBBzBUQ=;
	b=oELehzQILbG+c9+TAS028QPy22bCsPmx1chhclsEhicf1j7DyJ9KY2EgthoIQBkfS7Nw
	 J3q8VZaozmBCq4lW/dlNEALut09S/HncjY02H2TASPN9kkg+sddIQnqbWLDW0/cTB7+ei
	 AXzojgNWcHDQ9cLcgCgTFtpwFaLziL5qLnbygCFgL6T2VbA5GpDgCEQjBZHQxTOVomgDe
	 knb1A/Y0XFr9ukr9nB2IKZ7y2i6zt7I2k6GhMzCfEw7GpgK1/D6fYVHHRqpglKNe+SWAq
	 XivpomMRDKj7phkYmUmkYYAa5LvOSV1VKNe24ZQR6zJ/DaRnAb+E/GlfTFzkHYtOwmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=iS8UbkJO;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E818606A31F;
	Mon, 28 Dec 2026 16:23:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E818606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=iS8UbkJO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=cYlyP5xiSPp1KHiTjJQF65+KQagJQRmpw98bSBBzBUQ=;
	b=iS8UbkJOC3B/TueW3M6+WR9LsfgukDD7Fsaf0/5ITmpZuKDZMjjfCdckebGk5S
	LqPPaKvDwk+mezoqNnOQAMX5YLQMZHGDSD3vdxYj6wjINL5hlIbJAkSOu/tBjV0H
	4MkHJcV3pdYDyk83CQTmzSPMPPoo3pduvQlPILEbMKXf4=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wD3V2X3jDJr7DV0RQ--.25976S2;
	Tue, 29 Dec 2026 00:23:19 +0800 (CST)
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
Subject: [PATCH v2 0/1] media: iris fixes for SM8250
Date: Tue, 29 Dec 2026 00:23:18 +0800
Message-ID: <river-v2-08-media-cover-20261228@163.com>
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
X-CM-TRANSID:_____wD3V2X3jDJr7DV0RQ--.25976S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUcasjUUUUU
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7BjIzGsyjPiQaQAA3k

This is v2 of the River-authored series. v1 was missing
Signed-off-by and had checkpatch issues; v2 adds the
Signed-off-by, commit descriptions and checkpatch style fixes.
checkpatch --strict reports no errors, warnings or checks.
Please disregard v1.

This is a corrected series containing only patches authored by River Zhou.
The earlier mixed-author series was withdrawn.

media: iris fixes for SM8250

Testing was done on Lenovo Legion Y700 Gen1 (TB-9707F, SM8250-AC)
with Linux 7.3.11 and the corresponding board support.
---

