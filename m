Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796706660;
	b=5Vujh8gZYl+qz4tSWw7Ec1YIvYUq5MAxz7j056vvbiKxYzM0P3eP7GDoccNk/k3mU9eL
	 +YtpnmsQa0j6uojD/1K7CWJsohnuFwLQ9SI8BgV8nYjirOy2sMKaDHrh3tcUAoz3vt/8g
	 RDmQo+doYdIBOtI7V/zllCk2imM1mX9pjDr6FmNrfCijjntb/5fAjKSuqiNSEUV6mHMnv
	 Pq/zKm9fA3qmlyB9zN5lM5iTt5DtnsYTb1fHnsCk9JTxmP+lto1UhE+5eLGdWLF6y7dBp
	 njIHFR44361bWST5cqR9UkAzWLhi+k0fRP23vjgGKia+/0p2X/44bL2xdf0vKyzyx1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796706660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=STnALbWCAdys8HSdHbZsiaPOiQNAqmwgLRev5ZcTOD4=;
	b=Fyjif71nC6/lXSG0avx528FVH0/0MailYeVj6+1FS/u/S6V/rP6PpQF7n1ZxvRgFVn/c
	 RrKWFFv4ZE6lwHr0cQzV6JvCibPjpP5V8dWSfExchC0WTt7ZMZgrv2z32sWOWr8qlbtw2
	 ZZB0fhHWfRKCavR4/7IrtQFG0HWBmQF4xOY7714n+avqIsy5RJsdXya1jLfX7sHg1cBhK
	 oE1lINsBoZGQIj8Sh7rK1UnrzGIpv8CFezzAn71XnBTIZ7qpg911adiGJy0Fjk6WC2Hfv
	 ct8Hcz94vnZQGXMvkl5JJUDhvorGHkFbiZTGGpFRqGfLVmOgDBidf+Qvm7Jy2gjBrzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rIOzZ0nL;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C7FF606A32D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 05:10:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C7FF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rIOzZ0nL
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f0426a65e0so24071555ad.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 21:10:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796706659; x=1797311459; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=STnALbWCAdys8HSdHbZsiaPOiQNAqmwgLRev5ZcTOD4=;
        b=rIOzZ0nLDE4G2l3Xn1uLTLVY7CShXqD9XVlfD7TrFXWDAaUZHrEnmjcvCBILjA79bF
         3Nu36eNJOQ9OEQ6C/u9wgYOigIwGBcJj/3Oo5wL4lg2qa/k8Az8HY4feADzryjeE0nv3
         WVPJ5bLnfPQCDn8ldhgxwoIg9ymK+n3HIqbgk/ID619q/D630U2+l7pGpMhj0IuPNqiP
         CZmJbpyOM9f70oFOLNmEnIkAEESQEJeWYEK0brSCHTpkMD1nxuA7aG4VNdJkhQmAsm4C
         fI7QURW6GDoc2YMN2sPHALxlN9L02wfqiOJip/q+B2U3I0V9iqtWg5XUyBq6q/cmHkVV
         UgDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796706659; x=1797311459;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=STnALbWCAdys8HSdHbZsiaPOiQNAqmwgLRev5ZcTOD4=;
        b=sw89TAYDqa3W4wqOmzxx5gUuiMhuwyu3dVHhH5UnpC0ir8UurXTk6UuMsuhAM3lhZV
         Qln8S0Mk+IM+58mXEmbmMW4J/93X9dFxgKUr23T+yuvM4jrrpOwxmfz7hnpxRhd0kqT4
         DPj7OxhjT+zABDP8UVGjzKAe/ktpBTk0yXPFW2JS1+TBrbhAA9GduwThV1iQL0lsGx+v
         ts84rVYz491fZi0OHFokt+zTsYyri1Q4vH0ake184WcWxHdG+yJIO95TlxPZL2Ay40BA
         JaprPY11aVHfc26DuFJqQt/39mwUhZuWpKTxlHE83K0BpMvAtJgZmPI0ZYBTmU732nQ3
         mNzQ==
X-Forwarded-Encrypted: i=1; AL+hErGe4ChG0e8h0AHnUfgvmudOkpkXdNo90jKKyhHgVKu914Gzq0lwQlm7oNIQFHsyeUQHreXI/hLw2es7Zkl3@vger.kernel.org
X-Gm-Message-State: AB4q+uHPs0VxWQ4JX0+plKpmMvNkQ36oZN5Kd9fZlap/oIwMGrXeCqOi
	iipooI9ieEae237epUyYiFl+uKTtyWSF2+n3WMh5wmDSotVdo2HV33VVlroM
