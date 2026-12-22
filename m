Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797977700;
	b=sPeEtujSi/ppS8PYOA71/f0QNIsfVbj5oQtKkDpjkWN6g/80QcV0glo4Lav1lRJMPTQS
	 PHPkdf9UGIp/4pU0oKHyorIfqCn3fQ8y6pVplS4u/XpXxTrPvCpgro19KurjILNQwViOy
	 11AqRiX44gVZA9lMj7GwYNRjOCwkTYe/EtKDb8PtZDTkJKeEX1npd0hRLTjv8OJvFWOsw
	 X8q82/6i/VFqyBoP/lDaw0t/Ugragoy1/+mHeCVtJhI30omDsPchjteN65RTa5SCac9Jx
	 mIdpB8fr/kNRuIssrzvvvtl8VQ6ONQ0xxi/AzzzwPqdWqGL2iqsmwaUri2GIXV5a+Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797977700;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Fys/NJ6HlaUSExTP0Z2ihMmA0u8bZJ6hwtNlufXE5N4=;
	b=Oom0m6MoCv2s7JoDs6ox5ljZh4/hZ8ZVaR5t2zCF6zbifzKVWyujSjxI3FH0CwKMbUOk
	 o+cAFPQN7CQpufdITUiw4pDwGnTwNKEPeamDvEXDwQllpRmubgAXAKOoMkDQ+R6ttU65g
	 hjCNeKs1HkZqFvigvATgZfX/xpUOc90656I1zNhUxvPsR4dMn6FRTD0G3KTPU9mu9W9DU
	 yPUOcuunN5+Mkz5xOCg//+kV4oi59KSk+soyjYgbTSpxC1ML7wlCwR2M9WapT1uIeTQTB
	 Dran/+/Z8I+ngttygWcB04FPA4uFeWpmRSM3mM3/vOIUaslKxeZLb0WRl9yMN04AekQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YdRIA9JI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50B2D606A31A;
	Tue, 22 Dec 2026 22:15:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YdRIA9JI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AE4F1F000D9;
	Tue, 22 Dec 2026 22:14:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797977699;
	bh=Fys/NJ6HlaUSExTP0Z2ihMmA0u8bZJ6hwtNlufXE5N4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=YdRIA9JInkYy9GTDsscYBXWSJ09HgdyPv7MmiSsJdUDdSzGrHkUy6ZzZj34kKyArp
	 TGPQ+caND74XZNzR26xw/1IjXURYbdOhMLx6hotaQyx0ytXUH72ViUtrPwTjEZzm9D
	 0BtYHhmvOVJzV57ZHblC7AfsvmNrddyNHlFXpvaDIozRu1GgS4upJXRVu2E7iCFMj7
	 M5P3Ug/2oWZTi3ocsMFEThboXz+wvhr++Q4jiBrtZTQexoiNtvd/Jbm/NYEL65Nv8L
	 NnNT4OkuVfHszF0jWhLd2UjaErkIOweJSz4zp6nA6Mx2DVr8oSQcLhrKI8WcYh7mxJ
	 tb1Gmb8fX/XIQ==
Date: Tue, 22 Dec 2026 14:14:58 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: "Rao, Nikhil" <nikhirao@amd.com>
Cc: "Nikhil P. Rao" <nikhil.rao@amd.com>, Brett Creeley
 <brett.creeley@amd.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, Eric Joyner <eric.joyner@amd.com>, Abhijit
 Gangurde <abhijit.gangurde@amd.com>, Allen Hubbe <allen.hubbe@amd.com>,
 stable@vger.kernel.org
Subject: Re: [PATCH net v3 0/4] ionic: fix register reads racing the BAR
 unmap on PCI reset
Message-ID: <20261222141458.723e154a@kernel.org>
In-Reply-To: <3373579d-4cc2-4189-ad9e-f97adae09012@amd.com>
References: <20261214-b4-pr60-v3-0-2dacf1c4d348@amd.com>
	<3373579d-4cc2-4189-ad9e-f97adae09012@amd.com>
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

On Wed, 16 Dec 2026 16:39:36 -0800 Rao, Nikhil wrote:
> On 12/14/2026 11:49 AM, Nikhil P. Rao wrote> Patch 1 clears and sets the 
> device command registers under
> > dev_cmd_lock and takes the lock in the two readers that did not.  
> 
> Patch 1 conflicts with 243b74542587 ("ionic: make the command timeout 
> per device") in net-next, in ionic_vf_start().

Please respin
-- 
pw-bot: cr
