Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574204;
	b=T4152CRSHHfLwTkhMaepp5NCG+AbPoFtk48SZg6iqRxTT64vJzloU54Chrg9AJsInwK6
	 NzR1Aj9AT7GszP4TlMn77lraVnj9OGOLQ939zYOxz2dWdF6iU77MCrlGpfLeh+2bvq0jw
	 7aMWGaJfzTCEyWc+Vns1vpTxFSGn8f33GE3NJOgZ0TLD2Owv1mSozuEDk+iwPrWbDAdff
	 HEXan72+DMSjbi8DCi6suZQnIMEg+12/qy58uIaLL0jbp+GJnHXOdZpJeQ6OUHs/dBauw
	 AstZXynT3npp8xgK381BulzmbspYFnGxmogIjkwLivhm99mzISD4196NVhZn32jKKzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574204;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZORfFSLAZQ4sGvQO9+kgqSDV2vZFNyFmo/6hzZfoqIg=;
	b=pWlM+s8WWYzaaWtX2uqMV946/Txw4S3LQQdMSh94kMDkUj0c3rKKcNwDzqPsOpNZVG61
	 CEO19w6bw8J3SIJiTjIuVnbC0dTJ2H6zK/8PwWMh02RO3YP7+FjiHf6tUhKH1YmBpWu3K
	 u0UW6apVTC/szvS9aHhe42xKS7nnc5+zfWqbl4+KOVyOvRApxjWMXjyoy26UfCb1qiRLz
	 XeJk4PNtieU8bLrSNEwP2iD2seGfE17hMVFnKGLECqHMOflNqnhx7pTRlYhhpNQ/q3wO+
	 zqC4q2W58alfBmMsbaxsXb4+VvqLeGbjGMOS7M+KgZZXL+cuoUlPUdwIWjLVe/ohdFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K7Ec63Rk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fxUQsbQd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27516606A32D
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:10:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27516606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K7Ec63Rk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fxUQsbQd
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3b9NL391936
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:10:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZORfFSLAZQ4sGvQO9+kgqSDV2vZFNyFmo/6hzZfoqIg=; b=K7Ec63RkSu0fCIBY
	fL0TI8BzA4HTKPenc6s4dBb61riSgRlyoxPbgCqlfMzxyJq3zYoRi4DSnBRruxs8
	XvjKksRl3hqr0mVkN6xlKgYR6WKUEr8zBFp8ywZRRtKAlBHmhPatRtPY1ApA4DkC
	sBbnTYaVNApDO//N+jfwMa1v+XaclwOW7eZBfD4IN9JnC4TeC6ORpOCwitesm3l4
	WpjXmEgV3sd9vntKYi2KpKLgtgEohb9BPu5ikVw4BlttdqYilJzsfwbM03IuCM8X
	f9Sa5T7GLozp4xUEnkySGnnU6QRZXS1xt8HF5QBTxEMjeflqYRFumJReBIL0P27O
	sJtrMg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5ht4vp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:10:03 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a37bdbae0so341629685a.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 22:10:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797574202; x=1798179002; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZORfFSLAZQ4sGvQO9+kgqSDV2vZFNyFmo/6hzZfoqIg=;
        b=fxUQsbQdm2aZn0mWtvk5Aw4I53Gd5KDjelBrvtdtySuRXW+5+uldMLTVXQA9tc+euc
         MdnOLZhhc2RKjLI143899/CQFHZDKETs0Aowyv2dXM3WWm3cUGsh/c0x7xqAF2JbGBXE
         kM9ojjX8c/SlMO8IRcf2uI4KoU0WmqGK8Cz0TdoXiFxCbTd3YbjQIr0KIw1PJXa33nlU
         UEo8ezXm2igSc9Ja3uRhAXGyZecBPHzHQW8IZw5VRkO7X5gGUpgk72qaN91Vi6P9i4a1
         fz0Evq7j18O2ZUi1nCwh1LQSjUsBHm4lLGviDm7OnH/DWQgtzDIkC1vkwth9YhtAyO0C
         kCcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574202; x=1798179002;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZORfFSLAZQ4sGvQO9+kgqSDV2vZFNyFmo/6hzZfoqIg=;
        b=HQWdaFYDIR8qVSRsEQYLUvlUDBRIhzR7DyvAbuL9vCp3cEX9nAJsY/U2hp8qxzDQT2
         ihaEUN6lhqGQRwkELdLUYh4XSwBTwsbgM9bFv4JTJ0Smi7R4R9ebyVqYOItlJpeUnrXn
         4tYPVfA0VBVZVmeDlGp6TBjZZxPXenoqYbKLSulpOUqEqkjT/rXUcjzNdRoiZaUPGjCf
         ystl95GyXSpbO9sPL+JOVtqmA+0hWbq41vwuAe8F+dnX0iJ9CVc4lHgjjKKUhggt0ZGn
         7Py9eEHJdXP0+epfm7xMMp/3qp1hbfa1oSSjhkxbxoqPz2Lxwu/jY5WOoYV6ml9KXaiV
         gESQ==
