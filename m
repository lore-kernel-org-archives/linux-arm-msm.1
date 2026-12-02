Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205611;
	b=LPmivXimaLOejzkmdrcVba0tRV5Czm4tsirNUcQ3Teo/9A8ImwCDmKyV9Bn1x9wplpFP
	 9I83rPip0lSM6+u24xF20Dp3NFueK8blh36kNlBD+u81PeCEFfgDMBF67L5UHIfmae25h
	 aSRjsQf13HA3LOPMeFkm35toYa6b2ONdGfrYoLLEA2szXivh4xm+Huqg1gPXEH3EI0CFX
	 uvyx33/YHFGCnag9mZsPkJh4wcvpED2QYxVbi4DPNLyKOQjob8YYcFVvZI1KiTtkuBLBB
	 +CIWMOeT+bAtAudWbb+VUceboBgo9IanztVmr0MMBNxDg1+8Ae6VxIO8taLVmJiFoPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205611;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=kLsJkTQKs6WjpEV2Loo8YxyRNoAILI/60o07uVeHZ28=;
	b=GRmwF9bT7O18q6tIxop56ta33fpi/6K8017QGmYIwIQKiyCCPw8PBOIZkb5xGZJCqdWf
	 jZ/ck2MMYwsgyAHnIZ/31LOAp8wS0sZ5Nc+3YgsIi+14IA8zeWZ3Jeo9xirNfspIXwd28
	 j2Mu7AgTe4B7hTU5i28N5sTpkCJuKdkJT3NwZ0gpm2DMck/sFce4qubUF7PPRn+Lqlkuw
	 yrWU5UCRdF2EVGxJVoaABiRASUb0SMyih/VDtVNg7yMnxKDKfzK3W6g57JNVeOFDq83lP
	 Y51DFELh9RVMeCjI2b6M/yj4kX95rrq57P1lRderGgAf+RIG6jy/95SKKHPiwcZCz+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i5BQUtC3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MtzcTMNN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B579C606A680
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 10:00:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B579C606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i5BQUtC3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MtzcTMNN
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pBGa3684826
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 10:00:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kLsJkTQKs6WjpEV2Loo8YxyRNoAILI/60o07uVeHZ28=; b=i5BQUtC3bqlHPcMR
	nj9HwO1Y55AyXhZcotXdAgGDwyOpYkvkSksxZIn/eS0M+cXQE+k74n3iq0feAiOM
	hFa50VVBh4LQPzetqzLi2KVVvxk5ZR7bRdsxGpMSlEGVQMjXej1UnQsqtTnsMTEq
	odYHY6T/AvvOtSgR23NfclwufIzGrbaAmI2vSGr5CbxcnoHixQC/s8xPSgaRcF3S
	NyiyPG/Ke6HS+zgVm2ydmwdwJQISSsXL1XUzDL4VNt5wnpbfFYzAXhZ7gy5Og+uh
	RoxMztT/LkJYU0fiRV5l5RHGzq6W69oGBDqgkFF46VJGLYlLexYpxC7AMQ74tPHt
	+b7Uvg==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k1b02c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 10:00:09 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-920f97bcad4so44905336d6.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 02:00:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205609; x=1796810409; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kLsJkTQKs6WjpEV2Loo8YxyRNoAILI/60o07uVeHZ28=;
        b=MtzcTMNNrTgvZcAQ73rG4C331CGKKJ6Vic+gDAoGPY+d+HCZw9Az3bHGAfgoBWqOF0
         05q/Toz0YIlCgc6EYuca7ff9/WUh/f9mGI9lUfuZfWPc++wkAIufuXNmMcXEhe6C8JvN
         hyLdJFUf4aWLLSAV2rdcT9/eZbhRUuPEPC7IiK4X8YDeDWGZluhXahhtD4n+2aeULpll
         DIceEvm2vyEXCye9e7RbILG9xh5u///S+ky2f5vUwd9lhin8w0mvBH2LNEOGN+DqGpjG
         mHxX9JLqWVvrai29LCVlvetLVHntwvHF/J9A/eAK1YRkfPmfyno6kNtyZgexlFTnUI8Z
         1njQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205609; x=1796810409;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kLsJkTQKs6WjpEV2Loo8YxyRNoAILI/60o07uVeHZ28=;
        b=MXtlb92SDUJbZUyPDroK2hz2zDCCtbdTvcj0jNVFV8LxsqAW8c7B6dWZiNkAwaYhE7
         0qlAU7Ytkym0C30UAu89hXh9OjnSbepDBmZahs0yNJ0TWMdXEowqOnsmpiFcWyyQbM7g
         z4nrBeLqfC+dJT++M/qHvekeSLASOdCinB06vI/NuxsyjJktERRU2xs9UxCGP4FqQUya
         7B2mLR41GP3eTgIKY2ZH9KlLW/+3uauNSshHW4x4/YFjo5mEkaUEPTQIQ08Ry1dVRDuo
         j7pxy1TOzksRfokcZNN/MsSC/e3DhdsWgYRJ4oDwL2USoiVj3lC7ulOEFhlL4dHFENiC
         REgw==
X-Forwarded-Encrypted: i=1; AL+hErGaOZyITr8wSXPzCq/uT8nhL1zFP0tNpOYeiHJymz+AQRTH0yBGgquN7HJNCJAEbZ59E/XUJKACdJ+V/xZ3@vger.kernel.org
X-Gm-Message-State: APuU4Z/m6Wh09FuU8Ataf5mTS07U7+l5F5YMcAhWTUTLriloKGU/faAG
	YbUE/o1WePuoG5dweVtklghd6OKQ07BFpVezJEw6Oz5bIEqkuRqZg9gX5guJJMBJVhkFk8gHM8S
	C+Vmjgx/H7geRKA2ikNcfkYhh7Vf7hRV1dYp/ZV+rBiToD9PL2A06j0SYT/xBmkiTieax
