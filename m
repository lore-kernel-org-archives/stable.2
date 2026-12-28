Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798442243;
	b=y8qxpZzyhJlM0cRn6SqMniDykgd5A9C0mFcG1eRKwm7Azt2yMA+EC7jXN6BT3v75WRY2
	 bGfuTzrjuvMnoaHvDS9RukaL9Qv9s/Vo2n8HRsFyT1PrgCGkaLqT9F34wcuelRuVHm2e1
	 CVDC0Ah2Fmn9zsIJszLwiU0I5SASwi/aV4GqQmc/ebTVshdFmtyGescOmUUv2Lx4eY6U3
	 rz4D8tuF2e19xaN5L4oGlK/VxB5ihiVkkDd0ZxxpLhKhvynjM4aZU9yiXAIXRQJ8mHtRv
	 wf6I+8+Q40rS74DBREQgJTdXI81Iu3M0Vdta6hCAms6Z2NQ++HAZeSYrxpht0fCZ7Bg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798442243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wwIaYgQJYyWJg2Pc9kMI2uIKsbKxVyDBzeqhiTQEjvw=;
	b=gKjE7TbpQVMgQ8B9pG9OX4r5t/OEjI+hrh4oYZH7ysbtQaBF1Z4flt5kEFl7xSH5tJBu
	 clXijdWOc2/rWwIKiOlXymWZ4biC+VmyLx2GQPrPcN+3rMQA/b7E+HofIz9zgNpe0RQRZ
	 mdqBwiaRN7iw3uw7hzLR8wqPmzZgDL/Tam3qChI3qWst0zG+oSuFaHzqMZhoMVp6NWRJ6
	 62A/Usbk4EQrAJH1K24K7MXybmIMMmFbTesf3pEi7PZMAvfgEgGwJ1ZoVvenY1djs3iu9
	 KKUr4tS0hibeD4F96Rc1H/OIUgYWYZg0tyrca3mOCq7iI/SXQS7GL3mSrM/tAPDUiLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n67S3qR3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6946606A682
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 07:17:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6946606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n67S3qR3
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-86672d0adb5so3322197a34.1
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 23:17:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798442241; cv=none;
        d=google.com; s=arc-20260327;
        b=pQ6oCkbOVWixIW1huev6LtF1CUhMFSMC5j3bjw/+hVK6CU6qYvGdkV6xZ1suQuILQP
         H6iiY1ONxhIy89598InI1UgA46G8pgrjMrmaosKeYaRS0G5S+hUqrgyv5shCt9wQw7fO
         G1kQsXx6TQFKKXykYd2yjwINc9cWh/GegS0j7yu65eGkz6F5tJU9g5ilIOjEmU0MQGAc
         MTVvfFSU91FPH3kq0nCRjOUcTIYj/4xUIaVsgGiETYNdIEuuC7gMyGavclc4XGTHcFaa
         KVzy6MZ2hD8kq9/0QRUkriTwjZGpO7/Tnx/NOIsnXhk6wqeAGixEBkv2S6knVaw/igtt
         ra6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wwIaYgQJYyWJg2Pc9kMI2uIKsbKxVyDBzeqhiTQEjvw=;
        fh=92INj4lRrCy1z9lT0Dp54IUOpdCFXT++0uqXf6tf+0M=;
        b=JBnFMJ7k/b23o7F7/a4k4PXHEeTem9UFl70L87R3BhpzH8rY94cBccbsqkfsZjMj1p
         2a3Eu01G2H3F/pyiuCxIPEcR9p6xK/Hll/WNhWTcYSH00lQXw83dOooij0TCTix9iCpN
         Yc/VmVHbugPFC2KW4MWZWmltqxfz2w6rkhVNTlO2l/Vcl6dDpTSZwaLqjkyVdpp8vjdi
         V1da0imLZbFW8yFY1GVgNrj49aNQgs1y9KG2Zjt8gpZVtjzKOKG8EcZfTZfrm0XC+IHi
         8rr/Y2AfvbXHnRe6KAqm2gD0I4LvRDbMn/pokatD0xO0Wo95m9v2uoOvqUn6NrhlvEwf
         Dq5A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798442241; x=1799047041; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wwIaYgQJYyWJg2Pc9kMI2uIKsbKxVyDBzeqhiTQEjvw=;
        b=n67S3qR3EZfBAuwF68mFqBZrSglBylf88Wu4WI3X4DZjuCXNBt7LLNTD05565TAG3s
         4bIt3+3gI2eIyH31+gVoHO0ZhD0nHPrC1UL9Y1Lj0xjIouf9cS9cXCydZ38ZgBYqiC57
         M2jSjbOebRQyV+25fzN91MYQTIyZtAInZfWFDxhKt6KHf459fVcBVZYjDFEcMlX7//fy
         RRSiwJANwZdOpnJzrsCLCwBAGFjnBW4xUjqn827CzG7c/YEPu7SJpkfUFjzPlJx2R+/K
         bbaEA9OIeF+YXIbTAJjuhTOXLUewOqIvKhzipMPf0U2c2gJXm2PlumaUxQksKs9K4lKs
         rlVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798442241; x=1799047041;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wwIaYgQJYyWJg2Pc9kMI2uIKsbKxVyDBzeqhiTQEjvw=;
        b=B0SewGFDKasK7tS8w/nNAYaiMtONzAr+gallTqeZ79cy/8zHmNHUVUtEcXjYBmWP07
         8rGTncR1kPxfkEw8P7h81qMiY+F1QiWDdaa6fsATzP/xrMdc65I8LbKzAPUQMxkMoM6b
         KpJjUg1X802cciip+hl4P7A4K/gvzd+zFFZUKtl1Ff+FgD5yU+er9RKFpP+RoYmQYNgQ
         TxEq/kAXTqC99Y8k9ugxzF399uFTdSgzsehLf+30FQHfkB50jrc8XL6XSty/u7b6xHND
         dkIxuuYUToqbPXULs0DKlu+FyGNB2It55wNeykYFnUjzGwTnPtc9B+Peu2Miae7uSN6Y
         BvuA==
