Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046389;
	b=ofVDsBC/dCVHHwtzsx6kUy6zRVkw92w/AVC9kyREi/vFWzbYqmCuyAm+4+Y64M+CnyE2
	 fSUFfQHC/ROT90noDHvkhPra4DLjkSwJD4bAoaHj0HsMiOfcS9fSa7KAnq59S91IN0uJw
	 izkJZhkMM24qbPV2KPScHG+PUx2LKnf9Q7VI8jZxd6CmElVLHvW/wotzeuhxmQaC999I0
	 U9FzF8vgeeOHdkUYO0xfz4tLO+2ASntl9MrqAxO4PHQXXdkUXHL1Og8I94gzR5DbkZX+C
	 J7wzUymWhkLITHuQDyzxZA0XMsDhNj9G5HKgeoTodRHCZCQ9OmBxjdD7qs/KOT0BbZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=drwleRdoQE3pkKiq8NvL3TA0ZreOLUUT7TR68lPFDhc=;
	b=CpjKHYr/LBZkNQ8PUCcUu/h2cQP5Wq2sjL+NWFXboCERNANDdtM2ttXKY2Pg0YMO4ICp
	 /d4LPeqZizhglIQvkDxKHTRqJjj4lFpQVx5P+tkbJvSfYBRimZxuTEMl81V2bGlDU7aKd
	 YVAR/aqppHWgMtrCxaHuiMJiMKNd6hCJA6pHXcAvgs9Xr6oPKciXPB3Sqnu6kpigHR1DF
	 DLbGLNd37JhnsFKsJ6XO44ftWOfHqigful2JxumVuW3RhrwbpybWVzJYLAVf4mjBWq18A
	 CkxlaX5M8coBBIF/YLby9gDasHGvC/ybAQp1GTbGKsLiKUs2uzfAUpBvhQKBqi0/PEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QyYs7/zJ";
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33B56606A6A4
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 13:46:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33B56606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QyYs7/zJ
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so110971785e9.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 05:46:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046387; x=1796651187; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=drwleRdoQE3pkKiq8NvL3TA0ZreOLUUT7TR68lPFDhc=;
        b=QyYs7/zJHMyLQMp+LKAWIUiqwqm7YpQ3szrCbqcWdUeM3yMhQtrUQdGTIq1ys/QXlv
         xD5Wf41LHexgOtzDS0ty870ih8FRUFMGqmElqdXgRzhUq0TzCqo37UWPtLsnSTINibFz
         q4jbTEKqHXM6tPKN3Pm+M4Kg/yUTPwYnhdi6o1QzxL42SYMrJDAddYoyPJWbfgW2+yDX
         G4yREFcd0UruEPBX3T5gdDKijDbigNEYjW0LUDUfzaScJ6ZBEbREQfJ8GYEi/3MpICvb
         eJNlkgpdKrMEgcGHBMyhvxGnx0pFc6uv+F9jX55S3zraCX+lnU9pdvRPOkDpo9CETKsz
         DHJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046387; x=1796651187;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=drwleRdoQE3pkKiq8NvL3TA0ZreOLUUT7TR68lPFDhc=;
        b=nplxzxjUcoCicJoIQjLTBXMirXTFnsYUlM6zEpod6iGIu3mrSGLy59GAA3bHWUMZgF
         CSuMYnX3aBmTk22ftjzT9PJgM0UVzFBwkeuD6B982QIELyJqPcpXBjR7WIE8b4ep1cuY
         n/tb9tLVA0agx8SNeTLWi903aZsrVQezpSnP/uBOd1MA7U34HcvP4A4CzN76dnNukRkC
         cBAPt906Tz18o2OiRMhUCrrBbQzrJF0cFZRqfUZi5A/+aYMZlM20w0Zo3Hpx9NRKDBW8
         0kZdPhRthHn2pe86pam5zS4Y2YZmirqONqVBDLcjK5tBOIFq3dujC+QQRVC9OQsjUZTo
         /g8A==
X-Gm-Message-State: APuU4Z/8hw23AYDIN814F+/OJrgjd3UzsPqvybUki5OUpk1IWavg+FkD
	AnrczjhVswcebhpKIAR8UY1k2GUviIUXADt250LQKTwuok2kv+ZXcXu2
X-Gm-Gg: AZFdTZeCvs8yBRMPX9Eb//5iQiHu6ZVVNHvM0/hPsoN01V8pg9h69EDp/4UxV5bMOxy
	oYWelGHFE1M85sSA++fiLa2dRtgNmuKiCrsVOZKiTho+3FCBO/i+K5BPG7eAWdoA3s491971KnD
	f5ANQlHRKk3b5825bFwkwIVhPuqz9cKWl0BcnWk1wFODpmk5fxsu4kcYNXvVc0k8rvxL7RkoChJ
	10D+cEfpHroCTwKGBhyiNd0MmcrKrBTl90YA8WO+mzPjR7z5sPVzFXJg7QrlgEKVpq80mGj0FIE
	6/cUYZiKWDjAsclbYGUWToyOCZzKwyMYYRRER5DatcjriRp4mAkCop7VlNOwETjx6MI434v45On
	KAsNLvcUET1zS/tTnprkwm/ww3ZCPxEY1C6YaEvP2QlWkPrZPM20wXTraFl5phZS6i5V1YHkSzy
	HnbqbQMNxoG5ABzqKvKzCMwCGPr+EOBRa8T3reYhY5z1Y/U2Z3wn2v++GN0j55IRQPJmSgJEvy/
	XTOx6UaTsfNRN2v/icTZeLnA7BQGvi4bsRSuhOfySby6gH0nj6WZifQAn6DIKF04e0lp0RPYLku
	UimyhF62bc+juBufS7RLb4N/4JCN3cMFDeCJxA==
X-Received: by 2002:a05:600c:46cc:b0:4bb:6f41:399f with SMTP id 5b1f17b1804b1-4bb888236a3mr695890895e9.24.1796046387490;
        Mon, 30 Nov 2026 05:46:27 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:27 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:15 +0000
Subject: [PATCH v4 01/12] dt-bindings: interrupt-controller: qcom,pdc:
 Document Halliday PDC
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
Message-Id: <20261130-halliday-dts-v4-1-8bd36ef89b74@gmail.com>
References: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
In-Reply-To: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
 Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Georgi Djakov <djakov@kernel.org>, 
 Sibi Sankar <sibi.sankar@oss.qualcomm.com>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-scsi@vger.kernel.org, 
 linux-crypto@vger.kernel.org, linux-pm@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=910;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=TIEe9N/cyAzKgpuoZBtDZhrBfZnBIMsVZBId/jMf7sU=;
 b=rEZ5A5Jk5Y9C0QCucITkftTgHHuBiyDror+kWFc+JuROQgIjqiU2Tg8C1IW9iSHBqIcPc5aWs
 qJBrw/KbYMgAMRWpV7z1bXEpS+hLB9XOboXJ2MSae4WOU45Mb7gbYiG
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the Power Domain Controller on the Qualcomm Halliday SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml b/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
index 8401d3b48e0f..cf20041e86c8 100644
--- a/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
+++ b/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
@@ -28,6 +28,7 @@ properties:
       - enum:
           - qcom,eliza-pdc
           - qcom,glymur-pdc
+          - qcom,halliday-pdc
           - qcom,hawi-pdc
           - qcom,kaanapali-pdc
           - qcom,kuno-pdc

-- 
2.55.0

