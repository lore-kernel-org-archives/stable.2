Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214190;
	b=EaOPGfghxwGebJpE89ce8/MK1UlbzOXt2Xr2hE7ZVFPyFnTmVt7ub/ZP25QKTQX78wmi
	 BJ3rN7PbmUenfoCCH/eEelFy8du3gPeNGsh3UDP1cyJofl1oA4Oc49Y+Zj9NCekwVOM2h
	 yIXw4pSDUYnQX3akVSrMTP2e3aSWrjgDTBoenz0QOz34rM5E8dDTDZe7wQH3UKVfIFXe2
	 rL76AroFuon93+Ilp78uv4eVMLJnXAFeB82vvACqOgPHuCQr6/tT++4OF6CbIFtGXcOy9
	 XFj4oSgeXxF4T+Z5oLuwUcVROwrXmM2nhLGpZezTBHgOJWY40dlPnZNbtOpWaXKnu9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=gD9nX+rHZmofDZ/4VXloDreqGl71HAHXPT2wk1PlK48=;
	b=DUC1Z5uItVwamLh9GpT4NKWQxbM0UcoxIzRfmcqXcdfWzCJ8GKBqrBMmaLH6op1E/yzH
	 z9zIq/RoxECRJfo66YU/gtcVLGJE/iJiV/8i2aXYiD/J1OczigRcmUy3FTiwdfNmrvVDf
	 /eE3Im1xV7mEj1zo+aD5QhmB2f8frRPQI5QT2Q/aC6DzI4QyMODubprWH2ZGkv8mcQnbt
	 ctqRqo3A7hSSQS+T8jJFINcn4yV2zX+nxObvk3Nya5Pn2QuPFXW0OijfWHRHLRIygiUAi
	 u3OuDR7OHi2yqqmw9XdSLxQf82bOsfK7glcw1uwNjHu3tdcD18H0jApI3F3GCbsdFTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mFVlGC9F;
	arc=none smtp.remote-ip=209.85.167.180
