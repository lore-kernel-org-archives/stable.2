Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797984228;
	b=SmZrk4p3CxlZvO0biA9DCNBETMrjYy1/nfOzs4j8Hz2VP5QiTBFUjFj95Fq9kytLIBjG
	 CKSdAP8G9koi1JetkYjEhJTljNChwQegxIJnNaVZIaWSfZtQ/jSNAL/JbXZFAqKcNNj3W
	 m9dXXCMZkxYmkbhJ+9sAQnLSIeEtD6mgFh42rSeiIB7Uq+eb0i9703qDdFBVbWxLEQnbY
	 /1PXj/oz3wNHJlvruOW4qNxMxE7IprJjpQmWM7RXATzQpq13yW9mWlmko5vmRlmkNpTAc
	 IVcQwtSJc53eJNgE+uDwu9K8TBuo4ARYP0aeYVoVU+X98TL6tVWbia+9cVjclFDsD/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797984228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=tVFt4MKtwDSuWwHZKW6ooi+cYUYzm3/XmnQppH3CETE=;
	b=wMlHSi/qgs9CMCOErRtsU1fAgAvmZF5ljhP0SmGZcT3FvPe1YHF1St3pVwNbOX6vb6ZN
	 eEvNO4yK5kGIPO5vnRoimXnlkKMzccTbXEtqwp/O+RfbB5775v07zn8hgQ5HcctGUWPQO
	 grn4cfCewYzt7/GieGeO431+hyhAxrHoXpiPlu7AyXlWqZ8/U6ISnq1SdDFsibLD1+fPn
	 XxvOh/3pzJdN9CPojgqxbtwoPCZYJnAacKE54oJxcF+2q9ZIZZgIGgYkmhhQwr0uuh8Rk
	 yjAxg1g8kV9XTneH3yfkXO6GHOLH2DoLuaoY975gbt5+JwwU/GqmH3bouxQBKilz/vA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Vs4C4PQV;
	arc=fail smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79B41606A334
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 00:03:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79B41606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Vs4C4PQV
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6d155ead749so18368a12.1
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 16:03:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797984227; cv=none;
        d=google.com; s=arc-20260327;
        b=Q/4qJpGrvRLWNcM3cWaRl+LD4GMUNFRUSjbLxHWXEozKs1WoFsBWquRYw/jFWY0GAx
         gTy8s94r0bZ0WvzQT4r1JeVxOaqM3epZcZszNBW1MhiaJMsKVuUxqOI+h4Jb6oodPlrO
         aCrzEGV6zRbRmkZYeuglA5fz3ldx/ioRBEwu+k33hKoJgNVTOCSoHm3zpLkpB/VG1qOt
         sf0bJ6xM0+1YyIE5aSoHlnyx08nqqyUR/O7Vm8rkY8Tu3xSdM8JdAHKFTm9/UB0jmv/5
         VyrjwDFAJwxbP7BPY9OjnLRSWM9fHjshCNgbtXtXNB20x38RneQ01iY4EuFscm2LcknL
         AI8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=tVFt4MKtwDSuWwHZKW6ooi+cYUYzm3/XmnQppH3CETE=;
        fh=Dfc9x0WH/I3Au6GrT2i6kvPQh8tvX8izQ7Hm6MM0vps=;
        b=C/Cqwu+dn8xTj1wufjmhKCxNpB72bg3MPt0eIU2JRZNlyrnMWUCI5TiXGL57QI/N8F
         10CpmwG6nIaVzkcMmqdRjDwI3eWyVWO9XqjYcMqQvqBY2lowf2u2RSQw3XrRhqa0OjPq
         Q8sWGmv7L76uWElhieFY2YL7ZhdI9ke0vezPDMi86NTvP1V1Xr98+Q5S4S5+/Ga3zpDa
         yTgHaYwCHJhH0mq+UTp0z0KM4E04tau3uH3ZzhsqjgTbyBycyJSxkQ+JI9I1lsTuSWKC
         zHbHStKVNVBihn6fK/JkK2SUrQP9HZ6cfQFf0lObhSNqPDc3ya4JMCZQ/8+9ERGcQlWp
         Eocw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797984227; x=1798589027; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tVFt4MKtwDSuWwHZKW6ooi+cYUYzm3/XmnQppH3CETE=;
        b=Vs4C4PQVrM4FTRuwImooqpEmSq+o20P8RDqogmsfQloqLI8dVkU963efJFcC6TTbx+
         oNH641bdIJvHlWj+dN1/L9Ris8TkpXqShpg8BLQ36F48qh+c2lHGkeoq6ExK4MuRcUml
         8xcfqhXhKC/Vs9HubEHb66RbOJ1zixKqocI64Qt4HCCPmyiLXKR4xn5tY0nwGUwoqtMa
         uBfNYc+/Fbxyd4JZ2FDc15ENWj1n2IdqAwyXoqkxm9r0FKIXFyxKtoL3smrkvNQaqLkZ
         Xecb/GWXeZjSeKJC1CL4eJ/ahzXJ2uRMImSbLq8PzJQfIr2K9kcI1ANA0LsnUdtvx+WI
         xqvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797984227; x=1798589027;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tVFt4MKtwDSuWwHZKW6ooi+cYUYzm3/XmnQppH3CETE=;
        b=LAe5pFC8q0REyp3WnFL4YOS15anuuyADLJ7T/8HkWEZNQHZ0wxtYELwBrShd8/71mT
         zkXY4MSQWWyZHNqkh+Trmm8cZOEUxWFRz7uYeYnP8ZefzGI7WLdM705gktuSS4iy2qsc
         ihuVH/FrXLs+Fhx5YOyQYhugSMP1fu4Htp5qyc5uG6Jmg3d8f4yk1DAxurg5m7Lap2ce
         zDisxYN7ASioxjRzEV9edk+ExUIevMiyYSMuRxKNv1BnBmHcw5jewJ2Vyt8czXlk56Kx
         TyTD7Re4QWQEjLm5VrcuZi1juqZn6Le4EeVJ2ivLJ1u5SfnDA4F5quq2MDo12IiSJ76h
         3xYA==
