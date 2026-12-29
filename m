Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798586013;
	b=Vyn3yiIvRvjLaVvgUMtTOhuIuQ111hYybUlZCdODiwiHbmnHTmUpEVlmeVZPQg243wPB
	 PhxIKyj6oVwDjdWAdCKmi4QJDJalWgSiHDXrv8DrX7/Jj/VcbxX1+LC4FD99mvQaP3y4w
	 YX7+OW/B3lJz1a9aA/s0+w4rtdCjbmv9m8n2zrYv/2+OTho3BjmF1N4pJqULuC6uTyeTY
	 VgAHgDZssSi2LqvQhW3u98PpNpGl9xGkIttSFAL/Q10EvQdFb1ZhdbCEGdlKc06u2XUJB
	 +/3d16otXCy+toSAkJNL7h8deLXnQFPTz6rh0xUWa83gdJeVa6Nh/zOXetmIyMA9RtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798586013;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=fm95wq22vDVhdBHhOjwMgbmFiZwEfIreX6g2wlI2r7U=;
	b=1jP7QJ6AgLwOGnq4UIIefS2eo+glFQxzeDAZKDrVzBEV+oITBDDeGYpyXFeFNyxoTXOf
	 EdgpygrvrLMAAH9VF/83oUEdwcBHBmXoYhj22kxGr6J4PdfVRMg64H87NLheO2EFc/xtI
	 Pl6UdecppvJacDYpAcmQf/Uy+95NENDRNQ++OYPkQYW4KO1d0GbrZEo9PfA84R4FXiYvD
	 vgmjC0RuljdVqGaRSHZX8MbzQrdIQ5JercjfQM4sVNBcQvHgghy4du5bUxDdiL9tzGW6f
	 0RjG0Ha0COGWus0TeWZ8YojAazrH1tHRtvMEO6UJagBNZqkrq+KKxqSUzlSbMphBlzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oiJyIm3X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47556606A31F;
	Tue, 29 Dec 2026 23:13:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oiJyIm3X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A6FC1F000DA;
	Tue, 29 Dec 2026 23:13:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798586012;
	bh=fm95wq22vDVhdBHhOjwMgbmFiZwEfIreX6g2wlI2r7U=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=oiJyIm3XpzYeBW/nvHirmS43a+FdUfa1ijwBvKJ7lxtCZWT6Lo4ewCr3aR42Qa+6l
	 ZwTsBVABmG6lzvd1OZJoeXf/8tJ2O8hI7+72Cq04ohkrgrDJGXttV2W3IVYMXJqvdC
	 W5HWBwT7F+jTYfswHxXeKA/meGSbN0ocuInvwOUFiiEP+YHkqueESHY+2we/BhGpnz
	 avo3J5WX5o6iSxDirRlOLxOa5GI+JBUEOo2NOwWwUg/utKI9M+R8l1MAbow/V2bEMu
	 5jOjY4ylvIaSUZ7MUI0paRnbP9KblaxkwF74oiNwmqJvQsMEMx3aXAMEJwOXLNET2/
	 ARZ5FMXT7Vgiw==
Date: Tue, 29 Dec 2026 15:13:31 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Xiaobo Jin <jinxiaobo25@foxmail.com>
Cc: Jian Shen <shenjian15@huawei.com>, Jijie Shao <shaojijie@huawei.com>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, Shuaisong Yang
 <yanghuaisong@h-partners.com>, Paolo Abeni <pabeni@redhat.com>,
 stable@vger.kernel.org
Subject: Re: [PATCH net v2] net: hns3: fix copper link down on skipped MAC
 config
Message-ID: <20261229151331.32649c8e@kernel.org>
In-Reply-To: <tencent_99CEBCD3FBC66DF8E1376853CB84A59E8309@qq.com>
References: <tencent_99CEBCD3FBC66DF8E1376853CB84A59E8309@qq.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 21 Dec 2026 00:27:49 +0800 Xiaobo Jin wrote:
> Commit c711f6d1cee9 ("net: hns3: fix permanent link down deadlock after
> reset") changed the explicit MAC speed/duplex configuration condition from
> "!mac.autoneg" to "!mac.req_autoneg", so that the user-requested autoneg
> state is used instead of the hardware state read back from the firmware.

4 unanswered(?) Medium-severity issues here, I'm going to assume v3
is needed:
pw-bot: cr
