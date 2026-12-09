Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854069;
	b=D3yDk/8dYi51Sgyh75tkw6dt72eN/7PTK+ncRtheLteR1Pthi8jIDnww1CItFtOIwbnM
	 rrMkJQiyOGXdXwZK/pQn9gdt3VtDWFrHYH7vp4BBEO7raVni6dIyI6SmGt33p3/1q3CzL
	 l9RGCGKYZapXxoibeb+Rmydy3qWmhi8D3jTWR1Df/th3+IOGurttcjezQzbkLG5//leF1
	 PQcm4BWBwZSHpQL08COb0xMKmlA/4QPGBLlYESCC1xK0QijDidcyUGfsYO4RQ9YK7HnV7
	 H8KiaTTDTmyCJUb5hAGEDHtr8NG8MCL7FMAAP3LfCd9DKgqvfsuPzd5To2xO/kxR4Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854069;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=8Zf3pUjGFd8M4EZtALw7/LLIzt7WjXk8+H7FLmBFqEw=;
	b=OQZwlwVJJPbhbGWYJpMzsvyx1rBx+ryueXRczBxqi5J8J+EXzmZNFV2qsJIFVoQKL537
	 +cw3BMkeOujYw04xk9mdujWWkuK8q0mC4RKxkk/Fj3Ike5mNkoOn3lhJ5IJepEymYKSHg
	 oxhj4155bmxqcDhNtoty8yaiWlqBeZ+xJhC66IHaNSd5nElMDkmEo5Gm4tpzRyqD4OUQ4
	 6hnJsry2xS6USmRwMaGmtUxI67GmdvY3hkmTjYxyDEl9sbGjRHIeBPSFGCVwYE3CShO2P
	 aJpZUVt145mIQL0vP1alA1tu1ZL/6YWycWKecR2w0MvQeVtKhxSR4b2MRkycCSN6AJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TldNR6ja;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 917E0606A325
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 22:07:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 917E0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TldNR6ja
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c559cc3d4a9so168931366b.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 14:07:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796854067; x=1797458867; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8Zf3pUjGFd8M4EZtALw7/LLIzt7WjXk8+H7FLmBFqEw=;
        b=TldNR6jahq+3UYYHClPUxlbuAzs3R0rrWGRQ4oh+IkgI4eV2XWwWX9ozT99eCf5+2q
         HE9/A3NqqwmWS1iTV4znVAFfWPEBdZ3e4xzApgGOPObTHJPpnbJliCoscSkUy4Ux7jUo
         kWGeuvRyXougrbyL5ReSqxpwl3+z16bg8GBKZ6q3Rw+/FkFQ438oUtNeRFlI2adEysKR
         +mSCrjxuhHgEod38BxT1sgBr0sMjG7smfAXbqZoY9Fvx84fFrfWKDLs7qzHHTRNvh2IC
         IV4QHQYWXhUc1PqZUOiwGooK7Ljhp+0Q5sCU5zVRpWKf61KEaoCjN9wHXahGnENVjvD9
         oLPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796854067; x=1797458867;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8Zf3pUjGFd8M4EZtALw7/LLIzt7WjXk8+H7FLmBFqEw=;
        b=Jvkn9ZUICw7RmThgeDgcAKtXGPb4fRSPfRxHc/VjxkIHaPDd230RzNNDlUP80/V9yO
         mew23sTXhSx3Zb5SwiWEeCLkFB9dNlwrP0CRzOkd8+0HO7lYXXH59bew8rONavY9EDQo
         YP0X7MVL6gYcYJYK4nQRICAkRorD/2H+a+1RG+VpkKHGRQDzi56Dy9kxQNJdCsd9r6Wm
         vcR9XvdZwhru5DYEnXd+gtGzmt0hkNwez7gr2ZRSvhtb/f7qyPdWGjUMFJo+yeX8Om2r
         NoEp0PEAFvggeU2Df+xS81/pg2wT4vwgIy4YleMJxZllRNkqFcZnwFNeeHYkFSx71sLY
         wI1g==