Received: from mail-oi1-f180.google.com (mail-oi1-f180.google.com [209.85.167.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E553C606A327
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 02:09:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E553C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mFVlGC9F
Received: by mail-oi1-f180.google.com with SMTP id 5614622812f47-4af173320f9so1674620b6e.2
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 18:09:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214189; x=1797818989; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gD9nX+rHZmofDZ/4VXloDreqGl71HAHXPT2wk1PlK48=;
        b=mFVlGC9FDGz3gdcq+riYJVovQ+gBOqaZwtwFt9s27vUJm2tlYin1a7i5J9hxdij8ae
         9CRPgmkxWyu1bPRxmVcGMoI2ZcPvx4XXwih1qlUbgKA7FMNSfpV5r5FWANkeR+eXwOoJ
         N1F8/AlYSWEpiabvXW6aI1RcykCtYztC8HA1ci4TdVNjzf2uhTz9m3TTRymi+QY1cnJ1
         XtTG8ouQnckXYlkybu2GvllCMhkpJy/08E7D9yRYdVEU0kNlBhC5KAgXrb0nFoxYI/+i
         42lE1vuhksfQVsIFQ5k1qN2eysN+8IXBvaL6TdWn8Rkftw4HV85JgksrdnFnPPsnZQZi
         WF6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214189; x=1797818989;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gD9nX+rHZmofDZ/4VXloDreqGl71HAHXPT2wk1PlK48=;
        b=oQBilWW9rJLIYibe45SIoeJ0kI21UudmbAdv1FOFAAxDzul+a4MEHcVKSFpbmB37lT
         3zGq/4/myg7T4JVS+bTexMJ15mjYRbjK0Rah8QR+CBLoy6rctgZQsTwFNx1SgxeBBTdD
         78llhFO96ulbDneytZjS9hvG3OxZUV+Zy5aMETw9NqIJLFP1CxzjqI1wqVxTYj3m8dni
         JZR+kWEo7FfPTwHVpmRCsyoVbcLiSzteIuuuPoOca+bflQF5rXKQHr3SwJGP5aCj4P4A
         Iw2/mmsSNjEuy/05RyGMvZX5ighIqH3PNJ6TbSknqneTUppvyAbfDaeMkzig6+QLSt/X
         0s3A==
X-Forwarded-Encrypted: i=1; AL+hErFxGV+BgsftSx+gOlpmQL+KLUFHIpt39MOqsAuwu7TYHwAuH4DG8WsGPND6+ju4GKkb/GJ8YgI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/KH4gFbG4qIlKhbNnf3J5PcLzFocmeC8wXJ2jgmuCANJ1z6QhD
	zaHBhJERB7X7wlL7LAu9fzI6AISBt/ELFwz+M/OQ9j5I2wG3oEdg1ULm
X-Gm-Gg: AZFdTZe8INy0wsaPQcSCcUE75NHX4rbDQHAT1ieZwZ/8+QgSEPsKwrhjTEcAKPQBTyk
	BY/hT6zq0T5B+mphrmL1WMUEXvUGxsxrSeTPICF3gxtIApVEnLRd1HkEaSC7Ohg6umhVi3qdKD3
	U49PF7ja3Mafa4nhOB54ZCe77ojnhjZyz8bC9zXgvhAdzPAZRv4W7TVLa/mZr9bqSfF1HRNsPlt
	gza/cnaHmyDEFjikcGnzyxybzNFPrIweCR/t7/XoCSaI3yMKv4zsXvteLbPf+BA+HaGgIK9cnRL
	eruo99WyB1lH99EuvOwho09uhwb2ZUNuJuS38dSCEZkYe5ZW4KRxdvTogXeMgUPm2cHdawuQCZb
	lyXX2Ut4x64Y7tMca6N16IGNUHV2mIidxSLuY0l9BVLrDt1GLZYdvA/Y7KN2eFqJOBBzI5lSOt3
	BHsHavLHYPOV5lYAasLSpVUHKS9Ok8Haa7HamaC70n7bB+NaqjP0lDKRNrf7hNy9+T2AbByn08r
	9cGsip8KzteEL6yLmgh1o8Ng2fpeERE7azsvJm9YlvT+3e7awc0IOvVz0hQluPkmZGWty2janaH
	+iDo3M892CjCZPti8FUpHH1oFwBhllJiAyVmIiYzlFkHwU9u9u77o+rCGXeT+uyUjGIXCWSEuyP
	t2hzDssIXYJqVJjozYe/fQRTwaY18IQ==
X-Received: by 2002:a05:6808:508d:b0:53f:4cb6:cda8 with SMTP id 5614622812f47-57fedbb07dcmr6583774b6e.23.1797214188901;
        Sun, 13 Dec 2026 18:09:48 -0800 (PST)
Received: from desktop.. (S01063c2d9e67a48e.wp.shawcable.net. [50.70.126.132])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe712f772sm4689117b6e.7.2026.12.13.18.09.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:09:48 -0800 (PST)
From: Jassi Brar <jassisinghbrar@gmail.com>
To: Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>
Cc: linux-kernel@vger.kernel.org,
	konrad.dybcio@oss.qualcomm.com,
	stable@vger.kernel.org
Subject: Re: [PATCH] mailbox: Serialize mbox_free_channel() to prevent double shutdown
Date: Sun, 13 Dec 2026 21:09:45 -0500
Message-ID: <20261214020945.2367183-1-jassisinghbrar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261026-b4-mbox_free_channel_lock_upstream-v1-1-62d4133162f7@oss.qualcomm.com>
References: <20261026-b4-mbox_free_channel_lock_upstream-v1-1-62d4133162f7@oss.qualcomm.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied to for-next branch, thanks.

[1/1] mailbox: Serialize mbox_free_channel() to prevent double shutdown
      commit: b013ea1dbd07

Best regards,
Jassi
