Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796554204;
	b=0Y7A6VNcoHLZDYfvsMOoiyRhsjdggtF2vP3c3DJNasdS/CT3E31u7JXhwJNh30+xke3U
	 QhcwCM79cwGDSA3cDt3Cv83maqonJxDAyqvtNf2UZ+hNMqfZSakT4eB+IHAKtSIiiFfjz
	 lOrpccoi7/iMcKiOsFMQsltYjDw1fgtco1KU2QSTi2sx+wU43qwMVJzXlXpHKTWnOyKMB
	 DmfqU3wN5RF8Pw290Ok1qDrDnfHgf3efwCVh9UpuftXM0R6un7+8TD/pNiohC0Wd734CN
	 Em8eCGKPickEU7PBhdAGhaQCCnWHEiOptRChv85f7OgFReRMZ70ygthLKT28pkClHRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796554204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=qRnFAIULOpbJGk0BAdTEwKouyMnGdQxPxf7znW/45oI=;
	b=rPpfxo9ZcWuH7uCnt+sKHCC8I9vmU1Sm9QFYlJHyDZ/sbVdvsNk0pwo0eQVMRpf9KsKQ
	 DjjW8Gs94lESo/+z55WyRB1mDw7XyO7kMXUXO8bMOJQWKixLDsR/isV77PaoiaugpfROf
	 LaCI9pFzsQ+0cKpPJNY/Lpy6TVo/jxHmis8bkhBGOY45jfMnHxhC/toUuAPbPLTokKE5L
	 YTG/Nqw3nG9GyAGbWsc9vRVVRyXojZDwF5rwfu4aKlOb653j+o7U+2fsTavxkItF7C9yy
	 Pw3lzpHFgOB4l39zYjYoatpiOIkS2YhSMHM1943TDGWS1dvwWaTC1UyNjmDmrG8egoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sWPX3ion;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA132606A324
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 10:50:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA132606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sWPX3ion
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c39c3bb0d3so112335e87.2
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 02:50:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796554202; cv=none;
        d=google.com; s=arc-20260327;
        b=npizyBm69zdLI4Snxk+Y6pxt9h2qF83wcqXQmruHvP5aPVlGdv+bGdeX6vGWvH5f2V
         l6BLVVKe040RYTKlJYyhYoAAgDVyV/inv3vQ2Yns496wNdWgl0GAsUFhYUwV2gZ/SnQm
         cHUWW8kEhIuPYWerqhdrkOnHG9308ULAsOwmyRsQi1m/RODJDXu3RAOBTSPWkgQnT+U/
         JxmiDM2qJHmYm6bFEeoNMPLpOgZLzQ+VgXQd9GWzGxCgZkVY2DxpfIT4Cpr+qdz22+IL
         DZhKliIQWzWYCs7GuvDtRBcPHzQOTNqMcAGzxC9EYN3bewJjlNiDdGD/xJyestqyvHGJ
         rWYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=qRnFAIULOpbJGk0BAdTEwKouyMnGdQxPxf7znW/45oI=;
        fh=cuO4zXmhkYEnBDWOcNYegdjr1sbCHey5jmrj6L/P2dQ=;
        b=jsubqb5F73jPtySAmJpjWYifZWcLojlctCd8+hflPgVc69FFOlp2sTLXy1AV57JNuC
         oz3SjO7IrGd7gvT9c6iM7kLVD7cLZ6G7wunW4QmtLQlbfiJ9wp3/vgfk5P9K3VtQHFcL
         fmBynJXQqdJmMDx5/s/MHX99BxNwFyL8hGwwT+JH5Fgkh6Tj+nS5wWYrhVyXBDXkCMhJ
         AOwHO+7ArJMvEy4IpqEb+TQMQhDjV9heyxcsNkwQ8b2JTn8IZ8b7xPOSvg8wo3SFay3o
         BB9j54xd/wylPH38y1tOUALTbPhq8QabsgY9TktndLV0r31yNizewzgCL7XlDdwaH6Zq
         ndlQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796554202; x=1797159002; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qRnFAIULOpbJGk0BAdTEwKouyMnGdQxPxf7znW/45oI=;
        b=sWPX3ionwngPQGe9Oz8gYID/Fue2M1c7TDuXrqIRTOB36oIhcL/MRHXL75aXnBcHUi
         fsXLb57nz8Xlpl6TLQ6E8ZhfycW0hd/Ifc9CHTs7bPYb8rEJfDlFgmQk0gabINCDMChO
         8RqPIrABtzNryHvQ34abpxnyouN+nInQ8vhknVZKKYFy61yWA/o/5ICQzjUDr4yvnDY9
         CAPk4ZxoXa1pT9119a3bu7EpBCObTqohe7dt5GlWDsS7WLxaJyFCBFmxI6qBwX6K0frh
         DOfO1JoZTl0zsSiJLHnih1qxQbsxf1snNKPb6Y+gaYcRKt1iWZNtaEhPW1olYYi6OsWd
         pUBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796554202; x=1797159002;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qRnFAIULOpbJGk0BAdTEwKouyMnGdQxPxf7znW/45oI=;
        b=F2cC67Rq7HIbb7zJRycFXGkSBTv7a3Y5Bra2iJbh1/2kWe3o8A7HQhlYBbqAUNvWFZ
         nad4zxmGKxr6SqipH/3wcClkF1cTBL5yOHq2SgEk1bly54D5Vtd+WtV/akP3QFHtq2UV
         Y3M/exVQh1GaAjhbCOA47TXEK1q4Y9i1lzT2I35cVhc9hwBhIxwr20rbo6bSDqeLC+Z/
         wSEUTHmE6Z1xHUFA/BbSm6ubXWmtWnUnHPm6wuO4DDmOMvzIvjjEM/4vQ6MwkABUxYwJ
         Ryj2kTqcvTOzUPRnewLigrxEDvt2G8lTalyasBxPFkr9X4HNbuO5XEWxbkicIKu6QL2X
         wN+Q==
