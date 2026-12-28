Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798441579;
	b=XkE62/pbzAWZzh/v4mPEY9jZBxtWZGBdKnKo7r9nGNbxjGWOWenN2974cieiGfKkh1To
	 mszHJQLHZP6CbgxSsW2qdpWgi0v84P9FD/iXED4vEpptsllmiKk5OeyGkUjQ/HDTjF9sX
	 9phYRlUtC7S4n7IFE6ebSEe94Bf/G9gxXTL1081Dww90u9iWViUc7Ylf76a1RqbpQqT7X
	 eojPc33QsGkWDg5kJHI3gfTLZ0cROUiT62jEbZgT9v6dkyJYWaF3gNic6Fkfv1uYKrSvi
	 58mlbPCBtPJ6XcLsD9okvk2lTJojSCHvbrTIzBze954I49rAbqUC9aiX3GXH+NS6riQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798441579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vmwrg+ZCOtTPAAW/4iIpLHqBSTPHyt0NIByTAVMLuQ0=;
	b=jKFnMMduYfehqPRKRCyBnw9kToHjFFSa1OSOsMyPZu4hGrLUJtkEVmE9pClZEnVun3c9
	 qvDJUhGGaYzi0LltBMy7V0OMYyHFhLFImWa+RN5A/oSXU8ULLtYpq3qvEa6aUtNQFZ/If
	 /EnSLV/HXckUoKXYNEOWPETWSSByxWe4K5uPWyuKIgf2EYY1PdVPpE64C7WvSO9SyXQH2
	 0lxJhq46j8tQgFCaABYbKA66OFLY3z42O+1h3tH0GmnyseAbOeVT3vL4HDmqCqUtxAzPo
	 sOCpaDO4qLaf5FJhBhDDqNWq7IkUYdSULyG5cKsgq49zAvg8HTVpNlaPtIR2OTIMHsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hcaySsdi;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D85A0606A682
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 07:06:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D85A0606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hcaySsdi
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce1bf5f41deso1466624a12.3
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 23:06:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798441578; x=1799046378; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vmwrg+ZCOtTPAAW/4iIpLHqBSTPHyt0NIByTAVMLuQ0=;
        b=hcaySsdiDCrrc/wTXzNDTKPAiW4LK/XxkxoKkohTFcOI5R/7X2ovlWsZN2u8lvIj+E
         hG+4Ki/SdBelKafKlCJs/K/IVuJpwpPOqF60qYGEOPedxw9ffdNAd8RvsTRASEQwG6yk
         z7X/Rsu+fIJnJJ8+ppSVAfT0Z7WcIlpqb9+I1GonE1mu2WfdWA8hLK4B3JgZfgS9yD5y
         8PQcNAJ3W8zypxqTxaLkrrXl6Vr6d/Iac9NDYHhlIc5bfYxJsrjq5NYqvqWtcazSgx4V
         zBm8SjvR0fAhIX/RtqUdasEJ4/1BhkAfx5A6TWgMtDLpfIf0l8WfLCAg5DWutysQXa6i
         iqbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798441578; x=1799046378;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vmwrg+ZCOtTPAAW/4iIpLHqBSTPHyt0NIByTAVMLuQ0=;
        b=E4tBkzy1DHFECayWwcJyrjCOhxkVY9OJFaulIAeHaeNAb302w9iVYjfRJEJYt/nMom
         DXLDxVopFOTSLpu/C3Dow4+sUBJNwPZ67NX3iZIkqpysuK28Id5YplxulmWdAf5Fh5zx
         +OKB0I8d8awjOoYeQObTMXZ3qkhCimrnRh640urqrJ4OKNtp7JpAsSh6wERCYs6cnxtG
         xmicR7ZZU/Ql62FRlQnwFzkNq5/bHN71XA7DKDRZuQqK19a9f0zJtFBbTsJmUcvUy7lK
         pCwaWIODB7PGnVSJV57g0OyDNMfQsxjSxSfQBKsOAhxbV7Glg3dTbSN86l00KiLB0lej
         n6LA==
X-Forwarded-Encrypted: i=1; AL+hErFPu+2nNULsP3juUcLEy//wCdWOECmiak6fEKzLLMZIjgHPL94gUsREmjl6GbKiRypS6JMwrI0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZnk0IC0D/tkzZ6fasLNWnl+SU4qLy1iPVLZUuuE8Q0nOxp4QE
	LDMdqX5tsxlWLkf4GJTXy7Ow+jw77D0piKFRAEqoRk5x7PRSjW0XFu/0
