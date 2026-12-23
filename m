Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985066;
	b=TAjEhBuCW3dRGCCFS0pamIHhM3+DBJ3+lH1EOMUg3L4viutfHdsZnm7MVX6llWnvvIeB
	 7Ea3K3UaH/wbgJYG1QpSSLkypippzWZSS20nNmmWKLB9dTv6hmxvcilscKiUJY2jcQHCY
	 2wJbv+ft6yJM2DzFFzIwSgT2i+OypDxDIsvS5rXS/xIEg1H7VK44EnDhth0ckzfF8y6o9
	 fcBBn8cCh2QdLB4SE94DNXcFwIBzoLU8/sz/iH6hSptJI4lXjQEjLBV0dFiydA5ljMdym
	 rYYSF1ovV2FRVPAJgiYB+4G3/GcbeHCV86+be4MLnCfXi2G5BR1Ri7WfFDUGvt4Q8Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985066;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/88ucOxvRqtrO8lVVhyXojBYM5BWO3tqoK26ja1UxT0=;
	b=SOjO0OeI/uonT9NEcR5pbJ5O4rJF2lsumUL3fjrXIo32tmNubPAV8XMf8eitCF+r9wLv
	 f830uD61z/XOMd1BMike6ufloX1oV5Kz9JkfDFbTCBqVu4wkocDrKpfZtsDEXeVutmNpV
	 6zLWT8fwZSuV77ilZleWxIvSRB/ysI5reAEGQ/PPgUjQkz2vc3kCChqwAnSYl7uLzHsVV
	 n5jlpoJcsg+oJULDcQXIe+gBskXbKlvWZqKElaaijB8xx2cC4OKSN/PlvvNss88EeQ7UO
	 TQWMDSaKZzwy6mF/qWpt0MzEMd+s0FVBwBdD/Rj8dEbx+lqioiRUWJpXosIWY+9OSDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SELKVjjy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g6aNR9GU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89C27606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:17:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89C27606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SELKVjjy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g6aNR9GU
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN0DIsE2614986
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:17:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/88ucOxvRqtrO8lVVhyXojBYM5BWO3tqoK26ja1UxT0=; b=SELKVjjyGt8Q/wbL
	Z8dtIeFQm9/u4ne8hrPmAJWVZfpZyIdRn9atILUaRGKDpK/voP7dhsDhqFTU4yKq
	jjf682pg5TYer602jm7b7wW01ZTUV8Ah1cXteEwiXZy4HIz+X3Soun+u+v1KCIck
	x70QmC2x8R4arLMe9Pis1/Sam3wBO+9cBrNczdinCJkkRqKaLEmYVxRdPfpB2QGr
	ej/3Xv7KivsJ8WuhTFSvx4HBVBrjG8Ntm32uKnlJbv4fV+CASlBRt6QwuNX7jJ52
	mLZrXlgXWuqvgz92JUFT4LzkjODku6mYBMeFNAdBcY6Z7p9ys8AI2PsmNSkRPahD
	4CtNIQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr3jp00eg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:17:44 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-95446817e16so269023685a.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 16:17:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985064; x=1798589864; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/88ucOxvRqtrO8lVVhyXojBYM5BWO3tqoK26ja1UxT0=;
        b=g6aNR9GUr3TFH5xXKGfVeshSba6zu9faWpkryKoVR26YKfCJgWeAYRmRBOgBZPWgI0
         eCeY3HWOl+gZ3F8zudFDNi/87vhoMRSkeKW/DDQDkSO9WOEYMAvgw9MKcNMnBIufrdvz
         frZ7VRonyfx96o3ukJkPyo6oVV1AEY9qjR4dcCpw+dvGQvy4z2L9jS/B6DIi92Svbfy5
         cA8rZpBHSwImb9IPWxHF21HNjbm7q1Km/TKrwsiM4H4vijnLgRs09GkHnpsOzmY4gwQ6
         orLuflxcFmLHuPIS3jmtpUX4sce24x17+aZ0PHaOSx5bUiezy9n59qxcTGRH+rGWU7+e
         dS0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985064; x=1798589864;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/88ucOxvRqtrO8lVVhyXojBYM5BWO3tqoK26ja1UxT0=;
        b=1bcTr7Vs8KmI0qtnPgjdKeihUvDr2/YkDqvscceH6hKqCVBp0Al2P/WnbwZk5BrpMa
         UAE8fqnTZp5I+/JA+6lEANFZFbmN+JMcnBTOMH+Bv9K2Gy83t+6sTlwv4jTn1XQIPy5q
         EWm6M8VkXZHHD1Z86Oh3YUg1axeYIcMQccSl09kdPMZqvRoZd+dismHmgnEHfJ3pd3bj
         XHoktvHqGJCl7OVYgIKcaYq48JbVo4X9XgVqQ6aYZJmmwGRd78pui6QlMNsXs7TdWDyX
         WbVsG3uiJkHDeAY9n4mS9n3vCO1jfc5deGCY3F2h0uSsb5lpW2l0sLQ1nf3g5aTOjCUh
         uqTg==
