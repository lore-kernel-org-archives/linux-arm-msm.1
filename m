Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912488;
	b=Pkg8XmJY+UlqelxN/eyKi/+QKKZU1EhNrC1i/g+3GwZaHlCStYK8MiwE6iEC38vTS9es
	 00d6Xty+GGgeLsFbFDZJIzevo2WAwjubyEibGZuE3mMduUciKgcQOaH21Xpa0vUnSa1mE
	 qL5DUDxYO/JX+zEU/SK59fCeME/1toLbfdF8fHHCX7YPqCpMxUDYxtaaDEsc5Jh2I4dHb
	 patvrMLs9iLragvCpybT3dswkkcA2+Ec6/M+SS6K6iepdGvq/x6mKRZDvUzSFhPK/kmAK
	 +sXqRGjm8ChgDhkyXH+WSi9JWewOqXcEJnaCfLjmFteYgrVIZDjInoUf9qGgYPFOq+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=B5MPFshmyNNb5frNlAfFeB/EX4s6XS4WaRNPpkFmhEc=;
	b=xvypSEnArapQIrHZQJWVc0ECa/39i1gdFsp8lzd47858hCZfFRaBq7oBgQw55x416xM5
	 mIRPPbwHCFVTmqSE45qKOvYsUZiKcvGSFoJGi7r4ax5z33L7Y1G/YuHykARIE8t5vuINo
	 2CMz0Vx6Y0UmNDRVoK9K2JOj0wM3BnZZR80xwYUGTp4/G3Cu9u6fkb0dvpJBUxAYPQYyf
	 xGWj4ywM/56A48JE3T8lyVz3l4KK9kHTdnGaGLMRrTsZYmQSxVSYQ2kOaUXy2KccggDXN
	 N3bmdb8mpqC862inTAKruCq5qnGjWv6GpQbZCXjK7WyzgA5i912R76Pjwq9Wh90nBkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CT3F78KU;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5491606A33C
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 14:21:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5491606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CT3F78KU
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so18207715e9.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 06:21:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912486; x=1797517286; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B5MPFshmyNNb5frNlAfFeB/EX4s6XS4WaRNPpkFmhEc=;
        b=CT3F78KUN7w54BC1FkFOL9rNrRflEsce3f1t6ZkkNkLdUM60MEpm5+0YNMSt4rxqX/
         CDVW5QxysHhdHf4YVAIO3382u7LxzrUO04TU7UQ2D7VBg7CvQUVpExYwyFzlOqom9Wdl
         /hWws1z8+xuK4wMJ/UdgPMM1Y03SK6FWW62ARf7XzOxzuvdHGkPB6KL0NrVe3uq8QJV+
         2oZ8R9p+ziRhDGcHHMrUubbbfnktoJDLxPzHL3QKJ72uvNc/+Mz4D92q3hB3ZaqzEJeA
         0d+kxLZJOSS4WXGE1WCOC2Gr7/Mv4epaLXhr3ile8xSUaQQ61aeJbeCgGnXy6MHfR+RZ
         u5eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912486; x=1797517286;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B5MPFshmyNNb5frNlAfFeB/EX4s6XS4WaRNPpkFmhEc=;
        b=EjuCkTCOzxUYd3QMhrshOb/Avgn9hu8moDdxHcrLKyOI2BK57wdorlnBCcIJdB5WRZ
         SAekd3nAshFsyMxx5UlccBtfdJP/xYGIKQvUWWK+NLr6Gu9cQkborTQOOF66Ki9w7EBw
         E01YA2zjqcPC96yQDd8i/bCNR2KQejSG6dLB2hao4Ynn7rGnC5OHRjddg3Zi97rceJZF
         wfjdyozp7Lp57DUh9k7eagdsKhryV/VKzh9xvR9OKQTVcBalbB6NPcer2YIBGOheUbmq
         ZtiDmCCnF9GUY9MsobQ0zImEih6mxayzMNG40jsNQtoMDFNGsoPizkCS0wZXNgfiEVv/
         b/UA==
