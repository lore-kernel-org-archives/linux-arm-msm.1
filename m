Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680962;
	b=uFwA0eMrxWSf3kjPQIwLbWjBagPMDZPjttWw2GS+53+6qf+qEiq7XD8mS5o36eWwGoR/
	 +JgN8kV2oCN4Vx3kPeSwbIwSHdNqjViHquvBFdsBipWuWzosLENX3ourFS5aWuKEudGia
	 FqlR+IHaQ83rfyAw2x37a2pnbpeLod+jUy8GY9GcouJWBa8uNfvadWIP8iVAAlFAmZYUX
	 ZYr56+bK0vnV9ONteU1MXb7TM3GN0Nmj/dF9NWdBui1sTDqeh7N3YcjwCtsN6XhqcRq4F
	 VC+ogBkBxOqqPcPWol0vL0Jz2/pRwfeMRdDYf8LZtRc8sO6Wq1KKFJN7fiV6XeB0sxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680962;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xDuDFy4YvpTnO557nanrWNArkzBVOR+gEMUtZFBehxY=;
	b=enUBLxaNuqvKBUeIyDu1Xxz5/UbuP7G7QdXlT+hsC7h/4sO27mCuDdsYxWRGYrps4LXq
	 4RbhF8qrlh+RA96J416+wJU7h6xJUbayAURVzuzrnAvGEAYSBTWCgSkAvue+mKKxToD+h
	 GThqVSp5G4FM/flbNNXRxsqMcEs960o8EDUwkuXIeQsjk/wpBUdYY2xPsvVW4O8cQYVrH
	 nYpA0DQkK3+A5l685oxdMoWIuIrOKdGPsBYNSiorqkQHPKnXxEMIfoiqhJpJNkPL43/ia
	 PU8tH5SmgfhnV11BTvq95ekXy1/jzvvloARyRQzNOT8PuXZ6d5mT4T5uC5yR8tUBptg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BfThjf7F;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FkuCW5mE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DDFF606A334
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:49:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DDFF606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BfThjf7F;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FkuCW5mE
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ9tiQd3097504
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:49:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xDuDFy4YvpTnO557nanrWNArkzBVOR+gEMUtZFBehxY=; b=BfThjf7FKAwGp8lH
	M9NRx90QGu+Gg8veOKjYYvYkI+J+ED2cdFLd//dVKevMGfXtC9scjxp7+5YvyiSX
	62scc4IbcqaCDANDY33PO9PNaV/Wm4lSqh7mLRd/71V6OaVTebMvvhX7PaLFfyid
	MmIftrSCyWVrh3IsaB5XWc+nA2iYSvndrwJJlvAoNBjO/nGp6iXanYUJyvQbwxbD
	BZVn4vF+u2VhMUqHiQv2tuJyBrVaqmO997PheiYVdOPP1nDjKnFR47y2hXPcN16j
	47Xb9NIK0nwGZTUs7T13UPcGLUx5wK7+pgneZoph3KPbX/em7ChBsFBCELNd2P3J
	0/q9lQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnjpf8qns-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:49:20 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-95266775625so31455285a.2
        for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 03:49:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680960; x=1798285760; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xDuDFy4YvpTnO557nanrWNArkzBVOR+gEMUtZFBehxY=;
        b=FkuCW5mESm69Uvi8Fntxr4JBpiwpf71MGJikh88DO+illWhfXLwlC56Ppqg7/ZozMg
         Q1utAacqncTjnTn51Y7FM8IK89vSo+pOkfRouWtyr14g3lKs+Q0Daky50o2dsjlqVFac
         /6wS7fjBKsNVkBtx2XJ65sWXnow6RlrktiTBoezg+nUYLcwCh9Cssbi8kANH9w1mDDiN
         Z4cKhhd3JANhaPOc939EHTIEGJj+RuEHZvMkJFaRJ5x0tW/3farPDr+J8XhQ3AlhU7Np
         m82owe7ruZiG1BFZnp3jfgVV6chbCW1jc6DHRiOp1VvZdYaRJ8USC3iMDsC+oX9WhkKh
         c4rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680960; x=1798285760;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xDuDFy4YvpTnO557nanrWNArkzBVOR+gEMUtZFBehxY=;
        b=G/AVeIR9kL678qCcKC5se8dK9HUOz5lXWKA24Ep/7wjqVwYL8uxKOxpa2DZjsshTt3
         mRIdo24rtg43MrrKHzaOS8LsFhkfPxPMa6WLaRqqlhPhTPiCMEtKEmhZpW9M7ImPqRdj
         KS62YM2OAHU/TWieP8xwLeoFeEotOkqfFZOah/HtbFwz1bXv13rwapq6afjydlJLnyQ4
         qhhzXlsCzpl8s6ISCIccHcLaKnukSzE5PEuRITUtXlPV+q6BwV2+Srdfsl0pL4mkCb07
         S5fgYwI29ag2InTrzOgl3aJuSD5WtxE339GxG08m+bJgF9tZa5//OF3hjVxF8M5R5F4x
         xzLg==
