Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614523;
	b=ySC06NkR1dWDwzkcWxYv1XSnNepqVwwE+CzRxVsm4G6hSt1UNc6Ga8d3h4fk8q82WPk4
	 ZtSYCMjQpRhgBb3Ou8l+lr7bHxLsiW/1y4PO7Zw15RBQRhkHmZDDMS+vMRaS7cWM/BSn/
	 /XzWtdT7iZgrM2GsCPz7BaJLNgkiulhdjMi6m97swx86NKVvYZirVQiQ2My4RQO9PB/av
	 x50TKcyGJNbdbMvcrO23YUaBMfznUwEKa7HY2wgzIFm5h3thGHWk8jbBj1hGcrsMrYEnf
	 xYvrEZOGwQlMwBQgbcfFKoMdozyyJh10JdiCG6ddlVMUtRduWNgGYGjmI0QQmAG/lGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=m/5r/GtDfYE3wUanlFtSsEU5JyPgDm9WnF9NU7uvpOU=;
	b=rAvc5LMcoQvl2Pwk+4fafZDoXas2PXWEbXyhaa+el1rVRlYRk3+zTY41BLLkP2bGHRX5
	 auxq3THdc4XvjmrJOOZzyanv13WLy2i37st3N9hcRgLXZhmT3s9gxEy00m3WeLoljUBXo
	 LVYe3oLHOf5sNew1ol8CAtf/NREFCGg7vHO80UN+PeHItd2G8RdQnTUoduTQYXOYhbZPI
	 90k4kgNqTLXFVd2OFsu/l01atXOBYukiouvC15t/l0ZydhVZHN2ZldX2tu3tHzBMUywEs
	 aNdf3DX3TU62fCE+j6A7hGEmlgTVoMdTJ64zNfSgDo1MJGRHw+xdv76CI0O5vJ4W3qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=hsOI8y7x;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D9FA606A338
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 03:35:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D9FA606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=hsOI8y7x
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d60183f9so3416271c88.1
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 19:35:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796614523; x=1797219323; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m/5r/GtDfYE3wUanlFtSsEU5JyPgDm9WnF9NU7uvpOU=;
        b=hsOI8y7x3wJ+PVuW791KilruIyOPQdsDuxQBalLGFtdHaFaCHKuYhcumMXpX+S5ct2
         s3Id9xW/4g4LQ7yBxPKe3y7XTS26NsDtnNZ+Sm26BkYbwDOwBGWEqB22YYzt+OVGSpqd
         gJBx6ISy3GDYj9bbdjanoLCsBnr87D5/9bv1SoeJlX7Jej3CRw/+K0vodyHGNEixDs+a
         P4Uh8H61kbL21aFyc5EEUfND+6vJWABNmpFZYU2XG4Y00nhzDqZSuuk1+69BF0wxH6eF
         Ve9cntN4Hx0oDRkx2hj79RydDsjYmZnGtnnZx8I5vw+ICrqcyJ/VdvJANNntL3KJvBnY
         oyrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796614523; x=1797219323;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m/5r/GtDfYE3wUanlFtSsEU5JyPgDm9WnF9NU7uvpOU=;
        b=PwtUiQpK34IV8pgZ/PtAGlShtOUaxCdGooYttxT4ledWoW3tNO2x49RLGhjAmiJPhk
         nyyp3EaG9uj2FK97IcOz0E3GUwbFXtFIJ8nLhkmtrrj02FU8nYHTmwW8xRnQ6AqBU/2r
         Ee1Qo6kVHuwZuXvBI8wdkzsfEfgbrNj3jkStVgBXMx42jcwO05XRfRckTOUlg0TkYFhS
         YnN1f9y+9ps2cO+Jess0PZZ9B/rJIzjS/+iEN6r7b6uEon2xMQ5/PZlcCRmUAIN5F8/w
         v0Bq6rSCJtcraGeuHeS7+u4UwQ72dONkYvUCCZpJ6syybi+JLl1vyI6oBAiz3u/MGB5a
         FlTA==
