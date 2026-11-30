Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041994;
	b=OKhZfWgKATOT/Ssxp9cG5t7RRPPuXKA9gB5p6vATxabr+MTfjCQBVt59m0L2FK/lRPw5
	 uGb7N9gIJwZlqYhUgFk26XIYgPPuy/cPhkP5RKhpr+JFYDTo+4a/K06fIpgiirD0pqT3V
	 XQjJ+a4YvfX+eLfA4RrmB6cV2VTHkmP/qdGAg9gHrDK7MreSyi/C+E4Mb7A7vzRXjX1So
	 3ZYLu6W4KTQlhweBFSg1NYDDFnYk3j55FxXN7N+zDDIzrty5qjPuCrdJkWgtMg8uGZgOZ
	 gP3xUgFrflj6LNSmbHiDlrjESwiRlEi8VNglq5cVuewk83aQ7kKkzCLn9LQMOvOegdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041994;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:To:Cc:
	 References:Subject:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=wpcNWUOmyOSrH71dW6p4x17B9V8nrsLbfnkoS1kC5Y8=;
	b=J+Y1sM5+cza/rTQCSMUiP4CCsY4vt68W7vHl83eykPX89Wbu3LYfmCKGjKpWC8oV4jHh
	 AjFu5YnFO/DSR7sbY27IsYkng34Lrmsbqd1h09Pwswsq6wf+1WH9AUUz+MEonTanlHjG+
	 6ahSIVkz1mFleuDXtzekVJ26PQD/taSggbwguHyGJbxEeAyrOyXoTuiacjzAlHYip1TrH
	 P6KyokXnqSt0KcDEnVpOfo07GP3w8xQFZ7iZJasUSogmDZAZwHbVW1aohH+NLZgg6r9Ks
	 nGQCx3z4zZpHFV8B7LIZQ9mU/DctuWIQVdrnJdDVonYO7GBgNrmkF5Z4ppNGGyK+kDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LTmboXxl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DB72606A330;
	Mon, 30 Nov 2026 12:33:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LTmboXxl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 914261F008A0;
	Mon, 30 Nov 2026 12:33:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796041993;
	bh=wpcNWUOmyOSrH71dW6p4x17B9V8nrsLbfnkoS1kC5Y8=;
	h=Date:To:Cc:References:Subject:From:In-Reply-To;
	b=LTmboXxlLJ/eTcNt7OHcQv6DBXPgHpnXA6Gye/GqFzPvzVjSw1xqwc01KobjiQ6Rk
	 xGfTehag3nl1kjn9jEpTyYURoKLSKlTpvy50j8pukEaeim0DQ+T0ZiRHgWNDhhsSvh
	 8ZuCRGAVTtaQUbkBxBeWoq0BNBld3NGQUFCYq0qGcYB0uhadq9nDVVtmI4Z7aiM0yQ
	 wvBm0g7DFA58HLcFPBv19vrczpWKAtUsRsZy7AdizHUL0bKbQ69/GkjRJi6fGp3eFn
	 Aq7J4SgALXHYvvQdgvfMroSNYzbh4Rhc3rjSFjxNX/iL4K/5/DwUkCXQr6FFcEc2v8
	 TfMtkKoqnp6nQ==
Message-ID: <f9b77868-64ed-4dc9-a0ac-17dae43d4041@kernel.org>
Date: Mon, 30 Nov 2026 13:33:08 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
To: ukleinek@kernel.org
Cc: ed.blake@sondrel.com, lgs201920130244@gmail.com,
 linux-kernel@vger.kernel.org, linux-pwm@vger.kernel.org, rafael@kernel.org,
 stable@vger.kernel.org, thierry.reding@gmail.com
References: <aw1glnQQMZoul459@monoceros>
Subject: Re: [PATCH] pwm: img: stop using autosuspend on remove
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <aw1glnQQMZoul459@monoceros>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On Fri, Sep 18, 2026 at 11:30:17AM +0800, Guangshuo Li wrote:
> img_pwm_probe() enables runtime PM autosuspend with
> pm_runtime_use_autosuspend(). The probe failure path disables
> autosuspend again, but the remove path only disables runtime PM.
> 
> As a result, the runtime PM autosuspend setting is left enabled after
> the driver is unbound.
> 
> Call pm_runtime_dont_use_autosuspend() from img_pwm_remove() to undo
> the setting established during probe, matching the probe error path
> and the runtime PM API requirements.
> 
> This issue was found by manual code inspection.
> 
> Fixes: e690ae526216 ("pwm: img: Add runtime PM")
> Cc: stable@vger.kernel.org
> Signed-off-by: Guangshuo Li <lgs201920130244@gmail.com>
> ---
>  drivers/pwm/pwm-img.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/pwm/pwm-img.c b/drivers/pwm/pwm-img.c
> index 91e0b19f0c08..c0747f5e0020 100644
> --- a/drivers/pwm/pwm-img.c
> +++ b/drivers/pwm/pwm-img.c
> @@ -339,6 +339,7 @@ static void img_pwm_remove(struct platform_device *pdev)
>  	struct pwm_chip *chip = platform_get_drvdata(pdev);
>  
>  	pm_runtime_disable(&pdev->dev);
> +	pm_runtime_dont_use_autosuspend(&pdev->dev);

No need to add this as I added a change [1] that causes dont_use_autosuspend() to
be called on driver exit.

[1] https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=d1706f9da9f40dffe8621cc0ee03b847f41f1d6d

-- 
Kind regards,
Joshua Crofts