X-Gm-Message-State: AB4q+uErCXDikSkPyN/KGrAssDNPBIfyH0s55Z0RNBgR5CvKgrlp4xJx
	9FyQbdVW/aPssHy2e7SGo3/4nqg7+T9CZuJo/YhIC/Tq/Jd3bjGwT2CdCyW0UhMNkPZPNz8uR5W
	RbWMWvVpEIgvoTtMKhJTpvp2Ir9WUyhgSLnCPWmzGf6i90FeiM3I5zSydD22ZgCH46+Gb
X-Gm-Gg: AZFdTZd/OSmdbd8wiZaMvRyE66IV4mNMzjOzmQmt5F752aHGa8cmuyDDsk2inZV8x0j
	nNzKSkE8c37TZ0I1r+grrw2FFMmBX3Y0eavkOhK0dviyQmYSc8Z4mXLiJjuR6A6Lw+sJ504O1qG
	6avX/Fif5zzfQzAoGifiWWuZyqoAibZCI/knbGaho6N2yxZoh+RvbIcNoUcEUz1vqjGO1R4ywMn
	Xyyj39jNgQXDqvEODr6EFVjBpR9GiuL0mJcBj8tA2q8Y1xMSrX8pb9Ct0ojxU1mGs4gl7UeDmYv
	Flmlfd9NCnKD9wm6QlkEwW10GrLYrbM0T77NlL1ORnCZ4lHKcDspEbn+Z7BZzf5T33JkndV8KQH
	+QkQ3aWJ8UfEmvjcrqYslJGt1pw7H9JGSvTptdJleh1wgwD8t8cDDEC+9YE01g7IUYLruLahfEC
	EWD+2AotF6gIuDCzV/XPUnVPfGtLkn2PZx+CjeN8H/w1DmFzttQOQosRnY0FUrBdyk4AH6hNYt
X-Received: by 2002:a05:620a:148:b0:94a:8bf:19b7 with SMTP id af79cd13be357-94f11c0ddc1mr573682785a.18.1797574202072;
        Thu, 17 Dec 2026 22:10:02 -0800 (PST)
X-Received: by 2002:a05:620a:148:b0:94a:8bf:19b7 with SMTP id af79cd13be357-94f11c0ddc1mr573679385a.18.1797574201478;
        Thu, 17 Dec 2026 22:10:01 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm2219398e87.78.2026.12.17.22.09.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:10:00 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 08:09:30 +0200
