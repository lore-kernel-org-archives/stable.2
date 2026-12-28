Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798439412;
	b=1XDM7fwIiuv082qyHOr/Ikf3x6ipH5i4GZ+41O5qNjos5WWEjpXFZlWGTQnRjRNTqWHo
	 ajL2dx/LTMVT87S80I87x7z4jtko/fsGhVk8dxGUNXSVMkUOHJd+JBLxMhg/igo1FFeNB
	 5eimVAU8DPXo6K/fgPeyQbf9Eg1lVEdv5Y2vczxLrtArAUykmfC0LQ0UZMhthYlib18Wq
	 ElOQl4JgL+qoylr5Webs4KqTfwewvqeQnu8uguCP+f8t2URK7e8JMCnhAUryanLsFroI4
	 9eEJEZGHQ+9NFQrLnW12CXcRFUV3A1akwL8YYORz5AkSoCKTK8m2BLlcBZcBZASvsjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798439412;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=YwkL5pGLWbiOYz8uI122BSlzRn0tb2CvHM6PGgCrOYI=;
	b=r5DozTDVBViqKAaPYZ20Sds9FMWG4JrpEi/Pzl1WmK9j6AeuUpBxGAfAMqy7Mr3YyS+y
	 a7aUm5Kijn+BX2loZc2a4UDb0/pmosJsuSk342RPm0s4830NH2+OZTVnSt0IL/vlWYAR1
	 0UF0UZDpRPgbcKnHFOkSVH46JhWinU0KBipLfmiinWxEtNeIUNDPyZLo3EpqNOqyvbRQX
	 Q7XDuGay7P00WwtjyO39xW93tOeI1+wqD/dRWILtlV2rV79NxpnZDS2AVNsiM6MR+YMdC
	 6LA6bIuvd/DYV5Jc2pAviHTuhj4UalWrsB94bHlMrE3MGd8D586zlSvU2s+AdQFJf/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BIkMayFE;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 325C3606A683;
	Mon, 28 Dec 2026 06:30:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 325C3606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BIkMayFE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=YwkL5pGLWbiOYz8uI122BSlzRn0tb2CvHM6PGgCrOYI=;
	b=BIkMayFET4YPLeX97hgo1ht8zfmjcQg+YfjS1yYsyaxSmJnqMbk4ni5phfbcuI
	lN9gyz13kzVbVbgeHIRL5XUbpJbwb68o0olq12oM4480SVenYBalzl7cE9nerHFC
	FMgukcbqH6c9z/WrVJ/avinGTXODQJP1JqThiUhGvs+Ho=
Received: from localhost.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgAniaCMATJrY0hnOQ--.52210S2;
	Mon, 28 Dec 2026 14:28:29 +0800 (CST)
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
Subject: [PATCH 0/13] drm/msm: fixes and C-PHY dual-DSI support for SM8250
Date: Mon, 28 Dec 2026 14:28:12 +0800
Message-ID: <01-drm-msm-cover-20261228@163.com>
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
X-CM-TRANSID:QCgvCgAniaCMATJrY0hnOQ--.52210S2
X-Coremail-Antispam: 1Uf129KBjvdXoW5KFy3Xw18JF1ktFW5AryfCrg_yoWxXrbE9r
	95ZFyvqw18J3W7XrnxAr15XFZFv34UKwn8Kry5Xry3ZryIgrsxCws0y3sIvr1UZFZrAF1U
	tFn3Jw4Ik3y2qjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU0SJmUUUUUU==
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6w3KzmsyAY3feAAA3Q

This series contains drm/msm: fixes and C-PHY dual-DSI support for SM8250 for the Lenovo Legion Y700 Gen1
(TB-9707F, SM8250-AC).  It is a focused subset of the Y700 out-of-tree
work rebased onto Linux 7.3.11; each patch is intended to be reviewed
independently by the subsystem maintainers.

The series was tested on a Lenovo TB-9707F running Linux 7.3.11-y700
with the corresponding board support.  Generic fixes were also
validated in the full Y700 tree.  Some patches are RFC because the
board-specific driver/DTS still needs mainline review.

Please review the individual patches for details and test evidence.
---

