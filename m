Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462009;
	b=qlE9+xTMRouzjyv63T9t4rWbR/sOwIR1t1JzzGZ1MYY58213rzspar1Duww/Swn8Gn55
	 mR1MQhmdhD/EUR2/4neNIredmEaQDZL2tqjvx0l3TgSn1bXz4zTY8Kp1dBTxCTziXEOhQ
	 jVaJaQqhX402I7zld+oB1n8eMmdaqy4R4+YL5cGRwE2y82mFQ5vpX0QQOKuhF6iUd6mfF
	 LS57f6QgJm4gjmAfiYu/9BSm9BjXHWrL//uWLT07yU8qJIo0ymounD9QdQXfXtyqH9Fm2
	 r1dSjhJv+ftDb92Bomdj3PwpYFNJ6/TfNPBuYPxedwnD/f5FFV5APCrW2JPivgTctog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462009;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=9/mJuAqTqDGGpRLnp1DApMAKz6G7PlyXG2M3N79BOf0=;
	b=tNx2gFH/zOH1SnfGg/Qu67svVv+TWNd6XEjjrXRAoK0nkuCxTMjGsuM3K5dGXG6mJ4F5
	 H7WLrpPWbE8bV40XRVc3eCYn5wiB+93YBO88NZ5b/93aisfQ/U2gX0JPOr25U9BfX2fGI
	 xtpoSljGe1sBHdL7+HKOzLP9EjXgrUE8sgaVV8hVEwobbnDYCUDilV1ZUXta73zf8G6mm
	 2qy+QF5/7u9Snm9jWiaGrhcOZdmmmCaDEBmMvrdkul/ECYPtVAhc2z+GVozQaL+EIezdW
	 Nxd7UdZwK9BPA+ryHYYOBmW+GdoUXdGaVMYTcJYD5/UdrnzkgMZb2alI3HwazwWN2aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=HXH8D82b;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F40A606A31F;
	Mon, 28 Dec 2026 12:46:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F40A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=HXH8D82b
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=9/mJuAqTqDGGpRLnp1DApMAKz6G7PlyXG2M3N79BOf0=;
	b=HXH8D82bK6ZQ+vXnEpHcnRQN3B/MqfxMimMQVsyeEIeUOH3AbZMAa6uwUQ8yMz
	crNh5umx89y2x1Y9qbxK7vZARYI1avKGNEYPjCYKjEqDltykC+o1FauHTzY+E7vF
	Uh526mrL8BnmTVBDyVm4WuaAZzv5d9O2ewRDf/xN0d+Uc=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgD3P6O5WTJr6DrzOQ--.4232S2;
	Mon, 28 Dec 2026 20:44:42 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: maarten.lankhorst@linux.intel.com
Cc: mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	robin.clark@oss.qualcomm.com,
	lumag@kernel.org,
	abhinav.kumar@linux.dev,
	jesszhan0024@gmail.com,
	sean@poorly.run,
	marijn.suijten@somainline.org,
	arpith99@gmail.com,
	hverkuil+cisco@kernel.org,
	gregkh@linuxfoundation.org,
	sakari.ailus@linux.intel.com,
	j@metarealtyinc.ca,
	i@seaslug.moe,
	arpit.saini@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 0/3] drm/msm: fixes and C-PHY dual-DSI support for SM8250
Date: Mon, 28 Dec 2026 20:44:37 +0800
Message-ID: <river-01-drm-msm-cover-20261228@163.com>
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
X-CM-TRANSID:PygvCgD3P6O5WTJr6DrzOQ--.4232S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxU22QDUUUUU
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6xrr72syWbqMswAA3w

This is a corrected series containing only patches authored by River Zhou.
The earlier mixed-author series was withdrawn.

drm/msm: fixes and C-PHY dual-DSI support for SM8250

Testing was done on Lenovo Legion Y700 Gen1 (TB-9707F, SM8250-AC)
with Linux 7.3.11 and the corresponding board support.
---

