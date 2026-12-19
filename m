Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797646603;
	b=D0sPFQFBZRKC2mS3afNglcy+k55CjrKJ50BnB4ix1Bm6AVsL1+J6rGmLFCxCYJ09OxLG
	 LVXYa3c+L/7bOIylqNFo5czjPpWaKmgYMXaPZq4FOShk9dNyGb3Nq8AEOou0i0irfcezS
	 eGa61VabIbNPmH4fQmgsaGsMuwhUR9tqjYRjtPaTBC4QAw7ewXyWbrfnsHWSzLT+YBeek
	 ylCVOPHDw5OMbwevH3lB6IYE6A8P2pbhdmlEpYlRqffVEosuD2icIubCKMGahDvoYB/S1
	 18E2lghAl5wk3tJn/JqEeIXI6Rfg5bK73iDeohBfgDk8MLe6s/D7FTvsIjQQ/ptXWcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797646603;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2gsj6NElq1RQBtnmc2W/WCQVxk49n9YipMmerbX6OtA=;
	b=ZP1nm1eJT7s5ddjLn/Btwpd2OHKtWGeDp5KvysiO7iep0tzpEP6cAY7pyI1nZSkhSrPw
	 hv7X8+lEeKFNyr1TNIdOE5VaZOkqKxWn7IaI6gGzOBYxHScZaVaIpCygTW/XTFUY4zTeY
	 I/fiHPGyIk30dSBainaBtNASbGV0GBIHIKIXyAzl6gB2G9BaVlaZWqFPmGONQK8WW8UEq
	 G3nG205TDn0ly+j2MLwoJAqDdH5iV8al6ru6+fBPnbGpAPLEmGE648ReU5c+Nnys1QCv8
	 u9u+ZscBVmqTpoyKwVDTVDPpwbhEDP+i8W5fxKQDE+i7U626jC2dBUI5eruQazFrRJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L3O3fRBi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jG4SXjlL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95C84606A334
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 02:16:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95C84606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L3O3fRBi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jG4SXjlL
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ2CA8h217699
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 02:16:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2gsj6NElq1RQBtnmc2W/WCQVxk49n9YipMmerbX6OtA=; b=L3O3fRBia46uTPDm
	OVkuGCJW2xC+nJxCk/swsTacERw2m4vCrIm8Jf/pK/xyC2AJ2Qr+fUzTIiuRtrin
	ht8w0zQyU5kr7Ijn+DX8Xh+zugopCJhjx0rBc/dYkNtXwpqaeVupJ9gOKBK7Xuq/
	C7zpjArf+ZEEO8w32dpoClmKcRwlclTpmJmsg7qNu+WD0s6D82HOmYkRCDo7hnm7
	w6i4ZoUtJXS/6FF1TABq79nXktN6SfpKlleQgMMBALLtgwS9w1mnb9LJVxyRsT3t
	3HP9OQzCjfoXanr4D23ollbKf/UdQqa4axFv4rY5B2JX7Ta+LFIgtGyBeGTSFdGg
	KWUUXg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngx6g092-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 02:16:41 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2edd25534afso26770955ad.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 18:16:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797646600; x=1798251400; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2gsj6NElq1RQBtnmc2W/WCQVxk49n9YipMmerbX6OtA=;
        b=jG4SXjlLGTV8U9c2Kqxr4bzmPNaXDL2s6U08+QEswt0UiQgPMS79EPQ+YX+SDsBIoF
         jc16SfJy7BqnpI7rq0dXbRiny0KtM5pXqtHFOv++1CwYSddVZtMTNbik/+E9Yum+6Xnn
         vEjpiIE9sZa8ow6GhqmuLEr9bNlaLgplts2CAEYq8lfiQgEK/Kc8mF4iShdepI6+BmKu
         Q5zK1ncCgORLU+OvZF/AqPQOV5svqJof/wJa2CqLWHiGcwHY6b8Jbo1cc2t+euzJOuP7
         kba5jDyKa0Q6SPsN/PFJ4L+1wLU04GEIjVZ8pNeYZwZmqbLe3Hw2j8c9fVlaXbMy72Mj
         rPFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797646600; x=1798251400;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2gsj6NElq1RQBtnmc2W/WCQVxk49n9YipMmerbX6OtA=;
        b=A7pUrTceqK+qRhFzBcsbcEADU6xwnON0gAIL3Rgg2mCUJ9SN05VBWHWmfBo8EDjQD0
         my5FdrHMrHiK6lD8vdHvmqXyVDlozOdK8zvtaleNzGCx6Szma+WuLMUZisKanJkz1qMx
         dM/4GDblignXsd5BZmlkuOm5tgHDq17R9Myr6yLaZvZfIW7v+jFzhucLcyGD13shn/jr
         DoL5DFWY2SxRn97dowVIUfKuXH+Y/seW6/xicBGJpXkG6uOOnkKnehuvIzMxnMUqru3Z
         pbrAljQy7Bwh2zvPMAT2JwgdSxk8Tm+QrWKxvRwkKQW2jTR8/Jpd130oUKbs0jXeIzuQ
         QEHw==
