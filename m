Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798828999;
	b=ct3nQUOCk7OFrlpqXrFA2GA5LdT0i7C0MZIAmXJowCNssHzKRUR5Rmf5UC4dMqjbNIC7
	 87N96l+SmZtHcz1tCN8jUuG5nMNfggNEYjP6cl1cS8Uvb+7f9/rD1w8LTtzdl+RYv+Hn/
	 uN51Tko+lOkaDHBjDyo0yUKzttQD1E7R4SZyAYjeDvb6G8YugLRAivn9cp56BGQjvU9hT
	 d1VV/GH1PwKg2FxXUUeCl9NUfWuS8+TouLDES2zF6tiupLSPW9ZGchxERJkufVxfHJ4jH
	 QfmcRzwa1oN0Dexmxula4bU+cJW9zLj8B1LEQ1K2GVn/9fwAq9xB7vt6mHLxfROPfUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798828999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WKuYB4Tc5BZl+hvXcJUFWD2Ug8J+kL8rPSyEAPW/lKk=;
	b=lipDvmq+SXeZGlF6Rz6s2Vz/B6NZ+Pud7JnJlRDTAqjf/ztcG17QeZVFdllcNGjSSEvn
	 8RgfIcrDRiCOoQ5SeBm70g2ZrtdWZOkgq8MWqtrY6DTsz8EghNRKUWSQneP2/ZxH/Te/W
	 6J1UPBqz6Cx7pySYiwh3cHgT/Cdz7JRi0DSW8CQpbyCpL3FqugLbjlBDNsslcDy7LiFfl
	 ZQlPibiapw4yqxfgV2R3c93ZiNOaFtTcUP1Lon4FBmR6yOS1pjMhWvuT64+THUSdakUM2
	 YkRW//Y75eGHLbI7gdVlFI2QWJ4ycTExykbpfN49pbA1pvCmSHlSk195hSrX1kMdR1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WWZXXpPq;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA3E9606A683
	for <linux-arm-msm@vger.kernel.org>; Fri,  1 Jan 2027 18:43:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA3E9606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WWZXXpPq
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso58325975e9.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 01 Jan 2027 10:43:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798828997; x=1799433797; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WKuYB4Tc5BZl+hvXcJUFWD2Ug8J+kL8rPSyEAPW/lKk=;
        b=WWZXXpPq1YD72NIFUP/vM3NU69zCgvuC/YZTUWYXeolWXwpn2yZj8xi5ijrNTsO0/m
         epti5d8/Abw1faHd01aU0jWgECD2YUJnHwqvQ+h9PIvEobkUmfgxAZWOuVEkqMtqaE6v
         ahoeQm0/YPs2A2jOC1yY3vY0iSOuTDKYmESV/+8d6ZJ0CmEJtWOF9kKTpYgEXhghk46D
         s2Cve68al4yQNFeLD0I/w1aze+W7gVosOJIUpxcuQShEWrZkxqxLdbIUgaTqN1Di/7yk
         Sa6Rntbmf9KXk63NTVAhxNztKAEzbfFbiBsEbvg36pN0p8jPxxokzHJTGgFDGmt+ZSE2
         pkQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798828997; x=1799433797;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WKuYB4Tc5BZl+hvXcJUFWD2Ug8J+kL8rPSyEAPW/lKk=;
        b=HmRM9PfgQ//J/dhyXMuPlRY4gdLmcgC4UzwJ4zmqeLSOqVHlhKCUhS+/lPND7n19DB
         TZVu9h6eB2PUjO8O91oBxqOOVDoB9DrPnSp5NCZ6p04pUnFjEgWb6KP658PUB54va6w4
         QXnCpYR2O1ypcS2KYDoVrCU51xROUdNOWlwS4pbk1MHQ9Au058b/i9qZiBXZjAfi3Z62
         PYJAWrZ0VWNLIC7tufJ17BP/iOXF75FvVGrVcrQnivaC4eqq6svBM4XGC6EYuLkobNsy
         bCfXzs97y7+WZreH/PRa3+qYcgvPpxPQw1t0w9TSa0gte/79dORSsWZOlGh5ZTd8UzB0
         Mrtw==