Subject: [PATCH v4 09/17] phy: qcom-ipq806x-usb: parse the tx-deamp-3_5db
 property as documented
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
Message-Id: <20261218-msm8974-usb3-v4-9-c57330e55b5e@oss.qualcomm.com>
References: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
In-Reply-To: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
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
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1490;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=r/snamODJKACsV7jDnZeNDAZAxrf55bxCsJNWYPYIaY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJM4gJg/uX48+ujx3V1caF0SRfbDOcXFKZVJUa
 IqTh+Ok1iuJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayTOIAAKCRCLPIo+Aiko
 1Z1fB/wKgjMZ1dqJYllthj+tk2jC6ptZUfnaMFO2jbrc3veMXXuyretzybPvgux95RKukv9jExI
 s+Wd9udQj6jKS23uNxSlfLeDovd8u+BL//o26vPAYAVP2xR4wKdp3vSkWAYx2KHoQ8BRtnFUqL2
 hoMgOwejlLCR5sPX56wtXhzhq7h51zzguD3upCGX1p2iCXED8sWjRyHE8q/wrQWSqqoOmph25oF
 aoYASu/enLILcKn3YwMupmjPf9EvDYMI3VuQ1CpUQfiD3MTtqJCbxXongA7lIy3ORE4/l7RVtao
 m31OE2nkjn8nXDa6SZ7XPO9c4hkm1gVUc/CnVEbXv6GezOSe
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b24ce3b cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=l02VEh0-TEfkkUfrjp4A:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: QKzEUnTzH2648EVOVufyxVDtNz0V_bDS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX/AQwrfM0okch
 rA7VwS8SfAHQ1K+GfHiTbJkvIk8HyO65LwxMb7ydd7+UPuwhRGYMrAzl3lOMb4PncufEOwnbJnn
 Dh54YfFSGaxsZtzzjwA7JP2dJwp0O58rbSCM+oa/fvzqM3fpgiBxOuWq/iKRnrpu4ZODalLHJBA
 bvT6sf0MhCQXjWMVTcXmw7cnCZ8HkAxMfNHH9pWQoDX1iZSZ9MQgoVPmOxJa110dKwWug/mhEgz
 3+OMV1009wnB3iFYX2wI0H4mzqVvt6drIqUxAaB4FPjqMJd3W9H5R5O4dQBwHMENmfbTSwfstfa
 mZ7IJMDjw/cu3sjCjV0975M5KudA0pVdJq97TUJcyffjdhqGrjjXZwZsDjSQw4q3lC4oY/AuclZ
 9VWqXDumAiNZszlRg5/p+eDBPjlnPiLAevBFYRPPDu/gZ4HJE7WnLFljoiiy4MVzlJDxXtjBT72
 sPUlyxFczxGKkD/aoew==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX6OXi7nY2zYlB
 GpXnmEspfD+M+NCQm3RwQdQdgkxEGGp5hhhFS+oHyjQzEHDDACjesCQMxyVmLIEMNgyzL+TvFx/
 chTubjmc0MaRfGwPDFtw94HZ0elI0FI=
X-Proofpoint-GUID: QKzEUnTzH2648EVOVufyxVDtNz0V_bDS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180024

The driver reads the transmit de-emphasis override from
qcom,tx-deamp_3_5db while the binding documents qcom,tx-deamp-3_5db,
so a device tree following the binding is silently ignored and the
default is used instead.

Parse the property under its documented name, falling back to the
undocumented spelling, which existing IPQ8064 device trees use.

Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index 3d8c6c1ec7fd..1a0531d5edb8 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -526,7 +526,9 @@ static int qcom_ipq806x_usb_phy_probe(struct platform_device *pdev)
 				     &phy_dwc3->rx_eq))
 		phy_dwc3->rx_eq = SSPHY_RX_EQ_VALUE;
 
-	if (device_property_read_u32(&pdev->dev, "qcom,tx-deamp_3_5db",
+	if (device_property_read_u32(&pdev->dev, "qcom,tx-deamp-3_5db",
+				     &phy_dwc3->tx_deamp_3_5db) &&
+	    device_property_read_u32(&pdev->dev, "qcom,tx-deamp_3_5db",
 				     &phy_dwc3->tx_deamp_3_5db))
 		phy_dwc3->tx_deamp_3_5db = SSPHY_TX_DEEMPH_3_5DB;
 

-- 
2.47.3