X-Gm-Message-State: APuU4Z9eC8TpgKMSctVT+FG3g2KTj1RVeKx14gAyIcJyAYdCD6iBbg1F
	hNdy1HprVFmfo4JlHjdwrHciUHtpJIZGwg5gn7sOc4r+4KxRrMirvHtN
X-Gm-Gg: AZFdTZfVVx/viyj2y5Gl4DYtfmRZkXwA7Z8XhefE1aKsf/idgv8grxhYFg8Kd2BkIcC
	Ux3leQe9A9h/kpsdH9W8eKmerrUP/9tpNwikAnXPElZR1tOa3mikTRSQgTo+ivtdDW5aA9btLB+
	pLn0UtU0vSC5/R66d+5jOoBVzLDDDz/zDLvCTjbTCBFR6xv1mjUQFQYWh95dPNOjfmdv4O1pVRZ
	oXXW3jtK9dOzrmuQncSJApj105qf+dY+FeKeUS4eoysly/wzi2H1Bzo3bwlm5UxJkHsSRoAuYvQ
	wmWkrW+uboRbTQ8XzCJyJf2emTJzWAPrAKaP6Hbv/q5A2ZElBonmDQYzwpP8UnJOLPnTMdPICJL
	02y23mSBblxfRd8hSq+1htdgESTE4mxKDtp42sAt3GBps6rCiM3p1Y3FkvIuBdOK65B+JwgQjy3
	6lwWpQsfbWyR2fFK5HPB61pB9DkpYh7KxTpaHBoi2Qj5SNiYYap98BBQYbjQTIsRIEEeDry/aQu
	cHbQYDrsmd3t8UkoRWVD2PK09X7d0Xv1gqnvgFCdIJqsRPyH4+SWM93RVa79BCmagS+lGJquetc
	V1/iIAfF9396NS7mEI8xT666DAgcxn72NCGWQGInMxHO
X-Received: by 2002:a17:906:5415:b0:c46:8063:220c with SMTP id a640c23a62f3a-c5596065f01mr242216566b.11.1796854067027;
        Wed, 09 Dec 2026 14:07:47 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc7c13sm116321966b.20.2026.12.09.14.07.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:07:46 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Thu, 10 Dec 2026 00:07:38 +0200
Subject: [PATCH v3 3/7] soc: qcom: pd-mapper: Add CDSP domain to SC7180
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-sm7125-samsung-remoteprocs-v3-3-1362e367ffa3@gmail.com>
References: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
In-Reply-To: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, cros-qcom-dts-watchers@chromium.org, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 Erikas Bitovtas <erikas99876@gmail.com>, linux-remoteproc@vger.kernel.org, 
 Vitalii Skorkin <nikroksm@mail.ru>
X-Mailer: b4 0.15.2

From: Vitalii Skorkin <nikroksm@mail.ru>

Add CDSP protection domain for SC7180.

Signed-off-by: Vitalii Skorkin <nikroksm@mail.ru>
Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
 drivers/soc/qcom/qcom_pd_mapper.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/soc/qcom/qcom_pd_mapper.c b/drivers/soc/qcom/qcom_pd_mapper.c
index 4294a38ae201..7abf830423dc 100644
--- a/drivers/soc/qcom/qcom_pd_mapper.c
+++ b/drivers/soc/qcom/qcom_pd_mapper.c
@@ -486,6 +486,7 @@ static const struct qcom_pdm_domain_data *sc7180_domains[] = {
 	&adsp_audio_pd,
 	&adsp_root_pd_pdr,
 	&adsp_sensor_pd,
+	&cdsp_root_pd,
 	&mpss_root_pd_gps_pdr,
 	&mpss_wlan_pd,
 	NULL,

-- 
2.56.1

