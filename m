Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798713821;
	b=maiYTq74y3xjLFlVZpnqm9DRWW3Bn8mRiOobnNuEWsA0e+D70JjP7HZzj9/Kf989XhHU
	 d9/vytLNAFBlIM25+jXMa8UiOe8L7Z1q3bK8zAEzHHbtlHMHGWksJCD6GsIwUIMYWJJ+e
	 EJEoH5vMf/tkZlF49ngP4ICo9iyivI/sAj68KYBRNki+LCLcaOOTuWvtlTu/xYNI15pXq
	 YLf2bBlhhrSkgT1JFk62zgP94RR/1rn0efOLSAw45H87GrKA7daChn69mGtVbvzb07fgr
	 CHNiRrnwXalpCOiNWz40lqDvZlGJTQ3LV8OgCSNDX86SYraGuyZBMmqGp/tA16gxXHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:Subject:
	 Content-Language:From:Content-Type:Content-Transfer-Encoding;
	bh=2BdMNIz4mMH5td6diBzh+1NoM9EtHC7a0O/rdM5qwG8=;
	b=P+Fj7f9eGbzra4quSsvmIeU/HfWN2o2fGKQ9QIuX5Z5EQ6cxWI14EBsExjrYJ6qBlPf9
	 AUl7FmNW23749NJ94vOnFkHtiQvRl23kkH/VooGMiL4TkoEJHc+HrC0ButZuxJDICv3Zs
	 exkUlywXlU30tvpQyyiDaVltbxR0bsi0fCS7uuqdAOTMGaHCH4HBzcbGLmMBf85eX+e52
	 KnxRqusPlNcbdKIrCoF9yiwUPU4gC5GtJof+/FRjL7pYYlwrp6F0VtnZ82cgqXommntBB
	 5kbjCF0zu1DuD66sPzdPNKhrc9HMHt3m/MmxyB0YpsMLPK1EwZQ+vlD8SZkB1XMbUGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oxe3OO2G;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32EC6606A68F
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 10:43:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32EC6606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oxe3OO2G
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f732d3cfc3so11921475ad.3
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 02:43:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798713820; x=1799318620; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:from:content-language
         :subject:cc:to:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2BdMNIz4mMH5td6diBzh+1NoM9EtHC7a0O/rdM5qwG8=;
        b=oxe3OO2GN18BXtA1BIzpSjpCs0BvN52Lq8P2bPJfaMSoDoC1xdFxB8sj06cbI9f/N1
         YbIMwUXRMxZlDddWG+dfrWKGwooipkuLrKBnJiAqShYcCvShcx8b8OP3n4F+QV28bgXd
         apr02siIMfz/0vGrihztVMku46k4FsvPjfZRMYHLnh0N7sWOl1W403f5RVHSakhpAW4u
         h8HPntYQ9kcscmLJsjevNG6I3zNxJbs4L0zMnZNyhbJykp89lRowmq0GHBkLnvaPf0+1
         RLY+JNSAFkeJXCIs0rcLdwFwRUCMy4ve8XnhVNvb7q08HfvP/syYc9Zq9+bH2+7lggoN
         6SqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798713820; x=1799318620;
        h=content-transfer-encoding:content-type:from:content-language
         :subject:cc:to:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2BdMNIz4mMH5td6diBzh+1NoM9EtHC7a0O/rdM5qwG8=;
        b=q4lKJ2fR57p4R9Id0UD6iUyfR5nJD5p2dUW1X1Q97SuaImPLpezpCq6UP+Nzxj2xbq
         M50g5SMp5DocTju62oMOYtAZFnI8IrczZvOOM5S0OJ/q9u0+5LjziY6b2iLTQTxE+W4v
         Bm0tIZJ63xFzqUCZUvgQ1+DSKywhZSHJzzffR6E/nT6u7IJqwACRr/+yK8VzUaaLeu+2
         KvpKgSg2mk6nxGi/qiMdotp0exs22WkUjZ2mtrPdFwHXk8I9skjrm6tx6F8CrmpqOAce
         C9H6SY0y1qxN6HWp6PJGHdElItT8fQIriUFc1VQRTCjpxo9dHOr1QKI9yTAyVFrKLinV
         5ahQ==
X-Forwarded-Encrypted: i=1; AL+hErF11tAF8niz9/gqHBoO/fdlqcwGRRvYxCRlnt0KzTYiHe1YNvevuIJA+rhl/hUh8lkVoPHxOkU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtOQ90FeJ18ta/AwgFbfSf3s73GOOsDsaZlyqH9UiNvKZlPnZE
	wsLHpjaHAU3rvHJGdlBeWq3xLJtyD9HmR55KxJd6lj93pUYQ/fl8xTiD
