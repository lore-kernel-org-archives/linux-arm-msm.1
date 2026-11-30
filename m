Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046407;
	b=dZKpvuEp9aLqyKBIeUVmA6fON1E51t4adIQUE9BtOJUJiDCVkxz9nqW3qG0pLxnhuQJ1
	 HOiD57Jc4m0XsBmnsOcL8uSxFQH6QJUAY76PLo4q2wmkIIeJ7YUmOeagmiNGmBnnZtqyd
	 7awngk0scUNa06a2QnvETxleFPVk2rwhRFiNh0+Z9TvDaNRf2ETY6AVjuJ8FZk0Ksk5CT
	 kqozOPqN558GNZqnKER5D6/ybsD8iwl9RFCILm+29foX3kGqAM7Lnhz76qMEzRCTV28vi
	 91pEu92vwv0TuSQ3EtGmpRn2qRtIRBF6F0eY2I63hfjlF0E74Jrj+p+7I8gN4LjUzTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=Qj41oco+fV9s3p+rSbInvqyHiLCYdw0nt/lz84zuf3M=;
	b=TRJAdKwI5y1/q3au9ec+aVd4SaEVAZ5hd4YBN4VdO8xIQw9VZ3xG09rPw2CwbvYMjVa6
	 VO7zBTPfpbLpW6EGMJ0s8Eb8GO0vLBCSj5JszHfLhc13F+oLmKu3pZ1Ot6WAeZEL+7i0G
	 1Ts2g4qVbNO0UfYgcdxzRRvhgyO10Z+JoPSEH/5cwI3bhHxpq1d3+Qbkd/fIS5ZtrdY5E
	 ZHPWMpNRl/g5XzfqoL2zuHU0MmyKaRVDo2/IsLxo7YzTUnZFOWlxWIL4REamfu6mSfomu
	 poJnbbSL5yCrdFEUF5idn0S6Q0BbLOA8aCAVo0Z7ZqM1M5I7++VSQzfYqSFo+1XH/cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h+SfiUuM;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3417C606A32D
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 13:46:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3417C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h+SfiUuM
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so108131565e9.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 05:46:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046405; x=1796651205; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qj41oco+fV9s3p+rSbInvqyHiLCYdw0nt/lz84zuf3M=;
        b=h+SfiUuMZk8BbwUI2IWl9bsVvC9czHUgrjF7JOo/xI1ol4y0SHbSC/6kNggts4ejGB
         rj5E2xgj2FpvHrgkV3AYhW6cf7HsX2jsS2Qyrwz5MtPzlm0UOcIr1wWWJwt0NneP+JeM
         BRz6wiEG075+Cpehm4IMop+iFTKaVINDa+92z9b+RCGrLzRjkxHtlTcsojPHDrS0Kclf
         odn5/V9IE3UiraFfOrU9sjiM5LrFcd1mX9met3dpWLUHM1CWoehS99Q+tFvHi0AZxfSL
         pgnF19JleNzu4lrN5KmSK9fxlW0+hm8rjoIzg0GuNVj9wz3J95rcKNz+7tfDUJfZojW7
         AOkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046405; x=1796651205;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qj41oco+fV9s3p+rSbInvqyHiLCYdw0nt/lz84zuf3M=;
        b=dnVSUm0KPPDhit/Sa3jWU3Sq7ml2myXOnDNvhWMtoitspPvtahmYetjX51UVQrONjb
         KY066rfZP8uySVHc7MIVEgbqTNoKToWAPpbKTLVaczGUpGyMYlZUNEgqes2ly+yOr7vE
         U9jDLPufSl69r65XsEGEwBlyHuYVo8SfSHiRsZwptKFURZ3QNTJDUF9rxQJLfAI3vLKU
         7aWb4t3Ic4ot2UTO7F+jB2l77pPPxicCHaYiXWm4AmI+bHscMdScGNoT2oB51KO2Usp0
         8l/0oLwwO+ZLr3D8X4QICvjZWSLAxxUl0tl3O/5x+IkRep+5X4yLQp6A9+Ob5Lo1aG9Z
         8TMg==
X-Gm-Message-State: APuU4Z9r8Zd5weAWui5fiyD/nSWoXHkx0Tzr/SDyPMlQ0LkLwFJsY+Zq
	5KRm2CpzDmclnzr1QAbzDrMIhMfh6CRC5+VGlbci7qyyRjtXPbR+34r3
X-Gm-Gg: AZFdTZfGbld0Y30spaszSepzy7R65X7BWvpyUd9dxFURCpCO1h0Vj3deeTE4I6LvyPA
	1RWcQ7XKiNq9e5vpPfYK//DWwp2VxaZhfJ6rjGOdvL4wLlue7p/Bu5ZgNtBMqszNPe4mM+i76c6
	28vBEdmqC3v4oBH8cpJRXfLBVs3fhsYPNwV1qm6w8+Sz4Se+tTvosCYfcQDQ+oosFlWLEyMCpxh
	51cL5TSr8TnUDwB+MpfTNA2Oftn/HUqMNSWgvCxuh4znT3th9SmOCwjThh9lbJZHEeFRqJsVOfa
	oS4xUiy6lmCMLFG9Zn1/cL7ejSc/3eQKPatoTLTX+iT75Wlq2RFWfoeYWyCSh2sLqd3/7ExIIGz
	s4hE0BdQbVlyhNqqJOeuS2e8Nl43DNZQNdXbLQfrwjwb06mKFu+eyb8WQVSd28ji434VcQxMZhr
	E1p29nAMKPeojXY9Uww8MYPlAUlOv7ageK1+09iSUljXTeOkPue0I5kTSkgqtFLCndWXrY6i7rJ
	Qq4cAMJVMLNEtF8rH7DZIW511qacIRm7F5ikl2Int/S8140VGcfEu4iod7VhYeRS2kMUPuSOb/D
	ZtAOs2Kexh6Z6n6AWTgQ9+hG+Fuwu/Vf+rFMNQ==
X-Received: by 2002:a05:600c:46c4:b0:4bb:6a5a:7834 with SMTP id 5b1f17b1804b1-4bb888106damr690779085e9.20.1796046405488;
        Mon, 30 Nov 2026 05:46:45 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:44 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:19 +0000
Subject: [PATCH v4 05/12] dt-bindings: phy: qcom,sc8280xp-qmp-ufs-phy: Add
 Halliday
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
Message-Id: <20261130-halliday-dts-v4-5-8bd36ef89b74@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=1066;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=LnBBJKb9fDjzFgKcPxLWG+G1ECrWNheGC13yLk2PP7U=;
 b=c6tUuELqcxoOegptaENauhi8EkPTQw59VHmF2UXlGQ5nr8g3xZFJZd4li8Vxmq/VjhOAL66CR
 MdchfyHGduACh+Pa83YitVwInYpaLuYqAqAQef1ZD3OCkrA7GRsbgSh
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the QMP UFS PHY on the Qualcomm Halliday SoC, which is
compatible with the SM8450 one.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml
index 10435a0b5230..a42bba9b550d 100644
--- a/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml
@@ -28,6 +28,10 @@ properties:
           - enum:
               - qcom,qcs615-qmp-ufs-phy
           - const: qcom,sm6115-qmp-ufs-phy
+      - items:
+          - enum:
+              - qcom,halliday-qmp-ufs-phy
+          - const: qcom,sm8450-qmp-ufs-phy
       - items:
           - enum:
               - qcom,x1e80100-qmp-ufs-phy

-- 
2.55.0

