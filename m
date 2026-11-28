Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795904643;
	b=KCiKqQfvYYiVcQuRbQpccWO0eHlH6atSaKK9z2s2znzcEALkrAj7laeGvAOs2MOAKbHe
	 4thQmxp3gKMyMSxHOCE2+LEQtt9SjljmwdLho8IMBBiu8bQy32+wzhuT29FfGp+wuE3UH
	 gKO3vF0PXOR6GkWKwX7vQA85vYfs/B6O314Qiy0aa2y+bNxxEuBym7Rlem/zBrLC0JbhH
	 AzfJP+yPow0AddZBgZVj+AqG649lLfqkT5pkhaoo2caMshnePK1Fx1Pg9ENLgTyKCe/y9
	 fqo5+AvMBCORvhQEhbDclknEOnsSu+PgotkyTsnc366fhVJ58m1kUP076K5qZlNyIVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795904643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=f2Ysxn/8+LOmkSO9AmZKtuhypnBusmHGX6FIpHxjMwM=;
	b=Fcn2SYQ8rcUNwX4O3YvHaN/gCXY94n1kIw1Y5oJwIhcnUWGjnFeZBPCiL9SkAZxuufKA
	 JcWc75M0V8xlucBLEQFY0yBWi3pAdtghPnDhXRBjtRJH1mP2tvZnbw+vt2yjLI/A1zDT9
	 IoUQ+nKWPhRuEV6FTjUXMwSIoQdOiifIUplor8sLDMTZbTqSfFVyf75HetDfOwvh4uAnT
	 9tWooZn3URii0fc4dW+9I+eGQ/n/85nuthg6IMSUvo9zLxyArFLqS6iRdHiMqmxs4imOv
	 mr67HpvJFlRWa1ZV0AWSpSP2bMIfmKXLTlsDPg5K82paNO89g2JUDnTLPCK1ry93zSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IDrbdcu0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92149606A323
	for <stable@vger.kernel.org>; Sat, 28 Nov 2026 22:24:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92149606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IDrbdcu0
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb77a462c6so72683225e9.1
        for <stable@vger.kernel.org>; Sat, 28 Nov 2026 14:24:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795904641; cv=none;
        d=google.com; s=arc-20260327;
        b=py85wLcx/1MzJpkeMPCPczc9P7YmwV5p4KN8Hxnie3gtaHXBTAtwdsN9AhPatm5PIC
         COLJyCAoE3la6CGxt77QJaZEGJwZ4Qaa1WXwxllsmyirGmb6ObpeoCZYtPZHlD9INv+M
         oH0d6EpyGoO5tIZkJ/2pBoH6gTjvqoA+iY3GJ+Urrc9tN6QdzJAlq28jkpwvXDsc6KwF
         BP8666rRJ2ba6g+/MzuLUPX+BI3aLoo9Os9ymLkF6fARhbq57a0pcYMMfw31vFzzHW/t
         cS6zKsXMNc1dhb4iFLw+DV/xwIt7IPMrMa0N7DUPlXUbOf4buEdcMfzv1XmCp/YYUvcu
         ZCDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=f2Ysxn/8+LOmkSO9AmZKtuhypnBusmHGX6FIpHxjMwM=;
        fh=RvEWwL4CdzthXqFPrJY1v5EhszSUJtREhzms1oh7XMQ=;
        b=cmZ8lJAfZ5SF+9sVj7W0jo12FjKbpt1lruablhHaAIOpIPFtrRJd5PpcX0gV6DYDD+
         +1kGrbmzlt2gJxJJAzCEEkRn7wxJ4vQ/MQpW4xCXGeO/fQOEA6B55Lwwz2tV1w9X2Jdq
         mFeeAv9c2/HhMg7Y/obfEoG7VNY26WePw3rua1dzY4PjKWsWfCaJB+WmUXhugkutI2dL
         I0pKXFO+ReABMlzULzipZF+oSGW7L4N+5azxoTb+290XOveZJW6v2KVdwhu+8krp7OrK
         hQ4S2QWWvDVGEIuCMnh3lb5mTduf/9ciLdLhIwgd17ge+dA2mohjXcGQBH/fVY7e4qEb
         VDDQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795904641; x=1796509441; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=f2Ysxn/8+LOmkSO9AmZKtuhypnBusmHGX6FIpHxjMwM=;
        b=IDrbdcu0oI7CAwNKCW3zn/Scy+lTmFYL5X0SZ4ubFcadpxNNzoqAnqJq0s1I8QNEfh
         kmXAQPkHo3NBLlQKXoZY4Vl3hEHdkM6toIH3UvMibHRFbzPDp+VYmJAxTzz9cwP6dOeI
         +kyh2l9MdYL/7TGYFauXBPqfKnBOolcsF+IAyZKcX6Jv7JX0w9YjX4zZiRySOUzD7gsh
         S3BNfzsYllf3DZauzz7C4UFO61geeC9kil0Qcono6/+iJptQvDtncxeyuV9Nl1moG+vF
         CewA5i/i0NPE36tjM3kePI8wjJDSKVfmlJfEnKu7z+XgMNpdUrvDFbI15miJHerJKyrV
         wwGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795904641; x=1796509441;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f2Ysxn/8+LOmkSO9AmZKtuhypnBusmHGX6FIpHxjMwM=;
        b=ejGOlpMfZ0giu3yWO4X/sRxYBIJNqQFhcHsqE+rp1Tb4mdDZOM95iz86FkKABeP2Bh
         c9BOfDg0DCV2YVBBqQZKPZhRYxxHA0VCXOji5pcZP3xAakKc3cEnbxThrj38nrdrkIC/
         QwUvE7YjS+Es3DS7MLBWDEIx5AL5zz4+f1IuqinDztTA6mqZGUw7YvXoI4RnsPcmMENT
         XVVV5XAv7HupV3oWpuK26Kh0PjSg1RpNSjb/TwTdcPSXvVr8ixBUEx8/Uers7Kabki6R
         UMhpB1rNttwF2TGLHufAjsocxvlIWpcqVcUZZYlLsT+cRQble6G0/KyHbkg4c7CsdQtz
         4n0Q==
