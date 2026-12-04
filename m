Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796392931;
	b=v+fW3TMqGg4V47N04SxmDaaSJYWMTHtqJk5eOdSuWoVxVK6dQZclioqM3UhjGn0GlREE
	 hDqVVzXYQYgplls5QoPCcBADPLorceiF7XMYXsRo+AYTEFA1SwhHweCdtkKiuxT9YMHAA
	 vIzH8d3eqtOz3jJZlKrpNnz4fmiWROFp+AJ8Xwz3xAFUy6a59b28764LdzdeF7FWWqHDq
	 SnU20efX8FygYVUcWr7lQOgNLt28suRK6j0UqyxTWElPo7rzrPtFaT+ZsiHuEhQqnghEZ
	 bKUTey+McOvFzgXfyhHfAO9VWqPGN23vnoujSNPASxdxSe5IrplI/6gx2BR0UeT8Nkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392931;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=oV9sX9EAwCFTq7T1QkW7z3OiOvOnTVm1rzxJFWfdbQs=;
	b=Y6q7MHaAt3yG9H9Ndd4RP+t4qNqP87UUH0bqywVE2eKyZHyTVtA/4+5feXBzxoY4Ga6k
	 Hb93mI7b9Qr5Rj6vqIb/dX3WVl3Sr2+lS8zfAoGkp1BjDdt7FgrvycV4VTFo/Z9pHMl5V
	 mn47yltq9bEhP8hGarcvIXe91Sk/gepMG4/xduJoGa43OplFVsZycW3iXdNcpm8e9aM4u
	 idsgeNXB4t0KkADyy1q1rRQdXkpBraPQROL1iETXrJFJ4i/3wFvcZhr30HjsTvjTc8bDO
	 Bgl8cyAXHI0ttkbUfMcLvHCMshTQpK4mXBahlO6/BHA92oknNpdHUd+5WTGTmUcOCBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmpxchg.org;
	spf=pass smtp.mailfrom=cmpxchg.org;
	dkim=pass header.d=cmpxchg.org header.i=@cmpxchg.org header.a=rsa-sha256 header.s=google header.b=Cul1RfrX;
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34827606A32D
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 14:02:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34827606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmpxchg.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmpxchg.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cmpxchg.org header.i=@cmpxchg.org header.a=rsa-sha256 header.s=google header.b=Cul1RfrX
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b360828905so8589167b3.2
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 06:02:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cmpxchg.org; s=google; t=1796392929; x=1796997729; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oV9sX9EAwCFTq7T1QkW7z3OiOvOnTVm1rzxJFWfdbQs=;
        b=Cul1RfrXHkeLb0U4MDQgSC2M0raPT7fSn0o8PTJZw6/Oe9t2lk53lz9LjE/fy1VaSp
         IsI5VLp+0VPN5Ys3FJ5+vBwi+8KTIjG8gDuHZKPNPIwd/CRFx5TyoNz2fn8tOdxvPbr3
         2adjbtUVuN30nXkIrKzUIMqANfbxCHL09rB6UGmK4qp0l0YdQGcgR8rKZvLzbOd465VO
         JYcy+1961191mUsMtAeAg65gyYq1sB29WqtTedUaFWACf6Ys3aqGpqdvtLg9oDvW8xox
         m5lQNP0asMz0jurQwRF5pi2oFhMsIWiwluOBt3vhd+HGh3pTys38t3pHJTAZhxT1UIs9
         z6PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796392929; x=1796997729;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oV9sX9EAwCFTq7T1QkW7z3OiOvOnTVm1rzxJFWfdbQs=;
        b=zqT/hlEn27/HTZZUwYr4xRuCmge4rkLPAzkjsLJdrOhBcJGD3g40Dnwuoy/EdPqfBK
         BE2FBN66Q3Hw2CrckusUNyOJf06xieimHH0rht4I6pk4zzp/BJqJaE3kOQJ7jTHxYaTC
         +qrffUmjWKfdf6shygk+C/eyNLFVEiUJmWjPPIS9tPwB0cZKV1QdytdntVCZeTELmJEr
         /rtx3fx+Fjc2nx23LKipm+VpckjOe5IT46iC0CBZkMV7xOIiaCrapG4QvJqwS23gPJew
         h2tNtkVQsbKQy707dm92eMt0c5TJQW2/Irx3UNkaJDq2wlcf3U7YRzTT+44uRW7BuwWE
         tnrw==