X-Forwarded-Encrypted: i=1; AL+hErGcw50GcMQZ/3rwL5uKYDFv1BK4X9IfcEBPm7yy6gMB8ieqFkZbGQsxUB2vfbRuopfLgFiqZVk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEJiLAgb9jLD3fI9TPJSRw0dx2UrotzSNwt8YuRMVBKobyjNsA
	iWcqrbC4WBLuVZmUPLUc1PL4jAOHbZb570QK2w+fbK8603Oks0G1gxEjZKNb6E3UXXZqODOfU/B
	ZHi1YkBysyw9GjN/iLXTbQlEF5ETHslpaZ/8oFUoFGw==
X-Gm-Gg: AZFdTZcXZGYbgvwqFgctHkcYeypoFnWiPsRZae8teUYYgWWzFcscAYGYUAn1WHEGDeh
	cl1C2f9q/FgGJNMsmsWROvnPJOE2y5MOGSUDl0x36i+Er2DeKwbVZMeGeaGn+Q3hExmWywqDlVH
	FjpkW2CXI314CGB/w7nSZvPwy7XgwIu9Qi6DUI8FeqshAq69qa8W5kWGbdnwep23KFdGitji0pV
	yH2JBl+gX+Cz/8sLy5bGz79k4ph7Pqnl9UvVhj9pksAUtjb+CSCVqoWK+gpDEzVx7C1FWG5TzNU
	ZE5ZqyUTfwLMz6aOw7h4t2JHuknIN8+Au3o4bsaye7SnIVJiXqOZadHgTfHeA2KdOODsTvogI7M
	q4FCTMRyZgq6PhU6eRcTIXE1f/ZLU8WCJ9uS68ihvKWrVWAI1F8Rz8sZvLNyffzP8XsIrGn29fM
	D6DRC6WDtFMU5gipgJ/ViD
X-Received: by 2002:a05:6830:441e:b0:866:70d1:b92b with SMTP id
 46e09a7af769-866840931c5mr16568004a34.26.1798442241172; Sun, 27 Dec 2026
 23:17:21 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <000401dd92da$3dae1e90$b90a5bb0$@onet.pl>
