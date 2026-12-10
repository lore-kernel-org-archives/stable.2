Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903950;
	b=diaN+hYVf7wTRKrUkVbYo+/swNoKs+qrdklyM9VksZJ8Qsuejk02cS59QZo7vYk3PiKn
	 al6bmwgOKChAdsUSHztqySU1MSqxu6wyEO0/fsxSTfreYwxCZbu3e22lFFxslmqYCnP/0
	 GSHMTexZk0PBei0j0Q+cReob2VthPK8GZ5u5/tS3FyFGIYVWSWyohRM6nUE9EnCCkRMf9
	 htV0sR2kiDMJiRbA83Dwmksu4gQaI1qrXm5evk+1n83T1nb+NmOMg/RBK9PE/e8CV0g7U
	 hcpWC6JBOimdiN1+YPg1GGW+ohexnoW03y9h6iJgBhvV5grPIJkprqGnTDOhZFc91Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=zBrz97UQ2ASHpaSRfLXuuio6jpe+kfwqGdtNTXAo78M=;
	b=CvnOxtn8SadIHcPEDhReLzZf+v1z3PIl2FrZ6Iv6Msw7+eudIVv3EI8zjEqjvSKYWQbO
	 uJuSa3wUl2JHDHIfb2B5sWGH886KcENPoQih/Heg2z0aQo/Bd42ndnmH+F1csVv4Zsxf+
	 rY+lzcPFc44VpEKW8AqQgnjGuqGD1BTWJ0Y2+ohTp4/4YU8XxfMCDHH2OPVF3N90iAoGS
	 w168s66Ca4yiTyxosdYIupvZS0otUkg7L5/1I2K0LYyRbaH9XwxKQeFHwmFIgPk9ghdKx
	 kGW8/DdLliUQswoTQvxsWsf3Tktj/pgNtZ3/u6oGDHU25ocN+X5OAXbhbpumr+PckKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=XDCwN7ob;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABAB8606A335
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 11:59:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABAB8606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=XDCwN7ob
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5d5f9938cso2326025c88.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 03:59:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1796903949; x=1797508749; darn=vger.kernel.org;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zBrz97UQ2ASHpaSRfLXuuio6jpe+kfwqGdtNTXAo78M=;
        b=XDCwN7obAOc6De0Zw3d02caEm7i4EQEU/TWfg68AwQKrXbsQ4EuUQjGxw/1ntlzCt6
         bMndJCpXVkL4cf+WuuGR5w9g0xhqx3wY3D6gQTpN3Gblu/YF9wO4ogfrY/76q2fmq8q+
         FM40mh1ehin2zUWQP7VK8UvsARj77O9Q7f3jvXtOBxblklLXi+oZYYLYvtZYXxk48Bwd
         XuOvSA0RA0HvJViADOomtIan/rZOfR5StMBISsXn9d9nINTA/yejLU268kbfkGm+SBAv
         f+UH7dx1vDx21UPc7ThaVD1AghN7gw+dOQcNubFYuEwxuf5eDkdlXI9O8wFPInoXQUnO
         L9Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796903949; x=1797508749;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zBrz97UQ2ASHpaSRfLXuuio6jpe+kfwqGdtNTXAo78M=;
        b=WwFP2Oa4OnUMDOVUurUkcx38VJsaoRV3R8kp1Ib9zvZtt90Wefp+sWj0XyzmMfl1NT
         vN9hvxc+1xd2soOjv68rfaT7zAIAiNwgKm99dpGDVCAAjBOqFryDaMIs6CvPzM18ELyM
         AgRoy61Ily1Rf97j9m+B0cg8VeVWTxEq1ak43WOQ0cqNBjawMAg66LUFTLQvslES1Ahb
         YNdE/Sg736bC1zLP1qSPh6LqINguF0AJALpW8SyFVbTMiPevKRS77I/eAMRWpo0GM6Da
         lmJNUBwSXm2OM3ttv6pq9qOUU5fPQ5liZ3q3JCgVvggLpkTBk1m9tMlXGhA/K4WXBe27
         YdLg==
X-Gm-Message-State: APuU4Z9YlCn/ohKnRENXna5Rp+KhnJwNZKwGvRlt/KOfC56RpJYKJi++
	ZqLqBxbIny9vo5VJSWXjNOuaVgVvlq0WEk+OULy8tXKGQxy1c42eP6XaFJpSDbR/jHvlV6CEx+T
	WrAu6