X-Gm-Gg: AZFdTZfpud9KJMl7QjjfNA7MuvUtL8mrsn3Gv5aWXiKuzlPiPOZXyiDePQiZjkA8fmH
	JvHqDX6+S1FMKkHNZBPvnp6gzhI999AD6ne1gfldAd8GcbzSDsq2Vy+/cvgYlgKS6w516PlDEjF
	+mdnJiPLHKifQAsB43S/mslN+3iOR13pv3wUGD3xuDBA0tIoHkgqX3kGSUyadJKMQDZfiwWxNnH
	FjXW89JF8/Y1D914dSeBv+r90U0q0gJE/Q27VzRLjHAaikEE9EMQf9ys0EozHTXYma4nrHy2Vgt
	/LZKrRAzxOASlOis8U4A7a/ilZWLsUCNYOAy0d/xvUA0dEapordrVoGhKyvziLsGPpzAxnrQ8rP
	AFJNqo5+w1PNdUAOMfpaBddDfhC9ZxJqK7FyH5i28VC2/ilhd0dVTBMX2RAtwKJpBcWo9zCsxrv
	1s9FDbSbnoyUAqZ4n74ZK8pfpvRmi+je1itrcMv17gwxXYUKQG/FIpoRnQTIUWfgAhVzLdDkmeo
	enuTZGtQ5VWLsdn+a0dZqnS+sCD+xABCiefpinZTIbiNw3ua2w/p19T7u6/tjU/C11slYJU03id
	EEd/MuovUwSEZ9hBHVGE2+5LgHF1uBfQfQyedkaxmItNO3WbkCH1nUf4Xw==
X-Received: by 2002:a17:90b:574f:b0:3bc:2cf:c48c with SMTP id 98e67ed59e1d1-3bc02cfc5e5mr10920642a91.43.1798441578025;
        Sun, 27 Dec 2026 23:06:18 -0800 (PST)
Received: from dell ([58.246.183.50])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbbae813c7sm32161822a91.8.2026.12.27.23.06.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:06:17 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: Krzysztof Halasa <khc@pm.waw.pl>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH net] wan: wanxl: free IRQ before freeing netdevs
Date: Mon, 28 Dec 2026 15:06:07 +0800
Message-ID: <20261228070607.1921956-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179835278559.179043.14140298998938242547@kernel.org>
References: <20261223060923.2131214-1-0xbeac@gmail.com> <179835278559.179043.14140298998938242547@kernel.org>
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

Hi,

Thanks for the review. All four points raised against v1 are valid:

- Deferring only free_netdev() past free_irq() leaves wanxl_cable_intr()
  able to queue a linkwatch event on a NETREG_UNREGISTERED device,
  leading to a net_device use-after-free in __linkwatch_run_queue().
- An RX interrupt between unregister_hdlc_device() and free_irq() calls
  hdlc_type_trans() after detach_hdlc_protocol() clears hdlc->proto,
  causing a NULL pointer dereference in hard IRQ context.
- struct card stores irq as u8 instead of unsigned int, truncating
  pdev->irq values >= 256 so free_irq() can be skipped or target the
  wrong IRQ line.
- wanxl_rx_intr() checks "(desc->stat & PACKET_PORT_MASK) > card->n_ports"
  instead of ">=", allowing out-of-bounds indexing on 1/2-port cards and
  access to a freed port->dev during probe error unwind.

The pre-existing note about disabling the card's interrupt output before
calling free_irq() on a shared line is also valid and fits directly into
the teardown fix. In v2 I will mask the PLX9060 PCI interrupt enable
bits in PLX_INTERRUPT_CS (and flush the write) before calling free_irq()
and unregister_hdlc_device(), and then acknowledge any pending bits in
PLX_DOORBELL_FROM_CARD after wanxl_reset(). Masking PLX_INTERRUPT_CS
prevents the card from asserting the shared line during free_irq()
without racing with an in-flight wanxl_intr() or still-running firmware
over PLX_DOORBELL_FROM_CARD, while clearing the doorbell register after
wanxl_reset() removes any latched bits once the firmware is stopped.

I will respin a 3-patch v2 series addressing these points and keep the
other unrelated pre-existing issues out of this series.

Regards,
Yuansheng

pw-bot: cr
