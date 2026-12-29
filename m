Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798517120;
	b=d12vR7J/LsyTJeyQQnLAH/yYnMB7FXSPFgYM360KkZY9QyKcsHQvRuoBWoshrBPFGkO2
	 plpv4qoRU0bsof54fczoosCEOyidqN1nb6jFpOAWif7unmJNoyy8fIN28cwnnBX6qn75W
	 9bxwEvVbvWp8ztnPkPHPjtGnMox/j54GlrBt0sX+Y6SJsdQ0GIO1BJrAvQWnlpnKtBcUf
	 jdzm8TXnBPppijkkEAqPReB2GAYI9g9dT1Uj0iqTtJUDu3VE7/zxcBwySY/mzHj1tEiJV
	 59fK+RDLsk/6oyheoVsw+vJD1322REiWyU63vpIjyL4kTuoeBgxSQYEgvvffBEa7AUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798517120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3QRA2SHd2sv9CX0aMoNWIQEaVMIW39Qpzt3/zyWw1w8=;
	b=shBsjl0iF2N46g+BF7Vdq1yJ0f+U+BpzuQ+0vpIry+VN7cnEtsW40AJ9qFYMxGchh0kV
	 7N8PtoTcuAWJ3X20baoJwagVzTr20zXkmvD57gXrIctFX8bz6e7KJR/36xhIWCHX6P3Fc
	 llfCm/KWD/LjaTx4iIpwgU3s3VtlpAA1bAGEpyWUtXsTFTi+o5Ftw0wiu8qrAlmMWdlpw
	 hkQgbKr6PMqNIBLBw9kPQ5S9AMUOav7nf4A2waFnTRtumyV/IlHZGvWExqlIO6IaQcc2+
	 X3fnhRdV81SGh+QymGWtatBqKfWSQFArZ+0mVPQpGIC9TSpoleZogK/9hGs921YQeIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kMA4qfa3;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1518606A335
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 04:05:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1518606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kMA4qfa3
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8f23caebb97so3863840b3a.3
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 20:05:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798517119; x=1799121919; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3QRA2SHd2sv9CX0aMoNWIQEaVMIW39Qpzt3/zyWw1w8=;
        b=kMA4qfa38VmxgvN2WHDOzToknatRzHkJecTet+4eM7o+xrMSJK8BLJymOzi5jWRVfe
         Fi5zwbNN3gPJt7aCEGsmsZG0+aHj1vhh9M5B+LlMerP3oVZ3Er4sPNfTDkAUSNwx07m0
         48RH+IpQREdhAx/U+ujVzvgfigN+JCUpYe0lw/6y5ndoZqfUPS7AKK0OosNzI9zlAQ8v
         q2K14EmXDODnxGawwqOMDWQhnrWF0XwOo3E+2GdDqBQtgTKFec45T3ix4PgCXtysTXcz
         QzcvmYCi+Gux6VYynEYGktJKcX60blGN2xL/pcG7Rr0Dk+zU2kAto7DzuwxqDHDiWibk
         JPFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798517119; x=1799121919;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3QRA2SHd2sv9CX0aMoNWIQEaVMIW39Qpzt3/zyWw1w8=;
        b=KyZX+SslYflbzFECCEQERb27FRWLH1KRe6M/E+IzAx9/m6ZCvIeT+vsanQAqiwsrdS
         0fNCWjz8/4yjMbPMXA9ulsUSzhpkv7eqYJm1lm/Jb1t0thF+I9kfXAWdgdmbobvfCc+Z
         nDDtdNLdXAoeDG1OC916mdwBDatPC4wPWR/JUyIFo55DCpoWVWlQz+cDvpUGADwyLq1M
         vyo/237kTELdUJxAM0uBIh4/TsFBKGC+GQHl3WCAXoit+NZ76bvpsuYj1bFR4dqMreZ6
         QLKGEnGxDw597P4OELhfi6lXXrulcH3C1XfsOc5J6zkuUaGYNjh9iqR+4biCC1lu9yk2
         dMBg==
