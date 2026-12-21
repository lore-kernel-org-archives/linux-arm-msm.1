Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797879662;
	b=vND5puP9K6YOOu30z7YslNJFA5w2CrPkjkcyg02dCtSzC8lUNf5xOWfEtwLLlBqfZQxG
	 UPvoGY3LHg3smr5fvcMk19km7HDkU66/57iHiFvfuufU3dVTjVErY/nR810JLXyz97y6w
	 w1ocEGNAnW+0M05u7BPK8oS858hAqaMSubjMKLgbPnWhrzK611hS6jymSYmYDeAa1KP3c
	 fqynSsHFXa+Ip2xsnpF/b4LDv97uQ0UyLUuiTos636hrmjYN1mV4W66mRxn0ZQCMe0hht
	 FUyESJ8kj5/OkJasTlHWP3GG0gCpLOMaSapYy/wR8zE3MkfuLynCRltD3dHoxLuWMcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797879662;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YYjnTLf9IL4YaKxPfMBevk6NIG0N/33aSlrYzE44yBI=;
	b=2oUpfsQpBfjldphA2DGq0qhthoz7HQTKJ7nGVIzb6tonk4jsMUklm7AjM4Rk8Bh2mNqM
	 uoBntyyr7389HUmgeWPFkZadw11V5o0saVvUZ2WJrOjUWQJhLXR7Wy+QMDFGylFpmaKLj
	 xI58F2zSASYI5i9Ih8iPm+w6nQ0ZK+m9lmwhmvMZ5CjS6jxRSevoq74p0ejLIGLuegzBL
	 FJ+5JVx7SDlIJPI3ORqS2zwODIQt+7DPBfzafdUX2TTjUHiW3FZkxjy+uKp3xKXnBw1Rk
	 lqT9p8gGTvcb6mxp//obACxhbC50M7EU+wTdtcv9ACiWZol7Txa1bUMOGpDwXi5hodw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LAqhdWFc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Y4ZA1p/G";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0788A6074FA9
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 19:01:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0788A6074FA9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LAqhdWFc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y4ZA1p/G
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFQPmm875373
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 19:01:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YYjnTLf9IL4YaKxPfMBevk6NIG0N/33aSlrYzE44yBI=; b=LAqhdWFchqC2J4C3
	hZf3IsYwCYRuIiZ114PKpMrwfpehOA2V9INKFNK2gbLUn9dmVsjCAoU1yNAqawCL
	OhJn+PSdCNEeRg9ecfstWnF/IOHAtRtCH9pJ3aYFXdBIlOk5N+SS3Y4LY8kPxAyr
	6iq1jSi92LQyyxRxeEJhN3rTL8desT15ToYltlx6iw8sPrSvuOg8v45WbZLZNxvL
	bsv8vDWqlQbbRO2H/Ld8l8g5f9QiWPbC6BVgkeypPHmHc3NCKZrNVn8VE6qZAXIB
	BCi75dxPLK6rnABpjzgp3WZnQZCBfkhUElFMiuQGBlE/OucKjl73JVvTs9R2BRu5
	YehAcQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2nu1rsk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 19:01:00 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0a5868265so756075ad.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 11:01:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797879659; x=1798484459; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YYjnTLf9IL4YaKxPfMBevk6NIG0N/33aSlrYzE44yBI=;
        b=Y4ZA1p/GrTIfVHH38RwdlvJVUG7oPleUSqae/obZK9S3PUazgfr5GHhrhOE5caj2+W
         inIheVdz9gf4WFLjv5fHNsyQv4VHm8wRBzi5sQjAAAKZ1VqlDUvJCvN9DUDY3X59BO9S
         KGNNvBJCp4tTC6lzMhr/sg0RjrP+1t6wB6FMRlb81oH3BQ4KLPNtZuplrI2vwTEmMv9/
         U5IennGEdIR8bDjwjudveSEtpJjqbqwDclygWLJtjDTAaW4897lWFNWkFJV+PYWU8/pV
         Pe/MdaNZcniig/kb/VmQsLJwY5e5lf3/m06SU8A2nPMKiOxVjzffGP4CMiuOU5mawAFb
         OnKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797879659; x=1798484459;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YYjnTLf9IL4YaKxPfMBevk6NIG0N/33aSlrYzE44yBI=;
        b=L68zft1N/qJXDQb0ZLO4PJsWm09cy/iUI0hLhbW8nTVwijf/MXmi4aAlYNh3URAjMd
         CM237Q5Wk9n9NEGclFurs3JVRr+Y86amycJ7lm7S4661QuaZQFirK1nMeRh53MRbf79/
         vj6T4Rlxw7I9KMB59UKTnOslqgb8kEVwH1MJ3tRq7gkRi9SgDwuInh42h+r+CMuwxhX1
         nNfc9YHqvNIVDfvCHr2W6Fu3I4mIrULNHXNaPPpOsLMVUg6Lkrx3+Pt4mVKuSJ4MfTxf
         ACKdVdZz+6LhRJxJtrVFk/3LS1bOODLp1ktnzyWdTwPW/KGuLLU6ZYcK3g2ktjA18lZO
         FGjQ==
