Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363445;
	b=uHtRkS+x0R9bAqEEKH4Lt8YOa6tMI1V9cjwv2pRApPUohur0twgtN66XUiSMUMi1ZDRu
	 0dch8V6Mrnu9DXqbxPF0PGag1d/aJm9wJScMnOsIOF1DU3l9Y78XHEccCp55B+5sWh3QO
	 0bYc6dsjaP4wCzrz4aPhtSIXTt26D8AtNl/pacOW7OSd+qOC8yUe8AuVSDq6SBSEbBECX
	 AULvqgvxQP2Ybt0kccWuUVxCvsiWkCvpkHkkdr3lwaudlm9iKTThglGo38Gh/oTXS3eDh
	 qth9C/MhtGStnubpwusHs+VR/1EIbDoxglDEBXkiQeaPlJo//KvaYli1TeSRQw06rHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363445;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SKMC9U6P5ZQXqneqw6BW3h0sTTYk8IBckDvZQT3FmZs=;
	b=szNdGVTqTF3cjVnlCM+TdOUB867SwQhbU928wIsD+lCEAs54eQDq1IJw8r8Bj1Jjbkmu
	 5qobwH0Wy5HcUBFgEBoyVaKyT0/oheTNSWlZnaeJhW2/DaHUjhLpA/cl2UuK05+aYZJeP
	 QGA8OlO3M7NRO15kPyhDfNAPAOMSyrdufKUh/gvDOQhMAhx+twhucMrdTfrr8p3rv82kc
	 WpwP+qp0fSIi9BDZ7qPy+gwpq4mOkXWMQLcSyFWyrmooIaAXZcuvfUfnD5zRojh/RLo0U
	 EPRGteiyvWRAu2Dt/qWWMnIqlJldgGc3vABOziVNfdybmZ2Ej0bg7REmWWm7TqPiw8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pjRgiSPH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D1fNSSzI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8714606A333
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 05:50:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8714606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pjRgiSPH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D1fNSSzI
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45GIpB2911628
	for <linux-arm-msm@vger.kernel.org>; Fri, 4 Dec 2026 05:50:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SKMC9U6P5ZQXqneqw6BW3h0sTTYk8IBckDvZQT3FmZs=; b=pjRgiSPHUkvzI6+g
	cp5+h01OOyeL7x3fsbQlbWdIwTIOoYUzlsNecFdZ5izu/tTZML0omdt3YivY/rlF
	8e07EBh/q/sSQ8vebY2VICbDm8M2jnbvVwI9FirxFBBMOb2nsGMl0sswJMH9WDMJ
	kDl3epT6pp4qyP67UlBUMR9uTv4mmgb9vEOIS2lY9hiMqnyybUIcL3IMD6zfRER0
	XlVBUViljpUWmDkK0CbTA6huLzDjF+9n5Dx7cUcKiigV47gT2qca5a9DEUzfFbmN
	yEjZSAFdfw5YBF41PbGmpg7O5MJAmB7hLWTvGNuEeNYW5JOrFCRSgpcIzLOsnsSv
	g2Lw9w==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7qr3at-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 05:50:44 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b40b011aa4so887827a91.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 21:50:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796363443; x=1796968243; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SKMC9U6P5ZQXqneqw6BW3h0sTTYk8IBckDvZQT3FmZs=;
        b=D1fNSSzInOZyXawafuSW2grBktDwVPJIxAJ75pDtemD63B7oSaQLoU7r5rbBRDEhDk
         am14TZKE97WyA+yz34UnxN8bQ599racfiWz+s388+W9hq8b2QkxTAb7kVFrPx7N5b1QL
         roclSXmac068AAIkTNo7DDMHU6l8yPw0zmGeuHq1LjOA5pL3WProwHlDtMol05dmaG8G
         9QwQhcYC9D6Q7eOztOHy4r53rhQFpdVm2+xXKXU9zIZwVW5IxfruElsE3MdOyRPHFPSZ
         mSQ7EonEk7biS5gcMhv/rl/L8y1IG36rTlOB2GpJELZkjO4eY3Joaciv8kVp0/+jORKT
         RVtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363443; x=1796968243;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SKMC9U6P5ZQXqneqw6BW3h0sTTYk8IBckDvZQT3FmZs=;
        b=pBh5Ks9KuuGSFVw5T4VU/mjI/0X7gRFL4jHNbIkVolkwZJaSjGyLO82P2kNBWmXCf0
         0w+se4v4j6W+gvrEe0/5YrVpwrSm5Xq2poxRpoZr6edIe77utLN5hRTX9cyYiqvarVi8
         chNrWf1Y8H4DHCKUyvlmhAtqlb4UIniAgp3X/jVhdmtL5bWf3b8QDDSqn2jzHHT69re5
         MQQiyDp19CI4vq1IrBbRLMqJdJeTBTpFE473WIdDr+Q61+EeU0u4YzX+tEaHxC1Tyg/x
         nxAIve4eVpCnzzpLw31Jn6Eepl8kml+/g9jKiD34LUNBgt2K0DhriWf8lKZvQ3hBdKaP
         L8rg==
X-Gm-Message-State: APuU4Z+43Oa93r3VivexmGZX9HtqAEHdMl6P6ocgmlxv+9xzTgooMqj8
	qhTJ9n7jB2y6tQh6f8jXLed7hUzMmlUTFh3URjexNMGep+Rqk5m+/bHo6i7Jgf3Ia4lqDPxVVCx
	7oq6LNKvgtLuQZhMSFRyEoL8aCzvJEqfaFbxPN6BolSWlQLbBqaY6OS8t3h2zh4QnxInYztCAEh
	iN
