Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797644112;
	b=L+5hZADASxa+1HquNFiLuE3ipH7c0b+rO8TX6tWMXz1j3K9+oaZHgWY1XKefND2i1LpF
	 vy6mYv0NJLD23EPTwJZdcpQf/xhpxKsxy2eECU5Xe72TyjXmLtphJ3u+SrWilizGsLHIS
	 enwoFmp2DWS7s2JrS/JI3wd7c4CaoScNWPzNqBvrQR0leBXg8NmtelPj2p6f0SMWk0dHE
	 RjAddIML7Tay/kbxDOujOqJ/r296/P+3xmR5wUaI4LWjhp32GdM4XCvZhXQwikyPrnd3+
	 3jI1oB3K7iVUAtq6setSZfr9h+KV+r9hKPFiJYZqYBVQd641GWOmji0BZj/5EewK5dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797644112;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qCJWym0rB0pS6nQYvvpZ0MtgA/wvpt0/FTWM3RLbUeM=;
	b=vpBOQ0ZjGCmpcVRmm7gwE/kTgX36E84AtDV/7iOcVsB+5UsbIVDVc75k+thZhX4JcVvO
	 HEEW2SdW9IQLt2mpVuHoneDc+FM+dW2Pc5pzdviHb9UUy98RylyhlY8YXGxz9AUdfTwkM
	 qMxOdUd0Ft5mAP7CzpHenQ+IZav2qGNw8m/SfhKG8GaB/cy76f8nCiipRt9ENMo0DchEM
	 qmEgieWnMm6jWUhgky/2/fp4aOZgktICqA97Fhd4nUuqKaWxjmtp7qYOQagT62fnEgIT6
	 Gaeuow3Q1gWVLbliR0Ncj/B36nfxJKFW3j0z3LNnZFP0hpEZiGfVJNpMYLjJgDFdZEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kgM54eVp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="f9n13PP/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BF27606A32F
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 01:35:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BF27606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kgM54eVp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f9n13PP/
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINQsnj2672220
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 01:35:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qCJWym0rB0pS6nQYvvpZ0MtgA/wvpt0/FTWM3RLbUeM=; b=kgM54eVptU+/TcOS
	P7lKmlH6kV68mZNPNoupnDLGbwKj3Dcb8RBLKcv32GxVJoLUdP1OFZdkFkydNUX6
	OzmLAA0Vgl65HNY7xcD4y8IxtrKzn6lvIWMrx/UPevaL1QQy+9vnlxUipZzLEpsh
	fAPnlB3E3vQTfGkmh3pZs41Bbtc2BVcnaFlI4fDVUIBJV3A2I3bwtxAFpaV0vC2u
	DzaADMYuYF7TLl+yDMsIoYgI74sk/2J2MTPz8rpntwUX/C32nkv7rIbzN2YUXcg/
	XH8VmUc9Ok0F4fimT2FgXqjh7rah+Q3jOL0lsNDSpW1zdgQ1+R0DYyJvEWc7Ev9d
	zMbvKw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn7ve1t7n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 01:35:10 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f04580de55so20326045ad.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 17:35:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797644109; x=1798248909; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qCJWym0rB0pS6nQYvvpZ0MtgA/wvpt0/FTWM3RLbUeM=;
        b=f9n13PP/BVohsDgQ1ibEIOMMKwdpfxoWXiNj1os75HWJpqlpQrHcIBHSneU7CjCfL2
         YyXWwMBZnBO+xH/I39K+9/OY4yge92xfxoLEq3aqS48PIEjzSz9pDgkAaGbvzTJXiiH5
         CVqcScXUTNFD2BuoYiEleC4u3kwrDpaPMXjLr/syWlG3BS9RCSOoDvFkNqWZbJS0/TYa
         IArPQqHvpRZrv53z2M8OQ6pUP3ciHZgSfY48fxj9MP/bUxoFwoA9LXU0e9bV2kjT2FfT
         fy+X8dJMRrnXafkwUKZ+Zfj20Pus/EIhmZt0w/B1rC/R/hyO3t0B5K+EKu1AcX5IcmCX
         jgFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797644109; x=1798248909;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qCJWym0rB0pS6nQYvvpZ0MtgA/wvpt0/FTWM3RLbUeM=;
        b=rj1vFUSvww+Kat0+4t8ADSPxYUyHGkn53tSLAmjFGe5tj3lyPuLxBnQUduysR+xza/
         66zo0qnvf38oradcyiLTrKVW+uXlnRoGbjMdFwrx0Ehh/LatbBe5ovXSCvythObstQZw
         K7IUIHh8AmObjssGyNn9CZMm5wiLqhLlXbEp0CXVxYngGjUsM+i7zozXWn6XhHoUlN8i
         V05i9G7G+j552YaLg7UYvCcXUIpprwMkbTXS8b1ULiJZeha8qboXdGmfVMnBIxr+aMzI
         sjcv+FLQQ78VK6WPnhz/DJI8WfGaIsdji2Bq8CZP6CHVY/9xQUjuFNrxmYBmahCc+Pm4
         3S7Q==