X-Gm-Message-State: AB4q+uFhXDXwwWSnv7DoKbm7aOxStCo5xHTyxsubn21NOUwTOgMcsvQG
	DbrZdYGSCeaq/tKGIlO/2sYElZumNFDm7f6umXfzksHpe8TwAfIHDz0P1vYScA5lRj6L/dNj7QL
	BVhFgpuITHI4ezXtcVAlBeIUEYrIeSfmfGvCigWRVsheeLXqrVUyXlaTGwYn1bQVJdTs+
X-Gm-Gg: AZFdTZeoCBhmC2p26Aqjb+99UL64DCn/F9f5CHl1+IW6I6H3Xo0FKHZ43vSR+7NjcD7
	eKOom1WKwbwTVBlAl7a7HcEgBQOuyKS2CIa+oh+6S/v1MNDMfvIBPBZvDZJTPdRhys58xfYnQ/+
	1I1094tuCGuYxKGYm0YO1F4SyfgsDEzaZ23sXVCEQaw9qFPGRERKxxNb3LACJjagsAtuB/yxynF
	XEMhnwMsgvysRg5M0tQhxcxMJxB6LkjxYMfK2SE+onygX6XBFlXh8IvklAJL0Q/IPnYSpAISK1E
	r6N1/GwQyED6M6kA9ExkPEXlTiub77lbuB2VXlL8/WvkD+6gGhlGstyM3BOYrOe8VNIX1RH8GZv
	lT9blHhm8iBJogxkEQAcysKSj94MBYSMINuqrZPLYRv3spPBwqrtDNgJ80gjuZ4VytLLbMHku3N
	371knoKGnTMV8oKHOmuA==
X-Received: by 2002:a17:903:1a6f:b0:2ef:fb5c:36d8 with SMTP id d9443c01a7336-2f58ccc575amr63340745ad.29.1797879659478;
        Mon, 21 Dec 2026 11:00:59 -0800 (PST)
X-Received: by 2002:a17:903:1a6f:b0:2ef:fb5c:36d8 with SMTP id d9443c01a7336-2f58ccc575amr63340535ad.29.1797879658946;
        Mon, 21 Dec 2026 11:00:58 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm41978945ad.28.2026.12.21.11.00.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:00:58 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 00:30:43 +0530
