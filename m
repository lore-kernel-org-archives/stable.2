Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798474282;
	b=Jyt8oDfTvn/CWgZYGfzKVlpbIB5C1DmceuzNcjc3cLCZzJpT8tRLvJCKUhQZZR6TWQyq
	 R6pQPN3Z2icNDY3pwIyIJ0/9LKPG/7QgR9cFrZh0aUR+WbkEzM8aeWPrNQmQV11sXCIK6
	 3QsPz1ZsS+CNLa7nZQEM2le65SvEqPlctdewRuirqAfDhu75hk4Gct58h7Q5tFGHd5nti
	 e6eWaoTmzUxYjbb1vBwMsu2aaX9S+b2+s83We6RVD1MDw3tmTyj9E8vjxMx+tOMQoh94c
	 AzXNDlALbpZGDedfdMvxczfpyNDKJMrkkWUOFajEq8Fs9fh9PCl5/9rXZrau9z05JpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798474282;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=QvjCrnqogli/7Ux/c12oYKj2nU6WiwdyfIFeQugJCPs=;
	b=mT1WcfKMzvpyA5VNI8+Qsng0NWoOR/wz7vpv+iKXFPNzdF58QFXM81PyNkJkMJIhUds1
	 GqsPwJ1Ar+8CAjRCWfUjSUp4Ktu3O6HMDom7B4+htRZWazMzeTl8PoeNd4Mf3IJb4x8gV
	 7xlvDxSh/at9yphzyf/Kb+XqR0mMYC2ITQeosTUSAHDTJDixGNe5EKHXoSY7sdY8JMUFn
	 jsh9Fn5fpIItZibqNZJ/2ov6ISuD8/80gPpjn6UwauBtKwJYKEvr9cB0kX6ucVKToGluI
	 1zyFWZPNICsOCz/oJvCGrZFnYfu7blRAdSXm14vSu0aw+gHnYukYtF+bAaZ315r2GJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=AAySqBFS;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C628C606A31F;
	Mon, 28 Dec 2026 16:11:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C628C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=AAySqBFS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=QvjCrnqogli/7Ux/c12oYKj2nU6WiwdyfIFeQugJCPs=;
	b=AAySqBFSNTOp907OsGolkCcp4aDHX1XwT6fiHUzsPeBw66SNeFOVKtSkz2pw2U
	JS8ZHHDhFTsMpji1gkB2nxrSqlOTvfeq16uuHD6CYag17gJs8aIOLittvyYEGpco
	zi2PGDfHEmBk6w4upPLsbg6OuAEHCFWfG1roGwGhKQTnQ=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgA3IJPwiTJr7KAMOg--.4187S2;
	Tue, 29 Dec 2026 00:10:26 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: maarten.lankhorst@linux.intel.com
Cc: mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	robin.clark@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 0/3] drm/msm: fixes and C-PHY dual-DSI support for SM8250
Date: Tue, 29 Dec 2026 00:10:24 +0800
Message-ID: <river-v2-01-drm-msm-cover-20261228@163.com>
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
X-CM-TRANSID:PygvCgA3IJPwiTJr7KAMOg--.4187S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxU2K9aUUUUU
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7BIGCmsyifI7qwAA3A

This is v2 of the River-authored series. v1 was missing
Signed-off-by and had checkpatch issues; v2 adds the
Signed-off-by, commit descriptions and checkpatch style fixes.
checkpatch --strict reports no errors, warnings or checks.
Please disregard v1.

This is a corrected series containing only patches authored by River Zhou.
The earlier mixed-author series was withdrawn.

drm/msm: fixes and C-PHY dual-DSI support for SM8250

Testing was done on Lenovo Legion Y700 Gen1 (TB-9707F, SM8250-AC)
with Linux 7.3.11 and the corresponding board support.
---