X-Gm-Gg: AZFdTZcWXjTeP+gHieWeWps1zqsXANQcN1u3pJl87UOqBwm7YNiVduxbUeSDQD3p2A2
	pzlYZPXtN63B/OSHSp+Ka+gzYXHxZgkytquV4e1hUVO+FWrdNGz/9bGov/fB9CMSGzBhP7Ddlt6
	WH1wGPmovBb0aAPEP2gRuvU2hOqNXK8okdL1moTh2PxXCPqO2BkhHpqXbwDQ2rAhaVMnzPuZFPG
	VNPVIZvb9JpoArRwtw5gBqTIUeTfwR1OixUkO7KkQTLBddOe8rZWjgcP6Xm+AJItFyD0DpkcmJ8
	0Vp98Pp+6u2tFvbvnkkPo+4yMsAI8e4iqH8m5JmfuIITgJLxATMbw1yTDAFzEUAYhocrnXu2chw
	ES5GlPiZYZybNweB+JciP3XhbeUtI++QnnP/TDm4Q6cS2jF6rKtU02P6zkDsmCrun97ZEAaspIP
	eToA+lxzd+BqeZ7WyFl6o37AnrHgibV7GEfBysWoyzot4iPbCH1Imo5tjuQ8jkM81jtpmndBrG0
	TXnx+ZOHVQdk9ySt9YXGyDZpm6hYvK7XkJdcXJ5bJEUvJvyLvwUDhWikzOsKTiFH0jORayNAUSd
	X367h7o8RznvJ7Z4ZatX0Jg8puw6SkLuMVBIDdJsikr8qeCKAeM9VQQEyt0duHHrB6rn
X-Received: by 2002:a17:902:c94f:b0:2ef:e5a3:e5b9 with SMTP id d9443c01a7336-2f1b9beee5fmr117670255ad.0.1796706659439;
        Mon, 07 Dec 2026 21:10:59 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:b5bd:c7a6:ab1c:a204])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791c626sm58129705ad.35.2026.12.07.21.10.55
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 21:10:58 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	Xuanzhe Yu <xuanzheyu6@gmail.com>,
	Yige Jiang <yigejiang86@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] misc: fastrpc: fix map leak when copying the MEM_MAP result fails
Date: Tue,  8 Dec 2026 13:10:52 +0800
Message-ID: <20261208051052.18332-1-yigejiang86@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

When copy_to_user() fails at the end of fastrpc_req_mem_map(), the
mapping just created on the DSP is meant to be undone with
fastrpc_req_mem_unmap_impl(). req_unmap is zero-initialised and only its
vaddr and length are filled in, but fastrpc_req_mem_unmap_impl() looks
the map up by fd and remote address, so it searches for fd 0, logs "map
not in list" and returns. The DSP mapping is left in place, and the
fastrpc_map, with its dma-buf reference, stays on the list until the
device file is closed.

Set req_unmap.fd to the fd of the mapping being undone.

This was found by an LLM-assisted static analysis tool under
development. It was not reproduced, as no hardware with a FastRPC DSP
was available; the change was only compile-tested.

Fixes: 5c1b97c7d7b7 ("misc: fastrpc: add support for FASTRPC_IOCTL_MEM_MAP/UNMAP")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---

Notes:
    How this was made: the bug was found by an LLM-assisted static analysis
    tool under development; the patch and changelog were drafted with an AI
    coding assistant, and I have reviewed them.
    
    Testing: compile-tested on arm64 against v7.4-rc6 (292ac9b693fa) with
    W=1, no new warnings. Not run on hardware.

 drivers/misc/fastrpc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index cdc2627bdaf2..7922025ef85b 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -2260,6 +2260,7 @@ static int fastrpc_req_mem_map(struct fastrpc_user *fl, char __user *argp)
 
 	if (copy_to_user((void __user *)argp, &req, sizeof(req))) {
 		/* unmap the memory and release the buffer */
+		req_unmap.fd = req.fd;
 		req_unmap.vaddr = (uintptr_t) rsp_msg.vaddr;
 		req_unmap.length = map->len;
 		fastrpc_req_mem_unmap_impl(fl, &req_unmap);

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.50.1 (Apple Git-155)