X-Forwarded-Encrypted: i=1; AL+hErGiT07Hvexx5DRDFEaSwFGHh7DpFmnKiirSxF9qY7Q3Xa/qhzT8M9rwv0yR4AkSqUcsCnijphE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAFensX78vO59wgj5HOvlElF6psWU50MSNp7s9e9LKiwJ/A0Hu
	Kk7ajJV52mOglInUBz42K4SSHDJEnLG2dgjrVy9wpQf/9wzJTpH+F+bHW2hQ23GZhto=
X-Gm-Gg: AZFdTZfS/6fc6rOy7Ew0T9C4CQlgncbj1gSKUY0AjZ5lyudBdVcuHg0scLmT6DFcuwP
	lngLtDGsAOzkS4iS3lSD2/x+A+nSYqJCFfoLZ8pxRK9DXmXEqb9rqsHh5/MOvvMoO/123NE/zZ5
	buKSU4lruooMfROn7cIu7JPtdiQfEKuROSZYDxHvEaQZGbYnE0kEDNhd8cWt68ELk8tVd5/KoNF
	Z02jkjuJbVVlUGUXf2x0wubV7TQdsDcnZ5OoH/aVEeEdnIya3lOhQtDM+wRMJi9h2XWYamX3GAM
	kR08+V8iYe4MBLusA6Cjj7CB4TdVR6y0JgWTSxJ5WOMlHtVdUyrZf9eT3smEysAD/xCYrGAmu8m
	3borSMNcUYBRC16JD5A+xhSCnw0i6LnTF+su8zztJG6MIX02Tv5qT4H0vQuCVejk6aDR8g714qZ
	vhUA0pBFQbeVBJPIUwOI/5uk+ct05Q6SCVnkguXiyl9QxMkPQqJul5GcHlWrl2rMGtdfy4D8Qs5
	8z5FHmppOw4JPW8rR96E+jJKOILcnASFMzSW0WmSmbz0mVfRS+kOl6yrA+L8q7SlPelFPJ6CmYc
	ijhPcCAYyGrAIDVIUGGGkR85a9Hlq78U+X7tvqN/HAjDLDnImk5SPSlaeP1vVFz+oHHf14wubDm
	NXVe/zU5SBCYlbN297hwfS2omfe7Ah0frRABMZaxN7A3fGviR
X-Received: by 2002:a05:7301:1a83:b0:387:4916:5f2c with SMTP id 5a478bee46e88-38752153968mr9911648eec.31.1796614522694;
        Sun, 06 Dec 2026 19:35:22 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387522491dasm38829966eec.28.2026.12.06.19.35.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:35:22 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Cc: Andres Berbescu <aberbescu@gmail.com>, io-uring@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261206093502.2059824-1-hang.zhengyang1010@gmail.com>
References: <20261206093502.2059824-1-hang.zhengyang1010@gmail.com>
Subject: Re: [PATCH] io_uring/kbuf: keep ring buffer selection length
 within MAX_RW_COUNT
Message-Id: <179661452197.271878.6862471997266687604.b4-ty@b4>
Date: Sun, 06 Dec 2026 20:35:21 -0700
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2


On Sun, 06 Dec 2026 09:35:02 +0000, Hang Zhengyang wrote:
> io_ring_buffer_select() can select a length of 2G or more: ring entries
> have a 32-bit length, and a request length of 0 takes the whole entry.
> When the buffer is committed right away, for a file that can't be polled
> or from io-wq, io_kbuf_commit() takes that length as a negative int. It
> then clears REQ_F_BUFFERS_COMMIT without moving the ring head, and the
> next selection hands out the same buffer again. With one 0x80000000-byte
> buffer in the ring, two reads of a tmpfs file with a length of 0 both
> get the same buffer ID.
> 
> [...]

Applied, thanks!

[1/1] io_uring/kbuf: keep ring buffer selection length within MAX_RW_COUNT
      commit: fcbb9cc2a2a69b28f2769618e633c949348be563

Best regards,
-- 
Jens Axboe



