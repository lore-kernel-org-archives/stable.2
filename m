Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796705901;
	b=CkrOJv3FZdfvAv5pRlnM7Cha2FoL+8PYp8SEIFBc2dL5CWHu2ITMQUW8ZNidX3Ljxo5f
	 HKriECifcATW1XjzeYzTMj+RozgDK3OUv8ChZ0puO0BHfEd3YHLfwNueWUQNW+4Ey/ezV
	 M5SMKaWtOCaCrHfKymexHQftj3yrgIfuV5SAwsTRQFkZTznBzO0SwfgUdigBl+VBwp3Iv
	 HVApBppl8GaRlNqwQXFvi0ZlFBj9j3ECpvggT/FXQ7eVHStxlJwNwEXZEkZh0zw6GkDuU
	 bf2I60aNUCHIWz2tg09pq/az/AMPphl+Hf8+XAmfI/GbT1Cy0dX4pQKJ+RuyI0ypLxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796705901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=PYyS33+3+FXPWKJN6PkXHfBChcKmlnAcFv/BN0l0Wws=;
	b=XqKrWW+K/9BY+tl4suLv4dvmT4qdi3yRyb9nXPj57JuuhNpF5OW/4zeEMXeyXlpPjDdi
	 ZfDHC9jRCMDwdIGNOGU9IkqdpYjBUISSw77vvu/tJyB4dQRO914Q0FJQftPH8eeKovSuA
	 ybc3pyJvU5OPCboeAsM55V65bVQowYBv1DWmF9WYcGrkn5rg8NOmR1+w/KTaAQa+PB4jn
	 Gyld4dftmlHJgNsrow/uoxBSsp4Mynt9gBEJVLtAPvcAzITDNpSNh+Wkfl+hliotfOqrF
	 BTfEWNk+THZd/SaT6tZhl08tAQSVI5BJxJ/oMOF5EstZuqGTMfwTC1AIYDEnsNV+xxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ED35606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 04:58:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ED35606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c530a7692bcso382135466b.2
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 20:58:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796705893; cv=none;
        d=google.com; s=arc-20260327;
        b=bxbQizj2iW5MZqGzDWAlgUm0jF/n0s6+oP1SF8MxQCp8qfh8OL3fEDNPM3C2fNs9aU
         8/Jg4aDRYY01/Vg6m78ass6smWpc5f3an/uEzkXk1UiOUjJzbtCky6h57kstGFvBID8M
         wImj2MYnUE7W0cF/yW2OnI+oGn3Ea1J5aIibVwCwx1flmjWnOs2RJMZXftXswKWT/je7
         siZxV8XLMSBJIIiQReKhD7L44zYBXLzZ1dvPeuaz/cun7jmZ9laDEmvuYSaERW9TJnvT
         ZqBFkVD5JjVUsHkOGR2/EmLMH9M99xR9FBYcEXjESnfpuXQDrdBLVpUUBpm+PjoUT4iV
         P6Kw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=PYyS33+3+FXPWKJN6PkXHfBChcKmlnAcFv/BN0l0Wws=;
        fh=wcXKunoulUOM+YkA/DTdBJzfNY01QysOpifwrlrXlAg=;
        b=Y8UTtjXDMdtWUnADvomZwQPUPu+EIZZzS13hhd3X9G0lIz2FGvSg7p3m1Q2wg3Eo9M
         KPnsjroFd8csBbx7x9xf8X9aSlCak6jNRhom7O2CzrxObuHgzRLpxGbZtH2SV7biMn5N
         mUH68Q/8gQ+11241nUUZXs5V1Ehq6tVZr9bITjKWlqVTgjjrc5s/XnlULZl6AsOYQVYz
         WSjSq3lp6i3xLdlJ8ok5KqmGBb9URWtuk+edy+DR5xFS9qP+kdz3GjtFjH/mz1DbJvQC
         EXDYdJoAC2ameAqIAjIZ5ldI8MoguoaXhZNZ2NX1pzD5OtYSOqbUH3s6Yh7rJjBIYh1f
         hcvw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796705893; x=1797310693; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PYyS33+3+FXPWKJN6PkXHfBChcKmlnAcFv/BN0l0Wws=;
        b=Eg0sAAQHgHQG2TXI7jjTfI7uajiW1dog+7AZjhJeWjzrVM2VZ52l8AskHTLo4OIoxS
         YhFWkW6+F8294F2tsq8+ju/RQUtg+KA60ri4UyuR5LGOx0euDDPSdwrNUc6UuiAz6+7t
         IFdwJJ54weVewA15/TDAGYLzLQrwgNgub0QOJHsaM3jKkPp/UM1GRWdr81ZTEHbWh28l
         f82o/Vj2mZVChlo+frJu5iEYz0bGBdKxwpd2Ly86LTWWUVS7g8TmruF0FANkBQXjTjl3
         sHL1ajDYgUl0XVMSX5Mc5hPRcCbqpZxMMju74tv0o5qwlm29mTs4F6z8Rl8rgBt4q4XL
         Gwkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796705893; x=1797310693;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PYyS33+3+FXPWKJN6PkXHfBChcKmlnAcFv/BN0l0Wws=;
        b=dq4AOFLEJPCuKjnxo48r9hF7gbhU/N4h9dvKfUX+ewwVv5ChigIGVo4xxmJ0Y52cJq
         V18RQTWskb/INjazp5pCFiOJK20+2wPZiDm6eZLUlDNFfGjaxl67jLfFTFqlVboQKybB
         OMtS+6Z85EfQoQZ13fqPt4RdBqQYv9CrA+8xnpHXFnAwvtYbYskjQPb9L52w5txFbOMZ
         OAeVGRt4GhHVZh5+sR/XIBppt6RNyWLEz2TFiUzbWmbIAFzunqqNMqHhvD4GxHILQg7H
         AbnOd7wljT3iE5B9lnTZaVLD3JmheukpElwz0eY29MzooT69lXYCfIuqfKHi+mUTETFs
         3CGQ==
