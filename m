Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919432;
	b=DVDgoOJf8/mi8uFN+RNPhFRIG7H1G9qsVjMYXgqiACQ2e/bYlTWI5DqbP/2YO8Z3hZ9u
	 XfRDe8f0sby7qou6uyDDE/sVLFH6EFyNllQNp7dTaVMv81YnhsrEOuYEELN4I3Sm/BB17
	 8yotV4Zb8le9muqwO6GjdtxwaD54AcJ7yyqlouGh04zCcT5IC1AyARChwJLkZm8HWM0qv
	 9BSHmk0uqINaSE4UlrQoYobLzRWQzoJBeR2hwsYAQ50grbRDe/LdIHkT2JKFSxIuldMA4
	 7RyAWBIyi/UM5sC074TiZoKPNVxfcQKI1xg1Jkuagbyw0yBHgExMZL+WYpjyYmWab4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919432;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rrN8wj+2pQtG1DX7ETXgBm23EQfzqZ3DqZVsNZPXv+s=;
	b=1erReKhKn/SAoN1lNY6fBie8k2zdkSeE+BiyIQZoMdde5G2UX4VjHoDauDz0vfhsJpYQ
	 GAqjUQbBMUvs5uPxHJLa23r3fajoEX9wZVXqAgQ7UZMa8YhgcVYIXAxnfPWPzMaISuhi4
	 uG2IHqATxHkp13x7zL8zVTCfGEe8U9nf1pt8uePrNnuqPofBiCii70Jt0SKp46K0HmFy9
	 +0fV8wgiAZ3tB/1xGn80DXten3a3M03SjjPDtN05HUmqyZEwCl/b3xM8mmQiqfugO4TrX
	 sJ/I0HalKPtyVCONwKS4tkglT0eEkCmAYHyYHmQbq7q2R5mM+ULBt47tXX/ytQ9KlxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arduino.cc;
	spf=pass smtp.mailfrom=arduino.cc;
	dkim=pass header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b="Pi0Bj7/R";
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD086606A32F
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 16:17:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD086606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arduino.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arduino.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=Pi0Bj7/R
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso1176515f8f.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 08:17:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=arduino.cc; s=google; t=1796919430; x=1797524230; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rrN8wj+2pQtG1DX7ETXgBm23EQfzqZ3DqZVsNZPXv+s=;
        b=Pi0Bj7/RhAlO3m+SVvvt0POMcfMCDVt5OrTDtchZ0ZlE7GHw/VF9ekfcGKy+bE05zM
         Sg9A7XHDk/2BHtQ7Q3HqTyPn3WZvi4+ZMZnCeGdWQ0/sb3Mk+Wux6fotFnO18QykgSFM
         xrlgtGqLYVm0SwpzToaViedSg9G6Pcu/yFgdg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919430; x=1797524230;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rrN8wj+2pQtG1DX7ETXgBm23EQfzqZ3DqZVsNZPXv+s=;
        b=aVfkCvhSviSjAti9MsUsbXo4hDyB9tno3dVXIUHDmjHTK+/6KOQXSeLbMdNw6qvsR8
         aVGCa5M4xVezSTctVWcQv52W4OMh6RVKW4TBh0mNlc0KSKayH3iovWugneqYJlDRq8uM
         nR8APh01CMB4DUxhmThNURwroSp6Nk+t0eH4QAXQVBcnjtUqmVewwVNYTU+t0mtsTpCF
         +Nq3tElVTM51SjxMnRwW+eN/mJsoY2iLKdGDKY/pSovE3nzpCvpW6MWrKM57eqA5dmnQ
         /ChA6B9P37ZS2msZe8Gz/u9CxdOgMWsB1fJr5IKa60hBC5kxQ0dvCtgsXpR+gAAbciYG
         PIoA==
X-Forwarded-Encrypted: i=1; AL+hErHD1coufRgxWv5oes4+3A/kPhTNbnjOlhMqm92O7MT4Qoi7xp6SRElLz1DdowuKVIxjMVjVvNhXyEyJWmhI@vger.kernel.org
X-Gm-Message-State: AB4q+uHphqyIABegFPWFcJplr82yoStOQZ0nEoau7aoLnfbvWizjk4gN
	zKXCpc3tZSkxks8xWctodfKCyqiMvdsmrebwpuCfxq0C8sMUo8761bdSjD1Yq3G1k78=
