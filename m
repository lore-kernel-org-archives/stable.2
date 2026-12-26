Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798289669;
	b=XX0WjEvHniscTJ4UzAmm+qx2RnfJORtrxhcYd3gBiFNQ5MVZfzXKgljZ1JjPG14cuMvM
	 19RWvohEmfjamKG5QnR5h3D413yUPPGENZeksw29p7ahRRz0NfJK4wSdEo57zL9dz9udM
	 YCEE5Dhdw/c+colaec7OZt4U/eEsd4aCGMfrlMpaQlvHQ6si8hIGzMWGhGOQZjCFMBlci
	 cHoqOmUo5BrkEuJF5RZ3bUO7toBugJ0Cyufo4he/5FVRY/M1Sxf2razkTwfEhdrP9cz8p
	 EwaeJJMuFjUHRNvMf7W2wmn/GBb58rOLT1NCGFrADmhDhDW3BWHAav+qVnKsV8zGQRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798289669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=7o4+Fq8r4XOgymMjoQRqpEe3re+dSCQMurActbfWhQw=;
	b=mnZQDNqMigugysrmZ+b7sKc0wcpZKwpLhe/+hYMN9tZ7Kmta3Qps1tq3NoeABq4dxJvE
	 jJ63hqCjykgq8exl9LgjubZv1wG8bf5f+nkqyPyxVZ1hKGhJyiOia9VxgjK0Vcl3lqCFO
	 jYsNBAIDps73/GtR6H+gS5KPiYaeyknuMtswiF5l5Aoi6BijEg4TIHV0WexzMFEySb400
	 PmFQzqmDvsAehMQiucFQSPH/5nIp0c1M1XiLvo/iwJZZ9pXYm16biB0QvMbGXT+9e2Thk
	 +FYmrl7tNr2+kzapzBkik5jl5dpfzcgi0F8U2bPnmg80CvXwA+J7x6Agh9EzaFuMImA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GtQQ5Amj;
	arc=none smtp.remote-ip=74.125.227.133
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92839606A31F
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 12:54:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92839606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GtQQ5Amj
Received: by mail-pj2-f5.google.com with SMTP id 98e67ed59e1d1-3bb8e6d04f8so904618a91.1
        for <stable@vger.kernel.org>; Sat, 26 Dec 2026 04:54:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798289668; x=1798894468; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7o4+Fq8r4XOgymMjoQRqpEe3re+dSCQMurActbfWhQw=;
        b=GtQQ5AmjcCO4Y0eRKAPDBgYuefWd2Ga6/qFpE5V1LnI2+0s0+WbvSbYrcf/pZE5hcW
         FkgQ+oRYkKLqUS8x88zvs+lHZykkz/jNmtkWNHB7NJ2affiB/9QwbMZx8OAO1qK3r2GA
         IFg8igScmgGa5PmhY730af2Qx35UFySzRefkyclx2+WaVsq+43rBMTSO16GLriwCZNg6
         1JzxczDK4JrAx4AVlbZMn/LVl7r9CUjmK3jOQT306IGOxwjZpR+j7JMnpWMYpvMs/YCj
         QaHwXPe7DcjpWk8u79R7Nwa8BE25FtImS2Jg53OH27eAkieFKR8ZwDjtquYL6SZhO/eh
         qGag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798289668; x=1798894468;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7o4+Fq8r4XOgymMjoQRqpEe3re+dSCQMurActbfWhQw=;
        b=BBH+CfO20q5Wv5K+t80z7cswnjuq2rmcHbVaREISJMlBsw1tE9Q1RXBaFA8rEl+sBx
         HJD3lKBJ9AcjHU8tsG2xyiD3LRukGQYBoAp82YgFhLDUyiB7l1ICNUsK9DvHovobRBcF
         i3SYMFjTZ20mUBVkVDrHwutuMH8csKT3U21aTPOOx/2NUztQXJkSU8977hIBN/LRinWx
         uT/KnOYoftQZCf3FEagJUxDX2aC5YzcSZV7uv/VCPa1IJThJwBoYKkag8eKOEKPpytRM
         MxxIScvz/7dhMr13NYoN4a0R97+fDZHndqUFwgOknOvjf6cetT89QQD3AcX693AJIxpT
         3v4Q==
