Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797093822;
	b=OgbCQpqvVWHVstyIKUs1XCZvaE1eGdIR5Bv3PSeHka6L3t5sgN0qIx0hfjSKxfjMxGwr
	 mA3IF6p9dfd2vufwqj/2+CSlNY90IL9kD4z0oBcpVKyUvJYU9yU9EfANO8l4V+viwZ2uV
	 BkXscoRiyrQlO4rGJqN8/Txn+5aaP6pvgKZ9ydKUGvdEkNltglS5QyjNboX22HWSx6pyD
	 nNlETFTDGbVvkAPcbqCNQmHbwxTYtXo0aEcNpi57VMWwS5et5FaunpsKRJMEDQ8nKEH0Y
	 Ds4JjUKxVso/nW8gxtJM8YMCLn3TQjHXJreE1RRn8g08alxMqpO79FutOwUQnL06ENg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797093822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=k9m88bdu2r1XHcv7cdOT8H1J2Af1Ovyu/a+mnQdyn/I=;
	b=wmtg6XX04wxgwv86rfx20T5ZdQ8Icb2mRUyl/l12BXLkJkNvzvfRgBVf0BybOnYJ9o7y
	 3s21vGTpjMM0HtPdG2neAv6mb0Nx/MUA+6yV4u1EzXIaYGJYZCrb761THdOpOmqs7J3Cn
	 1RfGADBCwDvq1lQGSIg/DXz3Pob53Gn/P0pwZXmHOx8B4ziWjvPyIYK7v7/QOUC2/4H3f
	 ImZEEBsRaEprAjUmFVSkdlQLyJp5nlqd491kB7Aws2nZeMY/HhZtKgjH6IdBAFboRX6zK
	 x6Y7kA+QAN2BdRn/7kkLpnEfVHIDjDz9W6GSgIhOq600oqXC/5MXUieQT+/oVB6q6+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c5E5f3IQ;
	arc=none smtp.remote-ip=209.85.222.43