X-Forwarded-Encrypted: i=1; AL+hErFSx1C1+IsVMltYm2EOYLLZTr5pWZdL4ChjCNCwkbzkW8AEuaVLLX59FlIPWxvTyZUS6x6IpPeWVCEZ9kaw@vger.kernel.org
X-Gm-Message-State: AB4q+uFLHPhwOjHq0NckMTtqjZz5rcNXEaCm8wwYrAJS2eY7aRJEgvsW
	g5z9Jcux/BIfE3RwNHnmNS99GH0L8xHM6aDMothuv29JOxxNNU3ZIsCfwUnsqRVnipFSzO3iyMV
	r/6U9ZFCB2lyxaEOxZqVvIGvXReaJVaWEVCdBf84AbeZq1ebV9ZPh5Z5zDxa3NxUhkPrX
X-Gm-Gg: AZFdTZe7FWCcseSCnWUhrKrCrT35VXJ9vta0JFUQVd+XUh7jIQKA8NwKsDg7d07zrzU
	nvmDfrJ7jx1iU6P8WNfhhjYsjZKMhY6e5yJLEgn7WWD9UDlfZkZqDP6T34mx56Q4OhiVHxlgfam
	E99E9z06kTekiWlm3RI6IgW5Er8ooNp91Vgz6Fzdh8nuOwkvuXqWcc/x+lwZzkkBUkgIrqWnWQ2
	/Qzl++FbgKiV8G2rpmU3HfekB6PpR7Gy1maWN0OZYuTjG+12CjgQkpIWQ4dG/4RIH16d1NPTu47
	pE/Jrb0SGaWqxXqqvnFwPGuoO21VbdvuPfXuug/g0r1TFob3jJmZR6t1dHFJw0Gd4cu2FMnRRF5
	/5KM1DOFDCwN7ReG+Cnf3bp7LiDmPxJF3UK2txjuGJIIc6SS0fVUP6MkJfwzsvTf/Ly/ipGaELr
	+ZDxc7plxR/FgRoZqmxQUS6AIJBdMBxs/IzPCGIf3N759LQC0e2vPsBQX0Fitk2i3zOHsWZonW
X-Received: by 2002:a05:620a:198b:b0:94c:4b89:2e5b with SMTP id af79cd13be357-9562c002d8bmr692437185a.56.1797985063961;
        Tue, 22 Dec 2026 16:17:43 -0800 (PST)
X-Received: by 2002:a05:620a:198b:b0:94c:4b89:2e5b with SMTP id af79cd13be357-9562c002d8bmr692433785a.56.1797985063564;
        Tue, 22 Dec 2026 16:17:43 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.17.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:17:41 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:17:00 +0200