X-Forwarded-Encrypted: i=1; AL+hErFb9vZPA+4/luG+qyQqBS5VnqwM0HoXAp450bCJqI1uxrJWm8fpaatzwwvSPDVwg3dnMGymm/E=@vger.kernel.org
X-Gm-Message-State: APuU4Z8dts4WN7rpN9ZJgR748EkS96u65Pu90IQ/355pQl2tSj5FzQtT
	5fFhIM8vhgesvYyT4SqK5EuhTfI32eRr51OQ+jly6wJYa8WuyEJT1W9Y6/nh8o7ikAXNU+FjvxO
	Worh5aiBol1SZ4znwWqJGF+DXs3cjs5lw+n9tk0oLhA==
X-Gm-Gg: AZFdTZcphdsEr24uDmP3ZNMQewuHJ1Q+6L/Jt7BIYqmFhSWzIOK2B0mxXFZLeR05y02
	k4XvIIH8k0XzxUllg17OW92TfF0dcCUG5NwT/MKMakL5k9TOvXgJu5PBBLFVb5dss1tKwWixqiO
	RKSp1MZB9X4v0pcR3Iym0W4O1FpxGYhGG6sn3BVFYFuK6Essxh7Wrz/3cMvbrO4ehne5Ig1TGa8
	J5/EFx/yPN/sGjVwh8Ae/Zd9T4eh+9xCR9lVE0qL7Lj7bY5QkEfFtCMtkieHRAn3XzQTsBUAAMR
	Rm++htEQdqpLcAidJK1arFhvzKLO9x+OVftHoT2PH/AaBVVNf0gVKAqBCpsncyMjrmS5Fq5fbgI
	E6UzLzOGbgh9hNuOcwhS8kSj8EX5dXqlpmVQuTgcrI2dirVLuSchF6QrgTVcPXYGLI4KOFypxCn
	AHddz324Ktmrkjz1wVNzVbnqH/OdEYcw3/AAiO8uk8e080vKqO
X-Received: by 2002:a17:907:94cd:b0:c55:8652:d133 with SMTP id
 a640c23a62f3a-c558652d541mr21185166b.28.1796705893335; Mon, 07 Dec 2026
 20:58:13 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127-libceph-pg-merge-retarget-v1-1-2427758cdd1c@clyso.com> <20261207141958.1560962-1-amarkuze@redhat.com>
In-Reply-To: <20261207141958.1560962-1-amarkuze@redhat.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Tue, 8 Dec 2026 05:58:01 +0100
X-Gm-Features: Aa3M54q31H08g1TylQd5FR66EDtW5-36QqOsmhdH2sYvghCJgtKC63ErscxNsPI
Message-ID: <CAOJNxRJa3ei9NwFWKtdhMM=7g_3GZuMLZ1pGcD4Ahv4ZWVXuJg@mail.gmail.com>
Subject: Re: [PATCH] libceph: re-target OSD requests on PG merges
To: Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Viacheslav Dubeyko <slava@dubeyko.com>, 
	=?UTF-8?Q?Niclas_M=C3=BCller?= <n.mueller@mueller-it.de>, 
	ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Alex,

Good catch, thanks.  Reproduced it with balanced reads on a cache tier
whose pending merge gets backed off: the reads on the replica hang
both with and without this patch.  The base-pool-only check predates
it, so v2 adds a separate patch in front that also checks the target
tier's force resend epoch; with it all reads complete.

Thanks,
Xiubo
