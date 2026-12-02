Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796230484;
	b=beczomvPb6LKB93WYt1TvKOkzRKd6/B+sCzdazj3bg/StU+r4HqP1etxTWgZNst6vHrL
	 Ui98CXeGWv1P5XGCOK/q3oONOJkD9H6QputgG1jKnzrMvx+hKJ1OxTGMF37uMLnx97rKz
	 8lym60A2BwzNoiP/D9oEH8ncrjXb+bLMEDmkwtJ88njRmymrpW/dxJCTsWnKmHKsvVGoE
	 BcwKwSpH1BcoJwP5SNmaKpMpfWVk+8/95x/XSoqd64J9tvdbTN2WbtoJ10AZvcIukF/2Y
	 C0SnbfB1OFSY5tOufs+q2EN+oEv6oYxrF3nmpbgnjbuvHVuWIDkqMIioDtuTMNzAwoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=spAT2xiaAISgCUrTAdeuwvI6yLG8HjePEaLNe1Dk8HU=;
	b=U2Q41HZ6NCqLgG4uCgCXEAL9ehgJWPhyekP1SYyu68nQOXKdqNFVBFrsZZ3cCmuqRcGb
	 of1YonrNtIsi7Mk321PdxTniID5uMHBeYqWFtXCTn5BhIBCdEvyZQqHwe/qUro0sWLX3E
	 GppqhLURvZwFiMPs1HhtVJtNZbzA1poh3U5hg5QJPbjvW6Is/ur+JA/XoUlxXRknm0/1W
	 zoCtXgOQNAL07oAFCzZpzBcpZsyvuDKzWezBHROkH6Tl49MCXc8ZU/+YtW3wHEWH4fRZF
	 zY4o6tKLA0AIS2aoX/Fipp6JvwhcFtDQFQWSWLACnI5vpgsU+v4o6hzCoYtcqRt2zIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UDTbhMnu;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E46C9606A32C
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 16:54:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E46C9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UDTbhMnu
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-386cf1041cdso14473635eec.0
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 08:54:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796230483; x=1796835283; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=spAT2xiaAISgCUrTAdeuwvI6yLG8HjePEaLNe1Dk8HU=;
        b=UDTbhMnujD4wSlLUBuQO3OhaV8vLAvep3Jzgb9oBPvcUgrHYEct3ofyzr5G6KbdWQp
         o2hTINldAwGWe5Hi+mXnQxq9jQL/tkUT/aTWSojE9SNmn4zQtFSeOILEMqAZkF9ylnVV
         Wcg/joAU2uLKsQKaZ/LQi7ospwgOAozWbW9VxvTCmxDu9Luzeu6aLRbxppqpPxFC9NmC
         WIQ9q4ycTwfHvsk1SrrnzQU/OJhtvwp2zHoiy8YVmagrCXvD2nhzxM8EeCNestlSyEvj
         h1CD3VPrGih6MkpUkXUT6AKfJ2brR6HH4wipIYiZT0LuKblLScdiqk6t1UOSMHsEOZPL
         eT7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796230483; x=1796835283;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=spAT2xiaAISgCUrTAdeuwvI6yLG8HjePEaLNe1Dk8HU=;
        b=cgJui5aETN3nrJI4qUS5aORup8VH0W7fk4XR7Bxz0cc2heAuf/5vKaPpip51eZjSKW
         M/7HZcCm7qeV8ocPsKkRQcTA88/g2TWxYSvpNkzfL7O7svnQIjXm64/u54x3kLRP0mbW
         VsU0PYZjexGUbGXU0E1Rkj05zvW8tXEh/BvPGlNajCUH5AiNaIxU3c5Kp359SvMcQ13H
         JbjwIxhByrlszYdpesOflnpT4uezUFN+Tnl02Oy+lWxBYldwXK7Lxq8tj477zqxCOyt7
         tLdeOkmLXDB1yOs2MZFCZo/XT5npBZ5Aw6TMkLggqIuT/889aKC1ZFXmPHTF/sU0oBlA
         n8+w==
