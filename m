Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452549;
	b=AFf3uqQuWP11JeNVyf4OHcFVk1vWvqmpQUDNS8+UOxlHpr0xtdmSdBiiXYDJeLL5S0zS
	 ijqSlwhsePiOuurDQT2MSWTFn4IUrXABaZ2/JA6EM1bG0hKcINyUfaQHtMpE5z16jf1KH
	 RJepJjYvGicQXJkSL5tjjdlCsBLKddzRQiDbuFhMnaaLh1uSeWcml4zEhYdvI5Ao3ud1j
	 4hX6qK4Jp9gvlu46IpXp/bXg0mF3cVhquP+e2dKMV5v7t1NO50R7w8krXe8BShegeVc2K
	 1h0nvL/fzXw7rS27DVlJYhLi3C7zz2vAErQr6QoJ9JF6IQfzlT7xr6wNJ87ti9rjBxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452549;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lZUlYd7YyiD/wKS4w368ZIa5X+NqIyKMXH1K2QF1Hhg=;
	b=5gfEMJQN5hmE+/ZPrJb1Y75B3oc+77dwS02vhD4xwhTIrPJ0Fft/sbXGVHwdED6EL/VT
	 IJnqbCNtgqYpQVQ6WYJnPr3NX7eVGcQf24YqF5YVQaIRzmz3Z+cpCxcCrIImCj4qnBuMh
	 cociGJQk/hie1CpZsa8WIbkQlZAbkFQlZaS7XR4gVSDk70dM37wosqDZSV4v+qhfkqkp7
	 F1hAZaf9nSzBR+1sUSAU++JAnujHwSI5PVkJLzp6IY/IeAIwFGDNHS9LS83u7DM+1kMhp
	 J9SThf3ohL9yzy5BfA+LtLpScn+zuPVmVAvVw+lGUUjlbgxFLnnTXFCEYmptWHoMmpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IDknOfx4;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C60A606A684
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 06:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C60A606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IDknOfx4
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3874cf36e63so2351656eec.0
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 22:35:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452549; x=1797057349; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lZUlYd7YyiD/wKS4w368ZIa5X+NqIyKMXH1K2QF1Hhg=;
        b=IDknOfx4y9GiBFrMg/If0ODkCuMRyTifVD9oF/NDSOGoL9XqLkypFScwak4R0zm60d
         3cy4y01iShuYLR0MeBlLB+kXNPN+WeWai3l8thEKjDVyfPhTcKRqsizLjUraQl8SIgJB
         aq7+gX3lEtq2XqeuWP8HytIJmYCQxHffC3kAjmYRkQsW3IU4CVPj/HjRJYH7REJd09vk
         fN7e9GrAWqDk2gMe62c2yzoNfj9+CgL2AjEFnUyRk6QymzWzVJaGc03YL4hK0Hc/yH6Y
         dXtVgPSulJixiY8AWiZUEeFyXZ7oGkR5C+Bgl01DbpkL7ZEw1k5ULkuFs3oxOicqSd/R
         V79Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452549; x=1797057349;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lZUlYd7YyiD/wKS4w368ZIa5X+NqIyKMXH1K2QF1Hhg=;
        b=XKSIf3QhOagXyGX2Pb//wzc/t8I04fDGKS+bAQh7WtPapJpEz+dBWXVobco/fIbRPG
         hKXgz6cUm3x55i7BkKZSSriaeirSJTa7iMqflmapi6ZmhFxsTyvvKAIYvPGpnF9AofOU
         v5L+xooZ0CXiRGyD6V4VKLW1T9pOlvkMLytEpW7rvl3oa0QvLGjQu0tWOzXsaDXna14z
         6cPFq9M9h+cpn/rB40DjGJhVq9Z8Us4Y1FcrWhdffjfJj3oT7NSvTxN7HEJnfnWs1o4i
         20FntvCjaiLhuBe7UivJ2BVfrwvDdY99Ie+Im16rQvzrNLMOtRMwzPO40W+WAGX+9UHk
         Q4VQ==
X-Forwarded-Encrypted: i=1; AL+hErHA3qZPqwElxTZ11kpMObZ/EWdvz10/c1KLIu+ufAFrnwPjId6f4Ta0s6mm3ivPbk1WFhEwBSk=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1uEO0FzarjdrwfmwuXQW6JCiFfRn27NN36qErfig8P5XQDwnt
	47XnhzeerAYCBJ8iHaZ0cpIFWtqWpqlPRI2iMWJnva68BYyS5jAAvoUI