X-Forwarded-Encrypted: i=1; AL+hErEhY8vJJTOdAIGhhZfARsWIAVysJYN5bR+KHwsf8aD6BXSI6aAewWdd5v7I8E8TasLV3v7XbGg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEyBjJvL0Erz4gMGq0P+vZQjd/i1fLz190nPKmSSPVH5eKZYoU
	qt3vLXcl7+1Cipgq58/WszhD29sG21SUaqN3nhR3xPVM7Jq1bHYOI1ahHuCXQLznv/HJD2fTQRQ
	sg8CjXyYIL5G1Oq/rp5EoaNhTP1ZoaY+UZZCQITxa
X-Gm-Gg: AZFdTZfTlGV6uVk8GT3ZDd+iHxG+ly9ur6y6Uti1OJ43GLLiVtigtqa9jlqOogqonmX
	slwYihTG8dtAmuOXQsKHdW3bGt+DcDC7VmXL5H3mNCNU/9ptWNErWWnGqDueaF5bMB6tuPb2cvo
	VnXyFkh8mKaIsoRNTzvlfMosTuG9OScAOrFCqsYJz9XXW5vVeFbJCqr5ZmFMJLax5qhwJ6vS859
	CnYpzyD/Ow4Qwk7IYOl62ubGXBThI9X4qWbeC6O1R3I9D6uBc0WUg3WuAH14unnlvf7oFbv7+wV
	edin0rVMbhKPEkqlVM7StWP2dLIl81lMkkiB0BkxW6APHtLDx1yeKWQjJHIzk6asb57Vw9XR5Zi
	Ow6890Y3/TdRDKmYmfvk15OtsOqx3QZcqFoxdpHZ6WwWxop5t4XlJtDVXyw==
X-Received: by 2002:a05:6402:1ec8:b0:6ce:f23c:14c9 with SMTP id
 4fb4d7f45d1cf-6d2b2e317damr100142a12.18.1797984226222; Tue, 22 Dec 2026
 16:03:46 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222122110.689729-7-powenkao@google.com> <71ede451-993f-4bf2-8f5c-0abce0166ae5@web.de>
In-Reply-To: <71ede451-993f-4bf2-8f5c-0abce0166ae5@web.de>
From: Brian Kao <powenkao@google.com>
Date: Wed, 23 Dec 2026 08:03:34 +0800
X-Gm-Features: Aa3M54q1w5xaELrBtQbCE5wP4IsL1m74xSRPGOc2cmyVusl5CAYEbrdEg7KNi0k
Message-ID: <CA+=0d2bv+qLxydNrRU4bVhNfhJC1QVyg3k5a-=Uz41c4UbAceg@mail.gmail.com>
Subject: Re: [PATCH v2 6/9] scsi: ufs: core: Stop EH work during ufshcd_remove()
To: Markus Elfring <Markus.Elfring@web.de>
Cc: linux-scsi@vger.kernel.org, Alim Akhtar <alim.akhtar@samsung.com>, 
	Avri Altman <Avri.Altman@sandisk.com>, Bart Van Assche <bvanassche@acm.org>, 
	Bean Huo <beanhuo@micron.com>, Can Guo <can.guo@oss.qualcomm.com>, 
	Chanwoo Lee <cw9316.lee@samsung.com>, Hyeoncheol Jeong <hyenc.jeong@samsung.com>, 
	James Bottomley <James.Bottomley@hansenpartnership.com>, John Garry <john.garry@linux.dev>, 
	"Martin K. Petersen" <mkp@kernel.org>, Peter Wang <peter.wang@mediatek.com>, 
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, Randall Huang <huangrandall@google.com>, 
	Stanley Chu <stanley.chu@mediatek.com>, Stanley Jhu <stanleyjhu@google.com>, 
	Konstantin Vyshetsky <vkon@google.com>, stable@vger.kernel.org, 
	LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Tue, 22 Dec 2026 13:52:44 +0100, Markus Elfring wrote:
> Under which circumstances would you become interested to apply a macro call
> like "scoped_guard(spinlock_irq, &hba->host->host_lock)"?

Patch 6 carries Cc: stable@vger.kernel.org # v5.12+, whereas
scoped_guard() was added in v6.5, so avoiding it keeps v5.15 and v6.1
LTS backports clean. Does keeping plain spin_lock_irq()/spin_unlock_irq()
here look appropriate to you?
