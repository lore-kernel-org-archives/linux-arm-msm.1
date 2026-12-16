Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380792;
	b=DhkCUgq1bbin/o5wibE83oekXD4Q8Cr3iT+2xFDfL5zn0S5rwuGBUjJAwn5etjreQCBV
	 hs3cKg5aIjAe/c/uo5Zbi8B99IMwdgBTMVUlMIfV/9hCufo+orVUTnSKv/QPzeRn1GLl4
	 qJEi5DJ+jTQESDZwW5wtjYPC55e54ttxTy89RS1CzYrWaprF95ST8X5XCDUyXHloBgpuu
	 3ewrLs7ffuKo209ZPim02dwbi6L/2qF5kfLQuLNYU59zo+FQyY8k/oaSP4FNv2U+ltp/9
	 TgUeqh22j9KS6Lv+kAcsxeqqZZPyEI3hxpdZOpUOCNJBDK0Fc+Y403RHYcbZcn1Aqng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380792;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TSB2jSqbFG4wZHW9BKqiq6EtrT7ZogtXDri40H8cvf0=;
	b=CVw65HH/uuN4la2mQ+a+vi8xGDTMOs8AcgpRGvHi7fEmcCkCU/0ptqq9vy5uN4vXvOdx
	 a6OV8fCP2BWftIhiRvY3q8mNC6sXODIa1Xv7GkMkuglwECf5Ml060JeqhEgpfZcOM/cY+
	 L4xTl7N8iqSg/n+2V5AX0e1HkKPKMZRvBq6/Oe/usvEy9R7XjS0jmFybDAfVCooSdJLoG
	 9vP+qMAp+vusP2LOYfLODVKGCQMDPrigXYndeXv3bErw39s4OXPkUUuMgtrmhTXSaSWxU
	 1wKKanrIbyoxHkX//RTbAHo/4SiDJPEl6yY3ZH/ilAZgcbA0Xzuhn1z0JiQzg7rA8BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cOwoeN+n;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bnvk9xxO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA76A606A329
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:26:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA76A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cOwoeN+n;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bnvk9xxO
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLH9S2109462
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:26:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TSB2jSqbFG4wZHW9BKqiq6EtrT7ZogtXDri40H8cvf0=; b=cOwoeN+n+lRWYN1M
	Rtt/RlOSmNmK5/EgOn0ql8+oQxQ77bVWZsosDf7+qbb3xYxyCjJPE6BVaIN4vTkn
	2dKVLW/TVDUkHh/5KLd4I1rwltCnakKyD/JK07bwXAcOC3YEvREEBOssYy4MVQQg
	YscdML7lBX6rETUY61XhAIKjeybRMSl7FJh7r1ZTpEs96CBlzhhoDwxtUsIffeay
	DIVgT3nFuB2sUe/zITW+y62FMtYDd4ySS4Ya+bQsTxZBEcV5BNKeK8lHbiSAnCt5
	ZiqSbb+8AB5wW8YAoPk/lGI3HLy/WhGUmmNd8YDkoHsKEtckWFEx7EcZEu4OkyTT
	HYrw2g==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e3xy3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:26:30 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55eaf4e4f92so18678641cf.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 16:26:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797380790; x=1797985590; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TSB2jSqbFG4wZHW9BKqiq6EtrT7ZogtXDri40H8cvf0=;
        b=bnvk9xxO7RBT/SkB5rhAwIyzdlA4Vg8vliS7i315b8zBkEhl2GL4hXZCmzLYHH1QP+
         phR0T4EdEqEdl46hv/ZIw/pU1r/dSYP794SgRgChMbq9xuuC3LOPUzrlfvZ4A4cb/A6P
         5W38d/cmOaItT3tqLA+uuZ0Uiwxuf552UjWopvZ3YpsLg/9hreYaooi2VyOIIHiOp8dU
         GQHp04FtAjNHHosYeeInm0tx5TGv3AuHsx7bXEHXo8wtLIJOMK9iPDGnXeQPROQAUyP7
         x746BQSK0oSz9BF9RLAjdPXr+N7MNhkxRh3TL8XPR2nBK2pQWGA7Sb91Ls7aKVeC3a7V
         QobA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380790; x=1797985590;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TSB2jSqbFG4wZHW9BKqiq6EtrT7ZogtXDri40H8cvf0=;
        b=rbXXhfCLdZPp29IQpurVYjqs/ZUzKzjSGT5Z86BRm1Ec+iEuOO4h5I57BO6A3fAFJI
         pGauPKVHWwzUzOPo7fuPa9I5eFPR8L2zEPcUzH9iyfWERgQpPu3MmumN3J8Rsrmr7ERT
         79cGUK9Xxle/hgtf2wIbzGzvq0d/WvDEeHqI4zM/7/SuDawtM3MXPFUc6d+A9OKySRSO
         K6nurhdzzi/egPJDCA6jmDlwt3cmWz/lT/iZE3I/nCcmaJkJBRtF2RL6mGCxCV9iJjw7
         t1+GPgu48jsaNTU7+ZdmLgoJnm9jOW8U1knVLEAZNmg4kxRMT4LFqF/nf/B0uFXSu8Ii
         7dDA==
X-Gm-Message-State: AB4q+uH6Yepoy2MIx2/utI6JwaVNMFIaG7Muq5EPT/49PSMV8fKKuKpb
	oFisp/Dt/N9FCuY5mmwtsRQzee4XZHK8cKeGyWfDLRG2ld86Kh1af2Pj0i7QClUstWyXna+eThE
	Xsk4yFYM/qHIlLiAtK/ssfTUpJh28P9pX5TmIVjafs0uYaBvhTv5lXUwWZn7t+dhpnkNz
