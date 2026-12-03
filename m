Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796290808;
	b=baGocz83vDZkGkdPxbr0NwRax4rk9A3Xg/tHpSFNzXvEW/uWmFeysCMOJY6JeGALyzdc
	 hHpBtIwzafKSzd28N6cMMUi3f6NaE4qbrAXATXo76iS3IcZRMd5k0Hy/Yz3qGe12+sCUo
	 Pts6icCW2AVgj7sTs20kwiU4h5jeneOiCMYoDAe1pBf6Ie7/MJVLzNKVxS/lKQYa8zzF3
	 xdPqeGEZvN6uwCVq6updNz8VsUAmbkXrHqfYzqcNlQ2qH75urfAPerpRmaRpxStB2nwma
	 wY+8os9ILdHXMT2XOA/VMbSH2bLf0glZ5SXBsoJZx8mbmC4b9HotRqrpgOTOeyIJTKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290808;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=G3ldEbVwvdx2V4XFWdc2ygEkcO4VdDCx/gWkNrwzE7I=;
	b=PwhV0HY2otvrXiI8i1bgf/2p5nS2khzocxEsFTqpPkmwejOpzhndcWHic9IMywhieE32
	 qm5fbNJYs2OgkkrIYgHyYzfbYAddGyjlULXXy2FBzfvM44PJGLH7Yr7BLKpPC89U2ZlD/
	 xOUGgWl95D8pAVXqvUJCMTJbtAL4pMhtD1SEwhbCD6WP/qNh/J0l4AK7h5NgjPSp8GbX1
	 yNY7o/ZlcmK7fBE/IoM3+SuCoM9Xlb3CynXMBKWUe4dXcfoOPNWT/L7isTTZhdHKA8hL6
	 XeetwW+9T1Hdip38IGbYKM9jPAcWAeRfR5GIMWrnhmJo0GsXaeJNqs2VkNHPrqGmZRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jqhgkdto;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B7F8606A332;
	Thu,  3 Dec 2026 09:40:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jqhgkdto
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4AE91F00893;
	Thu,  3 Dec 2026 09:40:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796290807;
	bh=G3ldEbVwvdx2V4XFWdc2ygEkcO4VdDCx/gWkNrwzE7I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jqhgkdtorIL+1GZnNmZlOnJzVKwQOwDx0vQqEsySPFMJ2skYjW//RdjcAIyI1BGYE
	 iy7haB6JN8TM6V7n4AKvpvytYC9WPNvoD93fHA/xiif/1YF4G8SPDZ17LmiXC3ScqV
	 Zxtb/mwKpqdCmnRgtZRcJMnKNlkiZNysN6EomneQFbLdwdqhx/v772hapMy/u/nNPg
	 TK2/IfE2mRLl6H3KLRVjuVAvqoNVB0gDiWub0b+GOfN2emDxBuDm0Eti3BsM50AIAE
	 uofBxLi/j17Pt4W65JytG0MABvtpX/QTrTE25qLKP1easobK6ps2NRbQic2va6V8wB
	 nLdEg3cJqhSdQ==
Date: Thu, 3 Dec 2026 09:40:04 +0000
From: Sudeep Holla <sudeep.holla@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Jassi Brar <jassisinghbrar@gmail.com>
Subject: Re: [PATCH 09/10] mailbox: arm_mhu_db: Initialise channel registers
 before controller registration
Message-ID: <20261203-thoughtful-lemur-of-inquire-4eefde@sudeepholla>
References: <cover.1796286447.git.lee@kernel.org>
 <248005d026eba0c9fae441bf8032588ba85dc2b6.1796286447.git.lee@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <248005d026eba0c9fae441bf8032588ba85dc2b6.1796286447.git.lee@kernel.org>

On Thu, Dec 03, 2026 at 08:28:09AM +0000, Lee Jones wrote:
> mhu_db_probe() registers the mailbox controller via
> devm_mbox_controller_register() before populating mhu->mlink[].irq,
> rx_reg, and tx_reg.  A client binding immediately after controller
> registration can therefore dereference NULL rx_reg or tx_reg pointers
> in mhu_db_startup() or mhu_db_send_data().
> 
> Populate mhu->mlink[].irq, rx_reg, and tx_reg before calling
> devm_mbox_controller_register(), while keeping
> devm_request_threaded_irq() after registration so devres continues to
> free all IRQs before unregistering the controller on unbind or probe
> failure.
> 

Reviewed-by: Sudeep Holla <sudeep.holla@kernel.org>

-- 
Regards,
Sudeep