X-Forwarded-Encrypted: i=1; AL+hErGpcRVi3bvsmdVSoP3/GUg2vex7ly3IROih8yygtjnt+yDnIgwXA/prt7pEj3XPTnFUgZKZl19mzj3a3w6Y@vger.kernel.org
X-Gm-Message-State: AB4q+uFUnVCetqmW1iu0Ozp0peLrbZz9LrzKvaZAIvxcTAB+xXOzL0Z+
	1uydbhSXW26AxiAhUieWnT0OabygiGddny/+hqSr3SJCPPeFKQ6HcPU=
X-Gm-Gg: AZFdTZc2IZrWSMLe+4fEermvQN38vcfAYRKWQJtyRZTXu8dxOE8+PFYWmVAEXjIB4q2
	D/F7DcFMkpwUdllyZpNY41n4CGD4lmE+pOW7mU4mKZlUPRxp0I2qj1RS/e50IXb88am4Gx80boG
	X+W6JUcFLsHI4C7cyvE0nz8ximb9t2cdNbdcSGoAtou5NQCzJJqINnFpLrf8r03j/HjOW8LUBT0
	R9GB+bvHUsid4x//Vpld+cpiokhDPLZ4mu8knxI08vB7eiPGAbU9QtKcWtuWZW83GS5+vL3wIjN
	sfgZIAMJ0hCx7375dSqC9kq0L2M5ZE+I4WU/RCYlnS+BYoN4NN8dewLLwNykRxeTG7YfoXJR4vH
	GGQDeC3kkvxv8aYnxZVSmo+UUCPkZkKM1I7Yn81+XBRxrr6Sjc74N7RN0lnI6gzfsYiLeAVssR+
	+AwjW0Y68Bgzw8/efr0cfE94af1x84pfCooumLDNT89pJpB0VvFTsq4u2ohaUQq86Wwh42dHQBU
	9g9MaaHv+Lu5iHz0GzwC7UdBt0BpNzBobIGaKxOAUE2DJP8Ku2leWclBeB2EnyzBPWZpFtFApX0
	2JtypLMQG3V87AvVo25QSOJ81573QbKKBVW11iYnbnx30IhqNAQkkHhECxidH7gN4E9p6/LVj0B
	JevMHh8uZ6bk+SXiurg==
X-Received: by 2002:a05:600c:4688:b0:4bd:b787:3d6c with SMTP id 5b1f17b1804b1-4bdcf8c0d86mr539138745e9.12.1798828997057;
        Fri, 01 Jan 2027 10:43:17 -0800 (PST)
Received: from book4-edge.fritz.box ([185.217.229.208])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm1062830215e9.6.2027.01.01.10.43.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 10:43:16 -0800 (PST)
From: Nicola Nicodemo <nicola084@gmail.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
	linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Nicola Nicodemo <nicola084@gmail.com>
Subject: [PATCH 0/2] media: iris: fix sys_error recovery and disable_irq() deadlock
Date: Fri,  1 Jan 2027 19:43:04 +0100
Message-ID: <20270101184306.42173-1-nicola084@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Hi,

This two-patch series fixes two concurrency and error-recovery bugs in
drivers/media/platform/qcom/iris observed on a Samsung Galaxy Book4 Edge
14" (X1E80100):

1) Reinitialise core->core_init_done before iris_hfi_core_init() and hold
   a runtime-PM reference across iris_core_init() in
   iris_sys_error_handler(), so recovery waits for the new init response
   and does not run powered down.

2) Fix an AB-BA deadlock between iris_vpu_power_off() calling blocking
   disable_irq(core->irq) under core->lock and iris_hfi_isr_handler()
   acquiring core->lock.  Track power/IRQ state with core->hw_powered,
   use disable_irq_nosync() before powering off, keep IRQ enable/disable
   depth balanced in iris_hfi_isr_handler() when !core->hw_powered, and
   synchronize_irq() outside core->lock.  Also preserve IRIS_CORE_ERROR
   on entry to iris_core_init(), update core->state under core->lock, and
   schedule sys_error_handler on iris_wait_for_system_response() timeout.

Intentionally omitted to avoid duplicating already-posted work:
- cancel_delayed_work_sync(&core->sys_error_handler) in iris_remove()
  (already posted by Vishnu Reddy in [v3,2/4] on 19 Nov 2026).
- Note related open series on linux-media: Gourav Kumar's
  [v2,1/5] "media: iris: Tear the core down when the firmware does not
  become ready" (22 Dec 2026) overlaps conceptually with the timeout path
  in patch 2 -- check coordination before sending.

Thanks,
Nicola Nicodemo


base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
