Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668239;
	b=Dsx4JSdWJflWcpZUU4P9by2OP9ACCfokjVAXATw1yMgwuvMDt1wxC8vNJLGLRFOAvzQv
	 HDiTnPXrG+tYjk11sFl6QqRrfuIN/hsJm06HItB7yE3OiU0uenKu7c94Q6cpriRseIAyN
	 WOOUouU+q36X4tkwZJgjf3/aqGXvz1CBrEZkOHLEZEKg15xqELYcNt09WGn5ZF3HjIk3D
	 LhYgwW6qBUOdcEzdWjwD0vVZ0En1AJjvygsdnSw/HpWiV/iqoFPiK7IAU9bdpoLIS5Jzi
	 vKz8AFlGTUKZ8rZpc0Bd8SwTotZ2Adn17azPVK98zkrVBuG5oSwM0TmdoipF5sT3p1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668239;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=AS3J/KPwwqVvtiVCVRT8Nd+WXLJ0lzWELT+SQRwRBt4=;
	b=158ZVOlPaLhOx28W77q2voXuYhECQHOPoTksw7ejuFlQPmp12tg7dOk2uYNcdcmwL/jI
	 f6t+KytsLjsBv1F+09kotLxOiVow1sXXOvgBgi4zobNB8eSblybKD6Y0bVBicylUHyf1T
	 Yg11x2XHa5tEErVXsV00YAwjHOC0VEs7zgVoJHR/bnt/D021WlcCDj9OubKWUao3/lkLx
	 KzLjFfwzSz0LMozHX6OCHR0Ro4VAI6QjrI6T9g3waJOHPfLPDZCYPnVrj7NI3yHvCgzfT
	 v9YwsJLegulX06cxsoImb00gc8+bCJn2UnGnANerOdS6U/Pwkj3hVHyfSUY+PClCgPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LVNi1BfG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA771606A31D;
	Mon,  7 Dec 2026 18:30:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LVNi1BfG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBC7F1F00936;
	Mon,  7 Dec 2026 18:30:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796668239;
	bh=AS3J/KPwwqVvtiVCVRT8Nd+WXLJ0lzWELT+SQRwRBt4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=LVNi1BfGpXNfXh46npewlGuehnBm46B6KkCS2GuHRgXRQlRmvWuwZLqonhkpGx60d
	 huj9eqTgMDzH6rJbtN4eqqVaPEgao03R8xQZZuLZzv/glBun1lk4NR1R5mpvpwonHO
	 4IuAxnytVn+ICIBONpEGrJgZzTmLb7U8tBYtyRL7wTsJeYlWYEF4AnMzxAz5WiqF/q
	 FFpEShZ3Vs280KSpQxIwbC493VKDDdyy8l+bE0RwjcxFPKYNYhvVCyQq8BXmb2AjpL
	 2RgoUKpcthMamm2hgQvb/WSqDC4LHto7jC6j23qDwYqCgYMJ3hG8PkBjCDancA9Z6Q
	 Y0/w1sv4/3bag==
Message-ID: <c4be9cad-d3c9-4c19-b697-1f37ca40b287@kernel.org>
Date: Mon, 7 Dec 2026 19:30:36 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 07/10] platform/x86: lenovo-yogabook: Free IRQ before
 yogabook_remove()
To: Lee Jones <lee@kernel.org>, Mark Pearson <mpearson-lenovo@squebb.ca>,
 "Derek J. Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 platform-driver-x86@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261207175250.1097664-1-lee@kernel.org>
 <20261207175250.1097664-8-lee@kernel.org>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261207175250.1097664-8-lee@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 7-Dec-26 18:42, Lee Jones wrote:
> yogabook_pdev_remove() calls yogabook_remove(data) before
> free_irq(data->pen_touch_irq, data).  Because pen_touch_irq remains
> enabled while yogabook_remove() cancels data->work and calls
> device_reprobe() on kbd_dev and dig_dev, a pen-touch interrupt firing in
> that window can re-schedule data->work concurrently with teardown and
> unbind kbd_dev or dig_dev again after reprobing.
> 
> Free data->pen_touch_irq before calling yogabook_remove(data) so
> teardown runs in reverse initialisation order and yogabook_remove()'s
> cancel_work_sync(&data->work) drains the work item once and for all.
> 
> Fixes: 6df1523fa0b7 ("platform/x86: lenovo-yogabook: Add platform driver support")
> Closes: https://sashiko.dev/#/bug/linux-5a6b0327-79af-4117-975f-cd362aa3feca
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Thanks, patch looks good to me:

Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>

Regards,

Hans



> ---
>  drivers/platform/x86/lenovo/yogabook.c | 3 +--
>  1 file changed, 1 insertion(+), 2 deletions(-)
> 
> diff --git a/drivers/platform/x86/lenovo/yogabook.c b/drivers/platform/x86/lenovo/yogabook.c
> index ea8173200ed2..102f078f168d 100644
> --- a/drivers/platform/x86/lenovo/yogabook.c
> +++ b/drivers/platform/x86/lenovo/yogabook.c
> @@ -524,9 +524,8 @@ static void yogabook_pdev_remove(struct platform_device *pdev)
>  {
>  	struct yogabook_data *data = platform_get_drvdata(pdev);
>  
> -	yogabook_remove(data);
>  	free_irq(data->pen_touch_irq, data);
> -	cancel_work_sync(&data->work);
> +	yogabook_remove(data);
>  	put_device(data->dig_dev);
>  	put_device(data->kbd_dev);
>  }

