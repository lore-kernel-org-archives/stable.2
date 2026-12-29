Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798582503;
	b=fSaXIW/r8KJFaR0/ULygjQ8K7xBu3QXp2syHuIcUFe+RujqtUtpaXszI74Ejh9Iy+xgl
	 lr45ApBWXQ6MawYQG1D9+66KKrz53dFMzwcbVP3f1Q4iK4vb3NpKQNfi31K4JFRHQioxI
	 fDTGTKIDfp5bNLU9CJHnPCc8a0nO7AExxZmX+lS7DqGifyw078IkUgFcxtBBxP/2ZWjan
	 Sn8YkW2KmCqDd7k0MIae1D1Mcei5zJihw0LFWJqxkmrax6RTeeaPGFL5S8KD/uX7Pjby4
	 km6w3nenBstUCoS8qkNQLMVyBR6Ro58H9heJKST82WqVf8LbGMUclNYYv0oa90W7iww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798582503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=9xdLe4H85dUa/u9y5+UWAOEFZwVfz1gGubiA0zPgM64=;
	b=ELfdEqS+jIoyp+9x5wILncK9HnXquMOvOSdIvWzrffZsoaF6Oqdx/RKQVE6oAej0/HX0
	 q6018gb2l27W90oQxn7B7jwAB6+kTKPMCsxsvJoyZs3t8LKGJD4Hn8emEaw2kSoZcxjDF
	 DN5R1qN5HZMGYV8q+aOOTv+ikifqHkNyKRtF4nh03l948gCvF6n1moxy+wpU6wcaz+S+m
	 QlGH3vF2mhLXvGTU4u55b1Rlec8rdFTJ04cXovRjLoB4zXAMQgUbfpxjgE1rNitLQPNl+
	 cdfbuff9DL1dqZfiQXCu5GbgjOjQPn2+X3F5shgLleGIOwhTt7YXYIQQWha6cJDdlMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=RfcVuMza;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 996F2606A683
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 22:15:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 996F2606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=RfcVuMza
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38ab8092b33so10204147eec.1
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 14:15:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798582502; x=1799187302; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9xdLe4H85dUa/u9y5+UWAOEFZwVfz1gGubiA0zPgM64=;
        b=RfcVuMza+B9/9AEa7owyC1suxDpaKd19YCpgf6NsPUvqmC9zS2Q6FyfM+GcFqxq0T1
         vlOlukFsohyPkY1WtQjV2gXeGqAyc3il+lA6f098pCVO3ohIZZdIH/FmqwYFi0d/TBin
         ZwmMbynhjG5ex/21VihM9HjMyATUHfLWCThffzcRJmQs5YSW+eel2HqCCNqfcmZDNIiv
         olmGPCFIl/R6BcuXulifpzZOn5+0dw2wfyhALfz/Mvo5U/XNAK/hypY9Z2GZwARIFuI+
         dm9x048HbKroypdYQP7+gw9SkWsEFQaiv6t7C9ZZ+cX+O2qPscBJSzxVu1DgJUUyeO4V
         J0/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798582502; x=1799187302;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9xdLe4H85dUa/u9y5+UWAOEFZwVfz1gGubiA0zPgM64=;
        b=aQugwbEtB75kfnRtwgSBhRxfpsWBA10NGxlS+rh2TC9bUQoI/acgKhp0f/iOsvG7c1
         8Ku8s3nuVgoT8qM+/7LbSLzi7MiK5VQb4YZBSe0X+R9IghrkwWEKgIeRpA7tQdmYLskm
         F7c0bAb8pZ+vOar2VMdOhBG0Q4v+5Qov/IGcJ0IomkLtzbW2cI/7JQ8vKIynIGG/sjo1
         +8W9si2h8tFsy67BB+XBx0lqSQJTnEAIwnucf9Z+RYXaxgcdTkXK++UdtA0P54mNE9BM
         hu6a/IpMLmHkYbH0PiGommUBkgBimshiD3ZadD2AsXiQi7NPBDWa7g1J7T5v46knlXnq
         Oa8g==
