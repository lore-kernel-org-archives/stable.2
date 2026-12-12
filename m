Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797061133;
	b=wiBacbevO6pf5VhSdCnWf7orWGIa14iw2T44+scnGRmjFmK2QsA1Cr4EzXQlmNEO2AS7
	 gvLuCx48Xq5ZKUd5+/mZD50jxgvbkvWM/XcUTw5j6sCbJAsVbf+DRmhwHIUytqzdSyAbh
	 Pq5x7P6unkm1lprES83z4RJju6wHSAJKP7ojdnVxwWl3loQPraOrY0gwmKaJHEJZcTwhn
	 mnrse20zOOeYomB+IZ0Jaw+zgkiVU7cQ2VcCFiCebPA8tWgDD0TiNbPtZUGDmEJSLYT7x
	 RxssjZTuiUMfXK8xE8t5UUICtQZD3GSZ3ur5oU4dLoO+k6BZxpkhLZr0syZZYAymPgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797061133;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=El7DSWel1atyQVVoPV46AFQEEHhKRcgS0fYL7umhuAk=;
	b=kB11ltpPqlwtTuR42ZLnYEHWn5tFX4IWrN6CtEZnSUXavhNhIzAY3hhU2ouqL6np6u43
	 KwvXJZZ9Cfe6ltFEB4L5K56dyO1URWKY6K7MQ53z20+tzby3U5hMuDY8DYiqLpNin+jke
	 /QULt0cFWgjWsxYmgAqHJfwW3evOrcf5eIsT8mhfXlXaBmcQePrV1E2I5zNaOWVV6ze5A
	 IqlHDbT5sjINKOUdRVnUUPprk9NDkiQGox+2pWHaOWznQ4k0nilTSkuTwzLNgxz5Qs/ml
	 xstRSjNxau6TaeYYRwWhKrfFHRqm70aJKiq1fZxkUGl4M+rCoMafnQK7ab4FnVjy29Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ragnatech.se;
	spf=pass smtp.mailfrom=ragnatech.se;
	dkim=pass header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=ucaSY9iI;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Ibpe6QR4;
	arc=none smtp.remote-ip=103.168.172.156