In-Reply-To: <000401dd92da$3dae1e90$b90a5bb0$@onet.pl>
From: Qiang Yu <yuq825@gmail.com>
Date: Mon, 28 Dec 2026 15:17:08 +0800
X-Gm-Features: Aa3M54rlezkNRWvYyhBiZd4R-sZhXUVwJGs8SZgvnbpPRZ56tcaa1h_mdfuaPX0
Message-ID: <CAKGbVbuEqSL3jV4y2Xa3BKhPtQ7niwVtmYSJ3MjT8Ozr2E2dQA@mail.gmail.com>
Subject: Re: [PATCH] drm/lima: tear down the PP entity before the GP entity
To: =?UTF-8?Q?=C5=81ukasz_Michalski?= <lukasz.michalski@onet.pl>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	dri-devel@lists.freedesktop.org, lima@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Reviewed-by: Qiang Yu <yuq825@gmail.com>

On Wed, Dec 23, 2026 at 8:36=E2=80=AFPM =C5=81ukasz Michalski
<lukasz.michalski@onet.pl> wrote:
>
> From: Lukasz Michalski <lukasz.michalski@onet.pl>
>
> When a client goes away with work still queued, its contexts are
> released with the GP entity first and the PP entity second.
>
> When the process is exiting, drm_sched_entity_destroy() gives the GP
> entity up to one second to drain and then kills it. That signals the
> finished fences of all GP jobs that are still queued, with an error but
> without running them. The PP entity is still alive at this point, so
> the PP jobs that depend on those fences become ready and get scheduled.
> They read tile lists that were never written, and each of them ends in
> an MMU page fault:
>
>   lima f9200000.gpu: ppmmu0 page fault at 0x302b800 from bus id 0 of type=
 read
>   lima f9200000.gpu: ppmmu1 page fault at 0x302b800 from bus id 0 of type=
 read
>   lima f9200000.gpu: pp0 task error 0 int_state=3D0 status=3D1
>
> It takes a second client that keeps the GPU busy, otherwise the queue
> usually drains in time. It first showed up on Android, when a client was
> killed while the launcher was drawing.
>
> Release the entities in the opposite order. The PP jobs are then
> cancelled while their GP jobs are still pending, and nothing is left
> that depends on a GP job when the GP entity is killed.
>
> With five clients killed while another one was rendering, the
> gpu_scheduler trace events show 50 PP jobs that ran although their GP
> job never did, matching the 50 page faults in the log. With this change
> both numbers are zero.
>
> The bug was found, analysed and fixed with the help of an AI assistant,
> which also wrote the reproducer and this changelog.
>
> Fixes: a1d2a6339961 ("drm/lima: driver for ARM Mali4xx GPUs")
> Cc: stable@vger.kernel.org
> Assisted-by: Claude:claude-opus-5-6
> Signed-off-by: Lukasz Michalski <lukasz.michalski@onet.pl>
> ---
> Tested on real hardware (Mali-450 MP2) on v6.18.39. Not tested
> on mainline, where the code involved is the same. The reproducer needs
> nothing but EGL and GLES2, I can send it if it is useful.
>
>  drivers/gpu/drm/lima/lima_ctx.c | 7 ++++++-
>  1 file changed, 6 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/lima/lima_ctx.c b/drivers/gpu/drm/lima/lima_=
ctx.c
> index 68ede7a..ac4bc86 100644
> --- a/drivers/gpu/drm/lima/lima_ctx.c
> +++ b/drivers/gpu/drm/lima/lima_ctx.c
> @@ -45,7 +45,12 @@ static void lima_ctx_do_release(struct kref *ref)
>         struct lima_ctx *ctx =3D container_of(ref, struct lima_ctx, refcn=
t);
>         int i;
>
> -       for (i =3D 0; i < lima_pipe_num; i++)
> +       /*
> +        * Tear down PP before GP: killing the GP entity signals the fenc=
es
> +        * of jobs that never ran, and a PP job waiting for one of them w=
ould
> +        * then run without its tile lists.
> +        */
> +       for (i =3D lima_pipe_num - 1; i >=3D 0; i--)
>                 lima_sched_context_fini(ctx->dev->pipe + i, ctx->context =
+ i);
>         kfree(ctx);
>  }
>
> base-commit: e51ed5144bffe60cda785c4f4cf1538450211eda
> --
> 2.53.0
>
>