X-Forwarded-Encrypted: i=1; AL+hErGCUomr6Oh62v7tp5gssLfkEVrxf16ZBugWI0+lH5joBY/bntFN8dmHDmZ6jW3jDsNKnN49GFM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZrZ605Vyu5F8qcpPYuWatIf8xwU9VKlf5A++imdGJWsPfrcLn
	C5C+gGLW1+knJGU1Jo46vwb0QRApyANXKHKXTTl6WITpghRt0r+HxWJ0QTgJ8uDrJzQ=
X-Gm-Gg: AZFdTZehl8IQGiR8LCSoG2QfeA1j2J8ATspAu4d6LD6TYgpU6vai/50S9Vsm4vKdRzK
	00KA3LfuSBMJrpKal0occXevPKSTYSX7eR9yTKE1ysXP25EMa9kLF9PUj7xFe2ERzE2oGJ4I3Rr
	WfEXBqjV1+2R5CJKslQ8yOo76sYmIJtEo2y6ch23jAcWlCv4966RpY2SG2kY0xlpz0GjW6294HD
	SYI+b5cvV1p3lkDaHCAMLAwTW1NZ3n08tHoTRqC9p1aj5BTw7yuFA7hFPKtUxSrRzv+hC21Wq1w
	yg/zdsW4pMMdumpRMXhwCnZxH0f+J2Bio343AMvouT5peXptcSyTllKvGBiXpDVHlpMcR6GSIGy
	XsDzzAzkf/6d2BBqYbyIYnTH7pxWf8tkSLAVmJUxMRrjsEqC/yAmhsRAGtsWNPXiJDbwZi+kuPD
	HLkXOPXTP2qgiZeYVCNcGY3IZz5sUNxaib08UuNogYeTcrOcKont5LtGZMlrc4oMmpSoo2E5Ytf
	M0ncsX+AmyztzMmS6/GURjfPxCtnN6kn0PlJhGeWWXTQgynhvt1EOScMdSiKC5zWTWgNQPJmmuh
	5p34D3UGZoqotgHAerUs2hYSo6+TDW+RkQDcw4yaZPtZaY37jCrRcz3Wy+6fqxcgp4w4t2vmGAv
	ZwXWDnQvJ9tqN4FH2qQlhLiTjO5ny7aVwa3f0MYI/5/igeDX99bxpA19y5AdLDKvwyrZXi2NY
X-Received: by 2002:a05:7301:4195:b0:386:b894:f6dc with SMTP id 5a478bee46e88-38b181e771cmr39169592eec.2.1798582501674;
        Tue, 29 Dec 2026 14:15:01 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c078a3dsm45547849eec.26.2026.12.29.14.15.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:15:01 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Tejun Heo <tj@kernel.org>, Josef Bacik <josef@bacik.io>, 
 Yu Kuai <yukuai@fygo.io>, Weiming Shi <bestswngs@gmail.com>
Cc: cgroups@vger.kernel.org, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 co+810e8f3d667f9bed@bugs.sh
In-Reply-To: <20261229173423.997527-2-bestswngs@gmail.com>
References: <20261229173423.997527-2-bestswngs@gmail.com>
Subject: Re: [PATCH] block, bfq: unlink bfqq from old group position tree
 on move
Message-Id: <179858250051.86026.1446097035403929532.b4-ty@b4>
Date: Tue, 29 Dec 2026 15:15:00 -0700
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
X-Mailer: b4 0.15.2

On Tue, 29 Dec 2026 09:34:24 -0800, Weiming Shi wrote:
> bfq_bfqq_move() only unlinks bfqq->pos_node via bfq_pos_tree_add_move(),
> which is skipped when bfqd->nonrot_with_queueing is true. Because
> bfq_update_hw_tag() can flip nonrot_with_queueing from false to true at
> runtime, a queue inserted into old_parent->rq_pos_tree before the flip
> keeps a dangling bfqq->pos_root after bfqg_and_blkg_put(old_parent)
> frees old_parent, and bfq_remove_request() later calls rb_erase() on it:
> 
> [...]

Applied to block-7.5, thanks!

[1/1] block, bfq: unlink bfqq from old group position tree on move
      commit: fc44bb70e4e451383dff101a067f0f99eb10b4b5

Best regards,
-- 
Jens Axboe