Received: from mail-ua1-f43.google.com (mail-ua1-f43.google.com [209.85.222.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0396606A31A
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 16:43:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0396606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c5E5f3IQ
Received: by mail-ua1-f43.google.com with SMTP id a1e0cc1a2514c-990703f817fso1111876241.1
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 08:43:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797093821; x=1797698621; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k9m88bdu2r1XHcv7cdOT8H1J2Af1Ovyu/a+mnQdyn/I=;
        b=c5E5f3IQozndtxJ006XDPL1SLb+H8If9t19fSJx1Kg99ixcvELq9PV4Mh2YPl6sFus
         K/quVS9mqiJ05/DoGoHzzPNFetNXzUudScbXqjuYID1m4G+jVOnfGxEAmSQ3mYgiJVcN
         GSunjpEwa5zSX4/003Pv0ujvKql24UVSX/LHporNQuCCfxFbiMcNBK1C6qVWHUJRhvJF
         ZxGcyxTS1v0XPbiQiTQ7HTVvleG6DJeJTR41h/XSmy6+VxSW4h6875Aqg4lQCHPbytk3
         ZM1cGGDbFdJStxtT6Bcqx2alhiNmHsAakvXlqjNLX0Gn6EBKpx11shQrPk3ffARVc/Hb
         zKww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797093821; x=1797698621;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k9m88bdu2r1XHcv7cdOT8H1J2Af1Ovyu/a+mnQdyn/I=;
        b=ROW4qiABxAuFZ1Q4EbboFaHIrJS5ptpejSLgKEhIbcutOxql8pGPb8enk8bQmrBVIJ
         ymps2oBJbeEe3mUJXPUxJb/2UsYzvImLmMkITSYO7OqYAwvXVRlHsTKzKxuldmS+MrD9
         tNZKF/8G7yDc3PeLvcco7p3QVv9yZtkGaZW6r0ZKF07R7S9n4Xa91rHqIx0jk9xJ1dDT
         5ZXoSNizRLdw3Noszv+s6+hscd9EpIos0XQmFfK2c2qgYef6/86Dag+jCv9J6v8f5ECP
         yU874QFc4CEVCi4zqfzYgRsrnDn2T96P6AmAsLo5zuLyBuUBjXnne2AzKUTSoRCV2H55
         cgQA==
X-Forwarded-Encrypted: i=1; AL+hErFow5utAIrgz5N6/Pg3n3xZIkBiQB/qX+WCHQeHsBr+M1SzLxYgeLP9IEv55jlquRVblTQAy8w=@vger.kernel.org
X-Gm-Message-State: AB4q+uE42b5c+UB0tKuUfdbXy91cnmbsF5l26VO7tUp6k9B91x1QjySx
	GVJ4xiSOC1L+gh6+c8aSYIe2zBanjbc5hA92Jn3+t+QjsCxsyXQ1u7Bu
X-Gm-Gg: AZFdTZdQkopWSbvuzmUaj4Nqp9Mtm3T+SY/EjuFDWdgOF9hIvWZEv7qIM1O19MmQ5z7
	7RRAx5gCqdvqiCRzZ92yyZ7iWOswdetUtoXHQoABGOQ4qYqf0U9VuwvvupKWLpqm5lvH/gRPDkw
	JSSZtxoSzygu7blMzKEepge/IHSnBA7O6jsy+o3Sv5tvanwOzwEpTiXioWrNAtNFe1TMZ+r1KI9
	2gyEoEs52ZfXaBUnlBrJtQ5xMTbo4BugOLzeUelkw8tN1XfqaLrANc/kFM71NCKDbyJ2xuUH2Gj
	Yru6uVas/17Y/GYAIf1jCOA9VDYyS6F6R7vow4WF5itpSwp66uPoSduxDz+RIQwsCdjI6J1Hz0y
	OcJZvOCAYuihEhXlvcd3NMVtXARhhiVD+xtho1f8YG684vk/gaXhUjvvMZvt4wbGgMxG6LSbiDr
	7IBkSRys3qjRQlAES9XPmQ95rmTmtL3IIlAvh8buudrHga+yV+A/WVYRzRjsca9fBX5hVoazAFc
	R6FcjWYzQ5Cl7QxzEG4mkYyjMtamWrZ/lVpA5UP+oBkiIp11mJ5pP4tKadsQDdZUk1x7p9H5HMs
	MHtw4Qy/7Q+BSFo2KW24rba/fMPCkR7eP0nPOAQGWYYzPFsAGnqzvOYYNi+NA3KvMfPFoYV87sk
	g0nVohqzNgx2QSO4QMRx4KVYBGqOBhR+Z7A==
X-Received: by 2002:a05:6102:4485:b0:7db:12b3:1ec1 with SMTP id ada2fe7eead31-7db8e14511bmr1375168137.16.1797093820439;
        Sat, 12 Dec 2026 08:43:40 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a147993d8esm358239241.5.2026.12.12.08.43.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 08:43:39 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sat, 12 Dec 2026 08:43:37 -0800
Message-Id: <DNIWLAOJNZ58.2JUA8Q6WI2WKF@gmail.com>
Cc: <linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>,
 <stable@vger.kernel.org>
Subject: Re: [PATCH] mm/slab: always queue irq_work in defer_free() and
 defer_kfree_rcu()
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: <pavee.zheng@gmail.com>, "Pavee Zheng via B4 Relay"
 <devnull+pavee.zheng.gmail.com@kernel.org>, "Vlastimil Babka"
 <vbabka@kernel.org>, "Harry Yoo" <harry@kernel.org>, "Hao Li"
 <hao.li@linux.dev>, "Christoph Lameter" <cl@gentwo.org>, "David Rientjes"
 <rientjes@google.com>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Andrew
 Morton" <akpm@linux-foundation.org>
In-Reply-To: <20261212-patch-fix-mm3-slub-defer-free-irqwork-v1-1-2ee9185b0454@gmail.com>
References: <20261212-patch-fix-mm3-slub-defer-free-irqwork-v1-1-2ee9185b0454@gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sat, Dec 12, 2026 at 02:37 AM Pavee Zheng via B4 Relay <devnull+pavee.zheng.gmail.com@kernel.org> wrote:
> dpw->objects or dpw->objects_by_rcu. During kmem_cache_destroy(),
> __kmem_cache_shutdown() then detects remaining objects, causing
> kmem_cache_destroy() to emit a WARN and leak the cache.

Nack.
Nothing in the tree can hit this.

pw-bot: cr