X-Gm-Gg: AZFdTZehmcUd8GkxIpJ//0bPTi9jD7PbVGFC74EwUAaKNabAjumOBqS2AyaYq5Kauc8
	dgNNIl4jRnqqD+G1uzpG4iJAVwokYp55wC7U4TxJbb0vI3/nx6nIR4fwha5stCJ1tkM8hi6zMO9
	u70lqH6WYtZ8dToWjVTr8DN43J8bJkyZU9PRQOCwq2EPgU8SqaI2hAvQrNY36o9gxMNxs8OD0NU
	o/z/msVC26vHGs63V1ajobXCEzlVtZi1myeBVXP5fWYMVe0orpIsfTvXWPFkPSmg2Oe/tQnvgUI
	bYRnT+RkKw7nqoEa0nhVU66KwaKva9kswDHglPbFFTkGDQI+capakssiwSDrhmYmb4rNCEtmFDM
	MQX9QXv1paTM5iqC4y81Z4183rYtaun1MuFDnMxNF36gu6yr/vPdge9JODMvzYxyUcsbxNB5LXr
	sXwHxUdII8h+5SgXjpvgpEBOxlywXUdKTOoRAlKb+Gw+m0fXSGRj7ozMdcli4q/VfdWnmPx/uqq
	9rdLhT5iDM5oBi3IFceCOu2vdcqgmKN1QWuIbk1io7M+SPdHKRZYkPT0Hpsz15eZCTxtszcbcc9
	/YiqkXI2A737XvcvA2xxAg==
X-Received: by 2002:a05:701a:ccd8:20b0:159:2c6d:fcc3 with SMTP id a92af1059eb24-1b5fe86a6a7mr4500095c88.33.1796903948630;
        Thu, 10 Dec 2026 03:59:08 -0800 (PST)
Received: from 87d7d9e895fb ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe689c7esm21843553c88.10.2026.12.10.03.59.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:59:08 -0800 (PST)
Content-Type: text/plain; charset="utf-8"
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
Subject: 
 =?utf-8?b?W1JFR1JFU1NJT05dIHN0YWJsZS1yYy9saW51eC02LjYueTogKGJ1aWxkKWltcGxp?=
 =?utf-8?b?Y2l0IGRlY2xhcmF0aW9uIG9mIGZ1bmN0aW9uIOKAmGt6YWxsb2Nfb2Jq4oCZOyBk?=
 =?utf-8?b?aWQgeW91IG1lYW4g4oCYa3phbGwuLi4=?=
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: stable@vger.kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Thu, 10 Dec 2026 11:59:08 -0000
Message-ID: <179690394752.33866.8895648695269674300@kernelci.org>

Cc from: regression/stable-rc.yaml

New build issue found on stable-rc/linux-6.6.y:

---
implicit declaration of function ‘kzalloc_obj’; did you mean ‘kzalloc_node’? [-Wimplicit-function-declaration] in arch/s390/kernel/cert_store.o (arch/s390/kernel/cert_store.c) [logspec:kbuild,kbuild.compiler.error]
---

Log excerpt:
=====================================================
/tmp/kci/linux/arch/s390/kernel/cert_store.c:434:23: error: implicit declaration of function ‘kzalloc_obj’; did you mean ‘kzalloc_node’? [-Wimplicit-function-declaration]
  434 |         restriction = kzalloc_obj(*restriction);
      |                       ^~~~~~~~~~~
      |                       kzalloc_node
/tmp/kci/linux/arch/s390/kernel/cert_store.c:434:21: error: assignment to ‘struct key_restriction *’ from ‘int’ makes pointer from integer without a cast [-Wint-conversion]
  434 |         restriction = kzalloc_obj(*restriction);
      |                     ^

=====================================================

When fixing this issue, please attribute this report according to the
patch submission rules:

Reported-by: kernelci.org bot <bot@kernelci.org>

For complete logs and details about the environment used, see the issue
on the KernelCI dashboard:

- dashboard: https://d.kernelci.org/i/maestro:897c6b18a078cc94aecdea1f2981edf0b6604dc2
- giturl: https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git
- commit HEAD:  baa25dd74d71ce28c19ed211b0d337ff947b3d85

# Builds where the incident occurred:

## defconfig on (s390):
- compiler: gcc-14
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b1a83581849c4b872e66dc9

## defconfig on (s390):
- compiler: gcc-15
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b1a835c1849c4b872e66dcf

#kernelci issue maestro:897c6b18a078cc94aecdea1f2981edf0b6604dc2

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