X-Gm-Gg: AZFdTZdeTAKgbTadmG0NryK2Ifp+kVw7KTKbV5yhfRIyLNgIw8cZHzAAiSR8l5Beprs
	da6Hcmfx4RY7ayKefuiqGg8oB4jrT4zlvr3MTFFW4JC8TSsqM/ckFc5Wn9fFzKi4vvFnYOB12xd
	f/16s4VG6i5A8AixtdrnKLgYNoEDiwhA+X5XgbEZMpaNK9fX9eIM722954w+sIWHdZEBJK4KUd9
	ECLbNMDy4MUHNlM1rX6SnlUfyw/qE+0aJp7tIjFef9xSag1BhTxTbZ0s9vcV3qLZJB3QR8h4kkR
	lbAYCUvoox01XVnPB8gNMH55/Nivs7hzd84u6zroDyrF6VivNzvQxuhx72+FFAyxrVIC21vciHG
	UHvjx7sy/Hml3rID+JjCszxdzrCMUu6ZR/UUfka5+mG5E1nJJTARMAq1HZRIFH0DXLgoe6BzAbu
	muCRsCCFQSYLWGcrpsqQA8Fjtdb3Zf+J+C7knX/GNrqWqv5Z7iqcM9seMQTZfS8g7YJeeKD8WCv
	WO9I1U692N9/G4BJGwi0VdAUvDjblI66b/pZ9GfC75haFxtcAgfqwIS3M9RtkxODsLzJjGVD+gM
	t0mTgSUBAGFVtthUpk2MtpzkCAUk1T1TfEkSDcFJf8tr2VFOdIgvaXzjdG2NVRrX1Fc=
X-Received: by 2002:a05:7301:d196:b0:386:b526:251e with SMTP id 5a478bee46e88-387520ee565mr3869950eec.10.1796452548647;
        Fri, 04 Dec 2026 22:35:48 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm20884183eec.7.2026.12.04.22.35.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:35:48 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: Praneeth Balasubramanian <praneethb2002@gmail.com>,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org
Subject: [PATCH 2/4] serial: men_z135_uart: do not release an unrequested memory region
Date: Fri,  4 Dec 2026 22:35:34 -0800
Message-Id: <20261205063536.2519566-3-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261205063536.2519566-1-praneethb2002@gmail.com>
References: <20261205063536.2519566-1-praneethb2002@gmail.com>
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

men_z135_config_port() sets the port type and ignores the return value
of men_z135_request_port(). The port type is also set in probe. So the
port stays registered even when the memory request fails, for example
when mcb_request_mem() returns -EBUSY because the region is already
claimed.

serial core calls release_port for any port with a known type. After
a failed request uart->mem is still NULL, and men_z135_release_port()
passes it to mcb_release_mem(), which dereferences it. When ioremap()
fails instead, men_z135_request_port() releases the region itself but
leaves uart->mem set. A later release_port then releases the same
region a second time.

Set uart->mem only once the region is requested and mapped. In
men_z135_release_port(), release the region only if uart->mem is set,
and clear it afterwards.

This was found by an LLM-based audit that checks code against the rules
stated in kernel comments.

Fixes: 37f0679964fa ("tty: serial: men_z135_uart.c: use mcb memory region size instead of hardcoded one")
Cc: stable@vger.kernel.org
Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>
---

Notes:
    This was found by an LLM-based audit, part of research at UCSB SecLab.
    An LLM turned a kernel comment into a rule, and three LLM votes checked
    the code against it. The fix and changelog were drafted with GLM-5.3,
    then checked against the source and partly rewritten with Claude Opus
    5.5. I reviewed the patch and take responsibility for it.
    
    Testing: builds without new warnings with W=1 (x86_64 allmodconfig),
    clang 23. checkpatch.pl is clean. Not runtime-tested, and there is no
    reproducer. I do not have this hardware.

 drivers/tty/serial/men_z135_uart.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/men_z135_uart.c b/drivers/tty/serial/men_z135_uart.c
index 861b783cec3d..2eddac1da37e 100644
--- a/drivers/tty/serial/men_z135_uart.c
+++ b/drivers/tty/serial/men_z135_uart.c
@@ -726,7 +726,10 @@ static void men_z135_release_port(struct uart_port *port)
 	iounmap(port->membase);
 	port->membase = NULL;
 
-	mcb_release_mem(uart->mem);
+	if (uart->mem) {
+		mcb_release_mem(uart->mem);
+		uart->mem = NULL;
+	}
 }
 
 static int men_z135_request_port(struct uart_port *port)
@@ -740,13 +743,13 @@ static int men_z135_request_port(struct uart_port *port)
 		return PTR_ERR(mem);
 
 	port->mapbase = mem->start;
-	uart->mem = mem;
 
 	port->membase = ioremap(mem->start, resource_size(mem));
 	if (port->membase == NULL) {
 		mcb_release_mem(mem);
 		return -ENOMEM;
 	}
+	uart->mem = mem;
 
 	return 0;
 }
-- 
2.25.1

