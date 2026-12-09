Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834631;
	b=ENWhPP85MNFjfh3ZtT2aF8mS8sOD7AiJlYvphx7sxievuuYwEJnI1cXTlR0Kjavkj6/U
	 N7Zfog+KLz9wnTqV11HW9lwx9xhNE6kNaZiB6/5SO7DlbZ9CKDknqpg21gDpaWT6eBpD3
	 rAnu9DuLGJhRVENS54VJt9T8/SeGw+KVmFSa2xxsBAiAE5a4sBWb3OEwFndEjkb+GuWE9
	 ASxuAgvgQUk+NG3ThNTif40lDXc7CxI48uKik/1ZdNknisrgbRIQtiXcUDTozkV57OGS5
	 3kz5Kw/XJUyh37XyOKIjJ+qlPt8phZbrEbr1TaQoJMZeqmxwEaz6CyM8D20xE+aUTHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=p3aUhcqUYkESnFEEbWDzKvnXj1gVbh2lHotFoDZHE7M=;
	b=GkHxlSoc68q9+Pdwxr+UgQt7VNrcY2r60Spc1OKAiWxqRkTBOXuWrXN81kK9TmiRl+Fr
	 l2EaJRoPQN4/XSjgmttrW3nLpNTZChYO6On8RhP7KIII6LOT6eVyT7T79yTfOw/KqDzoa
	 Ylq/cm9HAh5jRQUHpJUDfCarRS1Yb4SrYD1z4jQkxRBQlPdc12tfCQ2QbFt7eNPL5FWuG
	 CTcz7yw8zFgCrXY89xEo8gPUIMj9jcPWMR/VBVHRbLHkjjh1kLkS/t1iVPFimWTiGapHC
	 ZkZaJmoMic2/9+UIjUZle04Jt85UdLslaPGrKac22y5ZET+2Y6o8yLM0Nuga41xwSCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XCMDBEbN;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B97B606A33F
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 16:43:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B97B606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XCMDBEbN
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so5848505e9.1
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 08:43:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796834630; x=1797439430; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p3aUhcqUYkESnFEEbWDzKvnXj1gVbh2lHotFoDZHE7M=;
        b=XCMDBEbNfPFrpx96c/rnwFYmor4+luCbv4bGFY600+7uyJbvKdCl8Gsh6zOsJvLQl2
         jpT2I1dqSTA9/7Ivyd8CQh5tN9UiqvHqwVfWeTBcKa+btkZ/8FVvI65BMvk4ZyLV5GXf
         TQL0gprE9EXfR10VaBdauwK46gywVHLMcYX4S5rvvyNGT75JKGaJY6SuSqsEVmTnXpXz
         uFzFmYj+3qeK3mUu5vQp5YTLGJFw2wNVQnt1rEe23BaWEdk8KVMqGh/tw46LOmO1+ojQ
         cQ9Q85pfQOXarMYy8NCRoNOt4c8z5U3YpgWjS3jpnGG8nvpx+crLP58QS/jbkJHBpEAa
         Xkig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834630; x=1797439430;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p3aUhcqUYkESnFEEbWDzKvnXj1gVbh2lHotFoDZHE7M=;
        b=eQjTSzJ3UWiu0Vkk8QHqem1x6Jaa5Z35UBfeOY3lm6u8fWM8w4aWX6W6FWhpSeV0MR
         rBPC17LSiwBc3ICBlquLic5nNfoNt2cVLE55luWyjsMvV4LXq2MnkTxnltGNbmL7oMJ9
         kOv0ln0X9U0lHDSk3HUVZ33J/uBlzLkFiQUYeTxU/NPZviXW6Wd4ojv8Im1hoyawkB+b
         +bIlHqtZPaoNginOz0+zBzTRCsJNed2HEGP7vgD7UIKBy9sraFt4sf9hsv2r1Mb9EfBZ
         LyRfLF8T2AGfYlO0qv95LxUxxrbbEO1wkHN6f5zgfYjTGGm7aeTDZhW1RsUkoKYRUeto
         cDdA==