X-Forwarded-Encrypted: i=1; AL+hErE35/wVmHTIWg9+pTIeALlWfxfs8YWDpR7oa/nxbMcgSgin0vAS6BYXZQphFaply61+6Eu4ZELiZBo+fhsb@vger.kernel.org
X-Gm-Message-State: AB4q+uG3CELuPGqzxhCe76Fl9Ue7j1DUC8NDIuLq1LsBnBHu0SbBxYrn
	jwcCAQUgX7qNaE0yoq7mgI2BKJZoq7c/+O4xq8eOCC55gp8StagGJiirG4krR5+awp/XKCVPLWm
	STE+ipWoBqaLkRPWlZdA1u35Qt5J0lzASMZpRyS7i1GsDR5AIDrI8bcdtS3W8U2DA3Pwi
X-Gm-Gg: AZFdTZddnzsISq5lJndo8vJlsqHrax5pzxIpQH5HvVjP8yChs0oEXVkqmqQBm5zMqih
	MpGvYYwzJxHiQRvU05KJgavNytXxQnAlanYxm99JsAOuiA+PGbtkWPDIys8+IuRh61E52F1kJf1
	E50fmy4DILHnSuGj0AaCb1BxkXIE61f9AfdBivL0eeC0nGZrBrKd4jRlHEbd7gDDIy+LYMvDliB
	9osFU83TZTsC3UDea5TWG98xjREjrJCjXZPf3aOmvw9fctdqcSwYtMX4YZc0uUtcHbTKjX0YiwW
	UzTvL5Obnhl3mYtgZHLD/Z7q5gK54daN10NluNLThZrhfXUx2e0UaeU67FDCdogAXBT5pheP8zp
	2TPo/40xw0x9t/zOxwephZE59HxKPIQ7Ef11xk0Tdb5J5qOZh4pITAGtb95rSPk048/HoCmV3rR
	du6iEQVqyWu7/nJHKe6K8=
X-Received: by 2002:a17:902:ec81:b0:2f5:3278:9cc with SMTP id d9443c01a7336-2f590ebdd1amr1685035ad.27.1797646600321;
        Fri, 18 Dec 2026 18:16:40 -0800 (PST)
X-Received: by 2002:a17:902:ec81:b0:2f5:3278:9cc with SMTP id d9443c01a7336-2f590ebdd1amr1684855ad.27.1797646599848;
        Fri, 18 Dec 2026 18:16:39 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21241csm2168285ad.20.2026.12.18.18.16.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:16:39 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:45:59 +0530
