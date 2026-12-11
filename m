Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007696;
	b=Ml8GUmCqKEOLAa/Um5+OFtFalqYa/SrYePMHctFH3hlUYhR1HgBDZeNDdgHG301bL6N2
	 ScVi73G0IBtx7HNZhQFPkpqmqd0WmgQtptGbhT7mepvk0DTlxVsGTSKBabRDUqP2kbzmU
	 i1V5Peq8lYZkQ1b+rTzZiYp6v/07HhgSRlgcv/2agKBemxbZb4uCrFNiNP67fi9ZFoh7I
	 xj264KdGVuxGuDiae+aZYTySmqy4roQdXXDdn7FzbNZc1ywRfmHVnC9bvOj3K4K2xB357
	 sXZd30S2LjMhcjNS5J1+frxZDg6KsiQnlOSvcLIGXVNuarqUY1nKMdc09FfHdPgXh5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007696;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=6sOimunsUyanhaE3IdMCKtfUz1LXmL/yDry/3GEYSBk=;
	b=oNR0HGsSjL4xCMZ62VPXCd0miF6omUXpcMmu9XlP4Sva/B3F+U8WOTynEXFZ+3BFmbJ/
	 PhyCwH/t4qJxmjiEiDuUQoZpslgwxmlwv95ikJ6PDJY6QfN4+ne2aeCcNHXaxeQYGQtpS
	 41mbpNDg6uu+lEQYVn1u2qhDpq6BGq+9bOz4pJr5br+LJ/vjAf6UelGXKwSoiEMAIavGZ
	 o11/fVTM2aDiz4T32KHliuugpEEIl49RbSdO307TiXvsmNXWV8+69JBL5GLMqZ5Bi5ZFD
	 XwjixSjuB4uTG3xONfOEk2soYUXdTOvhlmT1uOiVKlPTEWNhOp2sm+VrVi0xzRF9j6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JSSz1ESZ;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BC8C606A335
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 16:48:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BC8C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JSSz1ESZ
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so1482289a12.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 08:48:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007694; x=1797612494; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6sOimunsUyanhaE3IdMCKtfUz1LXmL/yDry/3GEYSBk=;
        b=JSSz1ESZgbopAHCZRWKL93KY65urSDgkOrjzhXjWV70erpfL8BC7SP4qyBdiYHjcfi
         2IjGMv6KH/7a89ggwMLO7EVbcm2Whoc3G2aNbQ6O8hlio2n1RsX8VDk6ehnr9VdI+Rxp
         qmzCXIFwGck+cz4AMjVTc4Znx9Gl3FlXhimy2izvWYVA6Llkf76Q8lif2uaxi+LeNCi7
         7fVuHivCUJbfRJv18sueWJN+tv/Oqb63S9FfZIwO4lpzHRayMkhIO7Vp0opIykfaYQX/
         Cbwe6w3soDSAm+v8q4U1YzL/uhCsnmqPdRDnJSxS9rDh4G0ncmVzFF3DRnCdMqMPOH5W
         ie0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007694; x=1797612494;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6sOimunsUyanhaE3IdMCKtfUz1LXmL/yDry/3GEYSBk=;
        b=pR+QTpk0rzkFV2gCe8Qpv41HTKVhUhE9ygSl718lvt07nIAShL1uKdGhu8uS8ksjLB
         BVUS0MVtTFf6J3NMRCMQHXv2f7yDAqyd+gundREN134YwFx2ARLpBbqT0s4aiYkxSjZk
         JFLEs2b3TgRv8cRJ4476ulWICFYLHYBJunqoMKtlbDZsfPCZtaGDS18uGphpVy+u93FT
         +hbbmLW2M7RIu+Q1SJWM8wLaVNvQenVIiriKHBsSL8LUHzCMRe/UJS1Z8g8RJs0q+4ns
         wKmMQeeAFdc601YK5bej1yL4nJ2V9198OTAGt/qXDof6FzGii8E6UyMEejhXBZo7lzac
         UqNA==
X-Gm-Message-State: AB4q+uEeIdZRw1Cx2mLkHHMxcb83HqmyvYqVwsUIadKocDwSacarfwNC
	NfOrRz5jLzgFojP8GxYHc9zHi2SiLN7AiLqVDRIaK895FDsy264vH/wi
X-Gm-Gg: AZFdTZfl+JoexXvAAzneqWkQ4F12r9dAciNp8kleN3ps7YdAvvYEua97FpL9+YIOWQR
	cFBEjge4c5puVtLeAiNaXLXNgX9+Isylt3A6fh61scl6RUs3NyG4O+foZcGEk4zDfNEKyGECzKZ
	P0K7gd1Ttx/RnZX703hpN5/m9Eg2Bk353l4/J1mT174bA7a7OB50JCnoELjhqLNXd4mhPRSzI7V
	y57o7wi5XML5x7zpAGa32OLKCg3EuWgGCFZSBfrBeod0wiafJjAwHcRty6aRDboeUUzEE1bQM7H
	PCKHvEfLfpzaZ8dJ/kVZtuP77UZ0mFs1XLzZtClDH7Y0z5rPk7KoDXvwkpiZCrFlqnMW4mrBcL+
	wH4+uQyi+skD6dgUptG5DjQu+KzAagdzpR9JA8XO1l2BMwR0ryEzyRpDyr7fLaqafcJZoLZGwBC
	wwIHupZur9un0EHF9aPRABmXMUuYTMZhuMoEL2ouZDk2ahoahv9RaBlvuB9OmVD0rSefndLNrHK
	OQrUCshx5Nw5RBPSpM9HCKMv74bFqceM70CSX/yE4okyKUOkXe9ffE4ZLuFxwrz8Nh8FumvFZ7d
	WYVeZz6rmEMbRp03ZfosIegkf/uEbYQJZrHGElnJ8i9D21MD/21uin0YKhNaGyAN
X-Received: by 2002:a05:6402:2808:b0:6bd:78a:2fdc with SMTP id 4fb4d7f45d1cf-6c168d61654mr2325922a12.5.1797007694550;
        Fri, 11 Dec 2026 08:48:14 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15deb5568sm864335a12.1.2026.12.11.08.48.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:48:13 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Fri, 11 Dec 2026 18:48:00 +0200
Subject: [PATCH v4 3/7] soc: qcom: pd-mapper: Add CDSP domain to SC7180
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
Message-Id: <20261211-sm7125-samsung-remoteprocs-v4-3-6373edc3cf60@gmail.com>
References: <20261211-sm7125-samsung-remoteprocs-v4-0-6373edc3cf60@gmail.com>
In-Reply-To: <20261211-sm7125-samsung-remoteprocs-v4-0-6373edc3cf60@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, cros-qcom-dts-watchers@chromium.org, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Stephen Boyd <swboyd@chromium.org>, 
 Nikita Travkin <nikita@trvn.ru>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 stable@vger.kernel.org, Erikas Bitovtas <erikas99876@gmail.com>, 
 linux-remoteproc@vger.kernel.org, Vitalii Skorkin <nikroks@mainlining.org>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.15.2

From: Vitalii Skorkin <nikroks@mainlining.org>

Add CDSP protection domain for SC7180.

Signed-off-by: Vitalii Skorkin <nikroks@mainlining.org>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
 drivers/soc/qcom/qcom_pd_mapper.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/soc/qcom/qcom_pd_mapper.c b/drivers/soc/qcom/qcom_pd_mapper.c
index 9e2e7c8cf943..bd050b02afa9 100644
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