X-Forwarded-Encrypted: i=1; AL+hErHwRygcVQmXl7b6JOW0EsDtXJdrm52IXKCecx0Y5q8EaYyGSpTQQf2ZGNlTYb+uKIIltq86GHY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+amZeI1TmXO0n1yZTy+5lYiZqNOqj3JeA/TonOT3WVRi8OqwPc
	iZKj3p57FE+iHXpEVv9kwTL7xslHQtx1m/uhP/mNN9hye5YwChcA99p6
X-Gm-Gg: AZFdTZcztwOYMKg2Z/pU3lZTZaU0U1jUhAtUcM8H7z+9suUOpNyAQyyyovHaDeYmW0H
	jP3NzLl62mCcetUkDkcQ8nIKYGtPVqWZdjeN9EsppoeKdzRToZkEjCiSq/fonFo4D8GcJCFt78s
	1kIb8bkRRB8hQ7BXTWgmT/xiKIJt9AlJsdxBjwhiy6274shb7NoUzp1wr/n/3jSJrLJqHWk1Un6
	vO8ou6KWWMWw5x5G/B8upWNmhSazPZokG1M3zXsnQtDqzbZV5dNxw6grM4PiG2j6bocY2s/lds5
	XaxFoK2XmYAKERrgjMawxahhbXlL0qFOOmkHtvim3B4P/VLCmyVwqL03vQSP1PKS6wvblPtPyIX
	lm/xmGMWL6iWTMEDryd93Ph24NJFAPWSNRtFRrX3ZiXRYkaZiOrp1RdgQgTw14TR5wPnhsPooD2
	0LYaiB3vtai2JdRCfA+eNlwzKOUJJUrXdKPZ7CE7j8m/RpQ9/nwZJGrwpkNa+OsdCEA7abHmPhE
	l2mlTefNTU8rYfeVW8uHRt/hAHJlH+e9BjsxHQo+H9Vn6+TPmmJY06ldfFk8n1ko99gvZnKBCNQ
	n3aXLXExoqIhDJoMLud10krQgKHyCS7B1k7UB59lc9XTSLeW3HV73Wjg15/KnRWbaZ0y5j7nYdB
	S2778BnMQ/XUgMg==
X-Received: by 2002:a05:7300:c001:20b0:386:d2a2:135b with SMTP id 5a478bee46e88-386d2a213e1mr22655676eec.39.1796230482815;
        Wed, 02 Dec 2026 08:54:42 -0800 (PST)
Received: from hyeonjun-ThinkPad-X13-Gen-1.. ([124.197.199.8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm206392559eec.3.2026.12.02.08.54.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 08:54:41 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>
Cc: Jacopo Mondi <jacopo.mondi+renesas@ideasonboard.com>,
	Jai Luthra <jai.luthra+renesas@ideasonboard.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Daniel Scally <dan.scally@ideasonboard.com>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] media: rppx1: Validate and process a copy of the parameters buffer
Date: Thu,  3 Dec 2026 01:54:19 +0900
Message-Id: <20261202165419.750564-1-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202161251.GF3157946@ragnatech.se>
References: <20261202161251.GF3157946@ragnatech.se>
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

Hi Niklas,

Thanks for the quick review.

On 2026-12-02 17:12:51 +0100, Niklas Söderlund wrote:
> Can't this be fixed in the v4l2-isp helpers instead of fixing every
> user?

Yes, I think it can, and it would be the better end state.

Today the copy is the driver's job. The kernel-doc of
v4l2_isp_params_validate_buffer() says drivers should copy the buffer
to kernel-only memory after v4l2_isp_params_validate_buffer_size() and
then validate the copy. rkisp1, mali-c55 and c3-isp do that, rppx1 is
the only user that passes the vb2 plane directly, so this patch only
fixes one user. But nothing in the helper enforces it.

A helper that does the size check, the copy and the block validation
in one call, with the driver passing the destination, would make it
hard to get wrong.

That is a larger change though: it touches all four drivers and
overlaps with Dan's "Introduce v4l2-isp reset buffers" series, and I
can only compile test the other three drivers. So I would suggest
taking this patch as the minimal fix for now, and I can look into the
helper rework once Dan's series has landed.

Would that work for you?

Thanks,
Hyeonjun
