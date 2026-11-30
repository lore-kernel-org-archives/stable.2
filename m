Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048852;
	b=p/sK/GZ+RnIGClCRZBYqQqhU9EeeMq7R7IvZWot/aodXAXuhRdF6aq9czTegTzG9LJsD
	 qQUkWbxucjAa5cvS/qVwjnbL5YL8b6vTp8uKPWOOhRYXDooCQ+J6Vx1/aLkw8QRbTjfYG
	 LMFFKTWuFKWXxNYs4emFtv1FgBtOgYUK6ch6gfKFHYuN17EMXVA5CSElDiuO1S94QFg+R
	 HCFm/3bhUokBaLnCkSceqtwdL0cx8UWxV5DGFN5IVoOE/Zit//QZ6+IeedB1twqJvLlK2
	 p864bm8QuB8yPnwwx1rdksVI9Y1OMipew+Ms1+RiOAlqPZzO9LgOLbicpzlIC0yr6lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048852;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=NyeIgSJs/fzIGYSr0sczwCnF4Zag3Rdr5n/Bd1JsXsA=;
	b=KPFIYH0ZTxqnHOA0vgGZcIP/2x9pUAFWL/Ooi+HJ4T/K6jkrl05AdwgI5c0H43n1KLMT
	 qJr2ccbceRfxQ3RVRFgUtWrz/Gksx8PqjG5BSLKdxb9jJfhwCGYf53/svewCFx9LkzzQI
	 v/bWMgj9mXbR42/kMRaMPx1OnjbamBAsxzyNSVHd6ZkHZWltnQ1dMD8myAiMenTdqrKCT
	 /s0uJ35ZCPpirrlWOeKmQCqNeo3aPxfs/DxR0QmX7gcV63SJEnzgH00IVmlb78iz+0xpi
	 If9FztLZdIk1sCYeU+wP5RTXmzd+fTeyv4ktJc2jtFYVe0g8KNUY74oMUzeZvUyPH+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cMQd3ARQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF4AB606A329;
	Mon, 30 Nov 2026 14:27:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cMQd3ARQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 423E01F00897;
	Mon, 30 Nov 2026 14:27:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796048851;
	bh=NyeIgSJs/fzIGYSr0sczwCnF4Zag3Rdr5n/Bd1JsXsA=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=cMQd3ARQRP3bZAp0vQV695M55i2CSx+8OFfhYVJblNJ3vwLoc3JLojILeOz9M076S
	 2/oIL81dna6ITuOZXg8Hv7DevLaS2CNKFuXM1P47lMT/cn/I0lyCD3N+GBoorfCdRC
	 TeL0BxAQiEkG2MF39+7UpxTHrEmIAZcpatpgbK9y4MCwBMqr1Ye17KgdnrL70lk3x7
	 W8Xv736ERYhCfR2DGgEYh2VGNdHuWRbLTw8eOwJtQo6NNx2462RKz8MCk8PJDDtFEf
	 RkwkKK7+c9mipJ1YsIKAFnme0snops5It8tey/S+UuMIKJ9I3ll1FIfozFgJ1ge1Eo
	 IScgfKrQ6QdPQ==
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
Subject: Re: [PATCH v3 4/4] media: iris: Wake up blocked clients when the
 driver is removed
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
In-Reply-To: <20261119-iris-handle-unbind-v3-4-52d467a13907@oss.qualcomm.com>
References: <20261119-iris-handle-unbind-v3-0-52d467a13907@oss.qualcomm.com>
 <20261119-iris-handle-unbind-v3-4-52d467a13907@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:27:25 +0000
