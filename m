Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798714995;
	b=m3dJtxvcIIWw4L/fgl/UBPmM1h06FSKHbzyQxvHKF590KAOCH1prxT3y0VvtAwD7CfZM
	 K7TeaBOxAih+kd66EE8pLmKmTphOE7mM+PyovHr7SzoSGXzjdrb4DZi9sDX3EqA1lJeCE
	 mjpw0PEyqaCo8RbWHNdRBy79ucm1DyhRMKodZuAYsFR8I8vpBBi4Aro+YpRP+XAFls1Gd
	 kOV9C6caXB25FvTinGXe7hOuV8qwHnIrdIWK4RdHWxLXqOfMYerfWmcdxaYCIq0YQlRLW
	 tZUKeKX1HuWw0xjVF1u0yXfZ+hMOCMsVmxcVSu4jXzmmJX8Zx/GEYjBk/sLaper8zqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798714995;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/YemwbLrNkj32GErAuvUJdqeJnKEHCFIy5JcpwdOyik=;
	b=xQicIB4egppZj5iVk3VGCYhftBDd262Ar/YvrM4fhRjAa2waKnH0o4Zkj5gAokBcfEEb
	 c0O8TchAvrlVH1gk5nhAzrkp0d+jeNPqZTsAE/U7T9i/CRY9csXJbXKMwE94HUjQSG6fg
	 +EZ3jJzUjxOujRXkJ5cVNslZEEbDI+kOQmB7ziLU8DlrZLcGdff/YfjSgzxQCH4/85A0U
	 427OXok6f3jxYddaHXfJVD/NVq4oZnFbgL8yFfwSDffDOlZbQiCpXkvcBatX4CULVzEZ6
	 L9AAfjCRt4S8IR1K23wSGFrHzajv4J3nxZ5puU35AkHZZBjch8RJYXPfwltjyQ1UD1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b="dc/1Lcv8";
	arc=none smtp.remote-ip=43.163.128.44
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.44])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22E9D606A31F;
	Thu, 31 Dec 2026 11:03:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22E9D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=dc/1Lcv8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798714989; bh=/YemwbLrNkj32GErAuvUJdqeJnKEHCFIy5JcpwdOyik=;
	h=From:To:Cc:Subject:Date;
	b=dc/1Lcv8lW5/FnLgSgYGv8XKMYe4PxZZn7Vw3dZ/ncXDphjGzoMWc1g48qSbXo79s
	 GHcu69lO4ke5GylB95maar7+dshjeu/zkwNAgJMulwpViuBp+0GBheeIL4me/Hz6ki
	 8Y8jwSg6TnUOyu39+rGmDvtEG4Tvf8xCAtQ2LJDY=
Received: from martis.localdomain ([1.71.187.85])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id C686622; Thu, 31 Dec 2026 19:03:06 +0800
X-QQ-mid: xmsmtpt1798714986twfpg9w0l
Message-ID: <tencent_688698AF7F82B632A5A8F130C9FA8B051E08@qq.com>
X-QQ-XMAILINFO: NT7uTz3cNku2CGUg7s74WzxJAS++xtogO2w0Ph9qhGPqvP1J4TMhc1NbKQTiAP
	 fqC2obGe53Me8ZeLGFKjDaiJ5jt3A967lM0DUpV2ORcF4kPaMI1xEywEW9ytaD9cx39kqdJb4hxj
	 dwinKcmkBPoih9xZ7iHEYnOXJCvf1UmK8fSqFYUrf6xpjCNdEcZvEiWdhR59W36iKvG1aC8+Y+ki
	 qLPi1i7XrHQP6VDlIIn3/Y70ZyfgtV17H9uHjMcMvOAHiZo5lRDBvIKHSChE7kXF213pfzhKcw/A
	 /n78SxFGx9mheJ6tdgufJXAFP3xIiJ+PoqjLYupHrguORcLT0qv0BnT5PQU+I2QH65xjVdiAqqaQ
	 8tC8WMGSp8dxftfwzVaLs6ec5w4UTMpLAS7X0eDYJeuoHyhbqc8IQnRjaewTy2wAebU1z4+ayIny
	 PYczwADiYnlsWEuvxQXvDmWAlEl9YFFIMs70Nf4YdLLQRGCtVffkfZjU8UQ0QzXGvj9Rrc2miH/9
	 agiA+RDDDzp/Y7TbZw/JgutoHkzYDsj9Uvq+nf6vQ2GSAT5fnnc5Zcts5DAlAgQxU4PYkGvLYD3A
	 PT80gCBRNkyyHwyfV4f40IOcxcqNmSqGaaDQrT5QspyTvz1FDML0iqFMbczIF6zQB0lwuo3qYxoC
	 Gk6lRuxvqJAV72oEl///fjLY4BMqIYTFLR7v7tXF4M3sW0s3uYRBdEnCul1QvNV5KJe3mxeHMF6f
	 HaqXUzIF1snvQJph7oZ24Zhrr+8aO3uz9UUnzMGb2mfn14eHWcU5XaU2FknHONX+gr8+DdgWysJD
	 h+MzkjqK3UFIE3cIOFbSglX/Xo2bzznCVpBC917H4KtePR7pPljgyAvEdDTsGaiWNicKv1HvilLb
	 njQC9vXQJEFuqvsSbFf8VjllDp7bAvOvXrZIx/69Sh1QEDr8SHP3f8bO6+yOB25y8LLwc+RGOiYj
	 8Glw0LSUW21eCgYm5Y0b3Gq1/tWmGF3u9pmh9MTscggU36dJ16JBuF1irlX0iLWEWpPgZcQJiZea
	 XXMvKMbWdXhekxlLo5rVU6gq3A7Mwl1KLXTz6xwwWj5Y9PL3rRtghnf7MOMcGv4Egds7TrhKmRha
	 145kwuT1cuhyErznTjoGfHKuAOuQ==
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
From: Haoxiang Lin <1328216639@qq.com>
To: stable@vger.kernel.org
Cc: netdev@vger.kernel.org, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, "David S. Miller" <davem@davemloft.net>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, Shirong Qu <qc_n3ep@outlook.com>, Yuxuan Liu <lyx050800@163.com>
Subject: [stable] Please backport commit a970e67a3d50 ("tcp: restore IPv6 operations when reconnecting a reused dual-stack socket")
Date: Thu, 31 Dec 2026 06:03:01 -0500
X-OQ-MSGID: <179871498166.184553.1345156829981479312@qq.com>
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

Hello stable and netdev maintainers,

Please consider backporting upstream commit:

  a970e67a3d506df5cde346100bfa6a81ff32ca72
  ("tcp: restore IPv6 operations when reconnecting a reused dual-stack socket")

to active stable trees.

This commit fixes a stack-out-of-bounds write in __ip_options_echo()
triggered when a reused dual-stack AF_INET6 socket keeps the IPv4-mapped
receive path after reconnecting to a native IPv6 address. The commit
carries:

  Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")

so released stable kernels are affected, and we confirmed the issue is
reproducible on current stable releases (e.g. 7.3.x). It was not tagged
with "Cc: stable@vger.kernel.org" when merged.

Eric, Jakub, and netdev maintainers: could you please confirm whether
this commit is suitable for stable inclusion?

Thanks,
Haoxiang Lin

