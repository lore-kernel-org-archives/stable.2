Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308697;
	b=RlGcy69TnzQKXionEJ0DE37c+6ed+VvCv0vOU+2mFc4bwf3NBTC6JdzBNyYgmG8T0Hzg
	 HVDYmyFauUgHs7AJjljmadk/IT2BN0vaCsOq8jpsy0eiPGiMgjDu+RHIJUdxb3tT3M8wu
	 Bca1I70YZCBcJ3agV9GyG6JeYq2pRctgvkkt4OtHp9m9KY5Fa3zEbm62fXjPvG54GCsx1
	 k+xMJIXm9SgaWyvTK4hTZkUyyYc1+uyFdRQ9IfYA4IyyzjkUvzI2ttX9ExK5WAl5MC9I/
	 j2TM1+njNG+9ZfN1VbXYBgtAJtXQSLy7vOowrtGzvz/MdNnksR0C8SpLWt7TsqGHY4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308697;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=BhgVFh0LP/2NLhUJ+ORZcZc0HgFgeN//wgvrumjzfv4=;
	b=cZEudDGA0eaUMKXaMeSGZB2dJNqjgMCtfppdBOhdaYdUJSKz6f3EbHcR1o8uwIGl/1+/
	 1wfPA8RSi4rMcAUP7x+vQMXMQ6/gJqrs4olfyAfskHB3Vgc//nU+OPnbVQdXga42TN/Cx
	 IJdES0iWjrz9EfGJpj56hhMna7eakal10SbSDe1oWJl7xf9o9hwRBwd8yVzKub9ZDaoP6
	 pg041PO11MpK1OHknWv81lX/xig+Vm46dwnyd8mgRDxOiTRMKGRuTnee4lbWirucCo15T
	 gD0qK2J4lrOjMVR/Ay5xhR/qZ59Ar8CQxy0wubejvrdHrOggRl7dGDeHFqGVFFdYsuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=rl0Ct0b+;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 77F2F606A332;
	Thu,  3 Dec 2026 14:38:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77F2F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=rl0Ct0b+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=BhgVFh0LP/2NLhUJ+ORZc
	Zc0HgFgeN//wgvrumjzfv4=; b=rl0Ct0b+XKvgZ9iGBlRqCQ/uB9Uv9V8q3JJqk
	8nzc+DCCgBewhCw56TVBAlLNriIDfHbZ0WSrhVamDZ9QJ2H30464OFalHsTcf5r2
	iVXmwaKHFOPkzXVHC/7PFefw52Pue35+vC6+cuoDcm6lW8ADGWdjGlDpnqCoYCIE
	Jsmz34=
Received: from [127.0.1.1] (unknown [114.214.181.162])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgAnlCi3fhFrcIMjAQ--.684S2;
	Thu, 03 Dec 2026 22:37:43 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>, dri-devel@lists.freedesktop.org
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 4/4] drm/panel: novatek-nt36536: reject enable when
 prepare failed
Date: Thu, 03 Dec 2026 22:37:43 +0800
Message-ID: <179630866361.3175134.11453698336357849006@mail.ustc.edu.cn>
In-Reply-To: <9dd703d1-af65-444f-adc1-e07fc281a5d7@linaro.org>
References: <20261202090911.3987891-1-xiaqinghuan@mail.ustc.edu.cn>    
 <20261202090911.3987891-5-xiaqinghuan@mail.ustc.edu.cn>    
 <9dd703d1-af65-444f-adc1-e07fc281a5d7@linaro.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:3pYKCgAnlCi3fhFrcIMjAQ--.684S2
X-Coremail-Antispam: 1UD129KBjvdXoW7Gr17XFyxWr1UJrW7trW8WFg_yoWxZrbE9a
	y0qw17W3ZFqFsrZ3ZrCw4jvr4UCr18Aa4qy340vr1Syr13GrZrWr4kWa1Fka4xGa90k3s8
	J3Z8Aw4jg3sF9jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbs8YjsxI4VWDJwAYFVCjjxCrM7AC8VAFwI0_Gr0_Xr1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM2
	8CjxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0
	cI8IcVCY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IE
	w4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMc
	vjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwACI402YVCY1x02628vn2kIc2xKxwCY
	1x0262kKe7AKxVWUtVW8ZwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8Jw
	C20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAF
	wI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjx
	v20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2
	jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43
	ZEXa7IU84v3UUUUUU==
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREKB2sQqiJ67AAUss

Hi Neil,
You are right, and I am withdrawing 4/4. Patches 1/4 to 3/4 are unchanged
and can be picked up as they are.

For the core side: drm_panel_prepare() is void and returns early when
funcs->prepare() fails, and drm_panel_enable() then calls funcs->enable()
regardless, with panel->prepared still false. The fix is to keep the
failed state in the core and not enable the panel afterwards.

I will write that as a separate change against drm-misc-next, after going
through the in-tree callers of drm_panel_enable(), and post it on its own
so this series is not held up by it.
Regards, Qianhui
---
Prepared with AI assistance (pi coding agent); reviewed and edited by me.