X-Forwarded-Encrypted: i=1; AL+hErEd3m7pa+brkzmVeQ6u9t3xfQOUJCU+l9EzcXs/n4TFHLwkx/RQyG6eMSTOQHOd8H558o0lvE4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8wT5x64IOsyAvCbK5n7t9pqah29LMYAhyzO59tQd+tGifHgcZ0
	5SvfHrr+YL0XXVy9FSTTsC9WxuCPIryEm1yJmdjroo4RzV0ySr5MzWIj
X-Gm-Gg: AZFdTZdwihG3f0HCWRCgGzRqr4T7OnoSVwEeww2/0gcCHLW2vqSeHCloFpxw4TJ3Wk5
	4A4SOgczuwIwJobb5caT44mrGAJDLV/Pxw0ouACeVOBMkn34Wna/K0WwvzgImtjURlGvetEbcBm
	lK8QLMD0890Zpk2cqL7hHwAa5iNuS+MkaKOH3DtoU7v1Lr24pn4RYu+m8DXZ8+NvIkS7fbhONo8
	xY0Gk1t4/3BcEXnC+4CklFAzOdBoz3YUahtZI/mq1zjDw5Qpd4GxcI74nEi0mRS1iheSFxvY+Qf
	JtQhvjdD3DH8K1Qbru8LHTX1CueBq+ziMJGyAe9sNp3jLafXpHJq3H5v7MCo1M9sXQCUOWSGsqq
	Y6hr0KgXJOMx1gxBt6bTGBRCmyseAERfclF9oDYNbueVfqLDWGDJpGvYpOQGTXA2ITY73IwlI0l
	Bl9VBKPI4yZfEcT7NffvsjXR1FY7kxuuCnkRnkwJompvV/6kfwVSjhF75JtmshrKsAZwE+0SNnC
	QfoH3bR0R987+ZN6P5aXyBiBzJ0PUal6as/2Q19reO9How2FmTDIR+4vKtzY2gCrnC5LsAGdUc/
	hMj1gEjsBBUUAI9drv6+qCpfGioZu56EV5Cns/0sW/j3JOMI+PbuGgpQqW4H9LUQczuuEBvO981
	51A7V40iDCIWdOXladV5pKHZwZ1i0rnQcZFgt
X-Received: by 2002:a05:600c:8709:b0:4bc:d9d:530b with SMTP id 5b1f17b1804b1-4bc0ed29500mr72511235e9.23.1796834629505;
        Wed, 09 Dec 2026 08:43:49 -0800 (PST)
Received: from pc.tail250202.ts.net ([87.110.86.243])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0f2468cfsm58181185e9.5.2026.12.09.08.43.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:43:48 -0800 (PST)
From: Janis Edvarts Lacis <janislacis06@gmail.com>
To: netdev@vger.kernel.org
Cc: willemdebruijn.kernel@gmail.com,
	jasowangio@gmail.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	maheshb@google.com,
	peterpenkov96@gmail.com,
	Janis Edvarts Lacis <janislacis06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v3] tun: reject iterators that are not user backed in NAPI frags mode
Date: Wed,  9 Dec 2026 18:43:14 +0200
Message-ID: <20261209164314.12382-1-janislacis06@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The fragment allocation loop in tun_napi_alloc_frags() assumes that
the underlying iterator is of type ITER_IOVEC. However, an io_uring
fixed-buffer write to /dev/net/tun uses an ITER_BVEC iterator, causing
the loop to interpret bio_vec entries as iovec entries.

This can result in an SKB where the sum of the fragment sizes does
not match skb->data_len. Consumers relying on skb_frag_size() may
access uninitialized fragment data, potentially leading to kernel
memory disclosure. The length mismatch was reproduced using an io_uring
fixed-buffer write to a TAP device, see the reproducer code below.

Reject non-user-backed iterators in tun_napi_alloc_frags() with
-EINVAL. Route both early rejection paths through the existing free
label to release any skb cached in napi->skb.

The bug was discovered by looking through patchwork and seeing Willem's
response to Sashiko's review. Tested on an x86-64 QEMU guest with 4 KiB
pages.

Fixes: 90e33d459407 ("tun: enable napi_gro_frags() for TUN/TAP driver")
Cc: stable@vger.kernel.org
Suggested-by: Willem de Bruijn <willemdebruijn.kernel@gmail.com>
Link: https://lore.kernel.org/netdev/willemdebruijn.kernel.3587ccd7685e2@gmail.com/
Signed-off-by: Janis Edvarts Lacis <janislacis06@gmail.com>
---