X-Forwarded-Encrypted: i=1; AL+hErHH8U8TtB2wPeyrVQcS7CRBs+IwUaXio11MeaBR1aNTsOnM/nA8BZ5K4DOCzoaQKq7Ovg3jUt8=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6UrxfuI+q6KmkqjB+h4Ef2r42b+RVvCDZWi0mkSykkNgSXFn0
	zXb2pi9P7K2Nsuy9Ei6zVUa+esS9OgFN6hqxNJLyF6j3c7U/MSsl92Xbg+Xu1ftXz326SDiwqgH
	TjpdJBS++np0CrCuad5aZg/mmewkBe0Y=
X-Gm-Gg: AZFdTZdv0lQ+7hCNiAuCpz2IOBl3Gimg8LajfW6Wt9Tc6+zrkpcy9Ldf8B81KOetiKA
	w0UiG4xm6/KoX4XIwqqanjbdAw/XBoHihjEnhivoVUaTTjYtNkPV2D/6vQngBm/SBpXDYBBL5Yj
	7s+9st9zMFfDi9kbpJ0NZQikyVUIZsKRXTvyu/BTGzCA1lR877R5yVvcmY3J4syM+K6kSv4dpee
	Pl+ByPYLrZED0V54RkLnJ+3NBuUKAffEarcNBN9qS/Z9deVJ/iq4PSwm67xw06km6uWbxe/eONG
	7/UbPHPDFWmT/xCh0uOAoJy+j0qUqWy4/TkFyTqp478+bSuJmqBJNYlN69dw4fTG/erSOfd7MTh
	5aGEtng/tq326vJ1Etk4wHk4WRep7GVTm60ylp66BuUoztc5fdeo2seDSv5B3Z0hKSDGZktOlAY
	qC9Ci5b4RC5jES0JvGP/4Nh7g5YTeF2jLADnDVNH84L726oKtsSQcfR27BfQbTKASeOBDvBYYhX
	w06dKiaDvbc+QRDpTSgpQ==
X-Received: by 2002:a05:6512:619:b0:5c3:98ac:32a9 with SMTP id
 2adb3069b0e04-5c398ac33bbmr270860e87.0.1796554201752; Sun, 06 Dec 2026
 02:50:01 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 6 Dec 2026 05:50:00 -0500
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 6 Dec 2026 05:33:35 -0500
In-Reply-To: <179645308074.3146.1852550158044237615@kernel.org>
References: <20261204060651.488-3-luob87709@gmail.com> <179645308074.3146.1852550158044237615@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bin luo <luob87709@gmail.com>
Date: Sun, 6 Dec 2026 05:50:00 -0500
X-Gm-Features: Aa3M54qz8TYwtYCNRmdNmhI6hTDCFnb2GjGGNiqf8XAhgqEN_gLSHH3Jc3ueSK8
Message-ID: <CALa7h7G2=CmS=KnQGfN6cp3N7GcstpLx4s9L5LvdUvppikiAcg@mail.gmail.com>
Subject: Re: [PATCH net v2 2/2] nfc: rawsock: move nfc_deactivate_target() to rawsock_release()
To: netdev-bot+sashiko@kernel.org, luob87709@gmail.com
Cc: david@ixit.cz, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, horms@kernel.org, oe-linux-nfc@lists.linux.dev, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Thank you for the thorough review.

All of the reported issues are legitimate and I will address them in v3:

1. In Patch 2/2 (Critical): moving nfc_deactivate_target() into
   rawsock_release() without waiting for an already-submitted in-flight
   nfc_data_exchange() opens a race with driver completion paths such as
   pn533_data_exchange_complete() on dev->resp_q. In v3, I will ensure
   deactivation only runs after any in-flight data exchange completes
   (and never synchronously from ndev->rx_wq).

2. In Patch 1/2 (Medium): setting sk->sk_err after
   __rawsock_write_queue_purge() can wake writers via sock_wfree() before
   sk_err is visible. I will set WRITE_ONCE(sk->sk_err, -err) before
   acquiring sk_write_queue.lock and keep sk_error_report() after
   unlocking.

3. I will also remove the inaccurate rawsock_release() mention from the
   race 2 description, update the second Fixes tag to 23b7869c0fd0, and
   fix the From:/Signed-off-by: author metadata in v3.

4. Regarding the pre-existing lockless dev/state race in rawsock_sendmsg(),
   I will address it in a separate follow-up patch so this series stays
   focused on the teardown fixes.

pw-bot: cr
