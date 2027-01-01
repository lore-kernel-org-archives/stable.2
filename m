Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798766598;
	b=XEW1tGdS6zDMYgr9jUWklewvNm0Lnfn3zeOoJjViqaW7eRZREK0RPj7m6b/JQDI4xJUc
	 VGxmQ6RpGn8JFcFB3ZWlcVBqDDCOn5wLQwiIQaoBhZvPrn3fqGhuZjnh7GZfYfkk/N0bQ
	 Hn6U3aQdIkKZRIdTF9+9693yek//2nx2kRVqcrfBxQ0WCLRsQUfA+7q8RbWp7exNZant5
	 sHmAOZti/h31eB/QpTS5BLfIg1E4gt3Itc4HHZLqNK3DrXxBIRsow6J6QTS3GkeEVkRGj
	 KjMrin2md2aZEbdEBWJdr1GNny12SEeTSWBkNsz1i37K8e11KKryOXWhX7ke5LJnUnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798766598;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Y0FVzyiYfr+AWzhjEQk1GOs0C7SzGYdOd73EErI+dL4=;
	b=XnNliprrPy6GLKfwUxv4eUZouF6bNcwBYrrrY8ugf15d1NpB/1aVsfI02/9BP12RUp3U
	 LaS2Lnt/GuIGLuO1+lO1zhrMk182UTrdEvklADb83Cg04cE1+0kgH6W2Lw2JmkIYXyPPh
	 /4Ojkr6mpX6+BCPS5YJUmL8OTDHYQTUe++6sJwwDDJZAEs+2olxRI0iGsCAAv4l+eC9IA
	 KT2CIPxkk6Vt7inH60u/wfbnDpKfD1yqo4PcsYzqsFXg/oHxAVHcJ727txXK5/SZuccs4
	 NGxghDbIjaLV9lv1/qhEIqb4tg/4o+awhy6Zh48VDD1fBEC1yNRvvBtHKH3f+B3iwDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=egG3Sijm;
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3E9B606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 01:23:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3E9B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=egG3Sijm
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-926a49d1ac6so11379466d6.3
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 17:23:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798766596; x=1799371396; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Y0FVzyiYfr+AWzhjEQk1GOs0C7SzGYdOd73EErI+dL4=;
        b=egG3SijmFgKyDsg9LtINdS0OSdSJiuV5ZDdVaL/bBACOP+f9cflKeViIEP2sWoiNU4
         SBuWzY52gA+W8czSA1kLisPdaQHRdRpioA6t/NcHL3QN2UuKrFtEbDDHjJqCYrk9LpI+
         ZCtOU0ugdKSvUj89boNXO/dF3pjaTci976XsAiuoRAshovn1PhRU7ZYH5aRXKGMOudeG
         RzVZAUz2Vg4P0XjiSfnolt2xrItZH+EXAeWqwWlRk6UOe1t0DPuq3aWl+zlB3TpuHoUk
         ZCmBYOX47Ev7mEdkE8jZ6u1WykFIgAcGE9iBpHuNPTbVWESKRI+fhzjFZ6YnFgcFTsiV
         tsEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798766596; x=1799371396;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y0FVzyiYfr+AWzhjEQk1GOs0C7SzGYdOd73EErI+dL4=;
        b=sFyq0caIAmTBQYFlp+Fl7udelydoB4unm0HXg8km5bDplmla5+cUb4nBjmgrFAaSmX
         fZfp01yD+zL0KSbsxfGETv7MvmTxrmdety2BuGOgm4tH6Zhqsh9TjLDNVH0fZwVa3szM
         2f1MIH8Ux6cxShXNSguR93u6yYDQCd723ueuwMubN/4tjoDTE3kydc+gdMwZqER9tf1n
         t3X+fDqihsrvTXfkd2T8dmIwqUgsBVUbkvQsFlSbugDRr884yokkuB/Dd1h6vhsZusiw
         Mn7efSNIrKCivoTvRBFVzz2n9SlJG/FGKThusPx2czRo7QFrUlZTgjpd0xCaBeGxVFEf
         uxVw==
