Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798133897;
	b=5RTjUbDVAYYczdrEyYGu4vz2Q++lLmTVDeRzyltsPoTWjCbFnqf2bpNYsVG0lcyCtHIr
	 fo396oTpy89eo026XjKLAumEgm6wVOkRe/o0iSq6xuKEKQWXx7cNlGEZAfVkN6w1YprqG
	 E26rVzFiO44rIzZ/4LfrNVc/+Dq7rxZ90CaEe8umEheEkeyGgkxN3v3upEScFXX2yLHeU
	 cY86PiKFtrH+0xupKy/cT+sVq7FN7muCuCTNeXi72Q8gJfDuJ9x66HJbaO69KxvvVNg7Y
	 psF+CHV3Iz/agP+ZMZGgSMfkHIyowgfOiFQHsw+5DHB4UkrY1KVayWkeDXHQaLOkHkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798133897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=s47TgodlgAoGhi27jgd2poUq5fKs9+yUV7yTbUVBZ9s=;
	b=MQTrRXm6XsaVF3A4yxS6CEPoQKOjuvGlFbFcCGAxc2wX7wsFsHePE41I9o11AGmrmOCK
	 WjljJ9zf7OdxCXYpQOJhHuAgLjnsow+Xc4FCTsGTfyvBr4umT7MNHNOmNc2+Gwn6Xm8fy
	 9NzWfwiuQ7GpUonEAuD5aAt/jM2cemkuci0snfvE3YRdfRwcZ36TrKKmTVsj+gj7JttTE
	 CtHpROMhZ1l0cg9nVYCMQ8Nr0B6r8wOq5g66d1ph/X5i3EKLvp5OH/vbcLJ5JF9J4KTI3
	 oJJZ+E3rKh1wjFe/d0iCPB0OiBZ57BZ5YB1qyD0lpzZT6YRxKFz+VpBYyD+F7RWRi0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YGVa2tCG;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06C47606A320
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 17:38:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06C47606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YGVa2tCG
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so2022902c88.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 09:38:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798133896; x=1798738696; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s47TgodlgAoGhi27jgd2poUq5fKs9+yUV7yTbUVBZ9s=;
        b=YGVa2tCG4Ni2lOwPI6rDXOUrvOdncAFAALAOtyNqixyHS+9yey2zKtF8QMbkpl8luU
         b3kpQ1Bl+Sijf+VckTz7a/MyxGNxUeOFo0iClrPll8kzVlto4gxeV8EG0u0BplhHKZIY
         op3DcKUBwyuAVkcEGdmjgGEYg5MGIU81/okDYR4L7YovdM84Xles5IeYyYe3Dj6dnOIi
         uHlX3brYwTEB/c1olk3QrPd+VP/96H4Ka2QXwr3I5xsXtI/glcnM4ats9udKJuZRK9+E
         zjul4Brhz84z7VhjXabPk+0g/VgWI+boWEGa5WLlJXo/LNOMV7+VBWpSmCmXqEh7sPTl
         IQfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798133896; x=1798738696;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s47TgodlgAoGhi27jgd2poUq5fKs9+yUV7yTbUVBZ9s=;
        b=Iu9/LvNShw6KmQyXHE9zFd06t46WoiRX5TqdqurbWDP10vXKb13AbRGd8lFNSg5e9C
         Q7Pzy8CXxWkk+eHPrfTE6j0f3Bi692VMQUSNzZwKQAKzO/T+yz1Da/aKqMCaxxrtbmnl
         UWtAbuFoUOmqfnS59racGUQmc+8mFnt7W6RGvJXmd2b6Y3etc6qJWwsBx6FUA6+nPY2k
         gkDA9A5SIeHCqr2HYDKaS5V76dR9XmP1wz9xSJmqamAg23EuaFyFC+sIw83ReXpU7wBt
         PtRHQsS4ir9gPAHn/nWF9tnw7rx7r5Y0U2VBX+A8cUG0tUgC3rzbE4ZFbW51QoCFcYVF
         WRfA==
X-Forwarded-Encrypted: i=1; AL+hErEbzfwghTZg8oMat03mXMLpVq7nNBqlYOkFWJAyGiKinf5luhFVxSRxyuVhdKMLQJFuT5bFqN6zNcvr/CpN@vger.kernel.org
X-Gm-Message-State: AB4q+uEOmc7uJDwB+O46US8nrgRapkNkIHMpyeqWp5yhf7Z3gPqD+z9p
	lTKA/KkfQQMMruXUJdJ4qLy6e2bBYoFSWUildmqUsqMRu2/pFOzq3krV
