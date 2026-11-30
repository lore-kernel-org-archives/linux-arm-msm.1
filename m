Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046416;
	b=WU3V2m/ERo8kmtYODqm0DkL/jGBczEZ3zqOQi1N0rbO9BBtOo+KHp6/iFGU0zJdqkDtb
	 6yVn9jrghN2/E1CPnalJzZDZidPVt4yYdK0QksGyvRGfkFTppkkHfmhV+Cj0Gu/ABcOC9
	 F689EK9uGiSC3CKldCfKSCwNVIx/NfIjg6VzuTopKYfP7BtZTny5/o7y2+TWtTyMlQufm
	 wJu4oHhlXmvIcoJo1rBGglB7lIA335w5QhiS64KJcen7EPmp8DJKkud6CLLCcmLyNa7ar
	 CdnmIhD7nR1h72Mg/D4MxzyzKAzOtcSxmNlCoR3cL+B9UqBQKyPULZKIDWCLh2CAl8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=W2b0VXMdCxwEqSCTP3OlO/X4AxL36r2Zoj510JVt9mk=;
	b=FqbW5ysZiClYCHtU6hQheQjxBNTvJfM2jDPmSeB2hNgeTu7EoO7bphqoME5KS65NA0JP
	 9sCojgmHWINxWm8JhwX98by7Fv23Kw6u1GKTm8ebIhNHT46kbnudhQvAjqBaHtZ3AHsK/
	 fSZwFgAQXnWT0s8yYbttNYttSFHSoABw0ButCgHPzILcB+induZOqQOnwDPsdOmUxlmWW
	 xKtGgTLpgsLHDIsrteOTEAgBpCM/mgtI6VbMa0zR0MXv/AzO1es8glbMuandLAPN6l/lq
	 g/okuTZhDMUcspkQmY6cWWSSUjLItDa+5XfbjmR63Fx1jguxcfaJ8Y5+WLW067U05gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B99HA7on;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0C65606A68F
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 13:46:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0C65606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B99HA7on
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so100039715e9.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 05:46:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046414; x=1796651214; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W2b0VXMdCxwEqSCTP3OlO/X4AxL36r2Zoj510JVt9mk=;
        b=B99HA7oni8QsQQCAHaRfz2k1eKq7wQ65b3m3ErEQgjSklqDRw549cAHPJKQFouJKoy
         HquU/LBUHMq0jh8mgDPsn9201UirHo6GMYOshRjJisrT+sJzNSNJ3ibG1fYwD3WiKqad
         etZQ+vUM4CsoLtJTO4+nAKsrhN80LeQTrCxgF2u6Nm7+36jxPDO2i5Q86EtwXoMrEpOo
         7T/feH8PPaqNQDkarSNgJsMGV2P5WU5ouWfg2wZ5lVADY83xzshcncp5LHvS1mTqx/q5
         zkaR6kfiLRhdvoye/oMbXYTrQlocZdgD5+cQCW31NsB2639hbwFh8C73PVIYxVzq/b87
         pXwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046414; x=1796651214;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W2b0VXMdCxwEqSCTP3OlO/X4AxL36r2Zoj510JVt9mk=;
        b=m0uVfVVMIdTAFXSdHgpQ3qGUYR1d3MFx8bGFRvKsZrYZTMJ/YNH2K/e2DoG//oH6oZ
         BEZGwp9ERCMsaohqUxpJ+vmVIIek6labkm3YZmJNnBprbqoTB0izxdd2LPHh2ZI9O5Sp
         lmZnENqhAH6DWmcYcm28oca9uPk2mFl13+Yh8HstVXZ8Y3cuh7U5bHX39AFM8A594EOf
         +0n+rXDUSItOv+9PKsAeoF3wWUcoRnqO7DV7DAxEjW9FblUKz9aAeObX99REXLa+ftQY
         y8Wrtjg6WgV6STpKQ0bvO7pKoaPNzgT3+3lKz3aTvE+Ml99yOZl2niSVT7NSG5buNeNJ
         ea2Q==
X-Gm-Message-State: APuU4Z+cHDmrRU/X1++qtfbKc8MJpK9CY2hvOlXWGrnArZv3Dhj7DYax
	x0TZMLG9mKVYK13/7GC+x+HyID+vFbVtFOHlJ/G/K+cnK2HldvE0tySy
X-Gm-Gg: AZFdTZfVp703fB9eRIWv/lmqXD29udylqqOa6HAlr3vkAlnq1sdlvbySRU7IsiT5K5f
	+S0m+B5NRMxvlc0/ZNhzzWkVQ5lWvr9yVwm22WbUeSLKwY8kwMMAzY2UMr3Gy6XGbbxaXoWMdMA
	Ma3XNTfpmQgseEZOAVD+NUKNak0FPGVQqb7B+bsa1XDsEF2Tf2v75UCy8cFnamOt8P8LQ+ydvzr
	BWSNvxPJzyTGtq8N5L8W+dbb6yKmjr6K7xaeLDv8OKxoN18tn9DIyBh47kKtPPNA32Km+DU6PhH
	Ia/F+1OaNGlVNSsv8sE7VG8PsqWGgxjkjE3IUsHgQbTQTLks94OHz+RUkwyVUZ+sBWZe5VT3y4S
	fQQrzKPEKLWpCtQkgcowdURgaEjMiWX/SShi9KwZRfArD4gIlXb04IFm37FIhSGqkCct8AZx4Pv
	majsgpR/vSh37izc2+1sS/1KnZiuEd595RO3fpSi38oxewTr0cosZXvqSmk2fltn3IVCbcWrDX5
	0T0QwQOOXcGawO5avTx5oe5AK/IcEWi7g+obiNbFfeghvbP/usXrN/Ro0EcVVHOV2G1U6ReQQjr
	DSR3KaU2q+AlY0sXAqkk/CqV2erDg5zL0jxCpA==
X-Received: by 2002:a05:600c:5307:b0:4a3:d327:6ed with SMTP id 5b1f17b1804b1-4bb888283d8mr663214195e9.17.1796046413941;
        Mon, 30 Nov 2026 05:46:53 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:53 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:21 +0000
Subject: [PATCH v4 07/12] dt-bindings: thermal: qcom-tsens: Document the
 Halliday Temperature Sensor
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
Message-Id: <20261130-halliday-dts-v4-7-8bd36ef89b74@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=899;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=Gu7LEPVBsHDlbEA7f0+bCh3HrNIpvCrq8874bMnEMyI=;
 b=KHWlSSlCHYYvm/7uf8Bq/Nh/1D5YUFY43SxiQHTrM+CZgBBEUvzUwnubOIjTPObo85vx3isl9
 phOXfwAqWyMAEGR1hXncNc45Vg6o/MmledZvyzTaKh9dJ+d/juXhCIu
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the Temperature Sensor (TSENS) on the Qualcomm Halliday SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/thermal/qcom-tsens.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml b/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
index c78074fbcecf..3b440f395fe8 100644
--- a/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
+++ b/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
@@ -57,6 +57,7 @@ properties:
           - enum:
               - qcom,eliza-tsens
               - qcom,glymur-tsens
+              - qcom,halliday-tsens
               - qcom,hawi-tsens
               - qcom,kaanapali-tsens
               - qcom,maili-tsens

-- 
2.55.0