X-Gm-Gg: AZFdTZfijiz3VjK4kMJDjrLltHU3T3Wl33g0JNr1GFCNZWhhDu8jmuF0liB/I9K2e9P
	jz/dPbZlW0rvoZHO5aMyRezAy3r2NnAVYI/bmXVWwiu26wONO0Ng6eiG3YaxpkX4c7TnHA6xoWq
	qRKQpDveMpPqhfasD6s3Hbhu1EOb6TydQI9F/+NfLIRmlXcwvueTP1DeiRpPz0TC4yrSBDabVZe
	B64adWrHwSnx5tC+/LpHJaRrlN4ttplnomU2uf5KVXBPprIGHX0EaSWnwodqj3RMRLdwJ3K5tkU
	/7aijgELCjQTXah9g9BEhZD6LQIygdT4KDqQ6CRmSjMx2odCOK3TPlqiyI9gZUPGclb2nbY6OCa
	1oOytZZ6UphcCWi6Bpssigh5TLWFGuysC0NHqLPsPUbFm8O3Iceh4zW0Aq3yXhHxZT3TVQLFq+1
	zyytddKhW2BL4sXpU9IdrfgvWx5OJe/bL+jOVt+lAhAM67brE1KJQEFJlksN8eOqQpcPlTRFLp
X-Received: by 2002:ac8:574b:0:b0:537:5488:dee4 with SMTP id d75a77b69052e-5603dc7a7eamr24014971cf.25.1797380789708;
        Tue, 15 Dec 2026 16:26:29 -0800 (PST)
X-Received: by 2002:ac8:574b:0:b0:537:5488:dee4 with SMTP id d75a77b69052e-5603dc7a7eamr24014381cf.25.1797380789155;
        Tue, 15 Dec 2026 16:26:29 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm826334e87.4.2026.12.15.16.26.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:26:27 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 02:26:10 +0200
Subject: [PATCH v3 03/18] dt-bindings: phy: qcom,ipq806x-usb-phy-ss: add
 MSM8974 SS PHY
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
Message-Id: <20261216-msm8974-usb3-v3-3-22f424155c58@oss.qualcomm.com>
References: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1140;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=+KuXjLmD3YEaAKbZt2yVjOhYNPWF8c4XqR8W6lCt9kY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIdql+LNFVHTgOwE80x3wrXw0u+mhvl7qH5H6F
 PRMSeoGqvGJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayHapQAKCRCLPIo+Aiko
 1XFcCACxyL4LRshfddBRGyg2K6wKl4okubCek+0mcf6384KBFGclPh3G75sP9GEO2C4q5ua3kFQ
 8S1B+o2G4zcclyqyRBDbgv7FXXYamg5vgPYi4hWJdBvGEhw0Dab3KkboMnnSaa/H/sUBPW5PtP6
 5xILu5TiVB8BWm78YPLxfHAlz5kgljPD1qvmg980LPohs9Xod/QAmFSSG3maNESrlw3AwsinoLb
 WAKdScJLn7g42/IRD72JpUZfT+9TCXdC4HJ/f1K/KJkiQ9HbS3LvCMrpayn60CSOBG9b8uA38+U
 Ccu4co9YdssEAPIROdGpTpcRfjFVkaENKCe3qXY4s26JLRFm
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX/n5CkFkF/h5r
 S+qRg3OPwOXQ+oNoK3xZk0IEytVEHWThuvGbeDKxqf9yfWydyiym39mWTi9+tHj1GsdB5E1Z7eL
 qSZfmGI5J/wQJf/VCU+Oct9Y0CiPtYo=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b21dab6 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=kaDxNF_GQ7L6msPqR2MA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: HGcHOdtXjC1nwU_CF7LwpUmkzHxIgD6M
X-Proofpoint-GUID: HGcHOdtXjC1nwU_CF7LwpUmkzHxIgD6M
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX6h/H0rHkbYTV
 yVAxWnLz1wFjeesbdsMaLh+nh0GMkXlizovPcU2E/5XLMIiez8M9D1XnwMQbLW1+ktEb8SSuOdr
 8pv2epvCdLj8nxC66toZparhf+zCwVaQFVbfG/T+XchfOP7urNbzEOBPGrcTo6i21S3uzympi2Z
 aMppSJvf6vypnZHSUlE2RjIQiKB0QivT0vPUkj+ftwWJ4DHufxr123yExillMELO98X9FotOCAv
 rG5swlHIj+iOe9HvIt67bZCP6GiTVEMAmOK/GfZkVl326d/Sn46Hj29tawKdgBb3Vp2CHuj/Rpp
 9b4dNwnbDsRjVElAWgxZoJ1RB/J++l9Uv18oAehNXS8C32tn34m1fTaXipOLZsrbMGbrjOfCMJd
 /Lxn/P7t4jcSD/5GXgygAAvnS5HPPBpGlA5BAavkTELd4ilNhGyORMHEN6OhFbZh+eZ5AflQhaq
 XZyNCSlUaBJc8DvXo/A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160001

The MSM8974 DWC3 wrapper contains the same QSCRATCH-controlled
SuperSpeed PHY as IPQ806x (SS_PHY_CTRL at qscratch + 0x30 with an
identical bit layout, CR protocol port for the lane registers), but the
binding only covers IPQ806x.

The analog parameters programmed into the PHY differ between the SoCs,
so add a separate qcom,msm8974-usb-phy-ss compatible.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml b/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml
index 6cf5c6c06072..67f86521c580 100644
--- a/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml
@@ -16,7 +16,9 @@ description:
 
 properties:
   compatible:
-    const: qcom,ipq806x-usb-phy-ss
+    enum:
+      - qcom,ipq806x-usb-phy-ss
+      - qcom,msm8974-usb-phy-ss
 
   "#phy-cells":
     const: 0

-- 
2.47.3

