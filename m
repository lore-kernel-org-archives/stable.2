Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462141;
	b=KFsckNONjqjJNNhKxipkJwcneBbFuCmnXWDhH3YlwVMk+jvyAl2Znmief9HbvZLC1h+M
	 0cA9ERzbzmqxFHjRL9etr1YRAqktfr6r6aCj/H65A8Lr63prWQkwbkKfqLW7DdG0F2KRU
	 rvtMXPXxVAoSghMtgZh793ax6K6YhWSowVsOJA96NSEgG4YJwvoC2XeH5YlAwWyxzOWVz
	 RANx+t32LIcajW1x3T6KtZcZ4DzNNcSwvsxLuWJhdwcvMKNHsWdw9h7SaSYOLxFjPoVbX
	 JQVirZPKPKjIi4ZjXf1pazcVv9Ft5ctPtraIIorKEj3U5EHiSFdoGysmKs1FW1SpgHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462141;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=+M5fIL572uTIdOCglQelg7j/tRjEgl/OsNiHX7Nl8gw=;
	b=RGAdcU7+y1IW3hP6CW+Eb4Fp3dmYew5ouQgUSZ6jeyytDd8DzEyxqUxI9D+e00Z98dYf
	 ccXM15ycYG34YWzND7LmRUtmjRHBHK0tpWGBYkCeX6ctXbHXCj8nNDdNNx59ucAEjxzGa
	 YLRCBLlrtzqifBpDXrvrMUVsepJGhrGYF7A8Tc3horngcWykznYEuftEgxMZJLcgTr7Xc
	 zMm9D+q+Bfc4pXy3pz68EQ7H6H2DCPtRKdm2yOVvwU4+LRXeUsc9ukrD36k3ILJHb80yq
	 BPy7uHIpdlSIZcK15+5Gymbyv7U966wpTEaC0hUdSY2F7dkBfggWde2FlZgCiImf7/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Md8nn9Jj;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86DF8606A696;
	Mon, 28 Dec 2026 12:48:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86DF8606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Md8nn9Jj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=+M5fIL572uTIdOCglQelg7j/tRjEgl/OsNiHX7Nl8gw=;
	b=Md8nn9JjuHrTGzkXmHLENox5suXGayz8+NhtEuaEvDQY3L75BNN2yuU5DiMHA+
	WIigzPq1J33+j5V6D2VWZGsC4l6mmFbJNle6YLHWvwnsJP9xCEEGul6Eu8xTghJB
	2/w0NhrsxPBSyiRAYkKzLSTmvMMYxJt6Pb2XK62V4VgU0=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3_9OMWjJrxH2eRg--.57148S2;
	Mon, 28 Dec 2026 20:48:13 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: lujianhua000@gmail.com
Cc: neil.armstrong@linaro.org,
	jesszhan0024@gmail.com,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 0/1] drm/panel: Novatek NT36523 support for Lenovo Y700
Date: Mon, 28 Dec 2026 20:48:08 +0800
Message-ID: <river-02-drm-panel-cover-20261228@163.com>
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
X-CM-TRANSID:_____wD3_9OMWjJrxH2eRg--.57148S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUcsqXDUUUU
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6w0hJWsyWo2i3AAA3S

This is a corrected series containing only patches authored by River Zhou.
The earlier mixed-author series was withdrawn.

drm/panel: Novatek NT36523 support for Lenovo Y700

Testing was done on Lenovo Legion Y700 Gen1 (TB-9707F, SM8250-AC)
with Linux 7.3.11 and the corresponding board support.
---

