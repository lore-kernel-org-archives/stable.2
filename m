Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044285;
	b=IHmsTR6m6tw4JExjwkckaNCXjIRTOpsdQFGqUQEblGU0Qk8G8OCUl3j7lTXwVNTTM4X3
	 m3/NaCTSQmpvxmAVwlpO259SvhG2xbD7O5I+8OP8Yx1wCeD/tdSyCAUodQHuW5qTIcZYS
	 WduOJUBuV783s2GAZR0WaLcR2T2xo5IuwcUdlXV4QhXBn+3ka9bO1Wx3Sti0UQqUcVhOU
	 l5ejUwj7lKPb9R4/U84zNuqFwBtTBlzRYUr4q3n7VbnRbsBnI5LqT3ZF7Oj4IgH+BBjPO
	 AdydYChXCNF8w3NJ4K0c8bkMPxqzyXN9b1mI/mxg72Qq9Zl4/vcV6EstgTBCZJ16D4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044285;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=2d1hL77JYEvD0xO3v8A469JpnOodhTW+MZhU/WlcxIM=;
	b=w9QiIDGH0d4sM6LQKQcZwsTXEnmyHVI0Bmg1xRzfl25/xYYjkJbxwzCmtl4CjRRbXGWK
	 DogkfWRQsaj8j0tF4Xi4Hg3JDgCcYiCY8QSQWZdfeK5buAygmnDuNpEkZ+fFH58tWhyK7
	 QuDwgl4C7Ygl+by5+N36X9yjSE3BAqQ3BwktHEKOkHim6vpVdWfTbLsLm9O4axIGUY592
	 3Gz6oEqCjXpapbb42MMBqr5Fe2KYqUhnW2K/D4KbRV6GCwtKeKZKNkhpgX0TF8kD+FVL5
	 Nnp7I1llUyJxedug/rs8DYPUHr3AnBHLARh/mwR6Afj9cn/XeQmB9btLBo9H0TgHRuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nEinVqq4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D43D606A31C;
	Mon, 30 Nov 2026 13:11:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nEinVqq4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88B2D1F00896;
	Mon, 30 Nov 2026 13:11:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796044284;
	bh=2d1hL77JYEvD0xO3v8A469JpnOodhTW+MZhU/WlcxIM=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=nEinVqq4lBfwIXa58WCe8rdfQOWcJ3XwSmmZ9h0xeku9SekvRgDnVZId0jy5doGTT
	 zzsKe++HBwt0xzm/8ZqW/lOGeYe2xEzm0dTza2zDtVz3+WsTY0Cmq4izqK14bNKqAw
	 Hfi/iojOuh4ivIL4PcOSpWAreGtREF9cLbS5xbZqyEdUhNPDIj4X731FsVNMZAtKF0
	 ptQPxe7mAIEcJaklBsK0n6wLRpcRMEgiJebUy6EO5eFhGRAjF3zsFic4TMCnXxuNKi
	 kaZvsV453VCDa5ZMHOFpqRca7Y+pl9BBgQiH+ydj0uML8cyeo+XlnHSaBgS7Z4qOBG
	 xJiKhNgb4mcYQ==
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
Subject: Re: [PATCH v3 3/4] media: iris: Fix use-after-free on unbind with
 open sessions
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
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 sashiko-bot <sashiko-bot@kernel.org>, stable@vger.kernel.org
In-Reply-To: <20261119-iris-handle-unbind-v3-3-52d467a13907@oss.qualcomm.com>
References: <20261119-iris-handle-unbind-v3-0-52d467a13907@oss.qualcomm.com>
 <20261119-iris-handle-unbind-v3-3-52d467a13907@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:11:18 +0000
Message-Id: <179604427888.1329975.5206765366800243564.b4-reply@b4>
X-Mailer: b4 0.17-dev-cdd92
X-Developer-Signature: v=1; a=openpgp-sha256; l=4353; i=bod@kernel.org;
 h=from:subject:message-id; bh=hDUgbESjyjJP6NLv4YeP1LpP1DpX5Y+4/bHBph4LUKo=;
 b=owEBbQKS/ZANAwAKASJxO7Ohjcg6AcsmYgBrDXX3Uc+UE7kTmPqJFfH7X5AUDE+kPq5AAHo4g
 ZjkYvXN6GKJAjMEAAEKAB0WIQTmk/sqq6Nt4Rerb7QicTuzoY3IOgUCaw119wAKCRAicTuzoY3I
 OiRWEACGMKakMBamAtcD8CIiejpxVNd91bHuiVNibj/ERIeTa7nRdgcmeHKFaVDURVwrfzAwyrC
 HdVQqyn2kau8KlsbjcJIWvv73lyTADEUnq4mlRHq9CTsVLjak5e/K5LiLAcyxfgn1SZVgdytCI9
 oIgABtQ0bj3ntQ0ZFr8IfAnC3YsJ5ZTaXRDpsFIjf+FzSrR50ff1cloReYCom9i29xxWPyvEfRP
 XhaymFleyu0GGrAi7FKplYrNsvWnv6+1U7T7L8nGTEHg7sD0OXQTVbcwHQzEj09hfEmH+HWlUni
 B67UiRmB+uRzoPkhwwaTVwqwPJ5FoLTzJrll/7E9UqiDW0AGmOBmX2uS+49lc6yDq/zQfmb+u5g
 9E6YF/WcNNyzny/Lffx2a214Rsi3JzSPkM3X3sv1mtyyFKW0lLpU1HE6DlQZWoHcUyTKDJRu5hT
 C+h7HPbptWTfF1ydperzIkRYAacDOQKviPlh576jm4WFB3qGoq1yBTtHMtwlxHRetkaYUEIgYjY
 G3xlnczsIshKDlLTpUNuVagS0MyrzGDAvKOzsSWmUiV7s66ctq9ozPoOFX/EmL06dx1QZSOhpNa
 XZsrqxXqidR+ZXtu2wzlHEHv/OV7rmUxOb03E0vcMUKJIaczkWXyziO0AM+VRqfyYnsAhgZ6Xbv
 OW721FWsPQF1bqg==