Subject: [PATCH v3 06/19] iommu/qcom: keep the driver data until the
 context banks are removed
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
Message-Id: <20261223-msm8974-iommu-upstream-v3-6-4a3c5e71e61f@oss.qualcomm.com>
References: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
In-Reply-To: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Alex Williamson <alex@shazbot.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Luca Weiss <luca.weiss@fairphone.com>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        =?utf-8?q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1276;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=CQqwn9Cyn/QEJQkDiJICVrXeiyXgT5VKyZE4oNUJoNU=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxL/9uyZ3LJP0yP1hCYhjpZ9zkIlDP5sRAmBj
 Tqx1N3Q8oqJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysS/wAKCRCLPIo+Aiko
 1SEzB/9Pranr9bZuFaph3AcM0gLqmAjTV/h09AhSBbuLg+2NSHJ10vB5v2/W6BtR2yXWROHuKza
 O49lM5rkDRr5JYJVsgi3kStQM6kC4Ems0/FXwJ9dEQYkB5QroU/FTKKjiHcJETNjfKjUUi8nzRA
 1c/chhshjh1v7w9vwc5yCC1+PwtL6XYwEpf41q6yqqY9FugyOMBqZmXujxHHS4trNysHdgYNMl9
 ROn2odeK0a0r5xxr89OJ3MrhMCuzOq3T0OyvGvOFjnvvloLyNE/PG0jbI8kE5gIg77/p+ppDKHt
 ojr4KUZPn3r8xcCI6sC8D5wBozRFCBxNTcdY79lM7QuYmP2L
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=X5bHu2Te c=1 sm=1 tr=0 ts=6b2b1328 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=6ZCeNK5MqKdK-BKm:21 a=xqWC_Br6kY4A:10
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=ikV5Ti71GcHY-YUSzksA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: KmoMHpNRCaprOO_KwqrvEP0AXEt163Pp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX1YTUV+dAezzF
 xLfnoLgfuoWyuKdHKVQYcU8bJTxrWOGfLZEQzR6ykW2zopRSnMgdFnan/BsMpfbY1jO1V4IWqOQ
 iJyZVzIxAZH1Sgxk1NhnzzeK3iIdE4U=
X-Proofpoint-ORIG-GUID: KmoMHpNRCaprOO_KwqrvEP0AXEt163Pp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfXzd0U1rr9zYaF
 HaqF/xs6D6cbnJlxFBndLOy4GVaOL38bjvcIphprMFuKhUKn8XKuiG1Zfa6Li9PNDoaBhmcEfUg
 FRcUGFpA/Dn+gbZrRcf7pUgOPlcWISTGyuM26D7B6mUwOL5rKjjZNk2S7nMYUtbfL5skTGsQ6cm
 yNStEyb6ei8Qkf+xaCuiYsEvDcf5JGQssT/CPkSFlrV8cQO9ZtP4l3KZiudUp4wvwQU3qmvqAav
 t3Kio4av52QfL8zaCxF0+IOmErBJCwlkJ/MxQZBou/tcfOi04PfRI+daM5XT0CqsmkPMR77Nouv
 Y0CGPLaa37qeBToLCQXjb4eq0avQGCcE7izpm0AKm2hsvVIEd4WMn+aeM+n4VUnCxDMlAvKI182
 1yiWZPpW6hau8/L/VgJZCWAFt2eQNRiqjaeExH/5O7sIVAThXbkE0RBFQ20YORAiBG+mVGDw8u8
 AWU++bfoK9GtvVcbCOQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 lowpriorityscore=0 impostorscore=0 malwarescore=0 bulkscore=0 spamscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230000

Unbinding the IOMMU oopses in qcom_iommu_ctx_remove(): the context bank
devices are children populated with devm_of_platform_populate(), so they
are only removed by devres after qcom_iommu_device_remove() has already
cleared the parent's driver data, and ctx_remove dereferences the NULL
it gets from dev_get_drvdata(pdev->dev.parent).

Drop the explicit platform_set_drvdata(pdev, NULL). The driver core
clears the driver data itself, after releasing the devres resources.

Fixes: 0ae349a0f33f ("iommu/qcom: Add qcom_iommu")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 2277ab8263fa..26a8a94c64b0 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -936,7 +936,6 @@ static void qcom_iommu_device_remove(struct platform_device *pdev)
 	struct qcom_iommu_dev *qcom_iommu = platform_get_drvdata(pdev);
 
 	pm_runtime_force_suspend(&pdev->dev);
-	platform_set_drvdata(pdev, NULL);
 	iommu_device_sysfs_remove(&qcom_iommu->iommu);
 	iommu_device_unregister(&qcom_iommu->iommu);
 }

-- 
2.47.3