Received: from fhigh-a5-smtp.messagingengine.com (fhigh-a5-smtp.messagingengine.com [103.168.172.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4107606A31D
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 07:38:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4107606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=ucaSY9iI;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Ibpe6QR4
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfhigh.phl.internal (Postfix) with ESMTP id C64F7140019E
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 02:38:51 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-10.internal (MEProxy); Sat, 12 Dec 2026 02:38:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ragnatech.se; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797061131;
	 x=1797147531; bh=El7DSWel1atyQVVoPV46AFQEEHhKRcgS0fYL7umhuAk=; b=
	ucaSY9iIKqtqFVZ7o4oyHGMqg18z7Nld1VDP5KovQj1mb9gbV96N9sceqo6QOhYF
	irb9NLJjMLC+r9K5Rx3LsS3S5SARByKBdeCeqSFjjIeJpqfTHKks5AHkJXUaDLxX
	uD2+ZBHSk7kyzDKLZgd6QAgj4ARF4giC6VHlU44mcfFeXLVjUca7X7ZLWDLmV1M7
	Mp7d6UKCZbd0jt40gxmRvJWSKPIA7Kv+5dX9WiCE0l8YIMiMzOMfQYq+EqnhA3ry
	YCjikgBPcX6na+pq+4pnmz3YED9akY1RLfS4rDbTGNORZYVgpIX5GFMTZaNHUW/M
	30CK5q3g+MP5wsgHez2L2A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797061131; x=
	1797147531; bh=El7DSWel1atyQVVoPV46AFQEEHhKRcgS0fYL7umhuAk=; b=I
	bpe6QR4GTJOqhGFsPbwbga65v6GmCmJjvTbpqhRQik6xf7P/SIKLp84zCJcbd/y+
	cyzZdwbObPMZO4u4k1krFr6hR0rPxNVEVNosmTgseDKqy0oahRhztTDOAHiQ2SVt
	wdyUKr5LaAm0WpGl2/Lf6W5Cv1DCc4m4a+/4kcHnc3trlTq6D3SxAm/AiD0N78Np
	qKovpKkYkH3p/ojs575BXigP3FF2dhsSyUkwdwQLVaCQRm98D+Y8HI9anhVkbTp0
	dJ00kdBolm1g+9n1+TuBe+xrOs7czPjfna6/GjtCNIgYi8m7zrQTLJ1Y6cFbTwJ9
	WauBUUN89nM89PQv81eRw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ragnatech.se a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797061131; d=ragnatech.se;
	mf=PG5pa2xhcy5zb2Rlcmx1bmRAcmFnbmF0ZWNoLnNlPg==;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:pJhCHhKCdw+piEh+Msvw5Y0xCW+4ZWlfr1rrnPgidAocOnl
	qUPOpWqIqcjrJR+Qyo5gGMRW7iTxyItW1aeC0m9w1n47S8pCRsbpCxomApszyTOi
	ELxw5vJdRrV+oN8lEWeTCItIYFMjZ+CaEK2bpKW7w/UMFfhDEa856UI3n1c/jygv
	HdDZJuSD43J5oESZ6bouSenXRATKMUk2EKpR5/Qd4VZdz+DxkuuEIg7GMdZ7l6Vo
	bsOFICybipobEFeuCeYjXMJu7OD/Wr2dCpL6lwPypd9fjyFVtplM6/17JlVwMapr
	oj27noLNk3RjhcMG3fU+jwhdaQMAZNs2d5XW+xA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:Fdn9ZNO5T7JQPaioTyOPyq7GlagKels8xm3oIMlGaa0=:H7NwiFbSu4GV1a/0HJqALGbHgxbQ9PuJWCHjUJOfy94=;
X-ME-Sender: <xms:C_oca_V-Ikt1jo-eP3W1wDDlg-z7AIabJqcZWiNXUehlclQqDJMJnw>
    <xme:C_ocaxlKhfDpwdAmeYjtd58puBNWYh-ml_7UAwytgp2OHo5IP7C8Ls3TrjDW1RitP
    k4IJfR1wYB1jPXzhZh2gdon7U-k_GHvMVJ7kXVU9y-Iwbt2bmWUhjlc>
X-ME-Received: <xmr:C_ocayCRnU6tOg7NU3FF6bI36RgZWriimj7WyWuthDFfUBnmGVHAHxeMnpydyVYKUR0R77vr9kVJojzXl8AUXBGSPzhBXp0>
X-ME-Proxy-Cause: dmFkZTGtU8KWEri1Q/QCnzSR7ArCikO38At6FnHYKDVaYgjzqSWKkDDAtZrLmhRzHDDL1Q
    PqUWdRv7jyeN75DeefL6rvAhdP21mQllrv/sR9OhlEsXYHhyS3l/FhZwzctQPGwVcVD3YF
    WakoX/bBWYaiDfA7FCx4ZibQ3g+a/2ycOsY/JOOmovjgCW1Lg3qaBW3cdPvjirY4ZD95fZ
    j3ecqrZeXeJ5Lr/B/FYDsga7jxedhqJ3uaJvPQYc/BggrJ1EKFSDel0bBzZUI3BUDzD9KO
    uyS8rw9PzFr9SRllT0mMOWX7ZPyc55pT6QZcYQnOEvOXmGtA1FoQ7MEumVafgGxhowndP8
    ymEXmxydmgtTqdbDYFnTvZdbhv3RQzlNz51ZSOXNVrWi3LULNxHjFK4HsmosYducu6x10G
    n38KEOtVXgirxRUHcwpEt06Ju3yk6Au+A/VOBR1u3ETK0fwRERy7pHNjx/ifSmstdG/GT7
    PBs73pzlmSm3wVBK20sc5v6SqPHJ8j+RJDWSjWv9Wf8H0DjJz8k6q6gRcHncEiH41mBKew
    Zy00SIytLTiBU9fPAoOd7mm9e46C2sQbZrX64OxbQ98BEWPfRmVKsxIor/N+rw4/OroldX
    gXK8vfa4Zr1n5sVdBPKDoSYpiF1aCbNxbp3WPaCMPoLXoSE2958qxySDsPVQ
X-ME-Proxy: <xmx:C_oca4iIsXMkCGq0-p0toCMg6lo0IvHG_8CSWP8ap3JEQNnFXjIWCQ>
    <xmx:C_oca3yiZBPmCPo28WkaVUarW7ccGALSKU1tEDhTlE1sNm6T_v3gvg>
    <xmx:C_ocax132DBNpfBjvNac39HTQxDvYURftMhXsQh5hshSlvsVm85Hmg>
    <xmx:C_oca0-aCMOT9z-dLX-hBAm7P7iOQ9kDmpWLJ3WwvJvW-WcAmNYw8g>
    <xmx:C_ocaxDWby_Jj8H97xp0ytPMbOw_KCf7frh-npIodCm4ffKaM_yJDe_8>
Feedback-ID: i80c9496c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 12 Dec 2026 02:38:50 -0500 (EST)
Date: Sat, 12 Dec 2026 08:38:48 +0100
From: Niklas =?utf-8?Q?S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: mchehab@kernel.org, geert+renesas@glider.be, magnus.damm@gmail.com,
	linux-media@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] media: rcar-vin: set drvdata before registering the
 video device
Message-ID: <20261212073848.GA3332142@ragnatech.se>
References: <20261212043857.2933026-1-yuanfuxie@stu.pku.edu.cn>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261212043857.2933026-1-yuanfuxie@stu.pku.edu.cn>

Hi Yuanfu,

Thanks for your work.

On 2026-12-12 12:38:57 +0800, Yuanfu Xie wrote:
> rvin_v4l2_register() exposes the video device to userspace by calling
> video_register_device() before storing the driver data with
> video_set_drvdata().  video_register_device() sets V4L2_FL_REGISTERED
> and creates the /dev/videoN node before it returns, so an open() of the
> node during registration passes the video_is_registered() check in
> v4l2_open() and reaches rvin_open(), where video_drvdata() still returns
> NULL.  rvin_open() then dereferences vin->dev, which is a NULL pointer
> dereference.
> 
> Trace from a v7.3 KASAN test kernel with an unmodified rcar_vin module
> compiled on x86_64, where a stub module registers a minimal
> device-tree platform device and a fake V4L2 subdev so that probe runs
> through the async notifier complete() to rvin_v4l2_register().  A test
> module holds __video_register_device() for 1.5 s while another CPU
> opens the new /dev/video node:
> 
>  BUG: KASAN: null-ptr-deref in rvin_open+0x37/0x130 [rcar_vin]
>  Read of size 8 at addr 0000000000000000 by task sh/80
>  CPU: 1 UID: 0 PID: 80 Comm: sh Tainted: G           O        7.3.0 #1 PREEMPT(lazy)
>  Call Trace:
>   <TASK>
>   rvin_open+0x37/0x130 [rcar_vin]
>   v4l2_open+0x11a/0x250
>   chrdev_open+0x159/0x370
>   do_dentry_open+0x253/0x850
>   vfs_open+0x5a/0x1b0
>   path_openat+0x96d/0xe40
>   do_sys_openat2+0xbe/0x160
> 
> Move video_set_drvdata() before video_register_device().  The assignment
> does not depend on the registration, and on the failure path
> rvin_v4l2_unregister() only unregisters devices that report
> video_is_registered(), so the earlier assignment has no other effect.
> 
> Fixes: f00add9655e1 ("[media] rcar-vin: add Renesas R-Car VIN driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> 
> Tested in a QEMU x86_64 guest on a v7.3 kernel with KASAN and lockdep,
> with the rcar_vin module built from an unmodified v7.3 source
> (CONFIG_VIDEO_RCAR_VIN with COMPILE_TEST).  Stub modules register a
> minimal device-tree platform device and a fake V4L2 subdev so that
> probe runs through the async notifier complete() to
> rvin_v4l2_register(), and a kretprobe module holds
> __video_register_device() for 1.5 s while another CPU opens the new
> /dev/video node: the report above appeared in 3/3 runs.  Three earlier
> runs with an older build of the stub showed the same crash signature
> (they carry an unrelated media_create_pad_link warning from that stub
> build).  With this patch applied, the same test showed no report in
> 2/2 runs - the first open of the node lands inside the held window and
> the device registers normally after it.  checkpatch --strict is clean
> on the patch once the sign-off is added; the code is unchanged by it.
> The register/set_drvdata order is the same on master b83b037f934ea2bc,
> where the patch applies.
> 
> A reproducer is available privately on request.

Could you please provide the reproducer, this looks interesting.

> 
>  drivers/media/platform/renesas/rcar-vin/rcar-v4l2.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/media/platform/renesas/rcar-vin/rcar-v4l2.c b/drivers/media/platform/renesas/rcar-vin/rcar-v4l2.c
> index 4961d28f42c7..ae562c3a2861 100644
> --- a/drivers/media/platform/renesas/rcar-vin/rcar-v4l2.c
> +++ b/drivers/media/platform/renesas/rcar-vin/rcar-v4l2.c
> @@ -762,14 +762,14 @@ int rvin_v4l2_register(struct rvin_dev *vin)
>  
>  	rvin_format_align(vin, &vin->format);
>  
> +	video_set_drvdata(&vin->vdev, vin);
> +
>  	ret = video_register_device(&vin->vdev, VFL_TYPE_VIDEO, -1);
>  	if (ret) {
>  		vin_err(vin, "Failed to register video device\n");
>  		return ret;
>  	}
>  
> -	video_set_drvdata(&vin->vdev, vin);
> -
>  	v4l2_info(&vin->v4l2_dev, "Device registered as %s\n",
>  		  video_device_node_name(&vin->vdev));
>  
> -- 
> 2.43.0
> 

-- 
Kind Regards,
Niklas Söderlund
