Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796186639;
	b=alGtJK20+LQrmHQLrustLDFQnojrD+KzSQ1Sd/fe0cB7FLzubkl9pnJWfkVFdfKmI6nL
	 KASTd5sbgGT/uEyiwbgxmz/aVsmKGpKfQCJ8dZq5sDxc1XB/LVGt0HwywB7Xb9C2PqyC+
	 R9JjegTY5EKTJx4vWILvlCr5ar/ljsnKLXTd2XTdJepgKOZhYlI3mimUr0VwVl/aEAaDs
	 +ZSpdO2UcddmXHJeTq3FDNiSZgBOsE8xLREiNy1IeN4F582C5stna3DrFOtFrNi6lMoHR
	 zbUmXYmKFnwoCkBZtqpmeT7VxLLozaOm6WILjuIKlpSii7yP7KCn7yP0PTk2ql2NW8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796186639;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=oUKZCtQp30X5jtsvd6NO8EWX9//6jrzr9jT1V0/2+5o=;
	b=w/QpZ6tP/ruP22uDnSIBAWJbgwx7A+UZ8nbc2lVJZUaEga/ALqmC1S85OOq6NUTkED7t
	 Z9AiQIw0VVB4Xa/uT5aXs0ocyDMmgnYsl5il9cC9WDzoNuVbhX6V9zxp4NQ6mRm5gZtzd
	 VnsQ9Azoh/xOZV7diuVV5EYS2QFISPzpqepxamKEsWBAB5ZoMpLKWHgzvJ46MlA6F2dBj
	 CWjMBQ7jqs1d1GYYJbzTy1sQ51U6FnZ7Go29s27oSTNkfE1o7Y3emhTzz4tPMLXEMWgSa
	 UFHHhH8Kj4zXEJnpr77fXRcRu475cLYDYopC2CytLlO57/9c94+8u+LBz8IGpgbhiDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XzzBTuud;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B233606A31A;
	Wed,  2 Dec 2026 04:43:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XzzBTuud
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01A4F1F00896;
	Wed,  2 Dec 2026 04:43:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796186639;
	bh=oUKZCtQp30X5jtsvd6NO8EWX9//6jrzr9jT1V0/2+5o=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=XzzBTuudvHwp/RbZ6YjS9jeX2BLE3vGhAhbhktrmsGxE7qOTPcmJwAsSS/itkF5TO
	 WasQP8Pd7w6sihMcurq3Jzd1GMvT/aY5Ryh9QalqJfj6XLUY8+pmU/UqK1C5OkjAgv
	 ClDPT/SJQbe1xKDG+9M3EvLzXi7GN2QMxoCBnjEfQis0GAjx2X7TZ+h2iJVfoI7zLh
	 IQAtNJ2f/lE55/AKicUM30VMS2vJwJVmlNxPkdZd03kqysKEo6oalkWNAxifzlkqQj
	 ZXzDRAmBk+NRnCFSAKTJourxDfxZHfghtJchQa0M9t7ie208vj3XkafTkwRmFTlog9
	 3ZnmGNkYT1Xmw==
From: Manivannan Sadhasivam <mani@kernel.org>
To: Jeff Hugo <jeff.hugo@oss.qualcomm.com>, Alex Elder <elder@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, mhi@lists.linux.dev, 
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Jiale Yao <yaojiale02@163.com>
Cc: stable@vger.kernel.org
In-Reply-To: <20261021110428.4143200-1-yaojiale02@163.com>
References: <20261021110428.4143200-1-yaojiale02@163.com>
Subject: Re: [PATCH v2] bus: mhi: ep: cancel reset work during controller
 teardown
Message-Id: <179618663653.208077.4443006983641733008.b4-ty@b4>
Date: Wed, 02 Dec 2026 10:13:56 +0530
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.16.0


On Wed, 21 Oct 2026 19:04:28 +0800, Jiale Yao wrote:
> The doorbell IRQ schedules reset_work on the system workqueue when the
> host requests an MHI reset. The controller teardown only drains the
> private MHI workqueue before releasing the controller state, so
> reset_work can still run after that state has been freed.
> 
> Cancel reset_work before destroying the private workqueue and releasing
> the controller resources. The caller is required to power down the
> controller first, so the IRQ can no longer queue the work at this point.
> 
> [...]

Applied, thanks!

[1/1] bus: mhi: ep: cancel reset work during controller teardown
      commit: bb2628beff30da28c3c3d59f68c0f0013d21b97d

Best regards,
-- 
மணிவண்ணன் சதாசிவம்