X-Gm-Gg: AZFdTZcL0OqoEQ5NicJWwmKiP2qGPuvbA3ugQ8o9T1Fi/ClrvJplVG5IfiwFryXLnEI
	r3lb9+k45iEobE+LD3OgFMFDBFNp6XcANn/APjns59nFStrgY3rexctsJqjZbMZxsTkEh+clUmT
	9i30wfHY1Ww7zQuut/u06x/bUg4tLjL8cv6BFrtoI7H3VW2hp7IZGH+tkxrVyNI77EKjT3fWBYY
	3dmKBQFs234Gol6hhGasss3e4bpHh7nJdqIXXbDxe35ap+vfHYwxO95w5OahmMREECoKXryBlYa
	dfQwoAQV7ktSce6FT0f6Fzhj5qHqd92GhOIZAS7+3Tf0WzTOW0FWu3p/bSGKnv62xDF6tcS41xC
	YrEAWcEJgCDmzqnWNSxe1HBJHSN1IBbdutsyJhJTzJJ62oUO4206AmIDSuLyiC20rDQsn9QoFw+
	sYI9pA9oyG7CvA88vChIgmvh2oLROMpWk2HXM8lgp5vh1pCZV0ruW8ziYL0+COmiYV9j6NnQaxv
	luwygSrg4ulhd1PGMsd7eFbIX6BsNLJIT8P6wRBwlPgVkac49WBhfT0UikQmA0gbfF8oy7FSuZr
	uIS+MREHdAHDEnHCmnRQDNp99zr8knSwri0xvgnSmZzQmcwe1ZQtLfOKHbiOZQ==
X-Received: by 2002:a05:6000:1848:b0:48f:d7cd:a5ac with SMTP id ffacd0b85a97d-4e03b2afd2amr13352013f8f.0.1796919429810;
        Thu, 10 Dec 2026 08:17:09 -0800 (PST)
Received: from riccardo-work (public.toolboxoffice.it. [213.215.163.27])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a338ef7sm14956785f8f.57.2026.12.10.08.17.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:17:09 -0800 (PST)
From: Riccardo Mereu <r.mereu.kernel@arduino.cc>
To: Srinivas Kandagatla <srini@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>
Cc: Riccardo Mereu <r.mereu@arduino.cc>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH] soc: qcom: apr: zero-initialize the response for packets without payload
Date: Thu, 10 Dec 2026 17:17:06 +0100
Message-ID: <20261210161708.642444-1-r.mereu.kernel@arduino.cc>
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

From: Riccardo Mereu <r.mereu@arduino.cc>

Since packets that are exactly as large as their header are accepted,
apr_do_rx_callback() and gpr_do_rx_callback() pass such packets to the
service callback with resp.payload never assigned: it is only set when
there is a payload. resp is on the stack, so the callback gets an
uninitialized pointer.

Zero-initialize resp, so the callbacks get a NULL payload for these
packets.

Fixes: 4fca1bf7c924 ("soc: qcom: apr: accept packets without payload")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-243398@kernel.org/
Signed-off-by: Riccardo Mereu <r.mereu@arduino.cc>
---
Sashiko pointed this out on v1 of "soc: qcom: apr: accept packets
without payload", but v1 was applied (4fca1bf7c924 in drivers-for-7.5)
before I sent a v2, so this is a follow-up on top of it.

 drivers/soc/qcom/apr.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/soc/qcom/apr.c b/drivers/soc/qcom/apr.c
index aba7321c61b6..81328ca0d42c 100644
--- a/drivers/soc/qcom/apr.c
+++ b/drivers/soc/qcom/apr.c
@@ -200,7 +200,7 @@ static int apr_do_rx_callback(struct packet_router *apr, struct apr_rx_buf *abuf
 	struct pkt_router_svc *svc;
 	struct apr_device *adev;
 	struct apr_driver *adrv = NULL;
-	struct apr_resp_pkt resp;
+	struct apr_resp_pkt resp = {};
 	struct apr_hdr *hdr;
 	unsigned long flags;
 	void *buf = abuf->buf;
@@ -271,7 +271,7 @@ static int gpr_do_rx_callback(struct packet_router *gpr, struct apr_rx_buf *abuf
 {
 	uint16_t hdr_size, ver;
 	struct pkt_router_svc *svc = NULL;
-	struct gpr_resp_pkt resp;
+	struct gpr_resp_pkt resp = {};
 	struct gpr_hdr *hdr;
 	unsigned long flags;
 	void *buf = abuf->buf;

base-commit: 103bd40a947d14ecf43e248d5538829fbccf7fbc
prerequisite-patch-id: 0000000000000000000000000000000000000000
-- 
2.56.1