v3:
- Change error from -EOPNOTSUPP to -EINVAL as io_uring retries to send
  the packet if -EOPNOSUPP is returned.

v2: https://lore.kernel.org/netdev/20261204152303.1731917-1-janislacis06@gmail.com/#t
- Route both early rejection paths through the existing free label
  to avoid leaking a cached skb.
- Mention potential kernel memory disclosure in the commit message.
- Add Cc: stable.

v1: https://lore.kernel.org/netdev/20261129171337.815175-1-janislacis06@gmail.com/

For the reproduction, the following code was added right before the
tun_napi_alloc_frags() successful return:
{
	size_t frag_bytes = 0;
	for (i = 0; i < skb_shinfo(skb)->nr_frags; i++)
    		frag_bytes += skb_frag_size(&skb_shinfo(skb)->frags[i]);
	printk("bvec=%d len=%u data_len=%u frag_bytes=%zu\n",
        	iov_iter_is_bvec(it), skb->len, skb->data_len,
        	frag_bytes);
}

The output in dmesg was:
[   31.723287] bvec=1 len=5042 data_len=946 frag_bytes=4096

The reproducer program prints 'written: 5042'

Compile the reproducer with :
    cc poc.c -o poc -luring

======BEGIN poc.c======
#define _GNU_SOURCE
#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <netinet/udp.h>
#include <arpa/inet.h>
#include <unistd.h>
#include <net/if.h>
#include <string.h>
#include <sys/ioctl.h>
#include <sys/mman.h>
#include <sys/socket.h>
#include <sys/syscall.h>
#include <sys/uio.h>

#include <liburing.h>
#include <linux/if.h>
#include <linux/if_tun.h>

// assumes that one page is 4kb
#define PACKET_PAYLOAD_SIZE 5000
#define UDP_HDR_SIZE 8

struct packet_iphdr {
    uint32_t source_addr;
    uint32_t dest_addr;
    uint8_t zeros;
    uint8_t prot;
    uint16_t length;
};

static void die(const char *s)
{
	perror(s);
	exit(EXIT_FAILURE);
}

int setup_tap(char *dev)
{
        int fd = open("/dev/net/tun", O_RDWR);
        if (fd < 0)
            return -1;

        struct ifreq ifr = {0};
        ifr.ifr_flags = IFF_TAP | IFF_NAPI | IFF_NAPI_FRAGS | IFF_NO_PI;

        if (*dev)
            strcpy(ifr.ifr_name, dev);

        int err = ioctl(fd, TUNSETIFF, (void *) &ifr);
        if (err < 0) {
            close(fd);
            return err;
        }

        strcpy(dev, ifr.ifr_name);

        int s = socket(AF_INET, SOCK_DGRAM | SOCK_CLOEXEC, 0);
        if (s < 0)
	        die("socket");

        memset(&ifr, 0, sizeof(ifr));
        strcpy(ifr.ifr_name, dev);
	ifr.ifr_mtu = 9000;

	if (ioctl(s, SIOCSIFMTU, &ifr) < 0)
		die("SIOCSIFMTU");

	if (ioctl(s, SIOCGIFFLAGS, &ifr) < 0)
		die("SIOCGIFFLAGS");

	ifr.ifr_flags |= IFF_UP;

	if (ioctl(s, SIOCSIFFLAGS, &ifr) < 0)
		die("SIOCSIFFLAGS");

	close(s);

    return fd;
}

static void put_be16(uint8_t *p, uint16_t value)
{
	p[0] = value >> 8;
	p[1] = value & 0xff;
}

static uint16_t ipv4_checksum(const uint8_t *ip)
{
	uint32_t sum = 0;

	for (size_t i = 0; i < 20; i += 2)
		sum += ((uint16_t)ip[i] << 8) | ip[i + 1];

	while (sum >> 16)
		sum = (sum & 0xffff) + (sum >> 16);

	return (uint16_t)~sum;
}

