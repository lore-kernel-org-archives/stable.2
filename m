Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798898630;
	b=Ftlel1CbTlLrJoqDxSujkxjMlphug2p4SAY3FSrQWiVpCXFcYp+3pvvg2LNmTT7Anxg6
	 xBrxYcN6s+nJUgfGDSHVV5pRFZxGkJLIlIF+QcHMOs5G1u8Y8Fg25NXCRvV76oyNckaiU
	 CtFX8AcdapkqgD6fCk9wOLddgWkhQU9MFs+U1zbbC/292pnpDl6sJUQjCGDrctNtWmVEx
	 eGywxCrEocVzya9/Fmq4iJk+/n6EZEOEZxW/mYb1HjOoRddcHpXUkn2uRH3cU9X33zRbt
	 r61L74A1iOtvfJOc4zYnJe558tSykvvuig7zinQ7xgwnZvVnqSmCEc1qkviowvvr7ow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798898630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=r3YK7+iFsegDXug0PLVw8oqvLD8KY9rcmD6jNjEZMOA=;
	b=BIBy7fICGdpyTVOr2BjknvzQ29kgRn9MG2YbalLV8oxXtxs2wJ8+bqXZ2xVXBGDJzeo9
	 MUv+huGZsLZ1YizlEPYICcfP12zmiGmYbHkq8d/xnsttvp5ki6WxB06CU9Dg/WDLqbJwn
	 c3R611RyIcGe24ZwvkvakE3yjp5sC5Mtpuh6bc2/7kH4458snt8Oz9IQ++1rChqDLn0tM
	 ofWgNFnF3ITa9tn7VMkTozp8x8Wj3RnnlErAcJFg9rfAQUwEKsOTK1OP+YUNWKcwpVfzG
	 sklX4HcYuRosVI8rKxOJglxXKv9TFPqI2qu0wCGMeFBem4gaSFkIOXk1Ot4Zy3hZT+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="W438B/C+";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF121606A684
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 14:03:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF121606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W438B/C+
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38ab58f2d41so21987629eec.0
        for <stable@vger.kernel.org>; Sat, 02 Jan 2027 06:03:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798898629; cv=none;
        d=google.com; s=arc-20260327;
        b=GXfysc0XEjG3I4w4p48W74XLuvYJ+whmtMcL8UIiyLxzy2GzcLoQ+Lwc3pYcoWXNbL
         X1yJvSZzpM5ROYlcTY8vBvOGrTGwvLD2sxgJDvvdf9mRh9ZxHpITQOIRScsdsisjJLD1
         yfuBNTsaS8ecoEK56+lzo0nsMAJixPeUDAhFrmY4Zn/bCVe8kFsVQ2rwWDT/DeoamG09
         sgFWLHRWdtbyKmVr7Q+zSMsyxJNcAsTlQAhGb6Jg7pLkfHlL2vlaXMsKPC8TJp9mrP6m
         Ac+mYQ4gZBRr99YzDYiSmbBXb+cC13bcLWHnqnZhBsxDD/vzthc7W8VOlLCJ9HfgeHYc
         q6UQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=r3YK7+iFsegDXug0PLVw8oqvLD8KY9rcmD6jNjEZMOA=;
        fh=g7fFFhDNCgFC7tgPCidSVRnYGBg0IROdmy1FFs6O7TM=;
        b=QsffaeNGHd9tJvOeiddtUb4tfEqIxJNcYna9skveJoGzwcbWUlwY/Q6jegYm8j1jq9
         mmpEFKIJQe4sUUNG8GwaFUByhaX81gx8LXTC27SEEmIEv99CuqnZb2TLEyglukeomGYX
         hjqAGaF6ayWiEgkAIWJTsLjMAnhz4O+J7luqjHYmsd+2xmd9b+l37T+onSz9HVARLDYJ
         TaevtYxJQf7Oe6yxcbj5cwPp9dcVWc7nH23lAyPLjLSpMIyOPfhV4thMbFqRy78duJwZ
         1pgJUp17LT+/UXkOpVAoNLgsq7pnBd4O2C8g25o/NmoZbAch8rQcMPvdDCcjij2Fi/XE
         AV5g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798898629; x=1799503429; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r3YK7+iFsegDXug0PLVw8oqvLD8KY9rcmD6jNjEZMOA=;
        b=W438B/C+bHvCYEsEsjD2JAxjT3PxPZzx/QdcZJ6hoTlyp+NOp4Y1ZO5ccyrRo2/lGn
         rE+Mx5sR6cVTL5uJqFt9cectZKldVdoGG2MVoXPn9WIoiCYcLCQzC97ixTcI0UKH7Y8v
         jfWI+A/2KuXgcif71eJCcRIUbNSJ70S/EcPV+A38zFTK8jdXDEvC2ANoGGMDSplDaksp
         Bj0D5awmC4lG9DCJeLdgRrlCasQnTfCvMPvboBm+IaeD6BUbcZ/r8fuM7kUypxk5WAME
         HDR1xXbbdt1GJSgjy5u+lZ5xDWHXi590PDzg0JcK7q2nRlIpK4FoKBSf9rDa2b0MszlD
         IjHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798898629; x=1799503429;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=r3YK7+iFsegDXug0PLVw8oqvLD8KY9rcmD6jNjEZMOA=;
        b=XAgVKVOIR/KWbgjXg1HexdcSBDKQ/K17SRlg8HgN5ptSJxytb2WGIg01tLwtdQaRnD
         XkHHnUsEEK1299xlH2MJnz8gH+lm+tWEUsv1fRXUKCER3kH9z/7oecz1D75WYNv+GMCn
         rc4dOiLDZpmNdQK+F1Jl5mOn23Rp9czZ08v0FHBGF01xa3PdfDu+EbiOpRS4WAmR/2/0
         uEblMxg9I/hL/C/W84eFZG1kgmz8iXB8Ri8XP5zzhJKrySokN3v/ouSg7lBkKd0KDOMz
         Sy3M9njC5O0MgqJ5soxhErWa2s4ZPwzR94vpW8F7JxBf15Sl3Eg6pdese0dkAt3BVW7n
         P7Dg==