Message-Id: <179604884531.1329975.8372974849481692297.b4-reply@b4>
X-Mailer: b4 0.17-dev-cdd92
X-Developer-Signature: v=1; a=openpgp-sha256; l=1872; i=bod@kernel.org;
 h=from:subject:message-id; bh=JujaUXnsHlo0PaUg11SOR5HfJ2p4JHg2lNJPb3ogb8U=;
 b=owEBbQKS/ZANAwAKASJxO7Ohjcg6AcsmYgBrDYfNvn5nBTDS2salRvRD+POWmJZEOL5CM+OFP
 cYNbY9LzwGJAjMEAAEKAB0WIQTmk/sqq6Nt4Rerb7QicTuzoY3IOgUCaw2HzQAKCRAicTuzoY3I
 Ol1eEACEfdcpSe0pqXzYbon73EQAHzepdv6/VtZzTHu6mmg1I6tWnOO0XjU5D5/xSU7Wm5hxVHr
 OvopERMd2QBZF9BesnINKET/LW3H82V/JjYeWQt+N0D8veUgzEmk1Hnh16U6gO9jirvaGrYlBJf
 KYZb2p83usgnNLIp4ro9c5t3jzaBQoi0I53SPJp5wl8hqxo+cgtlOXf5Mi9uTwPIanfhLYdwZTY
 x3+raXvEDbh+rQ4o8D7wSHH+3YQH7j5LwGnZ8IFcrzNZhrJjYBKjTGX8qvwIbutKurRB7MYPw6v
 Y6l2mOlkWSD2WskUJqA7BHNG4BI/Pr4xZpqTnw5NZtSgoY3AZw62Mbh4d+OiTNNNjqgRMNn5ls5
 zqmmXaysxoPLvKnhFJ8MvropPytl8dyYUPpRoAsdukkSqWQV4QNLc2xMz1mQLbCe50clJleWRqB
 ihX0vU+orLWN/3f9h6fZjeXSS0/LwfBWnw4Y9aSaXq+XHQ29i+GzlN1Q27kPG5ZhNFGjczTgi5A
 n7LTq4PKncjy8cLj5J9gUwsXLldsp+qW+8Hp3/akqWIHDbmq/9ts134iYQglNIOrz7papozCO4E
 6f9TfNg6Ixa/DdRN6xIXifB/QCGjxfPnDBcP4xHkNrzTlQnXROqIz88LOhZ9HtgPERelDl6duh3
 Y+ghnAdyWGeHApw==
X-Developer-Key: i=bod@kernel.org; a=openpgp;
 fpr=E693FB2AABA36DE117AB6FB422713BB3A18DC83A

On 2026-11-19 17:15 +0530, Vishnu Reddy wrote:
> iris_remove() does not wake up a client that is blocked in
> VIDIOC_DQBUF or poll() on an open session. The client stays blocked and
> keeps its file descriptor open.
> 
> Flag the vb2 queues of all open instances as errored after the core is
> shut down. This wakes up the blocked clients, which fail with an error
> and can close the file descriptor. Skip the instances that are already
> closing, as iris_close() releases their queues.
> 
> Fixes: 38506cb7e8d2 ("media: iris: add platform driver for iris video device")
> Cc: stable@vger.kernel.org
> Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/iris/iris_instance.h |  2 ++
>  drivers/media/platform/qcom/iris/iris_probe.c    | 16 ++++++++++++++++
>  drivers/media/platform/qcom/iris/iris_vidc.c     |  5 +++++
>  3 files changed, 23 insertions(+)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_instance.h b/drivers/media/platform/qcom/iris/iris_instance.h
> index 771269e705d9..cb84753e4f91 100644
> --- a/drivers/media/platform/qcom/iris/iris_instance.h
> +++ b/drivers/media/platform/qcom/iris/iris_instance.h
> @@ -50,6 +50,7 @@ struct iris_hfi_session_ops;
>   * @icc_data: structure of interconnect data
>   * @m2m_dev:	a reference to m2m device structure
>   * @m2m_ctx:	a reference to m2m context structure
> + * @closing: set on close, skips the queue error during removal
>   * @sequence_cap: a sequence counter for capture queue
>   * @sequence_out: a sequence counter for output queue
>   * @tss: timestamp metadata
> @@ -98,6 +99,7 @@ struct iris_inst {
>  	struct icc_vote_data		icc_data;
>  	struct v4l2_m2m_dev		*m2m_dev;
>  	struct v4l2_m2m_ctx		*m2m_ctx;
> +	bool				closing;

There's already a state variable, why do we need another flag ?
---
bod