X-Forwarded-Encrypted: i=1; AL+hErEXJwrxZnPwmSE3AfzbgTOdAMtHjZG9/HvImn5U/TJ013bpyHUYYsEOXkbnNXrvx0Y2HvY4GM4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTiplEPKVl+u0JE1+bwGNKT8KhmUwU0LfBpixRGsegIpmk9eCV
	QV71n9CDSF2iX71VfXJclhjBsAh/yDDotzW3Aevn1LuPQdPQmI28PPWM
X-Gm-Gg: AZFdTZfEsqTwlc1hCgIDimjWQXLeATaCmiJBdfb+S+h9naUEKu4c9Na7ZUN+g05fGDI
	DPJgq7XqppOXHbi2kwZj22GZ2i1xAzC94YqiThrIhhd6mzD7t4dROe/18fiS1dzGsMtX6jPQhl1
	B5FD9Z5SLfiZe2JQQD0SUkgYtk6AbBuI5xxgDJrzH3tEs0wozcUQkG9BaB49UQ4tkcKEBM9VUpd
	KH9AsBAVe+Gr9IS0jFfqbCXrTgSI+SFu8ZuQeRp0nCU28MDlBV2hVCNWmQBrXm8NkEyDD11x53H
	j7XEocH7FgwjROp8Hf64dacDyMg5Cdz4ElbyBLVFnh1agCXnIL8YGx8MWEINqRyoLFdVPbY/KF8
	wLTCIs5bULFwbWXdZ1x9lEvpwXwOiwLo8oBknr7oqheZD64BlKzpUsAWqIX/8t8XUs/58hdnUbN
	QlSO7U+nDtiXh64K2O8ypw6kWlrgJ2FCBXiZ0fxCxOrMoSxflcXYF8/vIl4XPNsDVlih/O66Jjx
	0ASCJaCS6xNfigoBEfCYgHrhIkl99k23Ohczp3r1zFZ1DyDnN5/5gYYYP43QvdhtH+GmPBIm08V
	8pDL0F66Vrlpb2e0EDn4xtdSP+fIImRNgQRXgSAajyQ5TXCx+oqgOXRyPuL0NXfTsJBR5ywTJoE
	s0ROMMg==
X-Received: by 2002:a05:6a00:3306:b0:8e3:8df6:2d82 with SMTP id d2e1a72fcca58-8f274e02533mr16474222b3a.27.1798517118764;
        Mon, 28 Dec 2026 20:05:18 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462a0efesm21222609b3a.56.2026.12.28.20.05.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:05:18 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Jakub Kicinski <kuba@kernel.org>
Cc: Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	oss-drivers@corigine.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>
Subject: Re: [PATCH net] nfp: flower: fix qos_stats_work deadlock
Date: Tue, 29 Dec 2026 12:05:12 +0800
Message-Id: <20261229040512.184927-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261226155038.0c55e9a8@kernel.org>
References: <20261218060909.55086-1-xyangxi5@gmail.com> <20261226155038.0c55e9a8@kernel.org>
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

On Sat, Dec 26, 2026 at 03:50:38PM -0800, Jakub Kicinski wrote:
> Why is `_sync()` necessary here? At a glance the work will not request
> any meter if the hash table is empty.

Right, _sync() isn't needed on deletion (the meter walk and removal both
hold meter_stats_lock). The problem with just switching to
cancel_delayed_work() is that update_stats_cache() currently rearms
itself unconditionally, so a running worker can keep polling after the
count hits 0, and VF/meter paths touch qos_rate_limiters under different
locks.

I'll send v2 using cancel_delayed_work() and protecting
qos_rate_limiters and the workqueue start/stop/rearm under
qos_stats_lock.

Thanks,
Yangxi