X-Gm-Message-State: APuU4Z+MA+gvo5l2MXzLfYKIvEB0yvK9XnJIAzaCgYQDYuc+OV1GcWoD
	nTULHHx+LRoaO11yyUwr5PtbAwqYnfZOp8o64bvXtm9ADBOPdmWbVnzA
X-Gm-Gg: AZFdTZcdNvp4ZPTehKIRPWux+najyGKqaVSAeeI8se+nKTii8zd1jRYMnUamRKQVXHV
	Qp+ZUP4OejGCUzjTcXXLQMy8VPb10m9dftlR5r9PqM0bDkjhGn9Comp6UrTlK0cb87QYnj5Jpqm
	E9NiWCQQJVs46hdKVbUA7zuUqLYTTQ6gt4CsmQUBCvvOJQQ3kx+Sdly61EI9NZQdawPr6ce/PzZ
	PG/XrfMoWV6Mu4ulUFnJgtTS+dcKkE2eJBDLKf3TXyyLs44VNT68NQkIkj8L6f6qOstdE/x5fxN
	9nnzCWTn9658sewxd/w78BHfIlr9p3W7VzK1FHCVVEzjxAV6YD8g8DpWtO4fmHABClyIykvz0Bl
	UqqYru1LXKdAtFvUZGrYYmTzoScNfx2G7SMcVuX2+OGZvio15mrtLJB3A7wkbc4KY/I1KsBs9Nj
	lqSO6bi/tKeuhSim5ouwnGJbxmhXC/21LL6Vu2d8KUTSU3uIvZVbZ8fXr/dqWTj9q7/v3/c/Ywx
	6uMg22YEe/StkFH6nRsx5AbcUEg9SMx33RzNYGqrxe/B8oEW4EfVdv2VGzygKSd9Us14/DtaAXw
	HYY0lPZczBjjQx6STq7Outqy5h9lawrYuQw+VlGzKkrBOAINAEWZfuosntqeY6N7OPcn43N07Ey
	N
X-Received: by 2002:a05:600c:3e14:b0:4b6:5dac:b61e with SMTP id 5b1f17b1804b1-4bc0ed34192mr105093825e9.32.1796912486172;
        Thu, 10 Dec 2026 06:21:26 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:25 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Thu, 10 Dec 2026 14:20:43 +0000
Subject: [PATCH v5 03/10] dt-bindings: usb: qcom,snps-dwc3: Add Halliday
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
Message-Id: <20261210-halliday-dts-v5-3-43cdd5b695dd@gmail.com>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
In-Reply-To: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-crypto@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=1362;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=T6Bx+QgCplBIk44s1jvyUqq7jPtQUkU1NFN4lnle33E=;
 b=O1gySPIwtLowUedpMEFlN/aH6fNi3Ep9NiN3pyQC847Hdb5s/0i79f3A+vAMrS48nZIf50QtX
 D/TPyVjuUQ2C9PoFYD8K98j4zJ9BOaedvF9nhGpbDPZGFIw8qjycwaE
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the DWC3 USB controller on the Qualcomm Halliday SoC.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml b/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
index dcc60562c585..1aa7a35ee226 100644
--- a/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
+++ b/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
@@ -27,6 +27,7 @@ properties:
           - qcom,eliza-dwc3
           - qcom,glymur-dwc3
           - qcom,glymur-dwc3-mp
+          - qcom,halliday-dwc3
           - qcom,hawi-dwc3
           - qcom,ipq4019-dwc3
           - qcom,ipq5018-dwc3
@@ -210,6 +211,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - qcom,halliday-dwc3
               - qcom,hawi-dwc3
               - qcom,ipq5210-dwc3
               - qcom,ipq5424-dwc3
@@ -573,6 +575,7 @@ allOf:
           contains:
             enum:
               - qcom,eliza-dwc3
+              - qcom,halliday-dwc3
               - qcom,hawi-dwc3
               - qcom,ipq4019-dwc3
               - qcom,ipq8064-dwc3

-- 
2.56.1