X-Gm-Gg: AZFdTZdodYQjkJ5OtQMUJ7VWB4GDdmo+wD/WlemcvRSn19Vl78sFF9HW4iTfmvxdwMv
	IcETHQ0oyO9wURuJrhrdy0lJ3rPQU6JzIUKd3OvL6lMiiIgTbrgWYe5k8i6C4QxVcbWZDl2VayV
	0RyvU4KxLwCvSoBvfN6cPF+4yiXDt1gZ007OozN03QRGn6XKUAZvYEYgX1W4Fil6HgGH/ref277
	dFWkXPi1LQF2AZVcMj6yXLaLWWuXZQmUVMZcGoJZcu+JiJw9gWYdwKKTg+CKdB8EmUWO79kWGk0
	Z5ORYz5NpjIitnjcb/DjZ+Ku4Z7GTGgRrSGrGXNnPBIbQMITqvqfK6oC4MG7PnSvHZM2rONEuf+
	3dD9jirpI3AWLBBsMmcQRbAB+SeTcfMzPv6Njj+GOPGZxc8zqx2t1QCkgEi0LelzI0THLGex3gp
	Q+cvo1vbF5g4+9ymCvdcthi7+n8LZW0W6bIPyXIOna+nswL5i2hRRhOMOLM8kYERiRD1mMVw2z1
	M/4AZcskaovNmXnSSWm03LS8Pd8i2jITJfZiBWcOoDDfMOiUJy1Ct2uE37wtS8fGnZZD2Zpds5j
	N4aeiSM7bKJnVB8iOc1wsIY+Jrl8uhLA9p5Z7PMUbcg7TfCNsaqt2dQC76L5gmDH16fNW8DLKZv
	yKEwg8ly5io1VkwbD2kvhMiK54ky6oPgC0C+SW4NGIzM=
X-Received: by 2002:a17:902:db0a:b0:2f7:202b:1da9 with SMTP id d9443c01a7336-2f7722cff4dmr394937685ad.2.1798713820338;
        Thu, 31 Dec 2026 02:43:40 -0800 (PST)
Received: from [192.168.29.105] ([49.43.117.78])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212449sm248324675ad.25.2026.12.31.02.43.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 02:43:39 -0800 (PST)
Message-ID: <1090bb48-924d-4582-b090-1d705f69e931@gmail.com>
Date: Thu, 31 Dec 2026 16:13:33 +0530
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: sgarzare@osdev.it, edumazet@kernel.org
Cc: stefanha@redhat.com, bobbyeshleman@meta.com, mst@redhat.com,
 pabeni@redhat.com, kuba@kernel.org, netdev@vger.kernel.org,
 virtualization@lists.linux.dev, kvm@vger.kernel.org,
 regressions@lists.linux.dev, stable@vger.kernel.org
Subject: [REGRESSION] vsock/virtio: SEQPACKET connection closed after 456
 small messages
Content-Language: en-US
From: Rahul Kumar Rai <learn.rahul.rai@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 6.18.71 and 7.4, all 456 send() calls succeed, but the first
recv() fails with ENOBUFS. With 455 messages, all 455 arrive.

This is AF_VSOCK/SOCK_SEQPACKET over vsock_loopback with default
buffer sizes. Each message is 100 bytes. The receiver waits one
second before reading.

Ubuntu mainline kernels under QEMU, 456 messages of 100 bytes each:

  kernel     sent    received
  7.0-rc4     456         456
  7.4         456           0  (ENOBUFS)
  6.18.71     456           0  (ENOBUFS)

In a separate run with 2,000 messages of the same size, 6.18.0
received all 2,000 and 6.18.71 received none. I haven't bisected it.

The sender has used only 45,600 of 262,144 bytes of credit, but the
receiver also limits the number of packets to
buf_alloc / SKB_TRUESIZE(0), which is 455 here. From reading the code,
059b7dbd20a6 ("vsock/virtio: fix potential unbounded skb queue") added
that check and a4f0b001782b ("vsock/virtio: reset connection on
receiving queue overflow") resets the connection when it is hit.

2a12c05aef21 ("vsock/virtio: collapse receive queue under memory
pressure") doesn't help here, because it leaves packets marked
VIRTIO_VSOCK_SEQ_EOM alone. That is every packet in this test.

Do you see it the same way?

I can share the test script. AI assistants helped with the analysis,
test and write-up.

Thanks,
Rahul