X-Developer-Key: i=bod@kernel.org; a=openpgp;
 fpr=E693FB2AABA36DE117AB6FB422713BB3A18DC83A

On 2026-11-19 17:15 +0530, Vishnu Reddy wrote:
> The driver can be unbound through sysfs while a client has a video
> session open. The core is devm allocated and freed when remove()
> returns, so the open sessions then use freed memory.
> 
> Only the core structure needs to outlive remove(), because it is the
> only thing the file operations of an open session still use. Allocate
> it with kzalloc and tie it to the reference count of its v4l2_device,
> which every registered video device holds. It is freed when the last
> file descriptor is closed. The other devm resources (register mapping,
> response packet, clocks, power domains, interconnects) are only used by
> the power on/off sequence, the clock and bandwidth votes and the
> interrupt handler. All of them are released with the unbind, after the
> core is shut down.
> 
> To make sure nothing uses them afterwards, set a removing flag at the
> start of iris_remove(). It makes core init, new sessions, command
> writes and the clock and interconnect votes fail with -ENODEV, so a
> client still holding a file descriptor cannot power the hardware on or
> vote for resources that are gone. A client waiting for the firmware
> only times out and returns an error without touching them. Runtime PM
> is also disabled explicitly in iris_remove() instead of with devm,
> because its callbacks use the core.
> 
> Callers that hold a runtime PM reference, such as iris_open(),
> iris_hfi_queue_cmd_write() and iris_scale_power(), can still be running
> when remove() starts, as video_unregister_device() does not wait for
> them. Take an rw_semaphore for read around the reference and wait for
> it in iris_remove(), so that the references are dropped before runtime
> PM is disabled and the unbind releases the resources of the device.
> 
> Fixes: 38506cb7e8d2 ("media: iris: add platform driver for iris video device")
> Reported-by: sashiko-bot <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/all/20260926064921.976721F000FF@smtp.kernel.org
> Cc: stable@vger.kernel.org
> Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>

A patch this size reworking object lifetimes ~ 102 insertions can't really
be presented to stable. This is a rearch.

>  drivers/media/platform/qcom/iris/iris_core.c      |  5 +++
>  drivers/media/platform/qcom/iris/iris_core.h      |  4 ++
>  drivers/media/platform/qcom/iris/iris_hfi_queue.c | 18 ++++++++-
>  drivers/media/platform/qcom/iris/iris_power.c     | 24 +++++++++++-
>  drivers/media/platform/qcom/iris/iris_probe.c     | 48 ++++++++++++++++++-----
>  drivers/media/platform/qcom/iris/iris_vidc.c      | 15 ++++++-
>  6 files changed, 102 insertions(+), 12 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_core.c b/drivers/media/platform/qcom/iris/iris_core.c
> index d558475986ff0..9c0a9a2e4be07 100644
> --- a/drivers/media/platform/qcom/iris/iris_core.c
> +++ b/drivers/media/platform/qcom/iris/iris_core.c
> @@ -56,6 +56,11 @@ int iris_core_init(struct iris_core *core)
>  	int ret;
>  
>  	mutex_lock(&core->lock);
> +	if (core->removing) {
> +		ret = -ENODEV;
> +		goto exit;
> +	}
> +

This flag stuff in the code - another flag on top of an existing state
screams hack.

If there is an interdependence between allocations we roll by hand and
allocations we let devm take care of then having to flag that to the driver
ane expecting to maintain that flag long term is asking for bugs.

To be honest, I'm already dubious about core->state so I just don't get why
we need another meta state on top of our existing state.

I think this needs to be looked at again. Are we manually allocating or
devm'ing.

Commit to one and the code will flow naturally from the design. Having two
methods is more complexity to think about; having one method reduces the
bugsurface.

Is the thing to do here to drop the devm allocations and frees so you can
fully control what you are taking partial control of with the hand
allocations ?

The LLM is babbling at me about specific things that go wrong in this code,
rather than post that verbatim here, I think the overall conclusion is -
don't mix and match - commit to one strategy.

If devm can't support unbind, then either drop user-space initiated unbind
or drop devm.
---
bod

