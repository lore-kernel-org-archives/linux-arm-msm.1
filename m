Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796160955;
	b=zpr9EZqOB24tlbSuubeu0l1yeXE27Cz0qt1c2f01QEFQzmeElL0OSmKsVCcDN5fcdzWL
	 eyUlCSSVBoVcEi0HN2hXr0YiEaFs8riiLVRth2M14SxPBdEi7hHMKOO/TAhnVlk3cgUP6
	 ZPOuJ2uL8ti48f/XI+rjmR6fV8CcrmhP4Mf/J8io9UenJkd2CR1F75YKMyDOE9K0NBIq1
	 xgLufzM5GsuOJE8cJtdvZ/efkNzUBS6UDe1tlqLJTHU796dLaMYufMn2mXvJ+2CTC+h6j
	 w3xteFf5s+5c8yt7fyXETBEwwy+Jc7YRZceG9Mh22odblBpp8vACxKLLfoBUQh0W2xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=m7M/WqKW6oYiq44SD3TxvTbAaRHA89XNU5m5apE8bq0=;
	b=LM7hL4njMi74oKFmJaSiLX0J54xB9pXHPYXXVhbJCy7Ey+UCMe5o6PG5GDWrxCq5KKe7
	 uCxrIV1IjsxfzLVTnhEfjZ8UbrLw+XAuTz3M/1b/9dq/MFawVLAU7e8EnMTg9YWjVyAmE
	 mkZQksSySwRlqcNm1sw/ZrKCk851zZzbzVNBxyecnSFnhAm/nH1zefdUrqnjIyAlfPkuE
	 pKcKlDTzQtxLCAEkq8vEygLP+Y/F/izRuw5XAWbaWcD2yo9FWniGVH+4NMfppejoW6kbJ
	 sgAGCNJCfuyi0OALx1DQmjU9L/d78s3aGHK9yVA2nY1FG3EYjk5DpYqSObdDaLT2F7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KojLhEk5;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3EFC606A68C
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 21:35:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3EFC606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KojLhEk5
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso88147285e9.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 13:35:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796160953; x=1796765753; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m7M/WqKW6oYiq44SD3TxvTbAaRHA89XNU5m5apE8bq0=;
        b=KojLhEk5+n4osQjTJiUepPg3kheT7KHo4j9t7I9bvC3YGVA0d7fJQPZmnWxoXMgVXV
         Y52bXEDNpH73biC+lCQrbMtubexeYcEOUxns/Ut3ywlDBf/DxTf/aY2wTEUt+vBb1bd5
         qQd9bU0l9ecv41peNd/be8nLwoIn1SSPhIF7NpXQstrT1gGxeaO4ZuQN6g5eESxk+xDl
         5RxwAcjYc1hbWZl/jePTlc0gGY15ivrFX56mi5XETNRopHgSoX/DNANwtOIL8R946BM8
         PmqM2Bzw4h+g1R0tIoAFCNRmUJ87idqtNfgZKQcWhAgIphwNPong0l1c8pMoyREYBS7K
         2jPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796160953; x=1796765753;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m7M/WqKW6oYiq44SD3TxvTbAaRHA89XNU5m5apE8bq0=;
        b=vqpA/c5mY1PPTZs2CJwucCFm05cNZgJBuow55hVbW/05HRaEwCKQ42o2SI5dhPu4kj
         97RAJqKksIjYDRYulQAeDRaRFEpSQczunmfL6r8fbpZZcvFD7/FjCUw05IG3XcZXPC4K
         s/IFnm2SkmM2UAooLLA98UqG/N3wSiFk7WmfvcveVEJ161cMQInMtbZoxo6Mx/wqNmwv
         mwSDQMHVIODvprlHpzNiS8LgOshRMF9qpVDvaU7SSh+FSlB1HRdDX9Pum1hkY8/ykGqG
         IQm2+Uls7IVnN+cxosxgTOzPTK1Y6bPgbxLSpStRrcomdTu2shKF+yR74jReHYmuCV6l
         Nscg==