X-Gm-Gg: AZFdTZf9DHA0PePlwEvEKIdOH5XXVVe4kBqMUUwGER/Mn/SinxkzXLHhcFbBaDS3k+X
	tVp+q69iV1f3izFIAmcU+uVbQGfbAoGjiPP5jYOOxRTpzD+vwkvf6LEzRCHnlqkGaPkxZoeZx4/
	mgtCvOlzF0nl1q1ywPDVts6JX7MlGJcCz7FoyJyWUYPAmOz3/f/B21ALFB+RXJND9+Pm7SrJ6jK
	fLcRp70lyBfjj4Ba1KzMkJbD0UZq4msUG0+zEeqq8jhb1254+97hUNWvWn68U3KOzp9Eyh6pBp9
	O5I3vHHOShjFW8kUgUOAkEpCwkI/TBWdBUP9dJo3WrWXLs9Mk3gnjev89AzyPlO0hu0H+RsJkjC
	VqawUae71weT01vZSGJhTNmF2I7xH8wh8z5H1x+BbQ8qzZ44xBx0PIu+EfMFsdmR5v/I/
X-Received: by 2002:a17:90b:2ccb:b0:3b1:bdc8:c32b with SMTP id 98e67ed59e1d1-3b5e06a49femr847397a91.53.1796363443534;
        Thu, 03 Dec 2026 21:50:43 -0800 (PST)
X-Received: by 2002:a17:90b:2ccb:b0:3b1:bdc8:c32b with SMTP id 98e67ed59e1d1-3b5e06a49femr847361a91.53.1796363443119;
        Thu, 03 Dec 2026 21:50:43 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843c25sm7584988a91.1.2026.12.03.21.50.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:50:42 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 11:20:02 +0530
Subject: [PATCH v6 1/8] dt-bindings: mfd: pm8008: Add qcom,pm8010-i2c
 compatible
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
Message-Id: <20261204-pm8010_i2c_support-v6-1-55c4146e1bd4@oss.qualcomm.com>
References: <20261204-pm8010_i2c_support-v6-0-55c4146e1bd4@oss.qualcomm.com>
In-Reply-To: <20261204-pm8010_i2c_support-v6-0-55c4146e1bd4@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Dhruvin Rajpura <drajpura@qti.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Oleg Keri <okerixx@gmail.com>, Burke Cates <burke.cates@gmail.com>,
        Christian Cortner <ccortner@gmail.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796363431; l=1149;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=KZ9fG+H1Q7DY9ESZBQ4IQWSPZb00DXIlq+MsGsgkCzI=;
 b=+1h9NTi72WbM55TRSblLR2fKL0ADhTWpRgoMxgyq3uXMMnoYU7/fzIg0ITbPaiOAVEJxCbI2z
 jrCPJ3sZDVdCMJ+exS0pi0ZKmAqY5+C9QNdhi/rUwdzIRvfkW/1EGm5
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Authority-Analysis: v=2.4 cv=Ne9zRGD4 c=1 sm=1 tr=0 ts=6b1254b4 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=a7mYcPY1mUh1UVlms3QA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAyMiBTYWx0ZWRfX4cM1ko5WWtnU
 UjZJXWqWE6TLomeK1lpdlzKma1QJU+F4wy7T9MaEoea8sVDF8JoRJSUMb/hf3wbBWJ+GGFmnHRH
 qt2GLbSkGqcYMezC8uQoF7GmJYw1lnIIasLJ2O0KCJu08TLn2BOk/nKaihti0D9zga/8wYhXz3g
 c2qsp2LxcO3r5gw8QlawlJb2znYqaUnZ4gtj0Wo5MBSCQjSmpEQXD3WYlKiBxI935LK7MfPhzuA
 snHcKuhUULATG7evztaJJnhjOl4L0khv/vXIMF/L9hHMS5fO3GPWbtA/MCEUMKOJwf9VbNba/YK
 ahkpO1nrhzuckdpFXK5bTUhBMcxPqoLR5y4S5Vpu5Zsif+VmPeRgUoLU2EzXZJetN/L+qbxJUFD
 D+u5WzwWfkOA2tXRZXOaPZujnBt43byJ4NJmqoFhUdMrikGjoWlN9cgH47mAEntAeuiiOV3H7fu
 FiuP34/M9gnczi4meog==
X-Proofpoint-ORIG-GUID: 9cwwNVH0GowNuJiwgZYPgY9wPZStXSx0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAyMiBTYWx0ZWRfX+EFYbgvdAZGj
 npfD47eGMO+jL4L4vxpFWd7f1dwxEbUxc+M+fcNkzORMMDCi2B0iC+HCVly7PJaVyKI8lMZTMTm
 R2wUhNDFUX+HsRPH74OP9iPf2p1AGRw=
X-Proofpoint-GUID: 9cwwNVH0GowNuJiwgZYPgY9wPZStXSx0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 priorityscore=1501 phishscore=0 lowpriorityscore=0
 impostorscore=0 suspectscore=0 malwarescore=0 clxscore=1015 adultscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040022

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

The PM8010 can communicate over both SPMI and I2C, based on whether
GPIO1 is pulled high or low respectively. Since the qcom,pm8010
compatible is already taken in the SPMI PMIC bindings and that set of
properties is heavily tailored towards SPMI, introduce a secondary
compatible to handle the I2C case.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Guru Das Srinagesh <linux@gurudas.dev>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
index 0c6e1870db1d..2701aa755f31 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
@@ -16,7 +16,9 @@ description: |
 
 properties:
   compatible:
-    const: qcom,pm8008
+    enum:
+      - qcom,pm8008
+      - qcom,pm8010-i2c
 
   reg:
     maxItems: 1

-- 
2.43.0