X-Forwarded-Encrypted: i=1; AL+hErERazODLsDMSTFAeHu6pK4ermFrKVEFF4fhWjfAYd6NKxqUFeRTdSfo/1oflDw+SHgVQQl9qLY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXEVfPdNb0ZtmP/1nvWenruzTCaS5bprUjxQ22NrWMif7Bcs3j
	nAiCxZtPWu01ma8vaSAeXTY7AoNDmbZI6B8NIbLk0PVgcliZ6/Z6sryq
X-Gm-Gg: AZFdTZcj5rDKQsCFnheTYJOeMz+iEzK+YGzO090c+dY5Q9LffByV/SDu4SalpbgCj98
	EAZzjUnJN28D/FN+As94mZmRQ8Md/EudIBl13b6X/4pDOViVxQWc79las9wz3eYeNN6qs/Vgvnm
	aVzBcPy3YNoBY7W379uLXZBxnbbttZPTY2zd9HrT2fsWB65EmI520W053T6micVcH9e2ca3jHL6
	BkJ6J/U9zWoiBPYjoYNzsUB2bGEIb7OOjcb6wj9yA1rVQJ9Ro6rwZSQfI3a1vxfV9N2hKro+Jxr
	THrtbuAHSQCJ9bs6xpc7VXQbfRj71/n3ERp8cAiDXNCRwZ4llKonbRS+fMNe+KOHEoR79YOZA8u
	8AoqDsnup0vox8L6gA6Gblr7yHvfJbnlpNMNFOOEPYJGzWw0n/fl7YWHzuyWkcBIOd+HJqXbi2x
	87DiQiCheEbrWlJyi8KbT8YF6nPl+Nc4eq4FLcrcTtdEra7mTSRS0OjL/7rgLXBgzzCoe3iuNE2
	9E63XtSEjdnovVk7XQJhVaz+eH+/1q3IdJR1dO+xoKwT6mWPu3BOP8VDSFi3y2z/B/k2HlHdyqi
	yJF9SWHtOtewIYVqXSHTliqBGq/UQSPftvEIq4ngI4vM3/hHcpEZXc7cJsy1Zj0h+6ttbzKv10b
	SMEo=
X-Received: by 2002:ad4:5c82:0:b0:921:d630:9b7f with SMTP id 6a1803df08f44-9249fc311cbmr592637916d6.2.1798766596496;
        Thu, 31 Dec 2026 17:23:16 -0800 (PST)
Received: from localhost ([72.53.202.194])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9265863599fsm205327216d6.38.2026.12.31.17.23.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 17:23:16 -0800 (PST)
Date: Thu, 31 Dec 2026 20:23:15 -0500
From: Felix Huang <akafelixab@gmail.com>
To: Liu Weibin <liuwb@xiaopeng.com>
Cc: Pierre-Yves MORDRET <pierre-yves.mordret@foss.st.com>, 
	Alain Volmat <alain.volmat@foss.st.com>, Andi Shyti <andi.shyti@kernel.org>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Wolfram Sang <wsa@kernel.org>, M'boumba Cedric Madianga <cedric.madianga@gmail.com>, 
	linux-i2c@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
	linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] i2c: stm32f7: reject an oversized SMBus block length
Message-ID: <azb_kenXM-opOY9z@fe-arch-pc.localdomain>
References: <20261228060746.4082487-1-liuwb@xiaopeng.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261228060746.4082487-1-liuwb@xiaopeng.com>

Hi Liu,

Thanks for the fix. One question on the oversized case: after
setting count to 0 and returning, nothing clears RELOAD or writes
CR2 again. Does the controller then stay in reload state (holding
SCL low) until stm32f7_i2c_smbus_xfer() times out and returns
-ETIMEDOUT?

If so, should this set f7_msg->result (e.g. -EPROTO or -EINVAL)
and issue a STOP so the transfer ends right away?

Felix