static ssize_t build_udp_packet(uint8_t *frame)
{
	enum { ETH_LEN = 14, IP_LEN = 20, UDP_LEN = 8, ETH_MIN = 60 };
	const uint8_t src_mac[6] = {0}, dst_mac[6] = {0};
	size_t udp_len, ip_len, frame_len;
	struct sockaddr_in src_ip, dst_ip;
	uint16_t src_port = 12345;
	uint16_t dst_port = 12345;
	uint8_t *ip, *udp;

        if (inet_pton(AF_INET, "192.0.2.1", &src_ip.sin_addr) != 1) {
            perror("inet_pton(src)");
            return -1;
        }

        if (inet_pton(AF_INET, "192.0.2.2", &dst_ip.sin_addr) != 1) {
            perror("inet_pton(dst)");
            return -1;
        }

	udp_len = UDP_LEN + PACKET_PAYLOAD_SIZE ;
	ip_len = IP_LEN + udp_len;
	frame_len = ETH_LEN + ip_len;
	if (frame_len < ETH_MIN)
		frame_len = ETH_MIN;

	memset(frame, 0, frame_len);
	memcpy(frame, dst_mac, 6);
	memcpy(frame + 6, src_mac, 6);
	put_be16(frame + 12, 0x0800);

	ip = frame + ETH_LEN;
	ip[0] = 0x45;
	put_be16(ip + 2, ip_len);
	ip[8] = 64;
	ip[9] = IPPROTO_UDP;
	memcpy(ip + 12, &src_ip.sin_addr, 4);
	memcpy(ip + 16, &dst_ip.sin_addr, 4);
	put_be16(ip + 10, ipv4_checksum(ip));

	udp = ip + IP_LEN;
	put_be16(udp, src_port);
	put_be16(udp + 2, dst_port);
	put_be16(udp + 4, udp_len);

	return (ssize_t)frame_len;
}

int main()
{
    char dev_name[IFNAMSIZ] = "tun0";
    struct io_uring_sqe *sqe;
    struct io_uring_cqe *cqe;
    struct io_uring ring;
    uint8_t *packet;
    struct iovec iov;
    int packet_size;
    int tap_fd;

    tap_fd = setup_tap(dev_name);
    if (tap_fd < 0)
        die("setup_tap");

    if (posix_memalign((void **)&packet, 4096, 8192)) {
		fprintf(stderr, "posix_memalign failed\n");
		return EXIT_FAILURE;
	}

    packet_size = build_udp_packet(packet);
    if (packet_size < 0)
        die("build_udp_packet");

    io_uring_queue_init(1, &ring, 0);
    sqe = io_uring_get_sqe(&ring);

	iov = (struct iovec){
		.iov_base = packet,
		.iov_len = 8192,
	};
    io_uring_register_buffers(&ring, &iov, 1);
    io_uring_prep_write_fixed(sqe, tap_fd, packet, packet_size, 0, 0);
    io_uring_sqe_set_data(sqe, dev_name);  // use dev_name, does not matter
    io_uring_submit(&ring);

    // get response
    if (io_uring_wait_cqe(&ring, &cqe) < 0)
        die("io_uring_wait_cqe");
    if (cqe->res < 0) {
        errno = -cqe->res;
        perror("io_uring_wait_cqe()->res");
        die("");
    }

    printf("written: %d\n", cqe->res);

    io_uring_cqe_seen(&ring, cqe);
    return 0;
}
======END poc.c========
---
 drivers/net/tun.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/net/tun.c b/drivers/net/tun.c
index ae05b1e58aba..65954b755bcb 100644
--- a/drivers/net/tun.c
+++ b/drivers/net/tun.c
@@ -1502,9 +1502,16 @@ static struct sk_buff *tun_napi_alloc_frags(struct tun_file *tfile,
 	int err;
 	int i;
 
+	if (unlikely(!user_backed_iter(it))) {
+		err = -EINVAL;
+		goto free;
+	}
+
 	if (it->nr_segs > MAX_SKB_FRAGS + 1 ||
-	    len > (ETH_MAX_MTU - NET_SKB_PAD - NET_IP_ALIGN))
-		return ERR_PTR(-EMSGSIZE);
+	    len > (ETH_MAX_MTU - NET_SKB_PAD - NET_IP_ALIGN)) {
+		err = -EMSGSIZE;
+		goto free;
+	}
 
 	local_bh_disable();
 	skb = napi_get_frags(&tfile->napi);
-- 
2.43.0