X-Forwarded-Encrypted: i=1; AL+hErFpa8HNEg37mJbXS7Curlfd4HWoB65T4G1orjAviR9XrRuDWGtVZyVpitCa9DVzMByGoUvsZrDlVj49EEFz@vger.kernel.org
X-Gm-Message-State: APuU4Z9i0IDIzCtJzt6U/qCDoH0g8ca+GcKeVZTQQ0myILmBzZ1MTKOV
	qhcpjkPhCRfJYl2wffftFqF3+r7wviM1qw6+ITnMgWYG81Qhg/lTHaUN
X-Gm-Gg: AZFdTZcQPv2AWcGrkVx9yYJ0LEn8vc/imZwiC05kapjmGFAIUqbG2MyODDylPJTRf5l
	F5zqr0loPweUaQ+5EkYytDGw1pv5NNEHwf0iGeh8U6rv/XqEx6g5juB0gIKqKffbmjU6CrZsQaJ
	WkBcNYlgwX9QFW6CbVh7+gQFcgIbPioGVY4UJyLpHYSEuvlav5fviJyWIy6CoAkarLGDkha2cDi
	vvPP+FUVkHivD0Q+NgpYJOF8gy9k6P3ryWxEmRnuK0CLkKlK8+esM5zH1D16zcG5C0Qy+LDMjYw
	5KfEFGgLbDZ+H3G+pbJEBhdIfArnNO/fenIiqmq5LePbIH68q8wuOS5xb8qX7IBrOPPdBykXlF5
	LJMOpG/utCqiPH0Fsdw73eEHjrYuC4CKwjBYLxnMr/ksG6lEMeKp7iAfnaA7K9CiWiFr40V70AJ
	vCD1o/oJoaIIFGDE8jZ3Gqeq+S1XzqhQmOviAxLKXw7Q9nrI0EwDH0Jkd8kQKcCReZfx3PKXanD
	Q2zPq1jfl1wUKy5laj74UBKwZznMzxDop3vN8qFtOtjvqlC2/pnN4pBzXfWeAVRckoA82yggWUp
	2Ny4UmC0YOBx4qr594UyFs+oeGG8cWR9vFe8fZVmNfYmpUrltVTwu6Y7jWcRNG2PQJYUxeWqV19
	Z9fR9C2QZmulEHBFffgpxXxMxEMDVegDfW1uXvqedYTE+WEC0vPEjPGTNUM+Uv/Lftf6xhAh7Va
	hxCvwed8ZRH+DFR5sh8uPPtD7yCB23BLn4
X-Received: by 2002:a05:600c:4f0d:b0:4bb:5c97:f4b1 with SMTP id 5b1f17b1804b1-4bb8881941bmr826086155e9.24.1796160953322;
        Tue, 01 Dec 2026 13:35:53 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-83-214.zg3.cable.xnet.hr. [109.60.83.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1283651735e9.6.2026.12.01.13.35.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 13:35:52 -0800 (PST)
From: Robert Marko <robimarko@gmail.com>
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	ilia.lin@kernel.org,
	rafael@kernel.org,
	viresh.kumar@linaro.org,
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	angelogioacchino.delregno@somainline.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH 7/7] arm64: dts: qcom: ipq8074-hk10: include PMP8074 PMIC
Date: Tue,  1 Dec 2026 22:34:20 +0100
Message-ID: <20261201213534.343361-8-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201213534.343361-1-robimarko@gmail.com>
References: <20261201213534.343361-1-robimarko@gmail.com>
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

Include the PMP8074 companion PMIC description on HK10 boards. This
provides the S3 regulator referenced by the APSS CPRv4 controller and
allows the HK10-C1 and HK10-C2 device trees to compile.

Signed-off-by: Robert Marko <robimarko@gmail.com>
---
 arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi b/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi
index 5aa1ba130e97..5727a7263eb1 100644
--- a/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi
@@ -6,6 +6,7 @@
 
 #include "ipq8074.dtsi"
 #include "ipq8074-ess.dtsi"
+#include "pmp8074.dtsi"
 #include <dt-bindings/gpio/gpio.h>
 
 / {
-- 
2.56.1