X-Gm-Message-State: APuU4Z+6AYiNDXyNZTUjpArozgC8C1lR34ACbSSPcECTj+OqyVsNdyeI
	PiUwHFM5wjCqnZXkUC72KDFzd4iarnwnRL32OUT2n4GduRRaKCV5B6DOmYNGswfOdO20sa4yFnq
	ZV20dNE2IAhVOns5xHRzAUubgVsxAT4AIUA==
X-Gm-Gg: AZFdTZfhjZGfMWpkoLmJ+voRQChuNHN2K84hDUjjWvk0KF3mN6yCASlZFemMlPPwg4o
	nfIKVmV30clgQS7E9CQ/0W+Vq+4w1Qv9myHYtbt3xfFzxESTGqi/zAl0JFHNyizmk2yHYNXFtUt
	VyVOXkhGwq2ivWEY183887A0012jh+ctmUYDfFIb8RbSwtfrRbYV/ldiozruNU6dciNH7SOXLtt
	WSXt5gtqvycRqRjRG42IRHIh37Y/jqy+tIme+MsSacFmkuR1mql8H2RiY4qnOSq7gFOvujMlAzg
	Pq8Xne4RBxEoBcsh5QCu1y/u6fqxlZwwMlWW0zAPM7zuOJePPB3i5B2zhUJlLdI6h4NSB6ZRI6B
	TbFZo9+mQPoARnKLt0CKz7GpTljw+jOBzzQ==
X-Received: by 2002:a05:600c:6749:b0:4bb:5d38:259f with SMTP id
 5b1f17b1804b1-4bb8881099cmr558179515e9.12.1795904640797; Sat, 28 Nov 2026
 14:24:00 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 28 Nov 2026 17:24:00 -0500
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Josh Yorko <joshua.yorko@gmail.com>
Date: Sat, 28 Nov 2026 17:24:00 -0500
X-Gm-Features: Aa3M54rSnkJHHvwTMAL1LcTExlRArkgzexCdNNxJsYiemu-cetKasFpxnSCwyfI
Message-ID: <CAE3f5j2600y76AyOVvCCHC1FbsSGDkF+JRDYpaPj2R0vO6hoLQ@mail.gmail.com>
Subject: [stable request] btrfs: fix the fsverity callback where unexpected
 range is verified
To: stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Please consider upstream commit
254e15591ee4590064e0c55285cdcb4f4519133c (btrfs: fix the fsverity
callback where unexpected range is verified) for 7.3.y.

On Bluefin Dakota with kernel 7.3.1, I see false fs-verity FILE
CORRUPTED! warnings; the affected OS objects pass independent
cryptographic checks. The fix limits verification to the range
actually read.

Report: https://github.com/projectbluefin/dakota/issues/1832
Upstream: https://git.kernel.org/linus/254e15591ee4590064e0c55285cdcb4f4519133c

Thanks,
Josh Yorko
