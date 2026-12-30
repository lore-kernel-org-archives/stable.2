Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619842;
	b=p2FW4GDK2HdVBnnnY356mVaUxf05lcTSO/MjeYi+9eA6Yy3NR9H7xNgqbg+/Mydyzp3g
	 oQYcwlzCardngzko+fKl9LOM9kZvGNESgI4ox2qLdRjD78x9XGLjvtgKgM+sf1spRsiKH
	 gam+Nlcv9m+v5Hp/6x+mcPva1T1Lnr6uVtWOzsfeLN0DfrjOVHjBVlVud0UyljFq1dg9W
	 XqbDtO5hKAGTC/olgRMt9e6iw7EVcKSYWpzko0K1fCVcTYtqZKXjHqrTUDjy+f8AYmrNp
	 zWQdoGLUHRJ8q+FPjWpwkV1HPPmCVJukBtvtlWFy4Ay/65A8yssjawvDqG7c9ydeCXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619842;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=I2fVRMql8w2rvBlLDM792zI39k4NjsDT+EgKhye+dYk=;
	b=udmRR+QhOwmIaElSRmkhRg2WWMrMXVZ7G0YiEFBmDLvj6rD0XdfPU37yspbfiNg5Z5NU
	 YigrgFYNa5PmF7qu8GyM9Eam6zm6zu4/wLz5NziagnDFyau9tsRHzJ2L1FV5rWnOfgIBf
	 egU8VKtwZHOg9HJkdnGPXFx5sAuUv1D72HAam8buBCUsqn9RsBkDSLlnsVDB2LuJu4tFM
	 l9TZ/mHIXQ3WG4pUg9F9EDFBgBQxpNTbO4mFS96lYsxWyrNYr+/pVarwSl94UUKKnE0LO
	 tgxjdb2H1jEbYvioJNaacHsekSRLPimqr9l94JSipRg2B59ipHxPIDe0NUdbxcCsrMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ed6zvtp4;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04EA9606A31F;
	Wed, 30 Dec 2026 08:37:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04EA9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ed6zvtp4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=I2fVRMql8w2rvBlLDM792zI39k4NjsDT+EgKhye+dYk=;
	b=ed6zvtp4hOEyIPBtCo70iO48cq7BeQEsKnK/TrqnqH4rk/gunOkjdn5TMxOswG
	ewSgGnZaNe1lMvO+La5xntRX8gYQTj+47VEgzG36/OsixsDVkbLCsZcIFReHyoNP
	SuZQFuV2geGRUQWIEOsB0BYwjdYXFf9Kr9C6yUk6TipnI=
Received: from NUCI9.lan (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wCHdTdYwjRrStl+Sg--.5551S2;
	Wed, 30 Dec 2026 16:35:38 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: maarten.lankhorst@linux.intel.com
Cc: mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com,
 simona@ffwll.ch, robin.clark@oss.qualcomm.com, lumag@kernel.org,
 abhinav.kumar@linux.dev, jesszhan0024@gmail.com, sean@poorly.run,
 marijn.suijten@somainline.org, arpith99@gmail.com, hverkuil+cisco@kernel.org,
 gregkh@linuxfoundation.org, sakari.ailus@linux.intel.com, j@metarealtyinc.ca,
 i@seaslug.moe, arpit.saini@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v3 0/2] drm/msm: fixes for SM8250/Y700
Date: Wed, 30 Dec 2026 16:35:37 +0800
Message-ID: <179861973715.18696.8491065538009957949@163.com>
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
X-CM-TRANSID:_____wCHdTdYwjRrStl+Sg--.5551S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUcznQUUUUU
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7Bqusms0wlrjUgAA3c

This is v3 of the River-authored drm/msm series. The v2 2/3 patch
("count the pending frame before kicking it off") is dropped: current
linux-next already has dpu_crtc_count_pending_frame() called before the
kickoff in both the clone and normal paths.

The remaining two patches are unchanged, apply to current linux-next and
pass checkpatch --strict.

River Zhou (2):
  drm/msm/dpu: delete timeout timer when encoder is not busy
  drm/atomic-helper: hold modeset locks while resetting modes during resume
---