X-Forwarded-Encrypted: i=1; AL+hErHSVRfvG83WPrnm/+2GJ0qbKurVPijqYS48UMpzGFOV2c7PgYRmW1Z7tV9jN8befSUGDkveoRY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHT0bQ97l9AmqD6ctB9wU6a+gtGkpkHXgP/VVmKuNVMyLwiWvkS
	ZQ/SmQzmQrs97IoL+txLTV+l0+qMYyRJguO2fyUDSv5IBXzrVwGmWOAexrAfRNJ0O5Q=
X-Gm-Gg: AZFdTZdb5XIqZ1LKrhyoKNzyAoIZt19Ir/Hywz1L4UC9k0Z4VK2/QwRDZQ4ZYnb+FmN
	o6l1MuMIKN53LprYfvySAyWA++BIQK+2gYpP1OZ3SsvWNZYfndTIhvMBwoxL2zdlxvvKVTWeZVU
	BPCSopNQnJyJhTO2gsvqD0dVMMh+ZDE5Stid3gBBNinQUGGAYEVAjFvMjPax3GksG0nNxL8tSzH
	GKJ0Bl67kGWhVbkXttwdZ+RVQc61jGxwl7fUEwurOGb9BauKrffGxxTaJPdZd9rzigY7dA/g4MD
	SR4ZZkGHpdo71XP8/MVCGz+6rhIAgkcTl9/SZ/oS/SNWhtftES8pgmLffRZZaJvFeBdyRBR5kfs
	8doYm6bainIQaOAjL8zPr8h6FCU+uktA+OzdpiEtMhW3ZfI/yGJ9wNVzjL+tG82bevbcsVPnh19
	m2NIUsf3UecaXB1BYmsawyTZHd4B5+n/Hu/vjmlDiCwtr2WRyQySeMdtWxKXqB0cVPk9n7IsIwa
	9cDzIiEs4Ygtep53N/rwEksrwfrGuRkrSJ/HZb/dUJbt5F3E/7pNozI3gHqJ1tkoOyf5j4WuFHq
	6pilM5lS+z1Fk8wvuiVxY9IB4A==
X-Received: by 2002:a05:690c:4913:b0:8b4:deb1:4aee with SMTP id 00721157ae682-8b659da20a1mr8621907b3.14.1796392928878;
        Fri, 04 Dec 2026 06:02:08 -0800 (PST)
Received: from localhost ([2605:8600:200:dc6:365a:60ff:fe62:ff29])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d8463fsm9970407b3.26.2026.12.04.06.02.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:02:08 -0800 (PST)
Date: Fri, 4 Dec 2026 09:02:07 -0500
From: Johannes Weiner <hannes@cmpxchg.org>
To: Hui Zhu <hui.zhu@linux.dev>
Cc: Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Chris Down <chris@chrisdown.name>, zhangjiao2@cmss.chinamobile.com,
	Alireza Asgari <alireza@asgari.net>, cgroups@vger.kernel.org,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	Hui Zhu <zhuhui@kylinos.cn>, stable@vger.kernel.org
Subject: Re: [PATCH v2 1/2] mm: memcg: fix zero throttle delay on 32-bit
 kernels
Message-ID: <axLH3-MXFm8MMFLC@cmpxchg.org>
References: <cover.1796367145.git.zhuhui@kylinos.cn>
 <1ef1fa130f9bd4a94bf92335486729f05034c30d.1796367145.git.zhuhui@kylinos.cn>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1ef1fa130f9bd4a94bf92335486729f05034c30d.1796367145.git.zhuhui@kylinos.cn>

On Fri, Dec 04, 2026 at 03:18:19PM +0800, Hui Zhu wrote:
> From: Hui Zhu <zhuhui@kylinos.cn>
> 
> calculate_high_delay() stores max_overage * max_overage * HZ, computed as
> u64, into an unsigned long before shifting it right by 34 bits in total.
> On 32-bit kernels the store truncates the value to its low 32 bits, so the
> shift always yields zero: memory.high and memory.swap.high throttling is
> completely inert there. And since the caller reads "penalty_jiffies <=
> HZ / 100" as "nothing to do", the MAX_RECLAIM_RETRIES reclaim loop is
> skipped as well.
> 
> Keep the intermediate in u64 so the shifts see the full width. Also make
> the function return u64, and the caller's penalty_jiffies u64, so the
> value is narrowed only after the caller has clamped it to
> MEMCG_MAX_HIGH_DELAY_JIFFIES. Nothing changes on 64-bit kernels, where
> unsigned long is already 64 bits wide.
> 
> Fixes: e26733e0d0ec ("mm, memcg: throttle allocators based on ancestral memory.high")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>

Reviewed-by: Johannes Weiner <hannes@cmpxchg.org>
