Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796393035;
	b=Tq3oLALJToUKi03x9qssZbBh3xBQlXPuUcqUOiRKIPbRfaEgGQZDA8qACXDJWWlDupFD
	 np3AsNRQwkZiv16ZV5/YKd+IhH9fO7WFD0dngiF5gEZQw9uKyGJj/jBNOeOPRu981vdpg
	 fJ/o+/1e7tN+rA4vRRPyfl816LNcSf8WZDKT1D+QEiZP5n1HtctPrxo2nDotSvm/g/God
	 ktYe20c5nDC45Cc48Y12HrpvsNP0bFJSfO7Sjoktzri/9Xh1JppsywDvkZHrs8EuK4Z+N
	 RkXFXkwZcXlmzMqNoqnJkO8LPlLdBLFtOANTQ/+vpWVEEHAfVamQ3bV0SsAlWXs3nJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:MIME-Version:X-Received:
	 In-Reply-To:References:Message-ID:Date:Subject:From:To:Cc:
	 Content-Type;
	bh=gIho9HSfl4yDa1psi9BGvCyMhZa2eq0GbDZYVDzqQkc=;
	b=IYJ0JK6WGgAEPTjXGZ/BJW3pfgNZxO1JAx8h+uiGNHEgYUkpZNbMgI3z1vugxqaR/dwB
	 +sqVCYYks6R6YijFcnIpAbhzS0GqQUThDCFeBcuXZzMA0Vll4pIfj//EVu3rp0zi8wzqM
	 ks3XVWXs1fGkxfiwoTLPpjeEDKsq0ozvP6Cz0oDgWEnKiRP7fHH2hOadgxe0W2WFP+NSA
	 5yt18KX4YKoMMK45CvXrXPE0xT1aWfD3qkF6EsuBp/RTlQEt4tW1T6t8I6pKnFjCKcVpw
	 RxsBCtHi09lGUaU5/8oKQqEV5FlY0zPoGB4gpGIxT9a4zlTf/NMydhAlm55bukVYunQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kyletso.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="QMbczsy/";
	arc=none smtp.remote-ip=209.85.210.199
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 572F0606A32F
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 14:03:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 572F0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kyletso.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QMbczsy/
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8dc6a7e891aso868032b3a.0
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 06:03:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796393034; x=1796997834; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:date:message-id:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gIho9HSfl4yDa1psi9BGvCyMhZa2eq0GbDZYVDzqQkc=;
        b=QMbczsy/YfEnslwAn4kfwngDlnRuNCLVnU2b0rl6p7GDPimVsgmPIb/jefIZnI41QH
         NHNQe81TfKsOmdcnw22G9jnSiSZ8Jyxbk4kgsuQj/2tJs6isTTWUBTBtZtOoio4TnsZ2
         2qtpDgPkcUNzmHha1y1kjyYz7FjBc5qgyG/irAKmH4e7BSnHT8edcVNacgRZbuLcL1bK
         fOs8Vp/uEwCwwOdnsZyCKjouOo+qA1aw8iV8CQZGKz9T6M/FWqZrxuHkS7CyrSrSznfJ
         mJJAkCuIxumsMZheDJkGMRx6C4YNBO66ysBB77x3Gf9O+Xqff3cxh1TJth0laIGb/Ih8
         5eDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796393034; x=1796997834;
        h=content-type:cc:to:from:subject:date:message-id:references
         :in-reply-to:mime-version:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gIho9HSfl4yDa1psi9BGvCyMhZa2eq0GbDZYVDzqQkc=;
        b=iZwzZ9u2cS2XCpufNcqH9nSEbqVQLLmAq3ayO3AlWnXg1zyiDwrbb9rIPEgz3DWnTy
         0ii6CoccUu4Oisafb1eT24fGV9S0l4Wt9Erf9a4cr/NriqyX3iyfBpSho9VaXdmXxocD
         fJQahB9G+SFjwj97O8WXVUNT8XkGGRzXaqo3bnk8ZWp6oa0hbRZ39y5Db6iec7qHM/wO
         5sLjqHRmOXpe1YG/sQQXZxryHXJxZDbYI8zLZBDEcGPaybZHZDuLtwzxLSRWo7OdprU1
         gf7y3BtgVV5fBdq/aKNqNjL2AKEsAUJ9Avo3gZJ7IDgb9iDGSB3wSZXV9HI4Zg1ez+9i
         TDuw==
X-Forwarded-Encrypted: i=1; AL+hErEZ/dOeTzszhMHYoLctNcaa/WBj1ofvFc5JXpJckp1D1Pjk7MZRwflHGzNR7evNVLIYOtJwLQU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/KC2sYUxfdVAcklcTmO77zOwLozjunYBtmz5kNx8E21g2DEMhv
	3XUkV1fIP1t+TWZbwNRU461gyjK43vf1KkLS/HvhAiY8OBictNbb0MCetabvs+zqaBOpp+EgG7b
	5Vk3uk7JnZQ==
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: from pfrg26.prod.google.com ([2002:aa7:9f1a:0:b0:89d:3267:4348])
 (user=kyletso job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a00:194b:b0:8be:8ef9:40e7
 with SMTP id d2e1a72fcca58-8dccc20b469mr3706435b3a.9.1796393034301; Fri, 04
 Dec 2026 06:03:54 -0800 (PST)
In-Reply-To: <2026120344-remission-sixth-d367@gregkh>
References: <20261013081549.2375441-1-kyletso@google.com> <2026120344-remission-sixth-d367@gregkh>
Message-ID: <18ee11f26aa7ad63.3137322e32332e3138352e313333.3610cf.0000sendgmr@google.com>
Date: Fri, 04 Dec 2026 14:03:54 +0000
Subject: Re: [PATCH v1] usb: typec: tcpm: Fix out-of-bounds read of the pds
 and pd_list arrays
From: Kyle Tso <kyletso@google.com>
To: Greg KH <gregkh@linuxfoundation.org>
Cc: Badhri Jagan Sridharan <badhri@google.com>, Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, Dec 03, 2026 at 10:41:05PM +0100, Greg KH wrote:
> Does not apply to my usb-testing branch, can you rebase and resend and
> keep the reviewed-by lines?

Thanks, Greg. Rebased onto usb-testing and sent v2 with both the
Reviewed-by and Acked-by tags preserved:

https://lore.kernel.org/r/20261204092129.3276973-1-kyletso@google.com

Regards,
Kyle
