Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466422;
	b=ysxr3GVVJMBsSzGj1ECRgPUDDl4lmQsMzDkKFi7Feqh/vYT+bpmgojzb8UGw9Iz9deIi
	 282SAmWEcYnccyRZTR55/borXY4iV0S6W3evBYF4K9PCUHzyf2xl11aKpFVfs/3HUVEse
	 renduZ7BM1MxrIzTMU5epm0BB22xiZD8PpeIkMDK+6tr5JMnuHSHichGkFnJSa/t0HZMW
	 RfkRJbBJ+e7WPo6k9S6nKJGoQErBxUtH9eIwwr/lMd5hNBsxgkobQ2pbD+qhvz0odfaMD
	 8yOqsmlmQC7O9UWsoqcgyLkAWMMCLEyctCUMq7iv37gwuYRaJ2q5X3KUSTFKGNwyEiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wG2iXL79+LS07yEJ2SPVNS4GXthKnLpSf6lRgbjbxIA=;
	b=yGVpJKuvMfmDsLuA1R9AOFSfGFciwH04Aj2v1e/EFeZbyFEpNp3sOMAqx78jEBCiDOb6
	 Gk9LIHoJkCnlIvlNyvLc20kTjKYacxmXxvYvCg3Qf1GUo+oKVLH/VGRycgK8IDDkWWQY2
	 lj/2lTlfkaBoXEXdTVBQzfVzzyc+T9SYvSruvvZmo9Qi9RRHXZymwndWhmF32RuFCo6zC
	 fAtUY9lY2iJmBSVunqF0r3uy/nKOubSyzcV+kcoJF+8KcrZAyoa/mmVs23S0rqozJBD+4
	 Ka1RmqUtkZy1YJb8CJVfigYIy16xUQ2lEOuuhg3z62z8t47CWvVa9vCQp/ZjtJTO8mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UrumitSI;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09C80606A682
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 14:00:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09C80606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UrumitSI
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e23e2f6fb2so2165383b3a.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 06:00:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798466421; x=1799071221; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wG2iXL79+LS07yEJ2SPVNS4GXthKnLpSf6lRgbjbxIA=;
        b=UrumitSIiYRLol6PbHNaGb/e90ndfEqZcceUHHuyq3cP0WybyhQxMfLFKJKpMjybsZ
         KREJJ5rX2PbtiDjv1VsBEvvI51TXgwy6Bbp5/v6HDxs2+1KUwWfGU/roShSsYKNhpPWe
         CYOZRN8/jWhNQfCzIv5qHc3+08BpmS5AGHlIReSjfGcGAttjxGeiaKZ4N7chofpsJew8
         AdrfvN3u59xmaXPL9XfimUbRwVYgJGWPCgblHejeJB01umu7XotirnYwqxSnhKysaeyB
         PHzXHdWMG22UH7gmldELbn0HRgPXW2qrE3RtIaRutccFvmgZem+IRC16XBzhpzrXtXEs
         LRjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798466421; x=1799071221;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wG2iXL79+LS07yEJ2SPVNS4GXthKnLpSf6lRgbjbxIA=;
        b=m8mGjddPhGP6JJWkZJkGRo757gGGPpmFpCKQCLiC4bnsttXNs/wqZnAnlQF3u3jKyT
         6dl9kd5MCP3ncQqwk83PnC+caBPB4xL2RsnqLInZFLiNlJkik64opD8KiKg2qaA4pnX8
         uMWNf5WdK2UCk/9w3D06qNBu61I5VCsLmq5u6TvniNsJXpfTXA7pzLrVVrn8TFwAKXUm
         vopd6VK/lpvJqYZxU5sLzHety9fJ9DFlQVUxMM0Q1U/iQPTIzlIquw468wkwQ/QgZOaf
         7fI0frMIYNR4ZxiOezcWWtvvYlq3YP+vqi1zS72s4KppTw5xp6wbky8c7yG0l8SDMi/B
         rmVw==
X-Forwarded-Encrypted: i=1; AL+hErFn0/FYY1tMoVZTgLkfJKwTv58SHCNQgYwxsBGo08CtgZj72hAgNTa2jyutX7AeNL3gr/z/HHI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgoq7bO2d8Wh7ROn+SDh8u3Ilimdo4xxA+/JheBVTxK9PIyMM0
	KR0RRdBnbWrQ6Dm01U054xrSIeuPfYEEN1Fw2GKYk7/bsdSq3MLFBt9O
