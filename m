Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590743;
	b=36m/y8iP2C6eHerkyX/Fh4XJRW5IMQnl8U3qOux2Ry21g6pGN7dt9hpYbyWvhQT1oERF
	 uKWyOxhvdOpY1fKAsQemLXLBOovh4ZnY0VYEW5UbZhCqPm1YRgBn+x88bmrCt/cpx8/E8
	 dqzNiF6m86bFkzdcE2whmB2qfASA5Plept/gUP7IYhZooSZEdNb9I8gynSjwTlg6qrVGa
	 uBqUqTBHOA+WiXbML0UkVB8ZKNAYPv3b7NN7iIf/K5KSgRUc+v+avzPTfD5xfIwuO3vlh
	 KawWqWDPUvL5seM33vmwcmLw0XJNRHisH24Nc8F+R2XUn6VfFt5gG1L3tBlmzbMyCag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590743;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cP8J3ZibYJd6Abfaj8vwKaFnYjxZ6pkn8dL2E6Py5Q0=;
	b=gCKQ3Y9q9TWPNjOg+jSWHskOlF/YcQqXgvVz+YP5cheW1m+OcH05hBZdoF8UHxe9LU4G
	 5wFvqfpeS4Y6IGVvPf/cCMwkV8XPg4jMLQJ86wy9FTl5uftW0B4zxzr9JBGZZjKcViPO2
	 eXfEaMtKrRo1GApHWfmRZeBRXA/s+ayrXuFbUIbb+8bmGXQ6lWlTFWXSARCITp0S9xFKh
	 /vGGlAMUvoEHhE2UTLW0tt1X6UNlXhon04sPqoEgkwgyIJMZwyzOk5vhVELtZhoV8gi4M
	 oWDBsUsN8WtfeBG9QCad0+53pJBnMuU9l+19nEJ9Sb/rN8hgo23rijTYF0m4fKUMAkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NCmR7FFG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 001C4606A32D;
	Fri, 18 Dec 2026 10:45:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NCmR7FFG
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id D3FD41F000DA;
	Fri, 18 Dec 2026 10:45:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797590742;
	bh=cP8J3ZibYJd6Abfaj8vwKaFnYjxZ6pkn8dL2E6Py5Q0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NCmR7FFGqL8bMAQkqvUfrGVvpHJ5kDSNToBcig7mKnSXMc1m7YogYRKM+xPtiOLVI
	 cAtbNaDcoiPy4ppre61p0hJgqqp1/ok0XqbMHIsawQ5wnnNZuJyylWjmEOjYmsN0g5
	 rfiZ1XBbvoMZXwwgspKJpugIjhRj1+DuIJlrp7FRc42bBauFLZ3DTw1l5OrN+f9y6z
	 EY0GZpYWOG85VgVqKzGxfGrMnTPzCCaM0oczo4+Xn1Xq03+jNNbklioaTLgo8dM9g+
	 fvRKN63ZGbgHl+5ip1YXLjLHl0Ui3mSDx8VNsGYv+GxjGJmS2/0Eo4Zbgzk+muI/0o
	 YBhmBPilwqj2A==
Date: Fri, 18 Dec 2026 11:45:38 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Ze Huang <ze.huang@oss.qualcomm.com>
Cc: Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] pinctrl: pinmux: fix GPIO ownership checks in strict mode
Message-ID: <l4utfvxb33p7wb7y5rr37tsuadu4bu4r45ggskhlbb2jq6qqye@lucybvmfg6qq>
References: <20261216-zehuang-pinctrl-strict-gpio-ownership-v1-1-e14a4dfb3643@oss.qualcomm.com>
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
In-Reply-To: <20261216-zehuang-pinctrl-strict-gpio-ownership-v1-1-e14a4dfb3643@oss.qualcomm.com>

On Wed, Dec 16, 2026 at 12:19:45AM +0800, Ze Huang wrote:
> A GPIO request sets gpio_owner without installing a mux setting.
> If mux_setting is NULL, a subsequent mux request causes pin_request()
> to set gpio_ok and skip the GPIO ownership check. Even in strict
> mode, a UART driver can then mux the pin to TX while gpioset still
> holds the line.
> 
> In strict mode, allow GPIO and mux consumers to share a pin only
> when the mux function is a GPIO function. For GPIO requests, check
> the existing mux setting under mux_lock. For mux requests, pass the
> requested mux setting to pin_request() and check it instead.
> 
> Always reject duplicate GPIO requests and conflicting mux owners,
> regardless of the mux function.
> 
> Fixes: 11aa02d6a9c2 ("pinctrl: allow to mark pin functions as requestable GPIOs")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ze Huang <ze.huang@oss.qualcomm.com>
> ---

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