X-Forwarded-Encrypted: i=1; AL+hErG9iPMCIOxaGeOHwW1+SYgjqPD5iWwUHFb6T81/0ScnuL0c2gi0JQHVAgF41pglbPp8psuGvffwu9bcvZOP@vger.kernel.org
X-Gm-Message-State: AB4q+uHCIZWAYu0SR6jEooS+UxFnbgj9tjR7BvWdTx9RVHoYEmfz7CC6
	yKE/7QROvSlkJIzQuqY4aUImWQdPss91g5kM65Pd/KB/JFNQJSIn5fWP4PM5eFYCvKjheY2BRI8
	iecPDByy+L0zeJ9CXvDIMVDQ0LEFQR8Tj34kMr/JGwBm2/uGPZ4Vm2q53c8Bd2TQLrRwU
X-Gm-Gg: AZFdTZdwdc+MZN+L8O+NNEsPE1ZRCF6TEfKTtj1X/ja0nIp/2XMHlkZ7b8cPvOCoygi
	lYj1KRJGfbFYIbsiW1p6FwE6hNb/u+1KG6dqGmE1xtOA/tcI9in76r9P7j3OZdBzMnRx5Hq4KYS
	l1/R6ExDeKwPcTc1lKwEC/SI29eWtnXLBRfY4rbjjiHnPlTpIY32eXMpGW6zBHKlLj9llV5YBPI
	PXCyEURbv+Qsv9bRuBpYk/vnlwfBsZ3LCg3EldYAoLJbGDKgjdnreOE83opx8IshxzNl8lZieij
	DDAs6ZrPUsQbwaSK9115SO6djsJed/va1jX2nD/Ie0cFR6Uve0HBd8XlniGnV9qzeOXh10GbZ5H
	qXVRJLNSeK4vmRnxeC77cj/2HruKoPMNCJEfbX9Xmb+z7DMzabWOpw6bWnwxpqs5RO9wV17+OfG
	5ZcQGi1umdL9vCaMywQsY=
X-Received: by 2002:a17:90b:2643:b0:3b3:b5b4:e4a9 with SMTP id 98e67ed59e1d1-3b9b654a842mr161253a91.3.1797644109339;
        Fri, 18 Dec 2026 17:35:09 -0800 (PST)
X-Received: by 2002:a17:90b:2643:b0:3b3:b5b4:e4a9 with SMTP id 98e67ed59e1d1-3b9b654a842mr161229a91.3.1797644108884;
        Fri, 18 Dec 2026 17:35:08 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm231524a12.17.2026.12.18.17.35.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:35:08 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:04:39 +0530