X-Gm-Gg: AZFdTZdHgJWX+rE086HYY00Yj42UlvvI27PkD65BCYTdlBhgR4AU4HPhdTnHrxqJFx9
	ly4ElH+dXqrabpwgFprhon2BllroFrxyEhu3zbD6hyHiY7fXYqUA4zGwZY5zAzPlErSIEO1Y051
	DgEdcFhBwa/rRdIeN3ElxC7xKH0fQNBhbFYu+Stq4rv+Vy2Wh8YUcNKlvFVeosTgFu+tdfZ1bqL
	0/tWy1OEu6lLuIf6B6S7qsMa8DjFCmvjN06O8SAY50/fqids6ihlX7dwKow8mPW/H/Lto0I1uxs
	okQH9FjZiNrV9ELy6X/6p3IE5yTRLzJxJOPLN52km2X0/KS1Yebdi9h9+ZdqymMznU+33xpc7L1
	124Hi897ZYY16+xG5QWkOuPqTbK3XqJF86DOUgwksk6wiIzqEJDrQWjU3grCKv7fPqsV9Dm/Azr
	IJdeVPVzUByy1bfpF+f8SnrP3EhVFqEuyhXyCMU8wRYn86u/gAOEB0SaF9IRSs/EcvVM9GlJ8Px
	759yj49s9T9r5cpiwbuORnqL+kXy219bs02iSErWSC1Kin4OkeCKVNXQaOMuHpFU4TkU780w5/h
	R/cmC1Ixru/AJ2fTpYECA7zkyV+bewabm5T51+QbnyFiLBP/MAk+20D1A27Xv1FL1VcSL2n2M4o
	5LPkRPHsAmWNN2ghnMYluATgDudqJBJGPW0V3Q2qb116p9gtkuAGz79Kyha1Okoakav6m05kJ9h
	AqxA==
X-Received: by 2002:a05:6a00:3d55:b0:8e3:dad8:c440 with SMTP id d2e1a72fcca58-8f274c64bfamr14497307b3a.18.1798466421077;
        Mon, 28 Dec 2026 06:00:21 -0800 (PST)
Received: from Mac.home (114-43-133-63.dynamic-ip.hinet.net. [114.43.133.63])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm20872973b3a.37.2026.12.28.06.00.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 06:00:20 -0800 (PST)
From: Wei-Chia Hsieh <jia930222@gmail.com>
To: jic23@kernel.org
Cc: Michael.Hennerich@analog.com,
	nuno.sa@analog.com,
	dlechner@baylibre.com,
	andy@kernel.org,
	linux@analog.com,
	linux-iio@vger.kernel.org,
	l.rubusch@gmail.com,
	stable@vger.kernel.org
Subject: Re: [PATCH] iio: accel: adxl345: Fix volatile register list for axis data
Date: Mon, 28 Dec 2026 22:00:12 +0800
Message-Id: <20261228140012.91621-1-jia930222@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261228101418.508bd3d9@jic23-hlaptop>
References: <20261228101418.508bd3d9@jic23-hlaptop>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

[Resending in plain text, the earlier copies were rejected by the list.]

Hi Jonathan,

Thanks for the review.

On Mon, 28 Dec 2026, Jonathan Cameron <jic23@kernel.org> wrote:
> > List registers 0x32 to 0x37 instead. This also drops FIFO_CTL (0x38),
> > which was listed by mistake.
>
> In the sense that one of the wrong axis numbers landed on it?
> Make that clearer as I went looking for where FIFO_CTL was removed from
> the switch.

Yes, DATA_AXIS(3) expands to 0x38, which is FIFO_CTL. I will spell that
out in v2.

> > Changelog drafted with Claude Opus 5.6.
>
> If you mention it at all that belongs below the ---

Sure, I will remove it from the changelog.

> Whilst here can we just use a range?
>         case ADXL345_REG_DATA_AXIS(0) ... ADXIS345_REG_DATA_AXIS(2) + 1:

Sure. I had only listed them one by one for clarity, but a range is
better.

I will wait a few days for other comments before sending v2.

Thanks,
Wei-Chia