X-Forwarded-Encrypted: i=1; AL+hErHjf42figanEYD7AItnieWhXCkfUuplTBXG+RwesiPZnDYZBg0RKSldOMvVkg/VIuQ7ptdyRZ8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHC6YYyYFa32aUB1KEYPPvOLhTMqkO/WGBsTrBRUwYMEGF/H8QD
	NtfdkxApmb9rnecyVTUGGBKJPMrSdqhVSK2o/elrCUGSOBxqUo+1Zt0CUkDJ1lfuQLegvQVbCS1
	AqxfQloBwRK8LFmrv6dGq9eRbX2JslsI=
X-Gm-Gg: AZFdTZd8U2CuXOxl0O6cKx9WMtD6WfNYYoc3t9qeRY3FnXhNM+8Jt7FOy8hgkmBpg1m
	UiFxsFjbd0YG1jHFZKYhM4YHN1Fj5X0P4GRPelbrRTWVCXrVj31PmjIT8oBCvLk5HrzJkMjfyIG
	Srbe9dNIPASnXE3BKJeSn0xcpNbipnRcJXAnJjWYeeIA7+0A0IAE0bfEetk+zQZUltJzAfSjdqM
	5IS9z2R8Y1b70lU46N+026dOu58SROYOqfGhWlBpX67NYn/OSFKcl9/9RSZMfaXIiVdoqRwVTPU
	LbglFGWXYdP/XO4Oe97mfkY+F1lPo5LDF0mYDoQbkw9gSMcWYqaBN7mLJyp3FLeKp/ZoerFEIes
	lk7cKmPn5O1yM1DqeuXWKaLbxe1BhgE5dJlxQOUgD7cTTI2nmydBZr+ZNeA==
X-Received: by 2002:a05:7300:6ca8:b0:38a:7c33:acb0 with SMTP id
 5a478bee46e88-38b27895efamr46819646eec.6.1798898628747; Sat, 02 Jan 2027
 06:03:48 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20270101-geneve_rx_opt_len_once_20261230-v1-1-3a79ca8aa0cb@gmail.com>
 <DO0NYIXHHBIH.XV49SJJR2FZ3@9elements.com>
In-Reply-To: <DO0NYIXHHBIH.XV49SJJR2FZ3@9elements.com>
From: Nicholas Dudar <main.kalliope@gmail.com>
Date: Sat, 2 Jan 2027 09:03:37 -0500
X-Gm-Features: Aa3M54pGIol5SobRb2z1MOQz2Q4WqPhDESEFhQUvQuWkR1xRzgxoR8tN2E9MlgY
Message-ID: <CAJZwKkhJU2HkrhwOsvMB_zN+57QRMQ7HhZo5noGObbgV95MbQQ@mail.gmail.com>
Subject: Re: [PATCH net] geneve: use the pulled option length for the tunnel metadata
To: Michal Gorlas <michal.gorlas@9elements.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Thomas Graf <tgraf@suug.ch>, Jesse Gross <jesse@nicira.com>, Pravin B Shelar <pshelar@nicira.com>, 
	netdev@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, Jan 02, 2027 at 02:45:43PM +0100, Michal Gorlas wrote:
> Isn't clone read-only? If the writer's skip unclone, then this
> patch only covers the symptom.

Yes, the writers should make the shared data writable first. Both
are bugs in their own right and need fixing independently.

In geneve, the metadata is sized by one read of opt_len and filled
by another. If the length grows in between, the copy runs past the
allocation. The caller already has the pulled length, so the patch
uses that for both.

> Could you please specify the which stores these are?

Both stores and their proposed fixes are here:

  ip: do not write fragment headers into cloned frag_list members
  https://lore.kernel.org/netdev/20261231-ip_refrag_fraglist_cloned_member_20261231-v1-1-8240cfba6509@gmail.com/

  vxlan: do not write the remote checksum into a shared skb
  https://lore.kernel.org/netdev/20261230-vxlan_remcsum_nopartial_unclone_20261230-v1-1-f032189e224d@gmail.com/

Thanks,
Nicholas