X-Forwarded-Encrypted: i=1; AL+hErHL13xQtvP0n7SG+TOxOiWoc2xLPYBGOQoR0q3CROf0Kn8td7lu8DxK3mltWDufF8QjNVwnQYsIqn++O23w@vger.kernel.org
X-Gm-Message-State: AB4q+uG121jVZa66HS+W8H1bKqjz+d3biCmtIk9+IVb4VezhP14osPB8
	IBKHH7hDDjnTsPL/7cq44uTBz5J6DsvHowPcWPirZdMtuWKX3d2YFT2UR13JMKrIEywMAnIB64k
	PbIKAyukLBX/S/KjtIjA1fQ/h8j5M54zzEcJiZzrM/IcW8geW6yH9sfr2+cfr8AzBqmZo
X-Gm-Gg: AZFdTZd4nXQ3ewUtEEM3jnO6EyfIHQkgCcuaQRKamY8CKhHcZcyZYi8rYa6Xji/wrBY
	Acow/NPwhEEZqNngFNS0dt/OEgraJw3C8y6T2b/5xOFp2PAz5qtPQ4QGDuKx//qAzfnyl3uQk2C
	TNoPJzjvUnWEASXguG6emdEJjjI4blXTZ3QlHTUbSPTYpTu3mp8g7Me8knbL+pj7x2DIguIRSor
	7HOOhwIZKs5dSJi8B9Q7dqLv8HIOHd5V2HLfBKD5YVsAfqPyGS1cws3pF3wOD2bw27GCTo0kZFH
	1//m0pP4UkqAI/vzNv/glwR9UWgssg7kdKs5gvwOqpPlIDHAd+d6DdLmgJ9bjDwRzybfMSNk7lU
	9XVUwDpcOmmkW01iOO4CGHkeABKKK2+7jL7vZScsmYsZHRfNXXabu7OF36cdQByzZs2q6oVwnZT
	sCwqGqhB1pW6xAF9PSulg0uxpnwrazjRO7+XzECs/fvvMv5QBKlPK85LISPz4CTC7yCKUCfCpg
X-Received: by 2002:a05:620a:230b:20b0:949:caf1:48d2 with SMTP id af79cd13be357-951ddf94d30mr162816785a.45.1797680959578;
        Sat, 19 Dec 2026 03:49:19 -0800 (PST)
X-Received: by 2002:a05:620a:230b:20b0:949:caf1:48d2 with SMTP id af79cd13be357-951ddf94d30mr162814085a.45.1797680959128;
        Sat, 19 Dec 2026 03:49:19 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:17 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:48:53 +0200