X-Gm-Gg: AZFdTZdbQorWlGb21RuAlv3z1BMlMW/LsAiH3dhZ5L0Dbdg6xq+BRMGBEsF+VcHuDkF
	lT7ENKMuA7e9kz8Rj3BA6sPTLLbU+84AmelBWWuxQoCfnhBRo0PClPgJIfHNv8pGBZ5jbpjLqIa
	DkGH66Y5sum9EyAPvo4OWxDkS2bVSdie26UFAFWc+CfrHUMpMVzQzr5G90tS/GRQeExWrn+kRGb
	2hrn06fyVzLBdRB1ksvpeQgc81gErzMGww6FRp1S5NnNJOYr7i5Dy3CsRHUxj+jKXy9yaizCqD0
	dtNlRnU8M06s5YSzldm0tf37yb99gmGgKCv+ZkV7m63aU+6q59ya2W/IC/YvCH23kBYB/cLPh1h
	IYxUhJADJBB8cMwQA6uvHN5ljTXySA4SMRNQOQNmTt605p2jGOXgisB8813Q9DBHnhyEqH+ShK/
	dSw6GBhZuUu85zm0biKvDhxp8akFL5YTP3DP/lFQDK5G/8rHpBQrR2jAi+Rt2AFhpNA2hsKUEX3
	3hahyuP5wPRNdcl2Mx0UBNMFBa5wwXm451GfUceU1lkrGuMmOVGt1f8hgGEZcN7DZeYZMu24TIx
	8itucnGcKGMS0aDiTp7ORZEfqJ5ULH9higEirZzshBYnzQ8ZlAfPLgo+WsE7
X-Received: by 2002:a05:7023:e4f:10b0:1c7:1da0:9928 with SMTP id a92af1059eb24-1c9b89494f1mr8356129c88.21.1798133896143;
        Thu, 24 Dec 2026 09:38:16 -0800 (PST)
Received: from [192.168.0.108] ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm49907083c88.12.2026.12.24.09.38.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 09:38:15 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Thu, 24 Dec 2026 14:37:56 -0300
Subject: [PATCH 1/4] dt-bindings: iommu: arm,smmu: Allow interconnects on
 non-Adreno SDM630 SMMUs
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
Message-Id: <20261224-sdm630-mmss-smmu-path-v1-1-59eb5f9fc6d7@gmail.com>
References: <20261224-sdm630-mmss-smmu-path-v1-0-59eb5f9fc6d7@gmail.com>
In-Reply-To: <20261224-sdm630-mmss-smmu-path-v1-0-59eb5f9fc6d7@gmail.com>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
 "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, 
 Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>, 
 Martin Botka <martin.botka@somainline.org>, 
 Alexey Minnekhanov <alexeymin@minlexx.ru>, iommu@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Fabricio Akio <fabricioakio@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798133881; l=1544;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=udpQj7HdhFOCCvNitOvoqoCcuUX2LmaFbvHTU6RoHfs=;
 b=iUtqWxLHc7zfU+O6/AkTkKdXHGx+UoIqqv9y4zTihqWl8aveeqd1SIE2Xm8U7G5V+KrdavO+/
 SQuiSd8MolgD3ctyIkqfLRWJen8Vz8JubIX5YnLZfneYqdhpHnyeFLG
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=

The MMSS SMMU of SDM630 and SDM660 sits behind the multimedia NoC and
needs that NoC's bus clock. The CPU reaches the SMMU's registers through
the same NoC.

Allow the interconnects property on SDM630's SMMUs, except on the Adreno
one, to describe that path.

Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
 .../devicetree/bindings/iommu/arm,smmu.yaml          | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
index e486d369c760..b964fe92af95 100644
--- a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
+++ b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
@@ -670,15 +670,21 @@ allOf:
         clocks: false
 
   - if:
-      allOf:
+      anyOf:
+        - allOf:
+            - properties:
+                compatible:
+                  contains:
+                    const: qcom,smmu-500
+            - properties:
+                compatible:
+                  contains:
+                    const: qcom,adreno-smmu
         - properties:
             compatible:
-              contains:
-                const: qcom,smmu-500
-        - properties:
-            compatible:
-              contains:
-                const: qcom,adreno-smmu
+              items:
+                - const: qcom,sdm630-smmu-v2
+                - const: qcom,smmu-v2
     then:
       properties:
         interconnects:

-- 
2.56.1