Subject: [PATCH v7 3/8] PCI: Export pci_set_target_speed()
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261219-bwscale-v7-3-060f9fa00d66@oss.qualcomm.com>
References: <20261219-bwscale-v7-0-060f9fa00d66@oss.qualcomm.com>
In-Reply-To: <20261219-bwscale-v7-0-060f9fa00d66@oss.qualcomm.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
        =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Jingoo Han <jingoohan1@gmail.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Rob Herring <robh@kernel.org>, Jeff Johnson <jjohnson@kernel.org>,
        Bartosz Golaszewski <brgl@bgdev.pl>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Manivannan Sadhasivam <mani@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, mhi@lists.linux.dev,
        linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        ath12k@lists.infradead.org, qiang.yu@oss.qualcomm.com,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797646572; l=855;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=RNGh4QKQMRokvWRWN14LUTJO1uMA5RhMSgp1CUm30h8=;
 b=stBIS5zhWJvZue1U6YyJTZa4yarR6bzad8+xwYGFYWIMEgq9hTD7TCxdnplfksrTMNrK5JdCt
 D8VMkhWkSRaDTZPnEPZWy3z7ydkbe7c16x4MCS89TTI6SuDbLLu4436
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX3JtYNbJfaPRQ
 Yif5eTY+SfuDBCurEmNEMzNteuFZoP1VROHC7Gn+nGdGpqbcali1GkHkMfb4xWdJz8WVpvmP/AU
 qHHQ+cFZDgsfLIvak3qiFKywBhCIr+PlLy7yeHji0EYyC3TgW8Tn2/oNKe6BZRPlrViQ8pvSORu
 ypWUbMM6M7LB5NDe3d3ejxDK95lczV+caAYjebC3ldYv4KqRbn6gXp9rOSwK6q82wFPWtn8d1ih
 fYMI3YUd763fFMQ0lDXBf2sgclm4GMctOZ6q7bLpGa4+93zvujkrAxqwCReXpo0TdrsKwa4eJ1W
 W1N7i36ISs1RgRs0Wm4b0Akjo78jz53en5O3DwW4tm6Kn/nvI1wtI6902SJKu8bQDphs1o0nR15
 S2y/IrtCRGYB2Wq/ebI0zJyPC4D+MwscH5wqeafPyygxv4DALWd/TNcxpmiU5IvR6uku1kXF/3j
 k5u76KSfylTiAeDeJgg==
X-Authority-Analysis: v=2.4 cv=Crcq4X4D c=1 sm=1 tr=0 ts=6b25e909 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=QyXUC8HyAAAA:8 a=EUspDBNiAAAA:8 a=1XWaLZrsAAAA:8 a=dU_qYTB3Ykt35GqUzKMA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: kLWO16FsmN3tBPMzyhNax6JpkgO2i2hX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfXx3nfouhXN9QM
 EgvrKNtJ6byWcWfYyJRN8brWQD8axcN3LTLu4myJgJXIkqiaKK0lS7uN15jCSPVpUiqia3zEpaC
 z1mK+rvLuAegP4KHZ3oD97BqP52Nrt0=
X-Proofpoint-ORIG-GUID: kLWO16FsmN3tBPMzyhNax6JpkgO2i2hX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190008

Export pci_set_target_speed() so that other kernel drivers can use it
to change the PCIe data rate.

Acked-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Acked-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Acked-by: Bjorn Helgaas <bhelgaas@google.com>
---
 drivers/pci/pcie/bwctrl.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pci/pcie/bwctrl.c b/drivers/pci/pcie/bwctrl.c
index c1e749df5bbe..0512ec62dd5b 100644
--- a/drivers/pci/pcie/bwctrl.c
+++ b/drivers/pci/pcie/bwctrl.c
@@ -219,6 +219,7 @@ int pcie_set_target_speed(struct pci_dev *port, enum pci_bus_speed speed_req,
 
 	return ret;
 }
+EXPORT_SYMBOL_GPL(pcie_set_target_speed);
 
 static void pcie_bwnotif_enable(struct pcie_device *srv)
 {

-- 
2.34.1