X-Forwarded-Encrypted: i=1; AL+hErFb5Fsn1S0N+djq0K0mGWiYLPrYjdxO6mf8ksQVpNeMPxUXqPyU/YDJg27aXsWzkoeMa+DHDtA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4otJrBwgHRtNi/WYRrmROqjQiHR1NlvxxUQ6jtkPV99hTpohJ
	sA7VuYVnKlMz0QzWnf6QQDNZNpO0k0PIqDVnwVSbu33uaYT9YfGi3hvL
X-Gm-Gg: AZFdTZeCsP+OVi4nGMywKfNzZiMh5vvgNjkU8Ek1jY7DKfVEvNo/ukJbJSuUlqS6QjA
	G9nCuxTjNgUFDvc6GcJQCYAUUeDnq9/tu8lGUC/flYohhPT+3NLedZNWc6HH+Zf0hXxJMftym40
	rzj1LhO1zgaJ3rgsJd7iBxDtCM5GrEgBjN8qlKq6oWQqBCWNBGyuOQWcOm/92YX8LT7/wnnlKXk
	rICh9GDrJBV9aJgrxPFVmkm3I0ncg9kvJlI/jHGPMv/DSbiYpnpgf9E7aQ6EtK0WcjsRbxjde8m
	sPq8B1Flib7KNJL+6t/Esx/aC+fVSFco3RYeD4D/N+XxCgXc8lDpiX2uT8KesLEX8FoXSQ3EurI
	CLS1LYxl2jeeX0Fm2F7/YNlUj0vTGCPAI8eXR2/AbarccFazlXtq3pW4ihcgoo3jkYCTxDLKvT4
	IH63HAeKb8fupvPBW2MxKwWDrrh8hTXBGBnql5OznRjf6HxNU+xv34S3nAvVceovbSL/I9bj50Z
	bsDWssXhCVUKjAD/giyLna6McCBKK2dDrH00FryabiiVfdEpHCS9pPJ484NAruBjT2im5mdkkRO
	eaQS2jbv7NtaWEiRQB1K6O1gG6Ph+Wl7myVUWeI8A7CcylXPkc+ox/vT+MW8aHnatDYGKeUvwor
	arYRYFRQ5+hCS
X-Received: by 2002:a17:90a:e7d1:b0:3b4:fcba:8c57 with SMTP id 98e67ed59e1d1-3bbbb4a15a1mr11959857a91.20.1798289667809;
        Sat, 26 Dec 2026 04:54:27 -0800 (PST)
Received: from nzzhao-ThinkCentre-M760t.mioffice.cn ([43.224.245.179])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb815599a7sm30533713a91.5.2026.12.26.04.54.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 04:54:27 -0800 (PST)
From: Nanzhe Zhao <nzzhao.sigma@gmail.com>
To: luojiahao.fs@bytedance.com
Cc: jaegeuk@kernel.org,
	chao@kernel.org,
	linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] f2fs: compress: fix FI_COMPRESS_RELEASED checks
Date: Sat, 26 Dec 2026 20:54:23 +0800
Message-ID: <179828954959.3421046.9597153815119122000@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221130827.1005815-1-luojiahao.fs@bytedance.com>
References: <20261221062230.3151139-1-nzzhao.sigma@gmail.com> <20261221130827.1005815-1-luojiahao.fs@bytedance.com>
Content-Type: text/plain; charset="utf-8"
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

Hi Jiahao,

My LLM says if a released compressed file is first disabled and then
re-compressed, FI_COMPRESS_RELEASED is not cleared, and subsequent
fallocate() calls will be rejected.

Currently, the only places that clear FI_COMPRESS_RELEASED are
f2fs_reserve_compress_blocks() and f2fs_truncate_blocks().

I think the root question is semantic: should FI_COMPRESS_RELEASED persist
across the inode's entire lifetime, or is it strictly scoped to a single
compression lifecycle? That is, disabling compression should discard any
prior release state, so that re-enabling compression later begins a
brand-new compression lifecycle, completely decoupled from the past. I'm not
entirely sure what the intended design here is.

Hi Chao, Jaegeuk, what do you think?

Thanks,
Nanzhe
