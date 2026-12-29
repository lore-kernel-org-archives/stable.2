Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798504653;
	b=c1aEtgbZTi6rgUldKDohsQCVrV4f36HDCT7/a8UUvZWgmnawDTgUfuHGw7cZO0izsNZS
	 3/+Rj7MtRUwQMVyagoMrkxLFNdEqk7Yi7U6HKU20H1yYDGweEFFiDDEdVDNNu8g+8SGt9
	 Nz0MEpqQA4hHaZu52kKYkD1VSZnRYlYYWrr7VN71M198N5QJVT/cNSnpJLP9vWYn7FZtl
	 zJ7j8pK9CnRSumkkK2m/1EHqwfL/RjupVThzjA0CcluKZltZ9/iQkbKnjq5X82Au87APN
	 Bf5tYYMVlxnhjD/svPVCkN4DKJ0VqaOra0P5940Q3xiHlU9Ei7x0wYoOce90PGSCOtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798504653;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=e9DlgmffPVeRfEW5HSVnE1sqrFPqs9Wg3lMtqlEIEGA=;
	b=iVQMv0nlCfx5hqBeGxwtCF7rNCRAY3i8FaTx+Dx4ww/m3w6YAgnwoVShopnWdj+jEoFM
	 y7aFQfZKBdbGaowLxHHiAtFR+3UuZNML7Ht6Qs7eSKtyrXkY2iyI3oGdOCbclvlFywo3I
	 DEJ5m8tkHJwvNQisbmr8ARhkBm7pG/mHJYzpkepYIv6gsPS/q+wCGdJ3jw9FsyA2QWZmX
	 BIp8NlxwbuwDCIndWoAUl+bTtYhoyRlHEpCRej4PkyNDekO0eGv2EJHFRjn57tYdu0IDo
	 c+bKIGXcoYemOALe7KvooF7tq/iBdN/Ws24gNY2tjoYUbEJRxM8vZ2b4gFRt2/Gnj9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M9xuxKUV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B967606A31F;
	Tue, 29 Dec 2026 00:37:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M9xuxKUV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85F211F000D9;
	Tue, 29 Dec 2026 00:37:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798504653;
	bh=e9DlgmffPVeRfEW5HSVnE1sqrFPqs9Wg3lMtqlEIEGA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=M9xuxKUVWbiMQcecKsWW/zJiI3d1I/I7tcKOuJx98FbYFyMxXHriiGJCTc7/7EPKZ
	 vWWlhHXEERxnMrJFMPBP93V+ASlS9UxFJUzoGDGfsa2qPIiqttR7FWaCyx/e79Azde
	 VBZQ4WLwWn9HZu+/Tapb9H2IwTOY1o4buSPNgFCxpCV7gJa7O3KcyweKurFpZ0hXin
	 OVwIiQv0ApYd9h4XUkees/Br0whMWurW6kcHAoLQ3HTzPRcXVd53f16FToWvu3TYq1
	 ObPKQOR22+TAcCZlzz6pAtLVhksus24LeuVfL9INaBQdQr4CVjK+uo4rTMglCyUo2w
	 3lYEGR0I3gu2A==
Date: Mon, 28 Dec 2026 16:37:31 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Shuo Qin <23159100078@stu.xidian.edu.cn>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>, Sergey Ryazanov
 <ryazanov.s.a@gmail.com>, Johannes Berg <johannes@sipsolutions.net>, Andrew
 Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org, stable@vger.kernel.org,
 linux-kernel@vger.kernel.org, Bin Yu <byu@xidian.edu.cn>, XinCheng Wang
 <26031212453@stu.xidian.edu.cn>
Subject: Re: [PATCH] net: wwan: iosm: Skip ASPM checks when there is no
 upstream bridge
Message-ID: <20261228163731.60c98699@kernel.org>
In-Reply-To: <20261217052050.40021-1-23159100078@stu.xidian.edu.cn>
References: <20261217052050.40021-1-23159100078@stu.xidian.edu.cn>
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

On Thu, 17 Dec 2026 13:20:48 +0800 Shuo Qin wrote:
> A QEMU Q35 fuzzing run hit a NULL pointer dereference during probe.
> ipc_pcie_config_aspm() checks the upstream bridge before the endpoint.
> On a root bus, bus->self is NULL, so the first PCIe capability read
> dereferences a missing bridge.

That's basically a malicious device. I don't think we're required
to defend against malicious PCIe devices.
-- 
pw-bot: reject