Subject: [PATCH v2 03/13] PCI: dwc: Export
 dw_pcie_ep_raise_msix_irq_doorbell()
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
Message-Id: <20261219-nord_ep-v2-3-1e2287dffd23@oss.qualcomm.com>
References: <20261219-nord_ep-v2-0-1e2287dffd23@oss.qualcomm.com>
In-Reply-To: <20261219-nord_ep-v2-0-1e2287dffd23@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Kishon Vijay Abraham I <kishon@kernel.org>,
        Frank Li <Frank.Li@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Niklas Cassel <cassel@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jingoo Han <jingoohan1@gmail.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-pci@vger.kernel.org, devicetree@vger.kernel.org,
        linux-phy@lists.infradead.org,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797644082; l=940;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=t0V/J1Gi50dkKHuPcfjC3HnGBRXFsxAOUWmHoFp+cn8=;
 b=CQO94Q5ulbNwsHYra63efVIT4DIJ+LkSnSUVLv6h9AEaTETiNBy6H4tnPBcyVqo070K0h4MJz
 w+BsozOoIsFC6rtEGnBuMgmP8nDib0RcDf8x4CKpt03BX0hMp0MAMSP
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Authority-Analysis: v=2.4 cv=GoHXaU1C c=1 sm=1 tr=0 ts=6b25df4e cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=sWPuQUKRFby7b3gGRUgA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: cOVDi637GTDePpzPtWwGN6oiyX8ONL-M
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfXySKq12EuRlHv
 3THhuaaMlzpEBFkUwohDzGfo7NhMwfXoj2vPPgS/prw/SBXJIukN3hv4GLCR1T6lu+7Ehuy1Oha
 L7yO0RFLGhuxR0BAa9HDOXxutcYOVfq3oDPRtBDTbBiJezX13nu4sSj5rmWcWCkW6FHPZX5ZEUE
 JRWBulnRf+2RGrXt4fHNY+ERgwqn/DGx6gEHIenF3cpi9SH4TNthRWZtsL+KjahieXx+USWLW2X
 VSIj02zbQa5r/WXNJssB9g6KYs/E/bkxHdn0/im7s4BlfD220aU5opf+i+DhBZRokiJFSRUebKX
 rLyhmlY7C3CelM0TxFS22K9Rezitinb9jbw5DBCr9XrPtfTTx8ANCwWC8tYlza1Y1YbtULTIlNP
 4X9TqcT7bJcLLfuDoL/5/p2XhvMJeebxKtmCnHYZMrSHcheOYL6rnVerlDUy4rNxV4OPktkbXvs
 TKeThHg/31V6Jco+ayA==
X-Proofpoint-ORIG-GUID: cOVDi637GTDePpzPtWwGN6oiyX8ONL-M
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfX5PbrLWzIiS1Z
 cu+1EkqEmfcoGqGCxoD0o5wt4Hio0qnzwx0qi6+BS3isoL0IQZPRDHpU6NfEmi0+m6o2NMiDiNB
 AVsq4slUJr0sU0S90Rz5gllxii1H5II=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 spamscore=0 clxscore=1015 adultscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190005

dw_pcie_ep_raise_msix_irq_doorbell() lets glue drivers raise MSI-X
interrupts via the doorbell. Export it so controller drivers built as
modules (such as pcie-qcom-ep) can call it, matching the other exported
dw_pcie_ep_raise_*_irq() helpers.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 drivers/pci/controller/dwc/pcie-designware-ep.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pci/controller/dwc/pcie-designware-ep.c b/drivers/pci/controller/dwc/pcie-designware-ep.c
index cf7082b6a32e..7b5789a02ec7 100644
--- a/drivers/pci/controller/dwc/pcie-designware-ep.c
+++ b/drivers/pci/controller/dwc/pcie-designware-ep.c
@@ -1095,6 +1095,7 @@ int dw_pcie_ep_raise_msix_irq_doorbell(struct dw_pcie_ep *ep, u8 func_no,
 
 	return 0;
 }
+EXPORT_SYMBOL_GPL(dw_pcie_ep_raise_msix_irq_doorbell);
 
 /**
  * dw_pcie_ep_raise_msix_irq - Raise MSI-X to the host

-- 
2.34.1