Subject: [PATCH v4 3/3] PCI: qcom: Reinitialize MSI on resume for
 firmware-managed controllers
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
Message-Id: <20261222-pcie-controller-reset-v4-3-e95dc45e9ea2@oss.qualcomm.com>
References: <20261222-pcie-controller-reset-v4-0-e95dc45e9ea2@oss.qualcomm.com>
In-Reply-To: <20261222-pcie-controller-reset-v4-0-e95dc45e9ea2@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>
Cc: linux-arm-msm@vger.kernel.org, linux-pci@vger.kernel.org,
        Rama Krishna <rama.krishna@oss.qualcomm.com>,
        Nitesh Gupta <nitesh.gupta@oss.qualcomm.com>,
        Ayiluri Naga Rashmi <ayiluri.rashmi@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>,
        Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797879643; l=1381;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=tkzIb9v5znetD7A60Cv1UGQP7AaderFbPsMjvBRoYq8=;
 b=AMCbux0zq4x5mdqFI8dlm2h531tbRq3QByWRJt1I725+FI3lFk1ox76B87nVn58YAx9cMToVj
 6NwEEqLfVO4DUCB3IgJ+hcfyECQrr49bhM6FlDdP9ua9PIVK5AkJUmW
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MyBTYWx0ZWRfX1537s3rgEbQt
 okjPdPUFhFJt9SkBDPpwAOelhr0eKtoAyqhc6PjQtkGGp8w78iYy721eCOK9VIx5CGZTwNAnKwe
 ZApdh83LnpG8IQ6zu+qUBdrROQup9QxF70qBdD1NA7Ajah+g1KA7wSbfpzNrE5oBfkAHao11mtS
 3GEls5r+4VSNAg999gtVgNaxNGJJNjSiccEZQdCNPBodU+QosEXGl0zzqwSPHb2k6Ev7W+116hE
 O9Ni+z8d2s06yKp9sYt0H4O6PPVlsA8l9oFdG+4sjPddEJmmnG76oTPUdnnSej1jshqwzDltRXD
 EsXmcXKKgGy8zPiH+iVuMRdsCVOt3B0mkyoIQyqsI4CGSzQqLt6fwPGu9Hg/YbgMQKcawwjY1Ah
 kofFik4aI9zQiGxS2YZPkICrlXBTkTY9CVCLwnUCB67adq44EuAaRP2lvisZY62PzJQZ5x9zrmf
 mXpYP5OyOwtYQey2Ghw==
X-Proofpoint-ORIG-GUID: 3qNlctaXiAClv7ldD7zfNzYteoiDtmvO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MyBTYWx0ZWRfX5sE1hRfbp3Db
 MCxHdXS5e/caWEQsvWoVIAyvCaGE7mV7elYShMbNQBAXmy6jv3XuOZb/7DQn33ejF5LOea2f5Rz
 LqK7LNP3ykJbdz9ocoPLtDQ7dPaoCtE=
X-Authority-Analysis: v=2.4 cv=XaccX455 c=1 sm=1 tr=0 ts=6b29776c cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=VdY5-eERFFFFdNr3g4sA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: 3qNlctaXiAClv7ldD7zfNzYteoiDtmvO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 spamscore=0 phishscore=0 suspectscore=0
 malwarescore=0 lowpriorityscore=0 bulkscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210043

On firmware-managed PCIe controllers, hardware context is lost across
system suspend. While firmware reinitializes the controller through
the power domain framework during resume, the DesignWare MSI registers
are not preserved across the power cycle and must be reprogrammed by
the driver.

Reinitialize the DesignWare MSI configuration during resume for
firmware-managed controllers to restore MSI functionality after
the controller is power-cycled.

Signed-off-by: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
---
 drivers/pci/controller/dwc/pcie-qcom.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/pci/controller/dwc/pcie-qcom.c b/drivers/pci/controller/dwc/pcie-qcom.c
index 23acb564ae8a..afe06dea4460 100644
--- a/drivers/pci/controller/dwc/pcie-qcom.c
+++ b/drivers/pci/controller/dwc/pcie-qcom.c
@@ -2608,13 +2608,15 @@ static int qcom_pcie_resume_noirq(struct device *dev)
 	int ret;
 	const struct qcom_pcie_cfg *pcie_cfg = of_device_get_match_data(dev);
 
-	if (pcie_cfg && pcie_cfg->firmware_managed)
-		return 0;
-
 	pcie = dev_get_drvdata(dev);
 	if (!pcie)
 		return 0;
 
+	if (pcie_cfg && pcie_cfg->firmware_managed) {
+		dw_pcie_msi_init(&pcie->pci->pp);
+		return 0;
+	}
+
 	if (pcie->pci->suspended) {
 		if (pcie->use_pm_opp) {
 			ret = qcom_pcie_set_max_opp(dev);

-- 
2.43.0