X-Gm-Gg: AZFdTZe8c5/KrYGgL1+Hhmas+izlxYhME+gpE91SV0rVAxtB6LNvZFdxngbRlZs6uXp
	Lrkpcr7moOdgNNZrFvv2uZxQHkf3CkdwrnAhi2AdBC3OUzs2NNjS8yEJ7dr6pkYnLaDd3s+YfGa
	SiksxALi9FZzYI5P3ibBB14PjIWGuN0lwpbhTHyPV7aWojqeqRBj8QpR2oK7UrDU+0AwL+3UHck
	LoqbKctbD7508zGoDJHNp9HB2NwFEUAz2tlr4rglSKH/LFqLdW/i32j0+j1bo8V1w0uybjaJvDF
	vu1vUraZcuK1qOpBdMQgOHrAoHpD2F69NAVWq88CMghWTaeeFBviyIxeY9y0FIMAIY2pLFlUrc9
	m3KwgIOEpM4FHctwovOD9ML7NXhhEc5cU1TAGcoHblUJXDqA4VQcHSC9AU/wQyDB9GWCnuVFEtZ
	fHY+vJ/zYFmRalTG5s1h1T1xTfsCwnuKCWxR7yiG7fbA==
X-Received: by 2002:ad4:5767:0:b0:921:230a:b0cc with SMTP id 6a1803df08f44-92134b73f8emr724558856d6.44.1796205608641;
        Wed, 02 Dec 2026 02:00:08 -0800 (PST)
X-Received: by 2002:ad4:5767:0:b0:921:230a:b0cc with SMTP id 6a1803df08f44-92134b73f8emr724558036d6.44.1796205608090;
        Wed, 02 Dec 2026 02:00:08 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.00.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:00:07 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:33 +0800
Subject: [PATCH v8 01/23] dt-bindings: phy: qcom,x1e80100-csi2-phy: Add
 SM8750 CSI2 PHY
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
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-1-a07210023c55@oss.qualcomm.com>
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
To: Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=1148;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=UtqWZfvD4Lv17tWYfe1DiiYXNAEKktUYhuyrhZqO0Xc=;
 b=YHDC3i1F37vNk12xu8UatDGhOuxECl5VVoHEZGWTtF5AIDwPhvigb8g9mU79ZxGKSVUl57fJG
 Semfbbv1YDyA33Bze4h5FxlRQDpCNBjcVmL2ZzoPB4jvbVC/w/DWDTh
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-GUID: S3EIdg_K-Y4LJGdxngK8HJtlGDMsY4tQ
X-Proofpoint-ORIG-GUID: S3EIdg_K-Y4LJGdxngK8HJtlGDMsY4tQ
X-Authority-Analysis: v=2.4 cv=F5DC5ahN c=1 sm=1 tr=0 ts=6b0fec29 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=oK1T7mypn_F_1zYgOEoA:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX9+Vrn21GhuCu
 KMfbYl2T/23QQf1nbj2c6oO+pmWUHsSpgzinfa2FFCVtzXqllJ/sSC9sd5d7HbOeiVutYob+NSc
 VIdwnXaLN1IXeCU7e2CCYGsNHoAnw2N4UtQpEojAl/QA2IZxdM7kBnOSJcH6A+azuUcLOOFNd9F
 8a7L2/5jcjQiJoMbBxTf/iQPjpeksOik0gDi2oenc9RjhD+e/i3FhfaqcU+Z1t/0x8DlyV+GEQ6
 cSRBq40wztwYr1QVX+3+LI4Zs7ahFrLSfY0Pk3hrbtjghnulfZCqXda4XoYoP3Mu+ZQBMok8ibU
 EboFnaXMdG61lfaFiZrmiv7arSaeZWgouKCBIS7hlNMVqnq9sUOAS8EVqKkzVgu/pTjRddu/lJJ
 VSOX7NDaeLA4lFNXFwc9/cSFlCuIvHhuu1KEd2o+zllK4mxUuN9byURKUDkooCCTFCnMzXV67Yq
 EteZ6WE9FM8Bkfpq0wQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX6E7N4pVQC3B/
 oe1vLXS1EYFowYcG6pDome8rEx5wT9LhR1YQwUlNdWqgVOWJWdEELH9RUoMjdyPtLPN9006Ja64
 UjqMQSl2iNrd8c0+Bn05fHb6vqxbqls=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0
 phishscore=0 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039

From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>

SM8750 integrates the same CSI2 PHY IP as Kaanapali. Add
qcom,sm8750-csi2-phy falling back to qcom,kaanapali-csi2-phy.

Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Co-developed-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml
index 0dc8b7859447f378282732813aa6886bdb1ea4b5..d410b8fb9a13ca26ddb99ffd22ffe08e0288140b 100644
--- a/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml
@@ -20,6 +20,10 @@ properties:
       - enum:
           - qcom,kaanapali-csi2-phy
           - qcom,x1e80100-csi2-phy
+      - items:
+          - enum:
+              - qcom,sm8750-csi2-phy
+          - const: qcom,kaanapali-csi2-phy
       - items:
           - enum:
               - qcom,glymur-csi2-phy

-- 
2.34.1

