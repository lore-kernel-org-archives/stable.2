Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043117;
	b=vWScLgIOjY79ygnrQpz9BN1lRnkyvA/hO2t2vOq/W4OvKo2qjO+lvYHKuSFPbq0iHzKV
	 O/9x9b2P52z5RyZ9rjSY94vdexHjyfiNQiv9nvYTiQuSLeau9I3QM18bBW5riwHCxIw8x
	 73TS1AXfniYzFYMAAjRHD1EgMyEhE1Ebcc0qnTdVpuE3oBHMJDhXxdJHZxfagy+gWjUr0
	 7EWLUmN0Ks3xrhXtkRA8YG6obhzvgASQp5PpVGW4hNkTsCfJx2fXrCxOtrX9bwpe4V0Ft
	 h78Ux1traU/UOehjyxJMqfaDdOuR0qfJO1wjJ3FnboPqHmVSKNnRLJ7NJyEiuX8HAfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043117;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=OzkCKS0Cqq+TKcDuiRSB6O1CWcf2A4uDrwFibbgQH14=;
	b=H0snipsBnK4TAUXIH867mten6USQi9udxekTninLoO7vWR23ssOpwnARjkbwxtkwb381
	 X3GNTCOFB0QIDdpZf9e1g3MvYAhlA1DnvazaVxw9Ca4VWoB+gXURBqm6bA4JKK+KFo3sr
	 anXpn4JquUpaW1C2nr//CG9blZJji1keut6HKbN1fW2CnojScdhDLJzD8DYya1dlQXxYx
	 inBQkBv+ZOVnbkwxs0WYxLbVctVQX125suUGxYFHN8kmX23Y6OU+lwZMTBMsAY708838M
	 qtdxlFW67gNIwljquzIhZ7qdXrS6Nd6PnNy+HIDAyNCejpQoDPx5q/c3PqSfFrnRLFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g1cnBMxE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05133606A33E;
	Mon, 30 Nov 2026 12:51:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g1cnBMxE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D9B91F00936;
	Mon, 30 Nov 2026 12:51:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796043116;
	bh=OzkCKS0Cqq+TKcDuiRSB6O1CWcf2A4uDrwFibbgQH14=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=g1cnBMxEkyIt2HS9rnfJKOmVYKxgPyJBf6akLNhZlXtM5+AENxJHIc4XvJsBdac6a
	 snjlolhT751bK27YS8C2CsD7d6d9ZbTUT8MQNd0hrBPbpt+tkAyUuzLtBznnQjZTnH
	 ch8aP36iumhgVVGOplCrOXuhNKbUeASOfJMVX9qXJwD+4kSRra32D6F+2q4TLbxJCm
	 D6KDQJjJgp0uCm1csaji0lh5oagPY6dbBi/xhVc/KvQlRwxVWOTGcnHBq7oGTk1etz
	 835JjJmFfRobsiLDG/0QPHn/cY2zwAx5z0+Y/WDvSJtVeI/YKvyhYHrC3AAm0TOX7U
	 c3gj9WeVKRImw==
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
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 2/4] media: iris: Disable the system error work on
 removal
From: bod@kernel.org
To: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, Bryan O'Donoghue <bod@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil@kernel.org>, 
 Stefan Schmidt <stefan.schmidt@linaro.org>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Hungyu Lin <dennylin0707@gmail.com>, linux-media@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, stable@vger.kernel.org
In-Reply-To: <20261119-iris-handle-unbind-v3-2-52d467a13907@oss.qualcomm.com>
References: <20261119-iris-handle-unbind-v3-0-52d467a13907@oss.qualcomm.com>
 <20261119-iris-handle-unbind-v3-2-52d467a13907@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:51:50 +0000
Message-Id: <179604311084.1329975.2425990508110024419.b4-reply@b4>
X-Mailer: b4 0.17-dev-cdd92
X-Developer-Signature: v=1; a=openpgp-sha256; l=1495; i=bod@kernel.org;
 h=from:subject:message-id; bh=P9kE9BDmRQiqiJkrWoKkX34w+zv7+iIIlZ0rcwkn2r4=;
 b=owEBbQKS/ZANAwAKASJxO7Ohjcg6AcsmYgBrDXFnxDtfFnE2SyvWkOXhztLk+M+cOTGgiXk0q
 4hT14lxIoWJAjMEAAEKAB0WIQTmk/sqq6Nt4Rerb7QicTuzoY3IOgUCaw1xZwAKCRAicTuzoY3I
 OoCyD/0Zm4jEeyXtnfLCbOBxD6XxXc8XeRV/z3B6sJJ6WDrbK5Jf1wJgLN/P1Ja3fBCvYxtNow5
 6VAyyoey2k+LoCuOM/qeKPwJ5JBFSYFxQlxPIrXISCpd2C8Vh1LMCVr+gqyrADUF3RsyKmvCAzt
 Qh99WRCEM75iEQ6ClTOMTUhiCWA+g2YxRoJKyOCYQBo6X7KVCO2uY+4d6L6ngx2jwtg9TlstUE6
 o0fa6yypsJIT3imXBGR8zXIBSOkRgONGETlXFiZRx8wPCJv+tYFExtVhedqo8tq7QPP7ryo+PV2
 TLmy0JKVUd8JCUsYCHngLygMuHiqxp2P/tQNcLRQxwdq5/2X1MIt1aHzlx9aICVVdZ+41COzeTZ
 EtYMgjoCWLIzgyPrFNm4Um47B2v5iBbG2J1ZKVdjQhTZUM/FAi8luIfdnJFf5LGld6cpAHjkEZm
 I0ktBrcf4+OfN+5y1YjULdKus0yRJA1vKoXr3gj6kflqHUmeZgrqSFzVV5YTtTKF42Ard+RZijD
 8uSj8RKl9V8UodPaXKOjYk6mUbmt7IpTNKU2W1qLwswmL7WAcyK8lDQ9Xg8hLFG4FidGkIAfPO/
 eFNA8Q4NxPiGP+EWnupCUNjXz5b/IkeRmGF6kbMtsCq9EFBkzMBZHMp9GYxKENf695JWtr8VfGj
 zYT0wzreuNdLn9g==
X-Developer-Key: i=bod@kernel.org; a=openpgp;
 fpr=E693FB2AABA36DE117AB6FB422713BB3A18DC83A

On 2026-11-19 17:15 +0530, Vishnu Reddy wrote:
> iris_remove() calls cancel_delayed_work_sync() to stop the system error
> work. This cancels a pending work and waits for a running one. It does
> not stop the work from being queued again afterwards.
> 
> A system error interrupt can still arrive after that call. The
> interrupt handler queues the work again. The work then runs after the
> removal and uses resources that are already freed.
> 
> Use disable_delayed_work_sync() instead. Once it returns no new work
> can be queued. The work cannot run again during or after the removal.
> 
> Fixes: 452480931648 ("media: iris: cancel sys error work on driver removal")
> Cc: stable@vger.kernel.org
> Reviewed-by: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
> Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/iris/iris_probe.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_probe.c b/drivers/media/platform/qcom/iris/iris_probe.c
> index 343e44c6b9c4..6f02bb629867 100644
> --- a/drivers/media/platform/qcom/iris/iris_probe.c
> +++ b/drivers/media/platform/qcom/iris/iris_probe.c
> @@ -251,7 +251,7 @@ static void iris_remove(struct platform_device *pdev)
>  	if (!core)
>  		return;
> 

Wouldn't it make sense to devm_free_irq() here before disabling the
work-queue so the interrupt handler can't run for the rest of this routine
?
---
bod