Subject: [PATCH v2 06/18] iommu/qcom: keep the driver data until the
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
Message-Id: <20261219-msm8974-iommu-upstream-v2-6-12882002dc07@oss.qualcomm.com>
References: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
In-Reply-To: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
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
 bh=ClZkZVe2/h12nUxMrKykHnBSd+hrXEctTd/VBeku4jc=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7ZavmZbscHhiYtCrjgKZTf35NytzX3a8W4d4/bqJwJb/
 H4Gv1rayWjMwsDIxSArpsjiU9AyNWZTctiHHVPrYQaxMoFMYeDiFICJhM9k/8OttVWoQrh183F5
 bwnOyQ4KQec2zw69KaGmWtjUe8s9bJPNtrmyL78/MmXg+m2+Zt5GX7GXm9JE31vYxH3bqNweZsf
 Rx+dftfPWTPM/2xVXJ2aahqVrTTHzfrphapqb7rPFhz2YdP+pvC/pWBPVNEPfimXq/qNWJ6Kmf5
 UuZeZ7WhW2oyq34khthfKTOFsh5aNFU3W99MWnl0tzL+5sEWTeYRtYE9T4yCw58Pw5242brGp2x
 3+1cjY+GPMip7u6q+RI9SUxmazV/ZXmn8svLXZ/1/XZ2mBKpxmv665adsW7B9eIpfid38ygJbNr
 6d1zh78IKvVfsn6ZyWJ5dtOTij3nTNaLXHz1KWjGY9V0AA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: 2aQwxpM4zSTtASXvjErEJJVSQ0PCFUGn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfXyWzSHZhiuX51
 K7meJstWhAm0F7+nx5iA/rsArCx3U+0vDvcb4gqB8PVGFluHlQvTQNNfh1yh3fBB3YeB+8Qjov8
 T3JtXH/kYImjWnY03XFKWud11QdTxDM=
X-Proofpoint-GUID: 2aQwxpM4zSTtASXvjErEJJVSQ0PCFUGn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX2SW2CWKKAEVa
 mW750JaQhBvWS+UwJR3C0n7FM+Y/JwxV5/qopewylg9gJijsxEJjS1A2EBl9p94kmpUHRB01/gY
 /Q6iq2njWOlDlApnHMw7aYY+9Y8PKqN3tzRgDq37ikV0/ZGxjGUew6pjibp8/88Yj2nYaNgUKAs
 HikSsQDG+tClSxccYys8pUeqmSK5yijyitcMrFf6c5VgMlEIRMQ0OCCgsXRaW6PyBq3KL9WKUV5
 pG6VgwPkgJNk1OENU+8yELnQAj85pCY4pYlWx4zq0evhizO6fPr/F5Lu5KK9ROOfpe2rTkP/hKn
 dtBzaX3RbUispl/SKx/dKpBKfDWQT8yN4WLr3RDUHr3rDMNIT/vlImfiymFIo018waIrW722P0s
 DQcUJTsvAcLTprBHXuGZZyGVXqvXyufaZ6Oqz3dDn4/+s+OYVbAwgza/JeOlkcHjL8hdJLNjL4y
 S9kLfowggOfAcZny6Rg==
X-Authority-Analysis: v=2.4 cv=J/o/fwnS c=1 sm=1 tr=0 ts=6b266f40 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=6ZCeNK5MqKdK-BKm:21 a=xqWC_Br6kY4A:10
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=ikV5Ti71GcHY-YUSzksA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 lowpriorityscore=0 impostorscore=0 adultscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046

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
index 8a2f803dc075..745750856ae8 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -928,7 +928,6 @@ static void qcom_iommu_device_remove(struct platform_device *pdev)
 	struct qcom_iommu_dev *qcom_iommu = platform_get_drvdata(pdev);
 
 	pm_runtime_force_suspend(&pdev->dev);
-	platform_set_drvdata(pdev, NULL);
 	iommu_device_sysfs_remove(&qcom_iommu->iommu);
 	iommu_device_unregister(&qcom_iommu->iommu);
 }

-- 
2.47.3

